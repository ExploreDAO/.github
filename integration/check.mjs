import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
import {resolve} from 'node:path';

const read = path => readFileSync(path, 'utf8');
const {validateCatalog, checkIn, issuePreview} =
  await import(pathToFileURL(resolve('website/public/passport.js')));
const venues = validateCatalog(JSON.parse(read('website/public/venues.json')));
const signals = JSON.parse(execFileSync('./firmware/export.sh', venues.map(v => v.id)));
assert.equal(signals.length, venues.length);
const header = read('firmware/src/ExploreStation.h');
const phone = read('ios/ExploreDAO/ExploreDAO/StationReader.swift');
const uuids = /[\da-f]{8}-(?:[\da-f]{4}-){3}[\da-f]{12}/ig;
assert.equal(header.match(uuids).length, 2);
assert.deepEqual(header.match(uuids), phone.match(uuids), 'Bluetooth UUIDs differ');

let saved = new Set();
const visits = venues.map((venue, i) => {
  const {venue: id, ble, ndef, tlv} = signals[i];
  assert.equal(id, venue.id);
  const payload = Buffer.concat([Buffer.from([2, 101, 110]), Buffer.from(ble)]);
  const record = Buffer.concat([Buffer.from([0xd1, 1, payload.length, 0x54]), payload]);
  assert.equal(ndef, record.toString('hex'));
  assert.equal(tlv, Buffer.concat([Buffer.from([3, record.length]), record, Buffer.from([254])]).toString('hex'));
  assert.equal(checkIn(venues, id, ble), venue);
  const meta = JSON.parse(read('website/public/metadata/' + id + '.json'));
  assert.equal(meta.name, venue.collectible);
  assert.equal(meta.image, 'https://exploredao.github.io/website/art/' + id + '.svg');
  assert.ok(read('website/public/art/' + id + '.svg').includes('<svg'));
  const consent = {venue: id, collectible: meta.name};
  saved = issuePreview(venues, venue, id, saved, consent);
  assert.throws(() => issuePreview(venues, venue, id, saved, consent), /Already collected/);
  return {...venue, ble, ndef: Buffer.from(ndef, 'hex').subarray(4).toString('base64')};
});
assert.equal(saved.size, venues.length);
console.log(JSON.stringify(visits));
