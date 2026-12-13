import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第十四条（节选）　村民委员会组织动员村民利用院落空间、房前屋后栽植果蔬、花卉和观赏树木等，
分工和事项分别核对
-/
def check_2e46446fe4ad_14 : Rule :=
  ⟨"村民委员会", "", .organize, none, "动员村民利用院落空间、房前屋后栽植果蔬、花卉和观赏树木等"⟩
theorem rule_2e46446fe4ad_14 (e : Evidence) :
    review check_2e46446fe4ad_14 e = .matched ↔ confirmed check_2e46446fe4ad_14 e :=
  matched_iff check_2e46446fe4ad_14 e
example : tests check_2e46446fe4ad_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第五条（节选）　住房城乡建设主管部门负责督促物业服务企业履行生活垃圾分类管理责任，
分工和事项分别核对
-/
def check_6bcbf1f710e4_5 : Rule :=
  ⟨"住房城乡建设主管部门", "", .responsible, none, "督促物业服务企业履行生活垃圾分类管理责任"⟩
theorem rule_6bcbf1f710e4_5 (e : Evidence) :
    review check_6bcbf1f710e4_5 e = .matched ↔ confirmed check_6bcbf1f710e4_5 e :=
  matched_iff check_6bcbf1f710e4_5 e
example : tests check_6bcbf1f710e4_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十一条（节选）　交通运输主管部门负责公路、港口码头等交通基础设施的建设、维修、拆除等施工活动和使用裸地停车场扬尘污染防治，
分工和事项分别核对
-/
def check_6f3808e8ec6e_11 : Rule :=
  ⟨"交通运输主管部门", "", .responsible, none, "公路、港口码头等交通基础设施的建设、维修、拆除等施工活动和使用裸地停车场扬尘污染防治"⟩
theorem rule_6f3808e8ec6e_11 (e : Evidence) :
    review check_6f3808e8ec6e_11 e = .matched ↔ confirmed check_6f3808e8ec6e_11 e :=
  matched_iff check_6f3808e8ec6e_11 e
example : tests check_6f3808e8ec6e_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十五条（节选）　工业和信息化主管部门负责组织协调节能环保产业发展，
分工和事项分别核对
-/
def check_6f3808e8ec6e_15 : Rule :=
  ⟨"工业和信息化主管部门", "", .responsible, none, "组织协调节能环保产业发展"⟩
theorem rule_6f3808e8ec6e_15 (e : Evidence) :
    review check_6f3808e8ec6e_15 e = .matched ↔ confirmed check_6f3808e8ec6e_15 e :=
  matched_iff check_6f3808e8ec6e_15 e
example : tests check_6f3808e8ec6e_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
