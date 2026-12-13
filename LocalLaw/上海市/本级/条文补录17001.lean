import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十二条（节选）　口岸运营单位应当建立健全安全管理制度，定期检查本单位各项安全防范措施的落实情况；
同一主体整组行为的履行义务
-/
def check_762eb46939fe_22 : Rule :=
  ⟨"本条适用范围与共同条件", "口岸运营单位", "", "建立健全安全管理制度，定期检查本单位各项安全防范措施的落实情况", .duty⟩
theorem rule_762eb46939fe_22 (e : Evidence) :
    review check_762eb46939fe_22 e = outcome check_762eb46939fe_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_762eb46939fe_22.context = .yes ∧ e.party check_762eb46939fe_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_762eb46939fe_22.action = .yes ∧ qualification check_762eb46939fe_22 e = .yes :=
  review_iff check_762eb46939fe_22 e
example : tests check_762eb46939fe_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十七条（节选）　作出不予批准决定的，区人民政府应当立即解除隔离措施。
同一主体整组行为的履行义务
-/
def check_ebc060a6c84f_47 : Rule :=
  ⟨"作出不予批准决定的", "区人民政府", "", "立即解除隔离措施", .duty⟩
theorem rule_ebc060a6c84f_47 (e : Evidence) :
    review check_ebc060a6c84f_47 e = outcome check_ebc060a6c84f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_47.context = .yes ∧ e.party check_ebc060a6c84f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_47.action = .yes ∧ qualification check_ebc060a6c84f_47 e = .yes :=
  review_iff check_ebc060a6c84f_47 e
example : tests check_ebc060a6c84f_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十二条（节选）　未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的引导和监督。
同一主体整组行为的履行义务
-/
def check_c997d5bb5253_52 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的引导和监督", .duty⟩
theorem rule_c997d5bb5253_52 (e : Evidence) :
    review check_c997d5bb5253_52 e = outcome check_c997d5bb5253_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_52.context = .yes ∧ e.party check_c997d5bb5253_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_52.action = .yes ∧ qualification check_c997d5bb5253_52 e = .yes :=
  review_iff check_c997d5bb5253_52 e
example : tests check_c997d5bb5253_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第六条（节选）　各成员单位应当将禁毒工作列入本单位、本系统的工作规划和年度计划，确定责任部门，各负其责、密切配合，并向禁毒委员会报告禁毒工作情况。
同一主体整组行为的履行义务
-/
def check_65323869b786_6 : Rule :=
  ⟨"本条适用范围与共同条件", "各成员单位", "", "将禁毒工作列入本单位、本系统的工作规划和年度计划，确定责任部门，各负其责、密切配合，并向禁毒委员会报告禁毒工作情况", .duty⟩
theorem rule_65323869b786_6 (e : Evidence) :
    review check_65323869b786_6 e = outcome check_65323869b786_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_6.context = .yes ∧ e.party check_65323869b786_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_6.action = .yes ∧ qualification check_65323869b786_6 e = .yes :=
  review_iff check_65323869b786_6 e
example : tests check_65323869b786_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第七条（节选）　村民委员会、居民委员会应当协助人民政府及相关部门加强禁毒宣传教育，落实禁毒防范措施。
同一主体整组行为的履行义务
-/
def check_65323869b786_7 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "协助人民政府及相关部门加强禁毒宣传教育，落实禁毒防范措施", .duty⟩
theorem rule_65323869b786_7 (e : Evidence) :
    review check_65323869b786_7 e = outcome check_65323869b786_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_7.context = .yes ∧ e.party check_65323869b786_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_7.action = .yes ∧ qualification check_65323869b786_7 e = .yes :=
  review_iff check_65323869b786_7 e
example : tests check_65323869b786_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十三条（节选）　高等学校应当将禁毒知识纳入教学计划和课程内容。
同一主体整组行为的履行义务
-/
def check_65323869b786_13 : Rule :=
  ⟨"本条适用范围与共同条件", "高等学校", "", "将禁毒知识纳入教学计划和课程内容", .duty⟩
theorem rule_65323869b786_13 (e : Evidence) :
    review check_65323869b786_13 e = outcome check_65323869b786_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_13.context = .yes ∧ e.party check_65323869b786_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_13.action = .yes ∧ qualification check_65323869b786_13 e = .yes :=
  review_iff check_65323869b786_13 e
example : tests check_65323869b786_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第二十条（节选）　市禁毒委员会应当为相关部门、单位提供指导和服务，及时组织开展评估，并向市人民政府报告有关情况。
同一主体整组行为的履行义务
-/
def check_65323869b786_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市禁毒委员会", "", "为相关部门、单位提供指导和服务，及时组织开展评估，并向市人民政府报告有关情况", .duty⟩
theorem rule_65323869b786_20 (e : Evidence) :
    review check_65323869b786_20 e = outcome check_65323869b786_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_20.context = .yes ∧ e.party check_65323869b786_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_20.action = .yes ∧ qualification check_65323869b786_20 e = .yes :=
  review_iff check_65323869b786_20 e
example : tests check_65323869b786_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十八条（节选）　公安机关、司法行政部门应当在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收戒病残强制隔离戒毒人员。
同一主体整组行为的履行义务
-/
def check_65323869b786_38 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收戒病残强制隔离戒毒人员", .duty⟩
theorem rule_65323869b786_38 (e : Evidence) :
    review check_65323869b786_38 e = outcome check_65323869b786_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_38.context = .yes ∧ e.party check_65323869b786_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_38.action = .yes ∧ qualification check_65323869b786_38 e = .yes :=
  review_iff check_65323869b786_38 e
example : tests check_65323869b786_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十八条（节选）　卫生健康、教育、交通、文化旅游、应急管理、公安等部门，应当支持和配合红十字会开展应急救护培训。
同一主体整组行为的履行义务
-/
def check_ed8919f13dc8_18 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、教育、交通、文化旅游、应急管理、公安等部门", "", "支持和配合红十字会开展应急救护培训", .duty⟩
theorem rule_ed8919f13dc8_18 (e : Evidence) :
    review check_ed8919f13dc8_18 e = outcome check_ed8919f13dc8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed8919f13dc8_18.context = .yes ∧ e.party check_ed8919f13dc8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed8919f13dc8_18.action = .yes ∧ qualification check_ed8919f13dc8_18 e = .yes :=
  review_iff check_ed8919f13dc8_18 e
example : tests check_ed8919f13dc8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
