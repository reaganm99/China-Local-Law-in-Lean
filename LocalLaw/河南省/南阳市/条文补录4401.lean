import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十条（节选）　市、县（市、区）城市绿化行政主管部门或者园林绿化管理机构应当会同有关部门，定期对绿地种类、分布、权属、养护情况及古树名木进行普查，建立绿化资源档案，完善绿化管理信息系统。
会同办理义务核对
-/
def check_2aa627e0ad32_20 : Rule := ⟨"", "市、县（市、区）城市绿化行政主管部门或者园林绿化管理机构", .duty, .joint, "有关部门", "定期对绿地种类、分布、权属、养护情况及古树名木进行普查，建立绿化资源档案，完善绿化管理信息系统"⟩
theorem rule_2aa627e0ad32_20 (e : Evidence) :
    review check_2aa627e0ad32_20 e = outcome .duty (e check_2aa627e0ad32_20).performed ∧
      outcome .duty (e check_2aa627e0ad32_20).performed ≠ .pending ↔
    corresponds check_2aa627e0ad32_20 e ∧ outcome .duty (e check_2aa627e0ad32_20).performed ≠ .pending :=
  review_iff check_2aa627e0ad32_20 e
example : tests check_2aa627e0ad32_20 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十二条（节选）　市、县（市）、区林业主管部门应当会同市场监督管理等有关部门，依法加强月季产业标准化建设，完善月季种植、加工、销售等全产业链标准体系。
会同办理义务核对
-/
def check_16e515d3cf45_22 : Rule := ⟨"", "市、县（市）、区林业主管部门", .duty, .joint, "市场监督管理等有关部门", "依法加强月季产业标准化建设，完善月季种植、加工、销售等全产业链标准体系"⟩
theorem rule_16e515d3cf45_22 (e : Evidence) :
    review check_16e515d3cf45_22 e = outcome .duty (e check_16e515d3cf45_22).performed ∧
      outcome .duty (e check_16e515d3cf45_22).performed ≠ .pending ↔
    corresponds check_16e515d3cf45_22 e ∧ outcome .duty (e check_16e515d3cf45_22).performed ≠ .pending :=
  review_iff check_16e515d3cf45_22 e
example : tests check_16e515d3cf45_22 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
