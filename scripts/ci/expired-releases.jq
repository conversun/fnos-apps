# Keep the newest release of each of the last three upstream versions.
# A cached URL is eligible only 48 hours after its replacement appeared.
[.[][] | select(.draft == false and .published_at != null and (.tag_name | startswith($prefix)))]
| unique_by(.tag_name)
| group_by(.tag_name | sub("-r[0-9]+$"; ""))
| map(sort_by(.published_at) | reverse)
| sort_by(.[0].published_at) | reverse
| . as $groups
| range(length) as $i
| .[$i] as $versions
| range($versions | length) as $j
| if $j > 0 then $versions[$j-1]
  elif $i >= 3 then $groups[$i-1][0]
  else empty end
| select((.published_at | fromdateiso8601) < $cutoff)
| $versions[$j].tag_name
