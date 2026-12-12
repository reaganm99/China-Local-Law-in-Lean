import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十二条（节选）　在石人血泪山建设控制地带内进行工程建设，应当依照法定程序报经批准。
明示办理依据核对
-/
def check_97fb5d52596e_12 : Rule :=
  ⟨"在石人血泪山建设控制地带内进行工程建设，应当", false, "依照法定程序", "报经批准", .process, false⟩
theorem rule_97fb5d52596e_12 (e : Evidence) :
    review check_97fb5d52596e_12 e = .met ↔ observed check_97fb5d52596e_12 e :=
  met_iff check_97fb5d52596e_12 e
example : tests check_97fb5d52596e_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
