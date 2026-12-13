import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十八条（节选）　本条例中下列用语的含义：（一）噪声，是指在工业生产、建筑施工、交通运输和社会生活中产生的干扰周围生活环境的声音。（二）噪声污染，是指超过国家或者地方规定的噪声排放标准，或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
按引导语核对前两项的归属
-/
def check_eddb072bf372_38 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "噪声，是指在工业生产、建筑施工、交通运输和社会生活中产生的干扰周围生活环境的声音", "噪声污染，是指超过国家或者地方规定的噪声排放标准，或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象"⟩
theorem rule_eddb072bf372_38 (e : Evidence) (i : Position) :
    review check_eddb072bf372_38 e i = .listed ↔
    e.applies check_eddb072bf372_38 i (words check_eddb072bf372_38 i) = .yes ∧
    e.fact check_eddb072bf372_38 i (words check_eddb072bf372_38 i) = .yes :=
  positive_iff check_eddb072bf372_38 e i
example : tests check_eddb072bf372_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二十条（节选）　在地方铁路线路安全保护区内实施下列行为，应当征得地方铁路线路产权单位意见，到地方铁路管理机构办理审批手续：（一）设置道口或者人行过道；（二）架设电力、通讯线路；
按引导语核对前两项的归属
-/
def check_970e82d344b8_20 : Rule :=
  ⟨"在地方铁路线路安全保护区内实施下列行为，应当征得地方铁路线路产权单位意见，到地方铁路管理机构办理审批手续", .member, "设置道口或者人行过道", "架设电力、通讯线路"⟩
theorem rule_970e82d344b8_20 (e : Evidence) (i : Position) :
    review check_970e82d344b8_20 e i = .listed ↔
    e.applies check_970e82d344b8_20 i (words check_970e82d344b8_20 i) = .yes ∧
    e.fact check_970e82d344b8_20 i (words check_970e82d344b8_20 i) = .yes :=
  positive_iff check_970e82d344b8_20 e i
example : tests check_970e82d344b8_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二十二条（节选）　禁止下列损害公共供水设施或者影响公共供水设施使用功能的行为：（一）私自启闭供水阀门；（二）盗窃供水设施；
按引导语核对前两项禁止事项
-/
def check_80292d0d0b18_22 : Rule :=
  ⟨"禁止下列损害公共供水设施或者影响公共供水设施使用功能的行为", .ban, "私自启闭供水阀门", "盗窃供水设施"⟩
theorem rule_80292d0d0b18_22 (e : Evidence) (i : Position) :
    review check_80292d0d0b18_22 e i = .prohibited ↔
    e.applies check_80292d0d0b18_22 i (words check_80292d0d0b18_22 i) = .yes ∧
    e.fact check_80292d0d0b18_22 i (words check_80292d0d0b18_22 i) = .yes :=
  positive_iff check_80292d0d0b18_22 e i
example : tests check_80292d0d0b18_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十六条（节选）　市、县（区）精神文明建设指导委员会成员单位，应当健全并落实普法责任制，加强文明行为宣传教育，依法查处职责范围内的违法行为，并按照职责做好文明行为促进工作：（一）文化和旅游部门应当加强公共文化服务，加强文化服务供给，规范文化市场秩序；加强旅游经营者及其从业人员的规范管理，维护正常旅游秩序，加强文明旅游宣传教育和旅游市场监督检查；（二）教育部门应当将文明行为教育纳入教育、教学内容，加强思想道德教育，开展教育实践活动，提升师生文明素养；
按引导语核对前两项的归属
-/
def check_87b01219eacf_26 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会成员单位，应当健全并落实普法责任制，加强文明行为宣传教育，依法查处职责范围内的违法行为，并按照职责做好文明行为促进工作", .member, "文化和旅游部门应当加强公共文化服务，加强文化服务供给，规范文化市场秩序；加强旅游经营者及其从业人员的规范管理，维护正常旅游秩序，加强文明旅游宣传教育和旅游市场监督检查", "教育部门应当将文明行为教育纳入教育、教学内容，加强思想道德教育，开展教育实践活动，提升师生文明素养"⟩
theorem rule_87b01219eacf_26 (e : Evidence) (i : Position) :
    review check_87b01219eacf_26 e i = .listed ↔
    e.applies check_87b01219eacf_26 i (words check_87b01219eacf_26 i) = .yes ∧
    e.fact check_87b01219eacf_26 i (words check_87b01219eacf_26 i) = .yes :=
  positive_iff check_87b01219eacf_26 e i
example : tests check_87b01219eacf_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第三十一条（节选）　违反本条例的规定有下列行为之一的，由非税收入管理机构依照相关法律、法规、规章规定，责令改正，追缴违法资金，对直接负责的主管人员和其他直接责任人员，由所在单位、上级主管部门或者监察部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）委托个人收缴非税收入的；（二）涂改、伪造、转借非税收入委托收缴证件的；
按引导语核对前两项的归属
-/
def check_4b58b5f2d0f0_31 : Rule :=
  ⟨"违反本条例的规定有下列行为之一的，由非税收入管理机构依照相关法律、法规、规章规定，责令改正，追缴违法资金，对直接负责的主管人员和其他直接责任人员，由所在单位、上级主管部门或者监察部门依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "委托个人收缴非税收入的", "涂改、伪造、转借非税收入委托收缴证件的"⟩
theorem rule_4b58b5f2d0f0_31 (e : Evidence) (i : Position) :
    review check_4b58b5f2d0f0_31 e i = .listed ↔
    e.applies check_4b58b5f2d0f0_31 i (words check_4b58b5f2d0f0_31 i) = .yes ∧
    e.fact check_4b58b5f2d0f0_31 i (words check_4b58b5f2d0f0_31 i) = .yes :=
  positive_iff check_4b58b5f2d0f0_31 e i
example : tests check_4b58b5f2d0f0_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
