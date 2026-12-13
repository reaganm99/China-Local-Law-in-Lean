import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十六条（节选）　新建的城市道路竣工交付使用后五年内、大修的城市道路竣工交付使用后三年内，因特殊情况需要挖掘的，必须经市政设施行政主管部门审查，报本级人民政府批准，方可办理道路挖掘许可证，并按照恢复道路费用标准的二倍缴纳道路挖掘费。
义务中的两项关联记录
-/
def check_0ecadfda04d0_26 : Rule :=
  ⟨"新建的城市道路竣工交付使用后五年内、大修的城市道路竣工交付使用后三年内，因特殊情况需要挖掘的，必须经市政设施行政主管部门审查，报本级人民政府批准，方可办理道路挖掘许可证，并按照恢复道路费用标准的二倍缴纳道路挖掘费。", .duty, "经市政设施行政主管部门审查，报本级人民政府批准，方可办理道路挖掘许可证", "按照恢复道路费用标准的二倍缴纳道路挖掘费"⟩
theorem rule_0ecadfda04d0_26 (e : Evidence)
    (hs : e.scope check_0ecadfda04d0_26.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0ecadfda04d0_26 e = .both ↔
      e.recorded check_0ecadfda04d0_26.first = .yes ∧ e.recorded check_0ecadfda04d0_26.second = .yes :=
  complete_iff check_0ecadfda04d0_26 e hs hm
example : tests check_0ecadfda04d0_26 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
