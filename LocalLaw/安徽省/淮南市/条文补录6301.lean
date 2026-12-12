import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十一条（节选）　高层住宅小区、大型商业综合体和人员密集的商业聚集区应当按照有关标准建立微型消防站等消防组织，
明示办理依据核对
-/
def check_27fbc8545fb0_21 : Rule :=
  ⟨"高层住宅小区、大型商业综合体和人员密集的商业聚集区应当", false, "按照有关标准", "建立微型消防站等消防组织", .standard, false⟩
theorem rule_27fbc8545fb0_21 (e : Evidence) :
    review check_27fbc8545fb0_21 e = .met ↔ observed check_27fbc8545fb0_21 e :=
  met_iff check_27fbc8545fb0_21 e
example : tests check_27fbc8545fb0_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
