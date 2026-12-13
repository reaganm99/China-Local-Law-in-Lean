import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第七条（节选）　公民、法人和其他组织应当支持和配合辅警依法履行职责。
明示主体的整句履行义务
-/
def check_1f63e24732fc_7 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "支持和配合辅警依法履行职责", .duty⟩
theorem rule_1f63e24732fc_7 (e : Evidence) :
    review check_1f63e24732fc_7 e = outcome check_1f63e24732fc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_7.context = .yes ∧ e.party check_1f63e24732fc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_7.action = .yes ∧ qualification check_1f63e24732fc_7 e = .yes :=
  review_iff check_1f63e24732fc_7 e
example : tests check_1f63e24732fc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五条（节选）　各级人民政府、新闻媒体和商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人应当加强城乡容貌和环境卫生的公益性宣传和教育，增强公民维护城乡容貌和环境卫生意识，提高公民的公共道德水平。
明示主体的整句履行义务
-/
def check_062b51c15ee9_5 : Rule :=
  ⟨"各级人民政府、新闻媒体和商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人", "各级人民政府、新闻媒体和商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人", "", "加强城乡容貌和环境卫生的公益性宣传和教育，增强公民维护城乡容貌和环境卫生意识，提高公民的公共道德水平", .duty⟩
theorem rule_062b51c15ee9_5 (e : Evidence) :
    review check_062b51c15ee9_5 e = outcome check_062b51c15ee9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_062b51c15ee9_5.context = .yes ∧ e.party check_062b51c15ee9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_062b51c15ee9_5.action = .yes ∧ qualification check_062b51c15ee9_5 e = .yes :=
  review_iff check_062b51c15ee9_5 e
example : tests check_062b51c15ee9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十三条（节选）　省医疗保障行政部门应当逐步建立异地就医直接结算制度，方便参保人异地就医结算。
明示主体的整句履行义务
-/
def check_42f4603e0bfc_33 : Rule :=
  ⟨"省医疗保障行政部门", "省医疗保障行政部门", "", "逐步建立异地就医直接结算制度，方便参保人异地就医结算", .duty⟩
theorem rule_42f4603e0bfc_33 (e : Evidence) :
    review check_42f4603e0bfc_33 e = outcome check_42f4603e0bfc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_33.context = .yes ∧ e.party check_42f4603e0bfc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_33.action = .yes ∧ qualification check_42f4603e0bfc_33 e = .yes :=
  review_iff check_42f4603e0bfc_33 e
example : tests check_42f4603e0bfc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十七条（节选）　基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会应当在调解组织建设、调解力量配备、信息资源共享等方面建立对接联动机制，各司其职，相互配合，有效化解矛盾纠纷。
明示主体的整句履行义务
-/
def check_78e0ec4873ab_27 : Rule :=
  ⟨"基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会", "基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会", "", "在调解组织建设、调解力量配备、信息资源共享等方面建立对接联动机制，各司其职，相互配合，有效化解矛盾纠纷", .duty⟩
theorem rule_78e0ec4873ab_27 (e : Evidence) :
    review check_78e0ec4873ab_27 e = outcome check_78e0ec4873ab_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_78e0ec4873ab_27.context = .yes ∧ e.party check_78e0ec4873ab_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78e0ec4873ab_27.action = .yes ∧ qualification check_78e0ec4873ab_27 e = .yes :=
  review_iff check_78e0ec4873ab_27 e
example : tests check_78e0ec4873ab_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十条（节选）　学校、其他教育机构和有关办学单位应当依照国家和本省有关规定为教师办理养老、医疗、工伤、失业、生育等社会保险，为教师缴纳住房公积金。
明示主体的整句履行义务
-/
def check_bc78baa2e6bb_20 : Rule :=
  ⟨"学校、其他教育机构和有关办学单位", "学校、其他教育机构和有关办学单位", "", "依照国家和本省有关规定为教师办理养老、医疗、工伤、失业、生育等社会保险，为教师缴纳住房公积金", .duty⟩
theorem rule_bc78baa2e6bb_20 (e : Evidence) :
    review check_bc78baa2e6bb_20 e = outcome check_bc78baa2e6bb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc78baa2e6bb_20.context = .yes ∧ e.party check_bc78baa2e6bb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc78baa2e6bb_20.action = .yes ∧ qualification check_bc78baa2e6bb_20 e = .yes :=
  review_iff check_bc78baa2e6bb_20 e
example : tests check_bc78baa2e6bb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第七条（节选）　省人民政府无线电主管部门和民航、海事、广播电视、渔业、市场监督管理、公安等有关部门应当开放共享无线电管理相关数据资源。
明示主体的整句履行义务
-/
def check_f42452526143_7 : Rule :=
  ⟨"省人民政府无线电主管部门和民航、海事、广播电视、渔业、市场监督管理、公安等有关部门", "省人民政府无线电主管部门和民航、海事、广播电视、渔业、市场监督管理、公安等有关部门", "", "开放共享无线电管理相关数据资源", .duty⟩
theorem rule_f42452526143_7 (e : Evidence) :
    review check_f42452526143_7 e = outcome check_f42452526143_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42452526143_7.context = .yes ∧ e.party check_f42452526143_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42452526143_7.action = .yes ∧ qualification check_f42452526143_7 e = .yes :=
  review_iff check_f42452526143_7 e
example : tests check_f42452526143_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十二条（节选）　上级主管部门或者行政监察机关必须在1个月内将调查、处理情况送达提出建议的社会治安综合治理委员会。
明示主体的整句履行义务
-/
def check_87004d71769d_42 : Rule :=
  ⟨"上级主管部门或者行政监察机关", "上级主管部门或者行政监察机关", "", "在1个月内将调查、处理情况送达提出建议的社会治安综合治理委员会", .duty⟩
theorem rule_87004d71769d_42 (e : Evidence) :
    review check_87004d71769d_42 e = outcome check_87004d71769d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_42.context = .yes ∧ e.party check_87004d71769d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_42.action = .yes ∧ qualification check_87004d71769d_42 e = .yes :=
  review_iff check_87004d71769d_42 e
example : tests check_87004d71769d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
