import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十条（节选）　住宅前期物业服务收费实行政府指导价，由市、县（市）人民政府价格部门会同物业主管部门制定，并定期公布。
会同分工核对
-/
def check_60b93c32470a_40 : Rule := ⟨"住宅前期物业服务收费实行政府指导价，", "市、县（市）人民政府价格部门", .assignment, .joint, "物业主管部门", "制定，并定期公布"⟩
theorem rule_60b93c32470a_40 (e : Evidence) :
    review check_60b93c32470a_40 e = outcome .assignment (e check_60b93c32470a_40).performed ∧
      outcome .assignment (e check_60b93c32470a_40).performed ≠ .pending ↔
    corresponds check_60b93c32470a_40 e ∧ outcome .assignment (e check_60b93c32470a_40).performed ≠ .pending :=
  review_iff check_60b93c32470a_40 e
example : tests check_60b93c32470a_40 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十六条（节选）　对没有物业服务人管理的小区（院落、散楼），社区居民委员会应当协助街道办事处，组织小区居民或者院落业主成立业主自治或者院落自治组织，建立小区（院落、散楼）物业服务自我管理长效机制。
协助办理义务核对
-/
def check_4c18786bd49a_26 : Rule := ⟨"对没有物业服务人管理的小区（院落、散楼），", "社区居民委员会", .duty, .assist, "街道办事处", "组织小区居民或者院落业主成立业主自治或者院落自治组织，建立小区（院落、散楼）物业服务自我管理长效机制"⟩
theorem rule_4c18786bd49a_26 (e : Evidence) :
    review check_4c18786bd49a_26 e = outcome .duty (e check_4c18786bd49a_26).performed ∧
      outcome .duty (e check_4c18786bd49a_26).performed ≠ .pending ↔
    corresponds check_4c18786bd49a_26 e ∧ outcome .duty (e check_4c18786bd49a_26).performed ≠ .pending :=
  review_iff check_4c18786bd49a_26 e
example : tests check_4c18786bd49a_26 =
    [.otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
