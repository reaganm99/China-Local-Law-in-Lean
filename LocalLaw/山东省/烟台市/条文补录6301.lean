import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十七条（节选）　大众传播媒介应当依照有关规定刊播公益广告。
明示办理依据核对
-/
def check_b4325cb4e769_27 : Rule :=
  ⟨"大众传播媒介应当", false, "依照有关规定", "刊播公益广告", .rules, false⟩
theorem rule_b4325cb4e769_27 (e : Evidence) :
    review check_b4325cb4e769_27 e = .met ↔ observed check_b4325cb4e769_27 e :=
  met_iff check_b4325cb4e769_27 e
example : tests check_b4325cb4e769_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
