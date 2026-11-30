FLUX_DIR + "input/authorities-gnd-person_dnbmarc.mrc.gz"
| open-file
| as-records
| decode-marc21
| fix("do list(path:'667  ','var':'$i')
            if any_contain('$i.a','labi-nrw')
                add_field('fromNRW','true')
            end
        end
        unless exists('fromNRW')
            reject()
        end
        retain('001','100??.a')")
| encode-csv
| write(FLUX_DIR + "output/personFromNrw.csv")
;