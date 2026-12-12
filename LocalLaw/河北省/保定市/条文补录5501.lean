import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十一条（节选）　中小学校、幼儿园终止办学时，按照划拨方式取得的土地，由政府依法收回土地使用权。
依法办理主体核对
-/
def check_8fee1b776d0f_21 : Rule := ⟨"中小学校、幼儿园终止办学时，按照划拨方式取得的土地，", "政府", .assigned, "收回土地使用权"⟩
theorem rule_8fee1b776d0f_21 (e : Evidence) :
    review check_8fee1b776d0f_21 e = .confirmed ↔ verified check_8fee1b776d0f_21 e :=
  verified_iff check_8fee1b776d0f_21 e
example : tests check_8fee1b776d0f_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十六条（节选）　无法协商一致，涉及业主共同决定事项的，由业主依法表决确定实施主体。
依法办理主体核对
-/
def check_37a0abc9ece6_16 : Rule := ⟨"无法协商一致，涉及业主共同决定事项的，", "业主", .assigned, "表决确定实施主体"⟩
theorem rule_37a0abc9ece6_16 (e : Evidence) :
    review check_37a0abc9ece6_16 e = .confirmed ↔ verified check_37a0abc9ece6_16 e :=
  verified_iff check_37a0abc9ece6_16 e
example : tests check_37a0abc9ece6_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
