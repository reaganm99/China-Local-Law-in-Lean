import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十条（节选）　提出地方性法规废止案，提案人应当同时提出废止案的说明和其他必要的资料。
文书及材料核对
-/
def check_cbc36c1f145c_20 : Rule := ⟨"提出地方性法规废止案，提案人", .submit, some "同时", "提出", "废止案的说明和其他必要的资料", []⟩
theorem rule_cbc36c1f145c_20 (e : Evidence) :
    review check_cbc36c1f145c_20 e = .unmet ↔ deficient check_cbc36c1f145c_20 e :=
  gap_iff check_cbc36c1f145c_20 e
example : tests check_cbc36c1f145c_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十九条（节选）　法制委员会应当提出地方性法规草案修改稿。
文书及材料核对
-/
def check_cbc36c1f145c_39 : Rule := ⟨"法制委员会", .submit, none, "提出", "地方性法规草案修改稿", []⟩
theorem rule_cbc36c1f145c_39 (e : Evidence) :
    review check_cbc36c1f145c_39 e = .unmet ↔ deficient check_cbc36c1f145c_39 e :=
  gap_iff check_cbc36c1f145c_39 e
example : tests check_cbc36c1f145c_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十六条（节选）　城市新建、扩建、改建工程项目和开发住宅区项目，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资，
明确事项核对
-/
def check_a1efe5e31b9a_16 : Rule := ⟨"城市新建、扩建、改建工程项目和开发住宅区项目，需要绿化的，其基本建设投资中", .specify, none, "包括", "配套的绿化建设投资", []⟩
theorem rule_a1efe5e31b9a_16 (e : Evidence) :
    review check_a1efe5e31b9a_16 e = .unmet ↔ deficient check_a1efe5e31b9a_16 e :=
  gap_iff check_a1efe5e31b9a_16 e
example : tests check_a1efe5e31b9a_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十条（节选）　气象灾害防御规划应当包括气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容。
明确事项核对
-/
def check_2fdd046dfc54_10 : Rule := ⟨"气象灾害防御规划", .specify, none, "包括", "气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容", []⟩
theorem rule_2fdd046dfc54_10 (e : Evidence) :
    review check_2fdd046dfc54_10 e = .unmet ↔ deficient check_2fdd046dfc54_10 e :=
  gap_iff check_2fdd046dfc54_10 e
example : tests check_2fdd046dfc54_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第九条（节选）　城乡生活垃圾治理规划应当包括生活垃圾产生、收集、运输、处置的现状分析；
明确事项核对
-/
def check_06c0477e609c_9 : Rule := ⟨"城乡生活垃圾治理规划", .specify, none, "包括", "生活垃圾产生、收集、运输、处置的现状分析", []⟩
theorem rule_06c0477e609c_9 (e : Evidence) :
    review check_06c0477e609c_9 e = .unmet ↔ deficient check_06c0477e609c_9 e :=
  gap_iff check_06c0477e609c_9 e
example : tests check_06c0477e609c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
