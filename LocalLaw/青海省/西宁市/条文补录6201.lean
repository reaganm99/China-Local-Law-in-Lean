import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第八条（节选）　诉求事项需要核验身份、联系方式、具体地址等基础信息方可办理的，诉求人应当如实提供。
履行方式限定核对
-/
def check_2940e00c9d87_8 : Rule :=
  ⟨"诉求事项需要核验身份、联系方式、具体地址等基础信息方可办理的，诉求人应当", "提供", .truthful, none⟩
theorem rule_2940e00c9d87_8 (e : Evidence) :
    review check_2940e00c9d87_8 e = .met ↔ fulfilled check_2940e00c9d87_8 e :=
  met_iff check_2940e00c9d87_8 e
example : tests check_2940e00c9d87_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十三条（节选）　机关、企业事业单位、社会团体等应当优先采购可循环利用、有利于保护环境的产品、设备和设施，
履行方式限定核对
-/
def check_31c67b253720_23 : Rule :=
  ⟨"机关、企业事业单位、社会团体等应当", "采购可循环利用、有利于保护环境的产品、设备和设施", .priority, none⟩
theorem rule_31c67b253720_23 (e : Evidence) :
    review check_31c67b253720_23 e = .met ↔ fulfilled check_31c67b253720_23 e :=
  met_iff check_31c67b253720_23 e
example : tests check_31c67b253720_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
