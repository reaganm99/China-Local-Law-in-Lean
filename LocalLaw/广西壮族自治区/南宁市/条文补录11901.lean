import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十二条（节选）　农民集体所有的水库、社会投资以及多方主体投资兴建的水库，可以自愿将水库管理权限移交市、县（区）水行政主管部门并签订移交协议。
选项中的两项关联记录
-/
def check_1577178cee66_12 : Rule :=
  ⟨"农民集体所有的水库、社会投资以及多方主体投资兴建的水库，可以自愿将水库管理权限移交市、县（区）水行政主管部门并签订移交协议。", .option, "自愿将水库管理权限移交市、县（区）水行政主管部门", "签订移交协议"⟩
theorem rule_1577178cee66_12 (e : Evidence)
    (hs : e.scope check_1577178cee66_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_1577178cee66_12 e = .optionTaken ↔
      e.recorded check_1577178cee66_12.first = .yes ∧ e.recorded check_1577178cee66_12.second = .yes :=
  complete_iff check_1577178cee66_12 e hs hm
example : tests check_1577178cee66_12 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
