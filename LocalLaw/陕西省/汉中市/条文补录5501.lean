import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十四条（节选）　由产权所有者依法通过承包、租赁和委托管理等方式，确定供水工程的运行管护主体。
依法办理主体核对
-/
def check_30ee02ec2b22_14 : Rule := ⟨"", "产权所有者", .assigned, "通过承包、租赁和委托管理等方式，确定供水工程的运行管护主体"⟩
theorem rule_30ee02ec2b22_14 (e : Evidence) :
    review check_30ee02ec2b22_14 e = .confirmed ↔ verified check_30ee02ec2b22_14 e :=
  verified_iff check_30ee02ec2b22_14 e
example : tests check_30ee02ec2b22_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
