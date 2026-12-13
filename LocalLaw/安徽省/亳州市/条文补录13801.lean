import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十五条（节选）　不符合国家强制性标准的电动自行车、残疾人机动轮椅车，取得的临时通行标志超过本市规定临时通行期限的，不得上城市道路行驶。
适用语境与禁止行为
-/
def check_cec91aac5cfd_15 : Rule :=
  ⟨"不符合国家强制性标准的电动自行车、残疾人机动轮椅车，取得的临时通行标志超过本市规定临时通行期限的", "不符合国家强制性标准的电动自行车、残疾人机动轮椅车，取得的临时通行标志超过本市规定临时通行期限的", "", "上城市道路行驶", .ban⟩
theorem rule_cec91aac5cfd_15 (e : Evidence) :
    review check_cec91aac5cfd_15 e = outcome check_cec91aac5cfd_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec91aac5cfd_15.context = .yes ∧ e.party check_cec91aac5cfd_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec91aac5cfd_15.action = .yes ∧ qualification check_cec91aac5cfd_15 e = .yes :=
  review_iff check_cec91aac5cfd_15 e
example : tests check_cec91aac5cfd_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十九条（节选）　在城市道路上停放非机动车，应当在非机动车停放点有序停放。
适用语境与履行义务
-/
def check_cec91aac5cfd_19 : Rule :=
  ⟨"在城市道路上停放非机动车", "在城市道路上停放非机动车", "", "在非机动车停放点有序停放", .duty⟩
theorem rule_cec91aac5cfd_19 (e : Evidence) :
    review check_cec91aac5cfd_19 e = outcome check_cec91aac5cfd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec91aac5cfd_19.context = .yes ∧ e.party check_cec91aac5cfd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec91aac5cfd_19.action = .yes ∧ qualification check_cec91aac5cfd_19 e = .yes :=
  review_iff check_cec91aac5cfd_19 e
example : tests check_cec91aac5cfd_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十六条（节选）　任何单位和个人有权对城市道路交通违法行为进行劝阻、投诉、举报，对城市道路交通秩序管理工作提出意见建议。
适用语境与行使权利
-/
def check_cec91aac5cfd_26 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对城市道路交通违法行为进行劝阻、投诉、举报，对城市道路交通秩序管理工作提出意见建议", .right⟩
theorem rule_cec91aac5cfd_26 (e : Evidence) :
    review check_cec91aac5cfd_26 e = outcome check_cec91aac5cfd_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec91aac5cfd_26.context = .yes ∧ e.party check_cec91aac5cfd_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec91aac5cfd_26.action = .yes ∧ qualification check_cec91aac5cfd_26 e = .yes :=
  review_iff check_cec91aac5cfd_26 e
example : tests check_cec91aac5cfd_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第八条（节选）　公民应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
适用语境与履行义务
-/
def check_6f4199595f01_8 : Rule :=
  ⟨"公民", "公民", "", "积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德", .duty⟩
theorem rule_6f4199595f01_8 (e : Evidence) :
    review check_6f4199595f01_8 e = outcome check_6f4199595f01_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f4199595f01_8.context = .yes ∧ e.party check_6f4199595f01_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f4199595f01_8.action = .yes ∧ qualification check_6f4199595f01_8 e = .yes :=
  review_iff check_6f4199595f01_8 e
example : tests check_6f4199595f01_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当采取措施，根据分类管理原则，鼓励、引导湿地周边区域的单位和个人依法、科学利用湿地资源，适度控制种植养殖等湿地利用规模。
适用语境与履行义务
-/
def check_3268dfc660fc_10 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "采取措施，根据分类管理原则，鼓励、引导湿地周边区域的单位和个人依法、科学利用湿地资源，适度控制种植养殖等湿地利用规模", .duty⟩
theorem rule_3268dfc660fc_10 (e : Evidence) :
    review check_3268dfc660fc_10 e = outcome check_3268dfc660fc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3268dfc660fc_10.context = .yes ∧ e.party check_3268dfc660fc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3268dfc660fc_10.action = .yes ∧ qualification check_3268dfc660fc_10 e = .yes :=
  review_iff check_3268dfc660fc_10 e
example : tests check_3268dfc660fc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
