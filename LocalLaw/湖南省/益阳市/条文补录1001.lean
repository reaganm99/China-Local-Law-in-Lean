import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b9782f5cf34_26 : Rule := ⟨"7b9782f5cf34_26", .criminal, "构成犯罪的"⟩
theorem rule_7b9782f5cf34_26 (x : Evidence) :
    review check_7b9782f5cf34_26 x = .criminal ↔ supported check_7b9782f5cf34_26 x :=
  supported_iff check_7b9782f5cf34_26 x
example : tests check_7b9782f5cf34_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_729396205fcc_35 : Rule := ⟨"729396205fcc_35", .criminal, "构成犯罪的"⟩
theorem rule_729396205fcc_35 (x : Evidence) :
    review check_729396205fcc_35 x = .criminal ↔ supported check_729396205fcc_35 x :=
  supported_iff check_729396205fcc_35 x
example : tests check_729396205fcc_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c19719dea49_33 : Rule := ⟨"9c19719dea49_33", .criminal, "构成犯罪的"⟩
theorem rule_9c19719dea49_33 (x : Evidence) :
    review check_9c19719dea49_33 x = .criminal ↔ supported check_9c19719dea49_33 x :=
  supported_iff check_9c19719dea49_33 x
example : tests check_9c19719dea49_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_107252bc72e6_16 : Rule := ⟨"107252bc72e6_16", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_107252bc72e6_16 (x : Evidence) :
    review check_107252bc72e6_16 x = .follow ↔ supported check_107252bc72e6_16 x :=
  supported_iff check_107252bc72e6_16 x
example : tests check_107252bc72e6_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dde632f7bb66_33 : Rule := ⟨"dde632f7bb66_33", .criminal, "构成犯罪的"⟩
theorem rule_dde632f7bb66_33 (x : Evidence) :
    review check_dde632f7bb66_33 x = .criminal ↔ supported check_dde632f7bb66_33 x :=
  supported_iff check_dde632f7bb66_33 x
example : tests check_dde632f7bb66_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dde632f7bb66_40 : Rule := ⟨"dde632f7bb66_40", .criminal, "构成犯罪的"⟩
theorem rule_dde632f7bb66_40 (x : Evidence) :
    review check_dde632f7bb66_40 x = .criminal ↔ supported check_dde632f7bb66_40 x :=
  supported_iff check_dde632f7bb66_40 x
example : tests check_dde632f7bb66_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_3903067399c5_27 : Rule := ⟨"3903067399c5_27", .regulations, "法律、法规另有规定的"⟩
theorem rule_3903067399c5_27 (x : Evidence) :
    review check_3903067399c5_27 x = .follow ↔ supported check_3903067399c5_27 x :=
  supported_iff check_3903067399c5_27 x
example : tests check_3903067399c5_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
