import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第五条（节选）　行政检查主体应当按照规定将检查计划、检查方案、检查结果录入省“互联网+监管”系统，依法共享相关检查数据，并根据分级分类情况实施差异化监管和服务。
义务中的两项关联记录
-/
def check_ea681ae97780_5 : Rule :=
  ⟨"行政检查主体应当按照规定将检查计划、检查方案、检查结果录入省“互联网+监管”系统，依法共享相关检查数据，并根据分级分类情况实施差异化监管和服务。", .duty, "按照规定将检查计划、检查方案、检查结果录入省“互联网+监管”系统，依法共享相关检查数据", "根据分级分类情况实施差异化监管和服务"⟩
theorem rule_ea681ae97780_5 (e : Evidence)
    (hs : e.scope check_ea681ae97780_5.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_ea681ae97780_5 e = .both ↔
      e.recorded check_ea681ae97780_5.first = .yes ∧ e.recorded check_ea681ae97780_5.second = .yes :=
  complete_iff check_ea681ae97780_5 e hs hm
example : tests check_ea681ae97780_5 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
