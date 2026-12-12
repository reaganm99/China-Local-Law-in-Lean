import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1d38b14489e8_46 : Rule := ⟨"1d38b14489e8_46", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1d38b14489e8_46 (x : Evidence) :
    review check_1d38b14489e8_46 x = .follow ↔ supported check_1d38b14489e8_46 x :=
  supported_iff check_1d38b14489e8_46 x
example : tests check_1d38b14489e8_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e692d64eda79_29 : Rule := ⟨"e692d64eda79_29", .criminal, "构成犯罪的"⟩
theorem rule_e692d64eda79_29 (x : Evidence) :
    review check_e692d64eda79_29 x = .criminal ↔ supported check_e692d64eda79_29 x :=
  supported_iff check_e692d64eda79_29 x
example : tests check_e692d64eda79_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e692d64eda79_30 : Rule := ⟨"e692d64eda79_30", .criminal, "构成犯罪的"⟩
theorem rule_e692d64eda79_30 (x : Evidence) :
    review check_e692d64eda79_30 x = .criminal ↔ supported check_e692d64eda79_30 x :=
  supported_iff check_e692d64eda79_30 x
example : tests check_e692d64eda79_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ff61b9dc1ac9_49 : Rule := ⟨"ff61b9dc1ac9_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ff61b9dc1ac9_49 (x : Evidence) :
    review check_ff61b9dc1ac9_49 x = .follow ↔ supported check_ff61b9dc1ac9_49 x :=
  supported_iff check_ff61b9dc1ac9_49 x
example : tests check_ff61b9dc1ac9_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff61b9dc1ac9_50 : Rule := ⟨"ff61b9dc1ac9_50", .criminal, "构成犯罪的"⟩
theorem rule_ff61b9dc1ac9_50 (x : Evidence) :
    review check_ff61b9dc1ac9_50 x = .criminal ↔ supported check_ff61b9dc1ac9_50 x :=
  supported_iff check_ff61b9dc1ac9_50 x
example : tests check_ff61b9dc1ac9_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4142b0dcd456_61 : Rule := ⟨"4142b0dcd456_61", .criminal, "构成犯罪的"⟩
theorem rule_4142b0dcd456_61 (x : Evidence) :
    review check_4142b0dcd456_61 x = .criminal ↔ supported check_4142b0dcd456_61 x :=
  supported_iff check_4142b0dcd456_61 x
example : tests check_4142b0dcd456_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4142b0dcd456_62 : Rule := ⟨"4142b0dcd456_62", .criminal, "构成犯罪的"⟩
theorem rule_4142b0dcd456_62 (x : Evidence) :
    review check_4142b0dcd456_62 x = .criminal ↔ supported check_4142b0dcd456_62 x :=
  supported_iff check_4142b0dcd456_62 x
example : tests check_4142b0dcd456_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4142b0dcd456_67 : Rule := ⟨"4142b0dcd456_67", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4142b0dcd456_67 (x : Evidence) :
    review check_4142b0dcd456_67 x = .follow ↔ supported check_4142b0dcd456_67 x :=
  supported_iff check_4142b0dcd456_67 x
example : tests check_4142b0dcd456_67 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f90e138c4ab_27 : Rule := ⟨"1f90e138c4ab_27", .criminal, "构成犯罪的"⟩
theorem rule_1f90e138c4ab_27 (x : Evidence) :
    review check_1f90e138c4ab_27 x = .criminal ↔ supported check_1f90e138c4ab_27 x :=
  supported_iff check_1f90e138c4ab_27 x
example : tests check_1f90e138c4ab_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc49fe915bac_47 : Rule := ⟨"cc49fe915bac_47", .criminal, "构成犯罪的"⟩
theorem rule_cc49fe915bac_47 (x : Evidence) :
    review check_cc49fe915bac_47 x = .criminal ↔ supported check_cc49fe915bac_47 x :=
  supported_iff check_cc49fe915bac_47 x
example : tests check_cc49fe915bac_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ab21dc29727_32 : Rule := ⟨"7ab21dc29727_32", .criminal, "构成犯罪的"⟩
theorem rule_7ab21dc29727_32 (x : Evidence) :
    review check_7ab21dc29727_32 x = .criminal ↔ supported check_7ab21dc29727_32 x :=
  supported_iff check_7ab21dc29727_32 x
example : tests check_7ab21dc29727_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9749cb09df81_71 : Rule := ⟨"9749cb09df81_71", .criminal, "构成犯罪的"⟩
theorem rule_9749cb09df81_71 (x : Evidence) :
    review check_9749cb09df81_71 x = .criminal ↔ supported check_9749cb09df81_71 x :=
  supported_iff check_9749cb09df81_71 x
example : tests check_9749cb09df81_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9749cb09df81_72 : Rule := ⟨"9749cb09df81_72", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9749cb09df81_72 (x : Evidence) :
    review check_9749cb09df81_72 x = .follow ↔ supported check_9749cb09df81_72 x :=
  supported_iff check_9749cb09df81_72 x
example : tests check_9749cb09df81_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_037a28b8c8f0_67 : Rule := ⟨"037a28b8c8f0_67", .criminal, "构成犯罪的"⟩
theorem rule_037a28b8c8f0_67 (x : Evidence) :
    review check_037a28b8c8f0_67 x = .criminal ↔ supported check_037a28b8c8f0_67 x :=
  supported_iff check_037a28b8c8f0_67 x
example : tests check_037a28b8c8f0_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4bb4907277a_38 : Rule := ⟨"e4bb4907277a_38", .criminal, "构成犯罪的"⟩
theorem rule_e4bb4907277a_38 (x : Evidence) :
    review check_e4bb4907277a_38 x = .criminal ↔ supported check_e4bb4907277a_38 x :=
  supported_iff check_e4bb4907277a_38 x
example : tests check_e4bb4907277a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4bb4907277a_39 : Rule := ⟨"e4bb4907277a_39", .criminal, "构成犯罪的"⟩
theorem rule_e4bb4907277a_39 (x : Evidence) :
    review check_e4bb4907277a_39 x = .criminal ↔ supported check_e4bb4907277a_39 x :=
  supported_iff check_e4bb4907277a_39 x
example : tests check_e4bb4907277a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_868d250f2187_30 : Rule := ⟨"868d250f2187_30", .criminal, "构成犯罪的"⟩
theorem rule_868d250f2187_30 (x : Evidence) :
    review check_868d250f2187_30 x = .criminal ↔ supported check_868d250f2187_30 x :=
  supported_iff check_868d250f2187_30 x
example : tests check_868d250f2187_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99903a929475_12 : Rule := ⟨"99903a929475_12", .criminal, "构成犯罪的"⟩
theorem rule_99903a929475_12 (x : Evidence) :
    review check_99903a929475_12 x = .criminal ↔ supported check_99903a929475_12 x :=
  supported_iff check_99903a929475_12 x
example : tests check_99903a929475_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8b7975faa86_66 : Rule := ⟨"c8b7975faa86_66", .criminal, "构成犯罪的"⟩
theorem rule_c8b7975faa86_66 (x : Evidence) :
    review check_c8b7975faa86_66 x = .criminal ↔ supported check_c8b7975faa86_66 x :=
  supported_iff check_c8b7975faa86_66 x
example : tests check_c8b7975faa86_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5592ea641fa4_14 : Rule := ⟨"5592ea641fa4_14", .criminal, "构成犯罪的"⟩
theorem rule_5592ea641fa4_14 (x : Evidence) :
    review check_5592ea641fa4_14 x = .criminal ↔ supported check_5592ea641fa4_14 x :=
  supported_iff check_5592ea641fa4_14 x
example : tests check_5592ea641fa4_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
