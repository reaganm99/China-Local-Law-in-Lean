import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第四条（节选）　各级政府要保障教育事业优先发展，全社会应当关心支持校园校舍的建设、管理和保护。
适用语境与履行义务
-/
def check_ee55bc2ed5d7_4 : Rule :=
  ⟨"各级政府要保障教育事业优先发展", "全社会", "", "关心支持校园校舍的建设、管理和保护", .duty⟩
theorem rule_ee55bc2ed5d7_4 (e : Evidence) :
    review check_ee55bc2ed5d7_4 e = outcome check_ee55bc2ed5d7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee55bc2ed5d7_4.context = .yes ∧ e.party check_ee55bc2ed5d7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee55bc2ed5d7_4.action = .yes ∧ qualification check_ee55bc2ed5d7_4 e = .yes :=
  review_iff check_ee55bc2ed5d7_4 e
example : tests check_ee55bc2ed5d7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第十四条（节选）　市、县（市）区统计部门和开发区管委会负责统计工作的部门应当健全工业节能统计、监测和考核体系，完善统计核算与监测方法，提高能源统计的准确性和及时性。
适用语境与履行义务
-/
def check_0939d49d0a2d_14 : Rule :=
  ⟨"市、县（市）区统计部门和开发区管委会负责统计工作的部门", "市、县（市）区统计部门和开发区管委会负责统计工作的部门", "", "健全工业节能统计、监测和考核体系，完善统计核算与监测方法，提高能源统计的准确性和及时性", .duty⟩
theorem rule_0939d49d0a2d_14 (e : Evidence) :
    review check_0939d49d0a2d_14 e = outcome check_0939d49d0a2d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0939d49d0a2d_14.context = .yes ∧ e.party check_0939d49d0a2d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0939d49d0a2d_14.action = .yes ∧ qualification check_0939d49d0a2d_14 e = .yes :=
  review_iff check_0939d49d0a2d_14 e
example : tests check_0939d49d0a2d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十五条（节选）　市、县（市）区人民政府和开发区管委会工业节能主管部门应当委托具有相应资质的机构，对重点用能单位的产品耗能和设备能效至少每五年进行一次监测。
适用语境与履行义务
-/
def check_0939d49d0a2d_25 : Rule :=
  ⟨"市、县（市）区人民政府和开发区管委会工业节能主管部门", "市、县（市）区人民政府和开发区管委会工业节能主管部门", "", "委托具有相应资质的机构，对重点用能单位的产品耗能和设备能效至少每五年进行一次监测", .duty⟩
theorem rule_0939d49d0a2d_25 (e : Evidence) :
    review check_0939d49d0a2d_25 e = outcome check_0939d49d0a2d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0939d49d0a2d_25.context = .yes ∧ e.party check_0939d49d0a2d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0939d49d0a2d_25.action = .yes ∧ qualification check_0939d49d0a2d_25 e = .yes :=
  review_iff check_0939d49d0a2d_25 e
example : tests check_0939d49d0a2d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十条（节选）　新建住宅物业和向两个以上业主出售的非住宅物业必须实行物业管理。
适用语境与履行义务
-/
def check_eb7a7c354e0f_10 : Rule :=
  ⟨"新建住宅物业和向两个以上业主出售的非住宅物业", "新建住宅物业和向两个以上业主出售的非住宅物业", "", "实行物业管理", .duty⟩
theorem rule_eb7a7c354e0f_10 (e : Evidence) :
    review check_eb7a7c354e0f_10 e = outcome check_eb7a7c354e0f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb7a7c354e0f_10.context = .yes ∧ e.party check_eb7a7c354e0f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb7a7c354e0f_10.action = .yes ∧ qualification check_eb7a7c354e0f_10 e = .yes :=
  review_iff check_eb7a7c354e0f_10 e
example : tests check_eb7a7c354e0f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
