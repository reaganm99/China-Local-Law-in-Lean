import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2b5c4e9dd3b9_38 : Rule := ⟨"2b5c4e9dd3b9_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2b5c4e9dd3b9_38 (x : Evidence) :
    review check_2b5c4e9dd3b9_38 x = .follow ↔ supported check_2b5c4e9dd3b9_38 x :=
  supported_iff check_2b5c4e9dd3b9_38 x
example : tests check_2b5c4e9dd3b9_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c14790ea3bc6_31 : Rule := ⟨"c14790ea3bc6_31", .criminal, "构成犯罪的"⟩
theorem rule_c14790ea3bc6_31 (x : Evidence) :
    review check_c14790ea3bc6_31 x = .criminal ↔ supported check_c14790ea3bc6_31 x :=
  supported_iff check_c14790ea3bc6_31 x
example : tests check_c14790ea3bc6_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67b52c40a270_27 : Rule := ⟨"67b52c40a270_27", .criminal, "构成犯罪的"⟩
theorem rule_67b52c40a270_27 (x : Evidence) :
    review check_67b52c40a270_27 x = .criminal ↔ supported check_67b52c40a270_27 x :=
  supported_iff check_67b52c40a270_27 x
example : tests check_67b52c40a270_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bbfb52fcf1b7_24 : Rule := ⟨"bbfb52fcf1b7_24", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_bbfb52fcf1b7_24 (x : Evidence) :
    review check_bbfb52fcf1b7_24 x = .follow ↔ supported check_bbfb52fcf1b7_24 x :=
  supported_iff check_bbfb52fcf1b7_24 x
example : tests check_bbfb52fcf1b7_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_0ea7872f2569_27 : Rule := ⟨"0ea7872f2569_27", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_0ea7872f2569_27 (x : Evidence) :
    review check_0ea7872f2569_27 x = .follow ↔ supported check_0ea7872f2569_27 x :=
  supported_iff check_0ea7872f2569_27 x
example : tests check_0ea7872f2569_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第十九条（节选）　违反本条例规定，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_cc1afb0255c4_19 : Rule := ⟨"cc1afb0255c4_19", .regulations, "违反本条例规定，法律、法规另有处罚规定的"⟩
theorem rule_cc1afb0255c4_19 (x : Evidence) :
    review check_cc1afb0255c4_19 x = .follow ↔ supported check_cc1afb0255c4_19 x :=
  supported_iff check_cc1afb0255c4_19 x
example : tests check_cc1afb0255c4_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
