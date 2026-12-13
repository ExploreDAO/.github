// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

import {NFTCollection} from "../contracts/NFTCollection.sol";

interface RouteVM {
    function envString(string calldata key, string calldata delimiter) external view returns (string[] memory);
    function prank(address sender) external;
    function expectRevert(bytes4 selector) external;
}

contract RouteTest {
    RouteVM private constant vm = RouteVM(address(uint160(uint256(keccak256("hevm cheat code")))));

    function testStationToCollection() external {
        string[] memory ids = vm.envString("VISIT_IDS", ",");
        NFTCollection collection = new NFTCollection("ExploreDAO", "EXPLORE", ids.length + 1);
        address visitor = address(101);
        require(ids.length > 0);
        for (uint256 i; i < ids.length; ++i) {
            string memory id = ids[i];
            address host = address(uint160(i + 200));
            string memory uri = string.concat("https://exploredao.github.io/website/metadata/", id, ".json");
            collection.setVenueIssuer(id, host);

            vm.expectRevert(NFTCollection.MissingConsent.selector);
            vm.prank(host);
            collection.issue(id, visitor, uri);
            vm.prank(visitor);
            collection.consentToVisit(id, host, uri, block.timestamp + 1 hours);

            vm.expectRevert(NFTCollection.UnauthorizedIssuer.selector);
            collection.issue(id, visitor, uri);
            vm.prank(host);
            uint256 token = collection.issue(id, visitor, uri);
            require(collection.ownerOf(token) == visitor && collection.hasCollected(id, visitor));
            require(keccak256(bytes(collection.tokenURI(token))) == keccak256(bytes(uri)));
            require(keccak256(bytes(collection.venueOf(token))) == keccak256(bytes(id)));

            vm.expectRevert(NFTCollection.AlreadyCollected.selector);
            vm.prank(host);
            collection.issue(id, visitor, uri);
        }
        require(collection.balanceOf(visitor) == ids.length);
    }
}
