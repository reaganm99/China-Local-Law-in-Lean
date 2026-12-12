import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b25e04c884f_60 : Rule := ⟨"1b25e04c884f_60", .criminal, "构成犯罪的"⟩
theorem rule_1b25e04c884f_60 (x : Evidence) :
    review check_1b25e04c884f_60 x = .criminal ↔ supported check_1b25e04c884f_60 x :=
  supported_iff check_1b25e04c884f_60 x
example : tests check_1b25e04c884f_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7977615917f_42 : Rule := ⟨"f7977615917f_42", .criminal, "构成犯罪的"⟩
theorem rule_f7977615917f_42 (x : Evidence) :
    review check_f7977615917f_42 x = .criminal ↔ supported check_f7977615917f_42 x :=
  supported_iff check_f7977615917f_42 x
example : tests check_f7977615917f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_571dfc43995f_34 : Rule := ⟨"571dfc43995f_34", .criminal, "构成犯罪的"⟩
theorem rule_571dfc43995f_34 (x : Evidence) :
    review check_571dfc43995f_34 x = .criminal ↔ supported check_571dfc43995f_34 x :=
  supported_iff check_571dfc43995f_34 x
example : tests check_571dfc43995f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f9e7ad19338_35 : Rule := ⟨"6f9e7ad19338_35", .criminal, "构成犯罪的"⟩
theorem rule_6f9e7ad19338_35 (x : Evidence) :
    review check_6f9e7ad19338_35 x = .criminal ↔ supported check_6f9e7ad19338_35 x :=
  supported_iff check_6f9e7ad19338_35 x
example : tests check_6f9e7ad19338_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ddb2befdfc25_39 : Rule := ⟨"ddb2befdfc25_39", .criminal, "构成犯罪的"⟩
theorem rule_ddb2befdfc25_39 (x : Evidence) :
    review check_ddb2befdfc25_39 x = .criminal ↔ supported check_ddb2befdfc25_39 x :=
  supported_iff check_ddb2befdfc25_39 x
example : tests check_ddb2befdfc25_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa0e74f8f417_46 : Rule := ⟨"fa0e74f8f417_46", .criminal, "构成犯罪的"⟩
theorem rule_fa0e74f8f417_46 (x : Evidence) :
    review check_fa0e74f8f417_46 x = .criminal ↔ supported check_fa0e74f8f417_46 x :=
  supported_iff check_fa0e74f8f417_46 x
example : tests check_fa0e74f8f417_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第四十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc5fd54fd3b5_40 : Rule := ⟨"cc5fd54fd3b5_40", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_cc5fd54fd3b5_40 (x : Evidence) :
    review check_cc5fd54fd3b5_40 x = .criminal ↔ supported check_cc5fd54fd3b5_40 x :=
  supported_iff check_cc5fd54fd3b5_40 x
example : tests check_cc5fd54fd3b5_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f323c20a92b8_27 : Rule := ⟨"f323c20a92b8_27", .criminal, "构成犯罪的"⟩
theorem rule_f323c20a92b8_27 (x : Evidence) :
    review check_f323c20a92b8_27 x = .criminal ↔ supported check_f323c20a92b8_27 x :=
  supported_iff check_f323c20a92b8_27 x
example : tests check_f323c20a92b8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6ed0a405891_46 : Rule := ⟨"c6ed0a405891_46", .criminal, "构成犯罪的"⟩
theorem rule_c6ed0a405891_46 (x : Evidence) :
    review check_c6ed0a405891_46 x = .criminal ↔ supported check_c6ed0a405891_46 x :=
  supported_iff check_c6ed0a405891_46 x
example : tests check_c6ed0a405891_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十六条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5075cc15ef91_36 : Rule := ⟨"5075cc15ef91_36", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_5075cc15ef91_36 (x : Evidence) :
    review check_5075cc15ef91_36 x = .criminal ↔ supported check_5075cc15ef91_36 x :=
  supported_iff check_5075cc15ef91_36 x
example : tests check_5075cc15ef91_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
