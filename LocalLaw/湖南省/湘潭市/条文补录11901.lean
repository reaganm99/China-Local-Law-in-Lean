import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十九条（节选）　市、县（市、区）可以根据本区域文明促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，并制定总体方案向社会公布。
选项中的两项关联记录
-/
def check_d06fbeb054ee_19 : Rule :=
  ⟨"市、县（市、区）可以根据本区域文明促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，并制定总体方案向社会公布。", .option, "根据本区域文明促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域", "制定总体方案向社会公布"⟩
theorem rule_d06fbeb054ee_19 (e : Evidence)
    (hs : e.scope check_d06fbeb054ee_19.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d06fbeb054ee_19 e = .optionTaken ↔
      e.recorded check_d06fbeb054ee_19.first = .yes ∧ e.recorded check_d06fbeb054ee_19.second = .yes :=
  complete_iff check_d06fbeb054ee_19 e hs hm
example : tests check_d06fbeb054ee_19 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
