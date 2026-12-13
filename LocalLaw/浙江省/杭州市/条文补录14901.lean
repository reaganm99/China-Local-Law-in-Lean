import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十七条（节选）　区、县（市）人民政府应当综合运用现代科技与工艺提高防灾、减灾、救灾能力，加强对本行政区域内历史建筑、传统风貌建筑的保护和安全管理，将属于危险房屋的历史建筑、传统风貌建筑纳入突发事件应急预案和城乡危险房屋治理计划，依照法律、法规和本条例有关规定实施危险房屋解危措施。
明示主体的整句履行义务
-/
def check_f480ea87c881_37 : Rule :=
  ⟨"区、县（市）人民政府", "区、县（市）人民政府", "", "综合运用现代科技与工艺提高防灾、减灾、救灾能力，加强对本行政区域内历史建筑、传统风貌建筑的保护和安全管理，将属于危险房屋的历史建筑、传统风貌建筑纳入突发事件应急预案和城乡危险房屋治理计划，依照法律、法规和本条例有关规定实施危险房屋解危措施", .duty⟩
theorem rule_f480ea87c881_37 (e : Evidence) :
    review check_f480ea87c881_37 e = outcome check_f480ea87c881_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f480ea87c881_37.context = .yes ∧ e.party check_f480ea87c881_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f480ea87c881_37.action = .yes ∧ qualification check_f480ea87c881_37 e = .yes :=
  review_iff check_f480ea87c881_37 e
example : tests check_f480ea87c881_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十七条（节选）　市和区、县（市）人民政府应当建设医疗、健康、养老、创业、教育、交通、社区等民生领域的智慧化应用平台，积极推广基于移动互联网入口的城市服务，推进城市公共服务智慧化。
明示主体的整句履行义务
-/
def check_f7d7a0ce10e0_37 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "建设医疗、健康、养老、创业、教育、交通、社区等民生领域的智慧化应用平台，积极推广基于移动互联网入口的城市服务，推进城市公共服务智慧化", .duty⟩
theorem rule_f7d7a0ce10e0_37 (e : Evidence) :
    review check_f7d7a0ce10e0_37 e = outcome check_f7d7a0ce10e0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d7a0ce10e0_37.context = .yes ∧ e.party check_f7d7a0ce10e0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d7a0ce10e0_37.action = .yes ∧ qualification check_f7d7a0ce10e0_37 e = .yes :=
  review_iff check_f7d7a0ce10e0_37 e
example : tests check_f7d7a0ce10e0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二十五条（节选）　公安机关或者受公安机关委托的服务管理机构应当提供居住证签注提醒服务。
明示主体的整句履行义务
-/
def check_d2bfdacd0b66_25 : Rule :=
  ⟨"公安机关或者受公安机关委托的服务管理机构", "公安机关或者受公安机关委托的服务管理机构", "", "提供居住证签注提醒服务", .duty⟩
theorem rule_d2bfdacd0b66_25 (e : Evidence) :
    review check_d2bfdacd0b66_25 e = outcome check_d2bfdacd0b66_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2bfdacd0b66_25.context = .yes ∧ e.party check_d2bfdacd0b66_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2bfdacd0b66_25.action = .yes ∧ qualification check_d2bfdacd0b66_25 e = .yes :=
  review_iff check_d2bfdacd0b66_25 e
example : tests check_d2bfdacd0b66_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十八条（节选）　市和区、县（市）人民政府应当按照燃气事故分类、事故等级组织制定燃气安全事故应急预案，建立由燃气、应急管理、市场监督管理、卫生健康、交通运输、生态环境等部门和消防救援机构参加的燃气安全事故应急组织，并定期组织演练。
明示主体的整句履行义务
-/
def check_3538b5e4481e_38 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "按照燃气事故分类、事故等级组织制定燃气安全事故应急预案，建立由燃气、应急管理、市场监督管理、卫生健康、交通运输、生态环境等部门和消防救援机构参加的燃气安全事故应急组织，并定期组织演练", .duty⟩
theorem rule_3538b5e4481e_38 (e : Evidence) :
    review check_3538b5e4481e_38 e = outcome check_3538b5e4481e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3538b5e4481e_38.context = .yes ∧ e.party check_3538b5e4481e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3538b5e4481e_38.action = .yes ∧ qualification check_3538b5e4481e_38 e = .yes :=
  review_iff check_3538b5e4481e_38 e
example : tests check_3538b5e4481e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十九条（节选）　医疗机构、社区卫生服务机构、康复机构应当向精神障碍患者及其监护人、近亲属提供康复知识和康复方法的指导。
明示主体的整句履行义务
-/
def check_75bf4d77c42c_39 : Rule :=
  ⟨"医疗机构、社区卫生服务机构、康复机构", "医疗机构、社区卫生服务机构、康复机构", "", "向精神障碍患者及其监护人、近亲属提供康复知识和康复方法的指导", .duty⟩
theorem rule_75bf4d77c42c_39 (e : Evidence) :
    review check_75bf4d77c42c_39 e = outcome check_75bf4d77c42c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_39.context = .yes ∧ e.party check_75bf4d77c42c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_39.action = .yes ∧ qualification check_75bf4d77c42c_39 e = .yes :=
  review_iff check_75bf4d77c42c_39 e
example : tests check_75bf4d77c42c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十八条（节选）　公安机关交通管理部门应当加强交通安全隐患路段、交通事故多发点段的排查，及时向本级人民政府报告，并采取必要的安全保障措施。
明示主体的整句履行义务
-/
def check_77762c64847f_48 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "加强交通安全隐患路段、交通事故多发点段的排查，及时向本级人民政府报告，并采取必要的安全保障措施", .duty⟩
theorem rule_77762c64847f_48 (e : Evidence) :
    review check_77762c64847f_48 e = outcome check_77762c64847f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_48.context = .yes ∧ e.party check_77762c64847f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_48.action = .yes ∧ qualification check_77762c64847f_48 e = .yes :=
  review_iff check_77762c64847f_48 e
example : tests check_77762c64847f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第七条（节选）　卫生健康主管部门、红十字会及急救中心等单位应当采取多种形式面向社区、农村、学校、机关、企事业单位，组织开展医疗急救知识和技能的宣传教育和公益培训，增强公众的急救意识和自救、互救能力。
明示主体的整句履行义务
-/
def check_599f0ad5879f_7 : Rule :=
  ⟨"卫生健康主管部门、红十字会及急救中心等单位", "卫生健康主管部门、红十字会及急救中心等单位", "", "采取多种形式面向社区、农村、学校、机关、企事业单位，组织开展医疗急救知识和技能的宣传教育和公益培训，增强公众的急救意识和自救、互救能力", .duty⟩
theorem rule_599f0ad5879f_7 (e : Evidence) :
    review check_599f0ad5879f_7 e = outcome check_599f0ad5879f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_599f0ad5879f_7.context = .yes ∧ e.party check_599f0ad5879f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599f0ad5879f_7.action = .yes ∧ qualification check_599f0ad5879f_7 e = .yes :=
  review_iff check_599f0ad5879f_7 e
example : tests check_599f0ad5879f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十三条（节选）　单位和个人应当对急救活动给予协助。
明示主体的整句履行义务
-/
def check_599f0ad5879f_23 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "对急救活动给予协助", .duty⟩
theorem rule_599f0ad5879f_23 (e : Evidence) :
    review check_599f0ad5879f_23 e = outcome check_599f0ad5879f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_599f0ad5879f_23.context = .yes ∧ e.party check_599f0ad5879f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599f0ad5879f_23.action = .yes ∧ qualification check_599f0ad5879f_23 e = .yes :=
  review_iff check_599f0ad5879f_23 e
example : tests check_599f0ad5879f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
