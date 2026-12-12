import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十七条（节选）　市、县级人民政府司法行政部门应当会同有关部门整合律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，推动公共法律服务进园区、商圈等企业聚集区，为经营主体提供法律咨询、公证服务、涉企矛盾纠纷调处等法律服务。
会同办理义务核对
-/
def check_0d0b2a2cfba9_27 : Rule := ⟨"", "市、县级人民政府司法行政部门", .duty, .joint, "有关部门", "整合律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，推动公共法律服务进园区、商圈等企业聚集区，为经营主体提供法律咨询、公证服务、涉企矛盾纠纷调处等法律服务"⟩
theorem rule_0d0b2a2cfba9_27 (e : Evidence) :
    review check_0d0b2a2cfba9_27 e = outcome .duty (e check_0d0b2a2cfba9_27).performed ∧
      outcome .duty (e check_0d0b2a2cfba9_27).performed ≠ .pending ↔
    corresponds check_0d0b2a2cfba9_27 e ∧ outcome .duty (e check_0d0b2a2cfba9_27).performed ≠ .pending :=
  review_iff check_0d0b2a2cfba9_27 e
example : tests check_0d0b2a2cfba9_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
