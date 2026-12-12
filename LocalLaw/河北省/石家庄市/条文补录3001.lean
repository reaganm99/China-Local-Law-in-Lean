import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十六条（节选）　出租汽车租赁双方应当签订租赁合同。
签署事项核对
-/
def check_4f130a964b2d_36 : Rule := ⟨"出租汽车租赁双方", .sign, none, "签订", "租赁合同", []⟩
theorem rule_4f130a964b2d_36 (e : Evidence) :
    review check_4f130a964b2d_36 e = .unmet ↔ deficient check_4f130a964b2d_36 e :=
  gap_iff check_4f130a964b2d_36 e
example : tests check_4f130a964b2d_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十四条（节选）　法规案应当包括法规名称、制定目的、立法依据、适用范围、权利义务、法律责任、生效时间等基本内容。
明确事项核对
-/
def check_9c707c404940_24 : Rule := ⟨"法规案", .specify, none, "包括", "法规名称、制定目的、立法依据、适用范围、权利义务、法律责任、生效时间等基本内容", []⟩
theorem rule_9c707c404940_24 (e : Evidence) :
    review check_9c707c404940_24 e = .unmet ↔ deficient check_9c707c404940_24 e :=
  gap_iff check_9c707c404940_24 e
example : tests check_9c707c404940_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十八条（节选）　公告应当注明制定机关、通过时间、批准机关、批准时间和施行日期。
明示记载内容核对
-/
def check_9c707c404940_58 : Rule := ⟨"公告", .record, none, "注明", "制定机关、通过时间、批准机关、批准时间和施行日期", []⟩
theorem rule_9c707c404940_58 (e : Evidence) :
    review check_9c707c404940_58 e = .unmet ↔ deficient check_9c707c404940_58 e :=
  gap_iff check_9c707c404940_58 e
example : tests check_9c707c404940_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第七条（节选）　医疗卫生设施规划应当明确适用期限、范围和医疗卫生设施的总体布局、设置标准、建设用地保障及其他相关内容。
明确事项核对
-/
def check_8dcbb980fafe_7 : Rule := ⟨"医疗卫生设施规划", .specify, none, "明确", "适用期限、范围和医疗卫生设施的总体布局、设置标准、建设用地保障及其他相关内容", []⟩
theorem rule_8dcbb980fafe_7 (e : Evidence) :
    review check_8dcbb980fafe_7 e = .unmet ↔ deficient check_8dcbb980fafe_7 e :=
  gap_iff check_8dcbb980fafe_7 e
example : tests check_8dcbb980fafe_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十四条（节选）　城市更新年度计划应当明确城市更新具体项目、区域规模、更新方式等内容。
明确事项核对
-/
def check_f15c3b689913_14 : Rule := ⟨"城市更新年度计划", .specify, none, "明确", "城市更新具体项目、区域规模、更新方式等内容", []⟩
theorem rule_f15c3b689913_14 (e : Evidence) :
    review check_f15c3b689913_14 e = .unmet ↔ deficient check_f15c3b689913_14 e :=
  gap_iff check_f15c3b689913_14 e
example : tests check_f15c3b689913_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十条（节选）　河道名录应当包括河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容。
明确事项核对
-/
def check_9f9076951686_10 : Rule := ⟨"河道名录", .specify, none, "包括", "河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容", []⟩
theorem rule_9f9076951686_10 (e : Evidence) :
    review check_9f9076951686_10 e = .unmet ↔ deficient check_9f9076951686_10 e :=
  gap_iff check_9f9076951686_10 e
example : tests check_9f9076951686_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
