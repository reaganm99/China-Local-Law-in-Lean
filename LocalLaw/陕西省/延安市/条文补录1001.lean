import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f646405c291_30 : Rule := ⟨"0f646405c291_30", .criminal, "构成犯罪的"⟩
theorem rule_0f646405c291_30 (x : Evidence) :
    review check_0f646405c291_30 x = .criminal ↔ supported check_0f646405c291_30 x :=
  supported_iff check_0f646405c291_30 x
example : tests check_0f646405c291_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_acb4bdf41d93_76 : Rule := ⟨"acb4bdf41d93_76", .judicial, "构成犯罪的"⟩
theorem rule_acb4bdf41d93_76 (x : Evidence) :
    review check_acb4bdf41d93_76 x = .judicial ↔ supported check_acb4bdf41d93_76 x :=
  supported_iff check_acb4bdf41d93_76 x
example : tests check_acb4bdf41d93_76 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_acb4bdf41d93_77 : Rule := ⟨"acb4bdf41d93_77", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_acb4bdf41d93_77 (x : Evidence) :
    review check_acb4bdf41d93_77 x = .follow ↔ supported check_acb4bdf41d93_77 x :=
  supported_iff check_acb4bdf41d93_77 x
example : tests check_acb4bdf41d93_77 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9baf11b4df71_51 : Rule := ⟨"9baf11b4df71_51", .criminal, "构成犯罪的"⟩
theorem rule_9baf11b4df71_51 (x : Evidence) :
    review check_9baf11b4df71_51 x = .criminal ↔ supported check_9baf11b4df71_51 x :=
  supported_iff check_9baf11b4df71_51 x
example : tests check_9baf11b4df71_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9baf11b4df71_52 : Rule := ⟨"9baf11b4df71_52", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_9baf11b4df71_52 (x : Evidence) :
    review check_9baf11b4df71_52 x = .follow ↔ supported check_9baf11b4df71_52 x :=
  supported_iff check_9baf11b4df71_52 x
example : tests check_9baf11b4df71_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc808ef86621_20 : Rule := ⟨"dc808ef86621_20", .criminal, "构成犯罪的"⟩
theorem rule_dc808ef86621_20 (x : Evidence) :
    review check_dc808ef86621_20 x = .criminal ↔ supported check_dc808ef86621_20 x :=
  supported_iff check_dc808ef86621_20 x
example : tests check_dc808ef86621_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_424ec1f04578_42 : Rule := ⟨"424ec1f04578_42", .criminal, "构成犯罪的"⟩
theorem rule_424ec1f04578_42 (x : Evidence) :
    review check_424ec1f04578_42 x = .criminal ↔ supported check_424ec1f04578_42 x :=
  supported_iff check_424ec1f04578_42 x
example : tests check_424ec1f04578_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四十四条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_424ec1f04578_44 : Rule := ⟨"424ec1f04578_44", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_424ec1f04578_44 (x : Evidence) :
    review check_424ec1f04578_44 x = .follow ↔ supported check_424ec1f04578_44 x :=
  supported_iff check_424ec1f04578_44 x
example : tests check_424ec1f04578_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_58458c5574c3_37 : Rule := ⟨"58458c5574c3_37", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_58458c5574c3_37 (x : Evidence) :
    review check_58458c5574c3_37 x = .follow ↔ supported check_58458c5574c3_37 x :=
  supported_iff check_58458c5574c3_37 x
example : tests check_58458c5574c3_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58458c5574c3_40 : Rule := ⟨"58458c5574c3_40", .criminal, "构成犯罪的"⟩
theorem rule_58458c5574c3_40 (x : Evidence) :
    review check_58458c5574c3_40 x = .criminal ↔ supported check_58458c5574c3_40 x :=
  supported_iff check_58458c5574c3_40 x
example : tests check_58458c5574c3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba56def81081_44 : Rule := ⟨"ba56def81081_44", .criminal, "构成犯罪的"⟩
theorem rule_ba56def81081_44 (x : Evidence) :
    review check_ba56def81081_44 x = .criminal ↔ supported check_ba56def81081_44 x :=
  supported_iff check_ba56def81081_44 x
example : tests check_ba56def81081_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ba56def81081_47 : Rule := ⟨"ba56def81081_47", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ba56def81081_47 (x : Evidence) :
    review check_ba56def81081_47 x = .follow ↔ supported check_ba56def81081_47 x :=
  supported_iff check_ba56def81081_47 x
example : tests check_ba56def81081_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c81fa3ef5d0_25 : Rule := ⟨"4c81fa3ef5d0_25", .criminal, "构成犯罪的"⟩
theorem rule_4c81fa3ef5d0_25 (x : Evidence) :
    review check_4c81fa3ef5d0_25 x = .criminal ↔ supported check_4c81fa3ef5d0_25 x :=
  supported_iff check_4c81fa3ef5d0_25 x
example : tests check_4c81fa3ef5d0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cef652fa6bf_43 : Rule := ⟨"3cef652fa6bf_43", .criminal, "构成犯罪的"⟩
theorem rule_3cef652fa6bf_43 (x : Evidence) :
    review check_3cef652fa6bf_43 x = .criminal ↔ supported check_3cef652fa6bf_43 x :=
  supported_iff check_3cef652fa6bf_43 x
example : tests check_3cef652fa6bf_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b33a8b7e0bf3_30 : Rule := ⟨"b33a8b7e0bf3_30", .criminal, "构成犯罪的"⟩
theorem rule_b33a8b7e0bf3_30 (x : Evidence) :
    review check_b33a8b7e0bf3_30 x = .criminal ↔ supported check_b33a8b7e0bf3_30 x :=
  supported_iff check_b33a8b7e0bf3_30 x
example : tests check_b33a8b7e0bf3_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_670cafe70ca9_44 : Rule := ⟨"670cafe70ca9_44", .criminal, "构成犯罪的"⟩
theorem rule_670cafe70ca9_44 (x : Evidence) :
    review check_670cafe70ca9_44 x = .criminal ↔ supported check_670cafe70ca9_44 x :=
  supported_iff check_670cafe70ca9_44 x
example : tests check_670cafe70ca9_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a8d9de1585a_40 : Rule := ⟨"1a8d9de1585a_40", .criminal, "构成犯罪的"⟩
theorem rule_1a8d9de1585a_40 (x : Evidence) :
    review check_1a8d9de1585a_40 x = .criminal ↔ supported check_1a8d9de1585a_40 x :=
  supported_iff check_1a8d9de1585a_40 x
example : tests check_1a8d9de1585a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a8d9de1585a_42 : Rule := ⟨"1a8d9de1585a_42", .criminal, "构成犯罪的"⟩
theorem rule_1a8d9de1585a_42 (x : Evidence) :
    review check_1a8d9de1585a_42 x = .criminal ↔ supported check_1a8d9de1585a_42 x :=
  supported_iff check_1a8d9de1585a_42 x
example : tests check_1a8d9de1585a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1a8d9de1585a_44 : Rule := ⟨"1a8d9de1585a_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1a8d9de1585a_44 (x : Evidence) :
    review check_1a8d9de1585a_44 x = .follow ↔ supported check_1a8d9de1585a_44 x :=
  supported_iff check_1a8d9de1585a_44 x
example : tests check_1a8d9de1585a_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7cd2e14b1ae_21 : Rule := ⟨"e7cd2e14b1ae_21", .criminal, "构成犯罪的"⟩
theorem rule_e7cd2e14b1ae_21 (x : Evidence) :
    review check_e7cd2e14b1ae_21 x = .criminal ↔ supported check_e7cd2e14b1ae_21 x :=
  supported_iff check_e7cd2e14b1ae_21 x
example : tests check_e7cd2e14b1ae_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
