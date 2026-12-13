import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第七条（节选）　海岸带保护与利用规划不得擅自修改，
擅自行为禁止核对
-/
def check_305e53522c2a_7 : Rule :=
  ⟨"海岸带保护与利用规划不得擅自", "", none, true, "修改"⟩
theorem rule_305e53522c2a_7 (e : Evidence) :
    review check_305e53522c2a_7 e = .triggered ↔ triggered check_305e53522c2a_7 e :=
  triggered_iff check_305e53522c2a_7 e
example : tests check_305e53522c2a_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
