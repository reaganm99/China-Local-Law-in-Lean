import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十四条（节选）　进行新区开发、旧区改造以及其他需要使用燃气的建设项目，应当按照相关规定配套建设相应的燃气设施或者预留燃气设施配套建设用地。
明示办理依据核对
-/
def check_bffdb70d1a41_14 : Rule :=
  ⟨"进行新区开发、旧区改造以及其他需要使用燃气的建设项目，应当", false, "按照相关规定", "配套建设相应的燃气设施或者预留燃气设施配套建设用地", .rules, false⟩
theorem rule_bffdb70d1a41_14 (e : Evidence) :
    review check_bffdb70d1a41_14 e = .met ↔ observed check_bffdb70d1a41_14 e :=
  met_iff check_bffdb70d1a41_14 e
example : tests check_bffdb70d1a41_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十三条（节选）　燃气用户应当按照有关标准规范，
明示办理依据核对
-/
def check_bffdb70d1a41_33 : Rule :=
  ⟨"燃气用户应当", false, "按照有关标准", "规范", .standard, false⟩
theorem rule_bffdb70d1a41_33 (e : Evidence) :
    review check_bffdb70d1a41_33 e = .met ↔ observed check_bffdb70d1a41_33 e :=
  met_iff check_bffdb70d1a41_33 e
example : tests check_bffdb70d1a41_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
