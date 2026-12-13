import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第三十三条（节选）　条例中明确由各级人民政府及各有关部门制定的相关清单、细则等，应当自条例施行之日起一年内制定完成并公布实施。
义务中的两项关联记录
-/
def check_0d0b2a2cfba9_33 : Rule :=
  ⟨"条例中明确由各级人民政府及各有关部门制定的相关清单、细则等，应当自条例施行之日起一年内制定完成并公布实施。", .duty, "自条例施行之日起一年内制定完成", "公布实施"⟩
theorem rule_0d0b2a2cfba9_33 (e : Evidence)
    (hs : e.scope check_0d0b2a2cfba9_33.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0d0b2a2cfba9_33 e = .both ↔
      e.recorded check_0d0b2a2cfba9_33.first = .yes ∧ e.recorded check_0d0b2a2cfba9_33.second = .yes :=
  complete_iff check_0d0b2a2cfba9_33 e hs hm
example : tests check_0d0b2a2cfba9_33 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
