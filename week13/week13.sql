use test;
SELECT * FROM proteins;


 explain SELECT * FROM proteins where pid like "5HT%";

create index idx1 on proteins(pid);

alter table proteins drop index idx1;


CREATE unique index idx2 on proteins(accession);


CREATE unique index idx3 on proteins(accession,pid);

ALTER TABLE proteins add constraint acc_pk primary key (accession);


SHOW index FROM proteins;