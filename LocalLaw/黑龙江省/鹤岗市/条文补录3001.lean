import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十一条（节选）　单位提出立法建议项目，应当同时提供法规草案初稿和立项论证报告。
文书及材料核对
-/
def check_b2cfa1cf6481_21 : Rule := ⟨"单位提出立法建议项目，", .submit, some "同时", "提供", "法规草案初稿和立项论证报告", []⟩
theorem rule_b2cfa1cf6481_21 (e : Evidence) :
    review check_b2cfa1cf6481_21 e = .unmet ↔ deficient check_b2cfa1cf6481_21 e :=
  gap_iff check_b2cfa1cf6481_21 e
example : tests check_b2cfa1cf6481_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第八条（节选）　公园广场名录应当包括公园广场名称、类别、位置、面积、四至范围和管护单位等内容。
明确事项核对
-/
def check_2908e4d3bf54_8 : Rule := ⟨"公园广场名录", .specify, none, "包括", "公园广场名称、类别、位置、面积、四至范围和管护单位等内容", []⟩
theorem rule_2908e4d3bf54_8 (e : Evidence) :
    review check_2908e4d3bf54_8 e = .unmet ↔ deficient check_2908e4d3bf54_8 e :=
  gap_iff check_2908e4d3bf54_8 e
example : tests check_2908e4d3bf54_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十二条（节选）　乡规划还应当包括本行政区域内的村庄发展布局。
明确事项核对
-/
def check_f83da281729f_22 : Rule := ⟨"乡规划还", .specify, none, "包括", "本行政区域内的村庄发展布局", []⟩
theorem rule_f83da281729f_22 (e : Evidence) :
    review check_f83da281729f_22 e = .unmet ↔ deficient check_f83da281729f_22 e :=
  gap_iff check_f83da281729f_22 e
example : tests check_f83da281729f_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
