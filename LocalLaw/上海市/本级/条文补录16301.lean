import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第九条（节选）　具有下列情形之一且涉及专利技术的，申请人或者申报人应当向有关行政部门提交专利检索报告；申请人或者申报人不提交的，有关行政部门不予立项、认定或者授奖：（一）申请政府资助的研究开发或者技术改造项目；（二）申报市高新技术成果转化项目；
按引导语核对前两项的归属
-/
def check_2bfa62861a85_9 : Rule :=
  ⟨"具有下列情形之一且涉及专利技术的，申请人或者申报人应当向有关行政部门提交专利检索报告；申请人或者申报人不提交的，有关行政部门不予立项、认定或者授奖", .member, "申请政府资助的研究开发或者技术改造项目", "申报市高新技术成果转化项目"⟩
theorem rule_2bfa62861a85_9 (e : Evidence) (i : Position) :
    review check_2bfa62861a85_9 e i = .listed ↔
    e.applies check_2bfa62861a85_9 i (words check_2bfa62861a85_9 i) = .yes ∧
    e.fact check_2bfa62861a85_9 i (words check_2bfa62861a85_9 i) = .yes :=
  positive_iff check_2bfa62861a85_9 e i
example : tests check_2bfa62861a85_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十六条（节选）　市、区中医药管理部门及其他有关部门违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定撤销或者合并政府举办的中医医疗机构或者改变其性质的；（二）违反规定颁发执业许可证或者执业证书的；
按引导语核对前两项的归属
-/
def check_081afdb5775d_56 : Rule :=
  ⟨"市、区中医药管理部门及其他有关部门违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定撤销或者合并政府举办的中医医疗机构或者改变其性质的", "违反规定颁发执业许可证或者执业证书的"⟩
theorem rule_081afdb5775d_56 (e : Evidence) (i : Position) :
    review check_081afdb5775d_56 e i = .listed ↔
    e.applies check_081afdb5775d_56 i (words check_081afdb5775d_56 i) = .yes ∧
    e.fact check_081afdb5775d_56 i (words check_081afdb5775d_56 i) = .yes :=
  positive_iff check_081afdb5775d_56 e i
example : tests check_081afdb5775d_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十九条（节选）　市渔业行政主管部门应当会同有关部门每年向社会发布本市中华鲟保护管理报告，内容包括：（一）中华鲟资源及分布状况；（二）中华鲟生存环境状况；
按引导语核对前两项的归属
-/
def check_33c7f98e845e_29 : Rule :=
  ⟨"市渔业行政主管部门应当会同有关部门每年向社会发布本市中华鲟保护管理报告，内容包括", .member, "中华鲟资源及分布状况", "中华鲟生存环境状况"⟩
theorem rule_33c7f98e845e_29 (e : Evidence) (i : Position) :
    review check_33c7f98e845e_29 e i = .listed ↔
    e.applies check_33c7f98e845e_29 i (words check_33c7f98e845e_29 i) = .yes ∧
    e.fact check_33c7f98e845e_29 i (words check_33c7f98e845e_29 i) = .yes :=
  positive_iff check_33c7f98e845e_29 e i
example : tests check_33c7f98e845e_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第九条（节选）　下列情形之一造成的学生伤害事故，学校承担损害赔偿责任：（一）学校使用的教育教学和生活设施、设备不符合国家和本市的安全标准的；（二）学校的场地、房屋和设备等维护、管理不当的；
按引导语核对前两项的归属
-/
def check_911c981b2ee7_9 : Rule :=
  ⟨"下列情形之一造成的学生伤害事故，学校承担损害赔偿责任", .member, "学校使用的教育教学和生活设施、设备不符合国家和本市的安全标准的", "学校的场地、房屋和设备等维护、管理不当的"⟩
theorem rule_911c981b2ee7_9 (e : Evidence) (i : Position) :
    review check_911c981b2ee7_9 e i = .listed ↔
    e.applies check_911c981b2ee7_9 i (words check_911c981b2ee7_9 i) = .yes ∧
    e.fact check_911c981b2ee7_9 i (words check_911c981b2ee7_9 i) = .yes :=
  positive_iff check_911c981b2ee7_9 e i
example : tests check_911c981b2ee7_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十条（节选）　下列情形之一造成的学生伤害事故，学校不承担损害赔偿责任：（一）学生自行上学、放学途中发生的；（二）学生擅自离校发生的；
按引导语核对前两项的归属
-/
def check_911c981b2ee7_10 : Rule :=
  ⟨"下列情形之一造成的学生伤害事故，学校不承担损害赔偿责任", .member, "学生自行上学、放学途中发生的", "学生擅自离校发生的"⟩
theorem rule_911c981b2ee7_10 (e : Evidence) (i : Position) :
    review check_911c981b2ee7_10 e i = .listed ↔
    e.applies check_911c981b2ee7_10 i (words check_911c981b2ee7_10 i) = .yes ∧
    e.fact check_911c981b2ee7_10 i (words check_911c981b2ee7_10 i) = .yes :=
  positive_iff check_911c981b2ee7_10 e i
example : tests check_911c981b2ee7_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十一条（节选）　质量技术监督部门、工商行政管理部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例规定的行为进行查处时，可以行使下列职权：（一）对当事人涉嫌从事违反本条例的生产、销售活动的场所实施现场检查；（二）对产品进行抽样取证；
按引导语核对前两项的归属
-/
def check_2515c7d45b79_31 : Rule :=
  ⟨"质量技术监督部门、工商行政管理部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例规定的行为进行查处时，可以行使下列职权", .member, "对当事人涉嫌从事违反本条例的生产、销售活动的场所实施现场检查", "对产品进行抽样取证"⟩
theorem rule_2515c7d45b79_31 (e : Evidence) (i : Position) :
    review check_2515c7d45b79_31 e i = .listed ↔
    e.applies check_2515c7d45b79_31 i (words check_2515c7d45b79_31 i) = .yes ∧
    e.fact check_2515c7d45b79_31 i (words check_2515c7d45b79_31 i) = .yes :=
  positive_iff check_2515c7d45b79_31 e i
example : tests check_2515c7d45b79_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第六条（节选）　本市国家监察机关中的下列人员由市人大常委会任免：（一）在市监察委员会主任因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副主任中决定代理主任。（二）根据市监察委员会主任的提名，任免市监察委员会副主任、委员。
按引导语核对前两项的归属
-/
def check_01c31fa0278a_6 : Rule :=
  ⟨"本市国家监察机关中的下列人员由市人大常委会任免", .member, "在市监察委员会主任因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副主任中决定代理主任", "根据市监察委员会主任的提名，任免市监察委员会副主任、委员"⟩
theorem rule_01c31fa0278a_6 (e : Evidence) (i : Position) :
    review check_01c31fa0278a_6 e i = .listed ↔
    e.applies check_01c31fa0278a_6 i (words check_01c31fa0278a_6 i) = .yes ∧
    e.fact check_01c31fa0278a_6 i (words check_01c31fa0278a_6 i) = .yes :=
  positive_iff check_01c31fa0278a_6 e i
example : tests check_01c31fa0278a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第七条（节选）　本市国家审判机关中的下列人员由市人大常委会任免：（一）在市高级人民法院院长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从市高级人民法院副院长中决定代理院长。（二）根据市人大常委会主任会议的提名，决定任免市各中级人民法院、上海知识产权法院、上海金融法院、上海铁路运输中级法院院长。
按引导语核对前两项的归属
-/
def check_01c31fa0278a_7 : Rule :=
  ⟨"本市国家审判机关中的下列人员由市人大常委会任免", .member, "在市高级人民法院院长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从市高级人民法院副院长中决定代理院长", "根据市人大常委会主任会议的提名，决定任免市各中级人民法院、上海知识产权法院、上海金融法院、上海铁路运输中级法院院长"⟩
theorem rule_01c31fa0278a_7 (e : Evidence) (i : Position) :
    review check_01c31fa0278a_7 e i = .listed ↔
    e.applies check_01c31fa0278a_7 i (words check_01c31fa0278a_7 i) = .yes ∧
    e.fact check_01c31fa0278a_7 i (words check_01c31fa0278a_7 i) = .yes :=
  positive_iff check_01c31fa0278a_7 e i
example : tests check_01c31fa0278a_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第九条（节选）　本规定第四条所列重大事项的报告，市人大常委会主任会议按照下列方式之一处理：（一）将该报告书面印发市人大常委会组成人员；（二）建议列入市人大常委会会议议程，听取和审议有关国家机关报告；
按引导语核对前两项的归属
-/
def check_d5224918ca12_9 : Rule :=
  ⟨"本规定第四条所列重大事项的报告，市人大常委会主任会议按照下列方式之一处理", .member, "将该报告书面印发市人大常委会组成人员", "建议列入市人大常委会会议议程，听取和审议有关国家机关报告"⟩
theorem rule_d5224918ca12_9 (e : Evidence) (i : Position) :
    review check_d5224918ca12_9 e i = .listed ↔
    e.applies check_d5224918ca12_9 i (words check_d5224918ca12_9 i) = .yes ∧
    e.fact check_d5224918ca12_9 i (words check_d5224918ca12_9 i) = .yes :=
  positive_iff check_d5224918ca12_9 e i
example : tests check_d5224918ca12_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十八条（节选）　本市各级人民政府和有关部门及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正；情节严重的，依法追究责任：（一）违反“一网通办”工作要求，限定企业等经营主体办理渠道的；（二）对情况清楚、诉求合理的实名差评事项，拒不整改的；
按引导语核对前两项的归属
-/
def check_9f983cac7d49_98 : Rule :=
  ⟨"本市各级人民政府和有关部门及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正；情节严重的，依法追究责任", .member, "违反“一网通办”工作要求，限定企业等经营主体办理渠道的", "对情况清楚、诉求合理的实名差评事项，拒不整改的"⟩
theorem rule_9f983cac7d49_98 (e : Evidence) (i : Position) :
    review check_9f983cac7d49_98 e i = .listed ↔
    e.applies check_9f983cac7d49_98 i (words check_9f983cac7d49_98 i) = .yes ∧
    e.fact check_9f983cac7d49_98 i (words check_9f983cac7d49_98 i) = .yes :=
  positive_iff check_9f983cac7d49_98 e i
example : tests check_9f983cac7d49_98 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十六条（节选）　本条例有关用语的含义：（一）供水企业，包括原水供水企业、公共供水企业和自建设施供水企业。（二）原水供水，是指原水供水企业以原水引水管渠及其附属设施，向自来水供水企业提供水源。
按引导语核对前两项的归属
-/
def check_40a5d7374c2c_46 : Rule :=
  ⟨"本条例有关用语的含义", .member, "供水企业，包括原水供水企业、公共供水企业和自建设施供水企业", "原水供水，是指原水供水企业以原水引水管渠及其附属设施，向自来水供水企业提供水源"⟩
theorem rule_40a5d7374c2c_46 (e : Evidence) (i : Position) :
    review check_40a5d7374c2c_46 e i = .listed ↔
    e.applies check_40a5d7374c2c_46 i (words check_40a5d7374c2c_46 i) = .yes ∧
    e.fact check_40a5d7374c2c_46 i (words check_40a5d7374c2c_46 i) = .yes :=
  positive_iff check_40a5d7374c2c_46 e i
example : tests check_40a5d7374c2c_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第二十三条（节选）　家庭农场从事生产经营活动应当遵守农村土地用途管制、耕地保护、生态环境保护、农产品质量安全管理等相关规定，使用并维护好农田水利、林网等基础设施，不得从事以下行为：（一）擅自将流转经营土地再流转给第三方；（二）损害农田水利、林网等基础设施；
按引导语核对前两项的归属
-/
def check_b4a32d80851a_23 : Rule :=
  ⟨"家庭农场从事生产经营活动应当遵守农村土地用途管制、耕地保护、生态环境保护、农产品质量安全管理等相关规定，使用并维护好农田水利、林网等基础设施，不得从事以下行为", .member, "擅自将流转经营土地再流转给第三方", "损害农田水利、林网等基础设施"⟩
theorem rule_b4a32d80851a_23 (e : Evidence) (i : Position) :
    review check_b4a32d80851a_23 e i = .listed ↔
    e.applies check_b4a32d80851a_23 i (words check_b4a32d80851a_23 i) = .yes ∧
    e.fact check_b4a32d80851a_23 i (words check_b4a32d80851a_23 i) = .yes :=
  positive_iff check_b4a32d80851a_23 e i
example : tests check_b4a32d80851a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第十四条（节选）　信访人在信访活动中，享有下列权利：（一）了解信访工作制度及信访事项的处理程序；（二）要求信访工作机构提供与其提出的信访事项有关的咨询；
按引导语核对前两项的归属
-/
def check_aed97cad5d74_14 : Rule :=
  ⟨"信访人在信访活动中，享有下列权利", .member, "了解信访工作制度及信访事项的处理程序", "要求信访工作机构提供与其提出的信访事项有关的咨询"⟩
theorem rule_aed97cad5d74_14 (e : Evidence) (i : Position) :
    review check_aed97cad5d74_14 e i = .listed ↔
    e.applies check_aed97cad5d74_14 i (words check_aed97cad5d74_14 i) = .yes ∧
    e.fact check_aed97cad5d74_14 i (words check_aed97cad5d74_14 i) = .yes :=
  positive_iff check_aed97cad5d74_14 e i
example : tests check_aed97cad5d74_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第三十八条（节选）　对投诉请求类信访事项，依法负有处理职责的行政机关（以下简称信访处理机关）经调查核实，应当依照有关法律、法规、规章及其他有关规定，分别作出以下处理，并出具书面信访处理意见，但是信访人的姓名（名称）、住址、联系方式不清的除外：（一）请求事实清楚，符合法律、法规、规章或者其他有关规定的，予以支持；（二）请求事由合理但缺乏法律依据的，应当做好解释工作；
按引导语核对前两项的归属
-/
def check_aed97cad5d74_38 : Rule :=
  ⟨"对投诉请求类信访事项，依法负有处理职责的行政机关（以下简称信访处理机关）经调查核实，应当依照有关法律、法规、规章及其他有关规定，分别作出以下处理，并出具书面信访处理意见，但是信访人的姓名（名称）、住址、联系方式不清的除外", .member, "请求事实清楚，符合法律、法规、规章或者其他有关规定的，予以支持", "请求事由合理但缺乏法律依据的，应当做好解释工作"⟩
theorem rule_aed97cad5d74_38 (e : Evidence) (i : Position) :
    review check_aed97cad5d74_38 e i = .listed ↔
    e.applies check_aed97cad5d74_38 i (words check_aed97cad5d74_38 i) = .yes ∧
    e.fact check_aed97cad5d74_38 i (words check_aed97cad5d74_38 i) = .yes :=
  positive_iff check_aed97cad5d74_38 e i
example : tests check_aed97cad5d74_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十五条（节选）　信访人不得有下列妨碍信访秩序和影响他人信访权利的行为：（一）将老人、病人、残疾人和婴幼儿等弃置于信访接待场所；接待完毕仍滞留于信访接待场所。（二）煽动、串联、胁迫、诱使、操纵他人信访或者阻止他人退出群体性信访。
按引导语核对前两项禁止事项
-/
def check_aed97cad5d74_45 : Rule :=
  ⟨"信访人不得有下列妨碍信访秩序和影响他人信访权利的行为", .ban, "将老人、病人、残疾人和婴幼儿等弃置于信访接待场所；接待完毕仍滞留于信访接待场所", "煽动、串联、胁迫、诱使、操纵他人信访或者阻止他人退出群体性信访"⟩
theorem rule_aed97cad5d74_45 (e : Evidence) (i : Position) :
    review check_aed97cad5d74_45 e i = .prohibited ↔
    e.applies check_aed97cad5d74_45 i (words check_aed97cad5d74_45 i) = .yes ∧
    e.fact check_aed97cad5d74_45 i (words check_aed97cad5d74_45 i) = .yes :=
  positive_iff check_aed97cad5d74_45 e i
example : tests check_aed97cad5d74_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十九条（节选）　因下列情形之一导致信访矛盾发生，造成严重后果的，对直接负责的主管人员和其他直接责任人员，依照有关法律、行政法规的规定给予行政处分；构成犯罪的，依法追究刑事责任：（一）超越或者滥用职权，侵害信访人合法权益的；（二）应当作为而不作为，侵害信访人合法权益的；
按引导语核对前两项的归属
-/
def check_aed97cad5d74_49 : Rule :=
  ⟨"因下列情形之一导致信访矛盾发生，造成严重后果的，对直接负责的主管人员和其他直接责任人员，依照有关法律、行政法规的规定给予行政处分；构成犯罪的，依法追究刑事责任", .member, "超越或者滥用职权，侵害信访人合法权益的", "应当作为而不作为，侵害信访人合法权益的"⟩
theorem rule_aed97cad5d74_49 (e : Evidence) (i : Position) :
    review check_aed97cad5d74_49 e i = .listed ↔
    e.applies check_aed97cad5d74_49 i (words check_aed97cad5d74_49 i) = .yes ∧
    e.fact check_aed97cad5d74_49 i (words check_aed97cad5d74_49 i) = .yes :=
  positive_iff check_aed97cad5d74_49 e i
example : tests check_aed97cad5d74_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第十六条（节选）　控烟工作的监督执法按照以下规定实施：（一）教育行政部门负责对各级各类学校的控烟工作进行监督执法；（二）文化旅游部门负责对文化、体育、娱乐场所、旅馆以及向社会开放的文物保护单位的控烟工作进行监督执法；
按引导语核对前两项的归属
-/
def check_e3130a318148_16 : Rule :=
  ⟨"控烟工作的监督执法按照以下规定实施", .member, "教育行政部门负责对各级各类学校的控烟工作进行监督执法", "文化旅游部门负责对文化、体育、娱乐场所、旅馆以及向社会开放的文物保护单位的控烟工作进行监督执法"⟩
theorem rule_e3130a318148_16 (e : Evidence) (i : Position) :
    review check_e3130a318148_16 e i = .listed ↔
    e.applies check_e3130a318148_16 i (words check_e3130a318148_16 i) = .yes ∧
    e.fact check_e3130a318148_16 i (words check_e3130a318148_16 i) = .yes :=
  positive_iff check_e3130a318148_16 e i
example : tests check_e3130a318148_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十四条（节选）　有下列行为之一的，由市或者区绿化行政管理部门责令其停止设计、施工或者使用，限期改正；造成损失的，应当赔偿；对直接责任人员处以赔偿费百分之一至百分之五的罚款：（一）公园建设项目设计方案不符合公园的总体规划或者不符合国家有关规定、技术标准和规范要求的；（二）未按资格等级承担设计任务的；
按引导语核对前两项的归属
-/
def check_90f9289fdf52_24 : Rule :=
  ⟨"有下列行为之一的，由市或者区绿化行政管理部门责令其停止设计、施工或者使用，限期改正；造成损失的，应当赔偿；对直接责任人员处以赔偿费百分之一至百分之五的罚款", .member, "公园建设项目设计方案不符合公园的总体规划或者不符合国家有关规定、技术标准和规范要求的", "未按资格等级承担设计任务的"⟩
theorem rule_90f9289fdf52_24 (e : Evidence) (i : Position) :
    review check_90f9289fdf52_24 e i = .listed ↔
    e.applies check_90f9289fdf52_24 i (words check_90f9289fdf52_24 i) = .yes ∧
    e.fact check_90f9289fdf52_24 i (words check_90f9289fdf52_24 i) = .yes :=
  positive_iff check_90f9289fdf52_24 e i
example : tests check_90f9289fdf52_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十五条（节选）　有下列行为之一的，由市绿化行政管理部门责令其限期改正，恢复原状；造成公园用地损失的，应当赔偿，并处以绿地建设费用四至五倍的罚款；对直接责任人员处以罚款数额百分之一至百分之五的罚款：（一）擅自改变公园规划建设用地性质的；（二）侵占、出租公园用地或者以合作、合资以及其他方式，将公园用地改作他用的；
按引导语核对前两项的归属
-/
def check_90f9289fdf52_25 : Rule :=
  ⟨"有下列行为之一的，由市绿化行政管理部门责令其限期改正，恢复原状；造成公园用地损失的，应当赔偿，并处以绿地建设费用四至五倍的罚款；对直接责任人员处以罚款数额百分之一至百分之五的罚款", .member, "擅自改变公园规划建设用地性质的", "侵占、出租公园用地或者以合作、合资以及其他方式，将公园用地改作他用的"⟩
theorem rule_90f9289fdf52_25 (e : Evidence) (i : Position) :
    review check_90f9289fdf52_25 e i = .listed ↔
    e.applies check_90f9289fdf52_25 i (words check_90f9289fdf52_25 i) = .yes ∧
    e.fact check_90f9289fdf52_25 i (words check_90f9289fdf52_25 i) = .yes :=
  positive_iff check_90f9289fdf52_25 e i
example : tests check_90f9289fdf52_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十八条（节选）　有下列行为之一的，由市或者区绿化行政管理部门责令其停止活动，限期改正，没收违法所得；造成公园用地损失的，应当赔偿，并处以绿地建设费用四至五倍的罚款；对直接责任人员处以罚款数额百分之一至百分之五的罚款：（一）擅自制定公园门票、展览以及其他活动票价的；（二）公园游乐设施技术指标未达到国家有关规定或者擅自在公园内设置游乐设施的；
按引导语核对前两项的归属
-/
def check_90f9289fdf52_28 : Rule :=
  ⟨"有下列行为之一的，由市或者区绿化行政管理部门责令其停止活动，限期改正，没收违法所得；造成公园用地损失的，应当赔偿，并处以绿地建设费用四至五倍的罚款；对直接责任人员处以罚款数额百分之一至百分之五的罚款", .member, "擅自制定公园门票、展览以及其他活动票价的", "公园游乐设施技术指标未达到国家有关规定或者擅自在公园内设置游乐设施的"⟩
theorem rule_90f9289fdf52_28 (e : Evidence) (i : Position) :
    review check_90f9289fdf52_28 e i = .listed ↔
    e.applies check_90f9289fdf52_28 i (words check_90f9289fdf52_28 i) = .yes ∧
    e.fact check_90f9289fdf52_28 i (words check_90f9289fdf52_28 i) = .yes :=
  positive_iff check_90f9289fdf52_28 e i
example : tests check_90f9289fdf52_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十条（节选）　选区设立选民登记站，负责选民登记工作：（一）机关、团体、企业事业单位的职工以及在校学生，是本市常住户口的，一般在所在单位和学校进行登记。（二）本市农民在所在村或者工作单位进行登记。
按引导语核对前两项的归属
-/
def check_c4eb1675a11e_20 : Rule :=
  ⟨"选区设立选民登记站，负责选民登记工作", .member, "机关、团体、企业事业单位的职工以及在校学生，是本市常住户口的，一般在所在单位和学校进行登记", "本市农民在所在村或者工作单位进行登记"⟩
theorem rule_c4eb1675a11e_20 (e : Evidence) (i : Position) :
    review check_c4eb1675a11e_20 e i = .listed ↔
    e.applies check_c4eb1675a11e_20 i (words check_c4eb1675a11e_20 i) = .yes ∧
    e.fact check_c4eb1675a11e_20 i (words check_c4eb1675a11e_20 i) = .yes :=
  positive_iff check_c4eb1675a11e_20 e i
example : tests check_c4eb1675a11e_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十一条（节选）　公用企业或者其他依法具有独占地位的经营者，不得采取下列限制竞争的行为：（一）限定消费者购买、使用其提供的或者其指定的经营者提供的商品，排斥经过法定机构检验、符合技术标准要求的其他经营者的同类商品；（二）强制消费者购买其提供的或者其指定的经营者提供的不必要的商品或者配件；
按引导语核对前两项禁止事项
-/
def check_e8af45c92c0a_11 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得采取下列限制竞争的行为", .ban, "限定消费者购买、使用其提供的或者其指定的经营者提供的商品，排斥经过法定机构检验、符合技术标准要求的其他经营者的同类商品", "强制消费者购买其提供的或者其指定的经营者提供的不必要的商品或者配件"⟩
theorem rule_e8af45c92c0a_11 (e : Evidence) (i : Position) :
    review check_e8af45c92c0a_11 e i = .prohibited ↔
    e.applies check_e8af45c92c0a_11 i (words check_e8af45c92c0a_11 i) = .yes ∧
    e.fact check_e8af45c92c0a_11 i (words check_e8af45c92c0a_11 i) = .yes :=
  positive_iff check_e8af45c92c0a_11 e i
example : tests check_e8af45c92c0a_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十九条（节选）　涉及建筑物、构筑物名称的，下列行政管理部门审批有关证件时，应当查验地名批准文件；无地名批准文件的，不予办理有关手续：（一）规划管理部门审批建设工程规划许可证；（二）房屋行政管理部门审批商品房预售许可证；
按引导语核对前两项的归属
-/
def check_ca0bdcdcb82c_29 : Rule :=
  ⟨"涉及建筑物、构筑物名称的，下列行政管理部门审批有关证件时，应当查验地名批准文件；无地名批准文件的，不予办理有关手续", .member, "规划管理部门审批建设工程规划许可证", "房屋行政管理部门审批商品房预售许可证"⟩
theorem rule_ca0bdcdcb82c_29 (e : Evidence) (i : Position) :
    review check_ca0bdcdcb82c_29 e i = .listed ↔
    e.applies check_ca0bdcdcb82c_29 i (words check_ca0bdcdcb82c_29 i) = .yes ∧
    e.fact check_ca0bdcdcb82c_29 i (words check_ca0bdcdcb82c_29 i) = .yes :=
  positive_iff check_ca0bdcdcb82c_29 e i
example : tests check_ca0bdcdcb82c_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第四十二条（节选）　本条例下列用语的含义：（一）水道，指长江口船舶航行的通道，如吴淞口航道、宝山水道、新桥通道等。（二）区片，指有一定范围但无明确界线的地域，如外滩、曹家渡、打浦桥等。
按引导语核对前两项的归属
-/
def check_ca0bdcdcb82c_42 : Rule :=
  ⟨"本条例下列用语的含义", .member, "水道，指长江口船舶航行的通道，如吴淞口航道、宝山水道、新桥通道等", "区片，指有一定范围但无明确界线的地域，如外滩、曹家渡、打浦桥等"⟩
theorem rule_ca0bdcdcb82c_42 (e : Evidence) (i : Position) :
    review check_ca0bdcdcb82c_42 e i = .listed ↔
    e.applies check_ca0bdcdcb82c_42 i (words check_ca0bdcdcb82c_42 i) = .yes ∧
    e.fact check_ca0bdcdcb82c_42 i (words check_ca0bdcdcb82c_42 i) = .yes :=
  positive_iff check_ca0bdcdcb82c_42 e i
example : tests check_ca0bdcdcb82c_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二十八条（节选）　下列建设项目的规划许可，由市规划行政管理部门负责实施：（一）《上海市历史文化风貌区和优秀历史建筑保护条例》规定由市规划行政管理部门审批的建设项目；（二）黄浦江和苏州河两岸（中心城内区段）、佘山国家旅游度假区、淀山湖风景区内的建设项目；
按引导语核对前两项的归属
-/
def check_f9563f9fdfd6_28 : Rule :=
  ⟨"下列建设项目的规划许可，由市规划行政管理部门负责实施", .member, "《上海市历史文化风貌区和优秀历史建筑保护条例》规定由市规划行政管理部门审批的建设项目", "黄浦江和苏州河两岸（中心城内区段）、佘山国家旅游度假区、淀山湖风景区内的建设项目"⟩
theorem rule_f9563f9fdfd6_28 (e : Evidence) (i : Position) :
    review check_f9563f9fdfd6_28 e i = .listed ↔
    e.applies check_f9563f9fdfd6_28 i (words check_f9563f9fdfd6_28 i) = .yes ∧
    e.fact check_f9563f9fdfd6_28 i (words check_f9563f9fdfd6_28 i) = .yes :=
  positive_iff check_f9563f9fdfd6_28 e i
example : tests check_f9563f9fdfd6_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三十八条（节选）　下列建设项目免予建设工程设计方案审核：（一）临时项目、建制镇个人建房和简棚屋建房等零星项目，其他建筑面积五百平方米以下的建设项目，但可能严重影响居民生活的建设项目除外；（二）规划工业区块内的标准厂房、普通仓库、高度8米以下的单层工业厂房、非危险品专业仓库等规划行政管理部门确定可以免予审核的建设项目；
按引导语核对前两项的归属
-/
def check_f9563f9fdfd6_38 : Rule :=
  ⟨"下列建设项目免予建设工程设计方案审核", .member, "临时项目、建制镇个人建房和简棚屋建房等零星项目，其他建筑面积五百平方米以下的建设项目，但可能严重影响居民生活的建设项目除外", "规划工业区块内的标准厂房、普通仓库、高度8米以下的单层工业厂房、非危险品专业仓库等规划行政管理部门确定可以免予审核的建设项目"⟩
theorem rule_f9563f9fdfd6_38 (e : Evidence) (i : Position) :
    review check_f9563f9fdfd6_38 e i = .listed ↔
    e.applies check_f9563f9fdfd6_38 i (words check_f9563f9fdfd6_38 i) = .yes ∧
    e.fact check_f9563f9fdfd6_38 i (words check_f9563f9fdfd6_38 i) = .yes :=
  positive_iff check_f9563f9fdfd6_38 e i
example : tests check_f9563f9fdfd6_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十二条（节选）　编制城市更新指引应当遵循以下原则：（一）符合国民经济和社会发展规划、国土空间总体规划，统筹生产、生活和生态布局；（二）破解城市发展中的突出问题，推动城市功能完善和品质提升；
按引导语核对前两项义务
-/
def check_6b4826a0ef79_12 : Rule :=
  ⟨"编制城市更新指引应当遵循以下原则", .must, "符合国民经济和社会发展规划、国土空间总体规划，统筹生产、生活和生态布局", "破解城市发展中的突出问题，推动城市功能完善和品质提升"⟩
theorem rule_6b4826a0ef79_12 (e : Evidence) (i : Position) :
    review check_6b4826a0ef79_12 e i = .fulfilled ↔
    e.applies check_6b4826a0ef79_12 i (words check_6b4826a0ef79_12 i) = .yes ∧
    e.fact check_6b4826a0ef79_12 i (words check_6b4826a0ef79_12 i) = .yes :=
  positive_iff check_6b4826a0ef79_12 e i
example : tests check_6b4826a0ef79_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十一条（节选）　市和区城管执法部门以及街道办事处、乡镇人民政府实施城市管理综合行政执法的范围包括：（一）依据市容环境卫生管理方面法律、法规和规章的规定，对违反市容环境卫生管理的违法行为实施行政处罚。（二）依据市政工程管理方面法律、法规和规章的规定，对违反非市管城市道路（含城镇范围内的公路）、桥梁及其附属设施管理的违法行为实施行政处罚。
按引导语核对前两项的归属
-/
def check_36f69333fd7f_11 : Rule :=
  ⟨"市和区城管执法部门以及街道办事处、乡镇人民政府实施城市管理综合行政执法的范围包括", .member, "依据市容环境卫生管理方面法律、法规和规章的规定，对违反市容环境卫生管理的违法行为实施行政处罚", "依据市政工程管理方面法律、法规和规章的规定，对违反非市管城市道路（含城镇范围内的公路）、桥梁及其附属设施管理的违法行为实施行政处罚"⟩
theorem rule_36f69333fd7f_11 (e : Evidence) (i : Position) :
    review check_36f69333fd7f_11 e i = .listed ↔
    e.applies check_36f69333fd7f_11 i (words check_36f69333fd7f_11 i) = .yes ∧
    e.fact check_36f69333fd7f_11 i (words check_36f69333fd7f_11 i) = .yes :=
  positive_iff check_36f69333fd7f_11 e i
example : tests check_36f69333fd7f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第八条（节选）　市、区应急管理部门承担本级安全生产委员会日常工作，履行下列安全生产综合监督管理职责：（一）会同有关部门组织编制、实施本地区安全生产专项规划和工作计划；（二）指导、协调和监督同级人民政府有关部门和下级人民政府履行安全生产工作职责；
按引导语核对前两项的归属
-/
def check_52431c4bad2c_8 : Rule :=
  ⟨"市、区应急管理部门承担本级安全生产委员会日常工作，履行下列安全生产综合监督管理职责", .member, "会同有关部门组织编制、实施本地区安全生产专项规划和工作计划", "指导、协调和监督同级人民政府有关部门和下级人民政府履行安全生产工作职责"⟩
theorem rule_52431c4bad2c_8 (e : Evidence) (i : Position) :
    review check_52431c4bad2c_8 e i = .listed ↔
    e.applies check_52431c4bad2c_8 i (words check_52431c4bad2c_8 i) = .yes ∧
    e.fact check_52431c4bad2c_8 i (words check_52431c4bad2c_8 i) = .yes :=
  positive_iff check_52431c4bad2c_8 e i
example : tests check_52431c4bad2c_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十六条（节选）　负有安全生产监督管理职责的部门应当利用互联网，加强对生产经营单位安全风险、事故隐患和监管执法等数据的交流共享和运用拓展，开展以下数字化安全风险防控：（一）加强感知设备建设规划和运用；（二）实行在线监管、远程监管、移动监管和智能预警等非现场监管；
按引导语核对前两项的归属
-/
def check_52431c4bad2c_16 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当利用互联网，加强对生产经营单位安全风险、事故隐患和监管执法等数据的交流共享和运用拓展，开展以下数字化安全风险防控", .member, "加强感知设备建设规划和运用", "实行在线监管、远程监管、移动监管和智能预警等非现场监管"⟩
theorem rule_52431c4bad2c_16 (e : Evidence) (i : Position) :
    review check_52431c4bad2c_16 e i = .listed ↔
    e.applies check_52431c4bad2c_16 i (words check_52431c4bad2c_16 i) = .yes ∧
    e.fact check_52431c4bad2c_16 i (words check_52431c4bad2c_16 i) = .yes :=
  positive_iff check_52431c4bad2c_16 e i
example : tests check_52431c4bad2c_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第八十条（节选）　除法律、行政法规另有规定外，本市发生的生产安全事故按照下列规定进行调查：（一）重大和较大生产安全事故，由市人民政府负责调查，市人民政府可以授权或者委托市应急管理部门或者其他有关部门组织调查；（二）一般生产安全事故，由事故发生地的区人民政府负责调查，区人民政府可以授权或者委托区应急管理部门或者其他有关部门组织调查。
按引导语核对前两项的归属
-/
def check_52431c4bad2c_80 : Rule :=
  ⟨"除法律、行政法规另有规定外，本市发生的生产安全事故按照下列规定进行调查", .member, "重大和较大生产安全事故，由市人民政府负责调查，市人民政府可以授权或者委托市应急管理部门或者其他有关部门组织调查", "一般生产安全事故，由事故发生地的区人民政府负责调查，区人民政府可以授权或者委托区应急管理部门或者其他有关部门组织调查"⟩
theorem rule_52431c4bad2c_80 (e : Evidence) (i : Position) :
    review check_52431c4bad2c_80 e i = .listed ↔
    e.applies check_52431c4bad2c_80 i (words check_52431c4bad2c_80 i) = .yes ∧
    e.fact check_52431c4bad2c_80 i (words check_52431c4bad2c_80 i) = .yes :=
  positive_iff check_52431c4bad2c_80 e i
example : tests check_52431c4bad2c_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三十一条（节选）　违反本办法第二十条规定的单位和个人，由农业技术推广行政部门或者有关行政部门按照各自的职责和权限，根据情节轻重给予处罚：（一）违反第一款、第二款规定的，由市或者区、县农业技术推广行政部门责令其停止推广，造成经济损失的，责令其赔偿经济损失，并对直接责任者给予行政处分；（二）违反第三款规定的，由市或者区、县有关行政部门按照有关法律、法规的规定进行处罚；情节严重构成犯罪的，依法追究刑事责任。
按引导语核对前两项的归属
-/
def check_ddc7d9b8d56c_31 : Rule :=
  ⟨"违反本办法第二十条规定的单位和个人，由农业技术推广行政部门或者有关行政部门按照各自的职责和权限，根据情节轻重给予处罚", .member, "违反第一款、第二款规定的，由市或者区、县农业技术推广行政部门责令其停止推广，造成经济损失的，责令其赔偿经济损失，并对直接责任者给予行政处分", "违反第三款规定的，由市或者区、县有关行政部门按照有关法律、法规的规定进行处罚；情节严重构成犯罪的，依法追究刑事责任"⟩
theorem rule_ddc7d9b8d56c_31 (e : Evidence) (i : Position) :
    review check_ddc7d9b8d56c_31 e i = .listed ↔
    e.applies check_ddc7d9b8d56c_31 i (words check_ddc7d9b8d56c_31 i) = .yes ∧
    e.fact check_ddc7d9b8d56c_31 i (words check_ddc7d9b8d56c_31 i) = .yes :=
  positive_iff check_ddc7d9b8d56c_31 e i
example : tests check_ddc7d9b8d56c_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十三条（节选）　除本办法第十二条规定外，下列单位和个人也可以发挥自身优势，依法设立、加入农民专业合作社：（一）农村集体经济组织；（二）农业科学研究单位和农业技术服务组织；
按引导语核对前两项的归属
-/
def check_e04cbaf9dbe2_13 : Rule :=
  ⟨"除本办法第十二条规定外，下列单位和个人也可以发挥自身优势，依法设立、加入农民专业合作社", .member, "农村集体经济组织", "农业科学研究单位和农业技术服务组织"⟩
theorem rule_e04cbaf9dbe2_13 (e : Evidence) (i : Position) :
    review check_e04cbaf9dbe2_13 e i = .listed ↔
    e.applies check_e04cbaf9dbe2_13 i (words check_e04cbaf9dbe2_13 i) = .yes ∧
    e.fact check_e04cbaf9dbe2_13 i (words check_e04cbaf9dbe2_13 i) = .yes :=
  positive_iff check_e04cbaf9dbe2_13 e i
example : tests check_e04cbaf9dbe2_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十六条（节选）　市和区、县人民政府的有关部门在同级语言文字工作委员会的协调和指导下，按照各自职责，管理和监督国家通用语言文字的使用：（一）人事行政管理部门负责组织开展对国家机关工作人员普通话和汉字应用水平的教育与培训；（二）教育行政管理部门负责对学校及其他教育机构的语言文字使用进行管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容；
按引导语核对前两项的归属
-/
def check_073535fbf1cb_16 : Rule :=
  ⟨"市和区、县人民政府的有关部门在同级语言文字工作委员会的协调和指导下，按照各自职责，管理和监督国家通用语言文字的使用", .member, "人事行政管理部门负责组织开展对国家机关工作人员普通话和汉字应用水平的教育与培训", "教育行政管理部门负责对学校及其他教育机构的语言文字使用进行管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容"⟩
theorem rule_073535fbf1cb_16 (e : Evidence) (i : Position) :
    review check_073535fbf1cb_16 e i = .listed ↔
    e.applies check_073535fbf1cb_16 i (words check_073535fbf1cb_16 i) = .yes ∧
    e.fact check_073535fbf1cb_16 i (words check_073535fbf1cb_16 i) = .yes :=
  positive_iff check_073535fbf1cb_16 e i
example : tests check_073535fbf1cb_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十一条（节选）　下列单位应当制定具体应急预案：（一）轨道交通、铁路、航空、水陆客运等公共交通运营单位；（二）学校、医院、商场、宾馆、大中型企业、大型超市、幼托机构、养老机构、旅游景区、文化体育场馆等场所的经营、管理单位；
按引导语核对前两项的归属
-/
def check_65cd11a7a5ee_11 : Rule :=
  ⟨"下列单位应当制定具体应急预案", .member, "轨道交通、铁路、航空、水陆客运等公共交通运营单位", "学校、医院、商场、宾馆、大中型企业、大型超市、幼托机构、养老机构、旅游景区、文化体育场馆等场所的经营、管理单位"⟩
theorem rule_65cd11a7a5ee_11 (e : Evidence) (i : Position) :
    review check_65cd11a7a5ee_11 e i = .listed ↔
    e.applies check_65cd11a7a5ee_11 i (words check_65cd11a7a5ee_11 i) = .yes ∧
    e.fact check_65cd11a7a5ee_11 i (words check_65cd11a7a5ee_11 i) = .yes :=
  positive_iff check_65cd11a7a5ee_11 e i
example : tests check_65cd11a7a5ee_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十六条（节选）　企业、事业单位、社会组织违反劳动法律、法规规定，有下列侵犯职工劳动权益情形，工会应当代表职工与企业、事业单位、社会组织交涉，要求企业、事业单位、社会组织采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理：（一）克扣、拖欠职工工资的；（二）不提供劳动安全卫生条件，或者劳动安全卫生设施和条件不符合国家规定的；
按引导语核对前两项的归属
-/
def check_104aa92e6ec7_26 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律、法规规定，有下列侵犯职工劳动权益情形，工会应当代表职工与企业、事业单位、社会组织交涉，要求企业、事业单位、社会组织采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理", .member, "克扣、拖欠职工工资的", "不提供劳动安全卫生条件，或者劳动安全卫生设施和条件不符合国家规定的"⟩
theorem rule_104aa92e6ec7_26 (e : Evidence) (i : Position) :
    review check_104aa92e6ec7_26 e i = .listed ↔
    e.applies check_104aa92e6ec7_26 i (words check_104aa92e6ec7_26 i) = .yes ∧
    e.fact check_104aa92e6ec7_26 i (words check_104aa92e6ec7_26 i) = .yes :=
  positive_iff check_104aa92e6ec7_26 e i
example : tests check_104aa92e6ec7_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十八条（节选）　有下列行为之一，经教育不改的，在职人员，由其所在单位予以辞退或者解除其劳动合同；待业人员，由劳动部门收回待业证；个体工商户，由工商行政管理部门吊销其营业执照：（一）逃避、拒绝兵役登记或者征兵体格检查的；（二）隐瞒真实情况、弄虚作假情节严重的；
按引导语核对前两项的归属
-/
def check_881baf7c18cf_38 : Rule :=
  ⟨"有下列行为之一，经教育不改的，在职人员，由其所在单位予以辞退或者解除其劳动合同；待业人员，由劳动部门收回待业证；个体工商户，由工商行政管理部门吊销其营业执照", .member, "逃避、拒绝兵役登记或者征兵体格检查的", "隐瞒真实情况、弄虚作假情节严重的"⟩
theorem rule_881baf7c18cf_38 (e : Evidence) (i : Position) :
    review check_881baf7c18cf_38 e i = .listed ↔
    e.applies check_881baf7c18cf_38 i (words check_881baf7c18cf_38 i) = .yes ∧
    e.fact check_881baf7c18cf_38 i (words check_881baf7c18cf_38 i) = .yes :=
  positive_iff check_881baf7c18cf_38 e i
example : tests check_881baf7c18cf_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十五条（节选）　禁止从事下列危及排水与污水处理设施安全的活动：（一）损毁、盗窃排水与污水处理设施；（二）穿凿、堵塞排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_efc9d9465cf8_45 : Rule :=
  ⟨"禁止从事下列危及排水与污水处理设施安全的活动", .ban, "损毁、盗窃排水与污水处理设施", "穿凿、堵塞排水与污水处理设施"⟩
theorem rule_efc9d9465cf8_45 (e : Evidence) (i : Position) :
    review check_efc9d9465cf8_45 e i = .prohibited ↔
    e.applies check_efc9d9465cf8_45 i (words check_efc9d9465cf8_45 i) = .yes ∧
    e.fact check_efc9d9465cf8_45 i (words check_efc9d9465cf8_45 i) = .yes :=
  positive_iff check_efc9d9465cf8_45 e i
example : tests check_efc9d9465cf8_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十九条（节选）　开展数据处理活动，应当履行以下义务，保障数据安全：（一）依照法律、法规的规定，建立健全全流程数据安全管理制度和技术保护机制；（二）组织开展数据安全教育培训；
按引导语核对前两项义务
-/
def check_73ae098bb7c2_79 : Rule :=
  ⟨"开展数据处理活动，应当履行以下义务，保障数据安全", .must, "依照法律、法规的规定，建立健全全流程数据安全管理制度和技术保护机制", "组织开展数据安全教育培训"⟩
theorem rule_73ae098bb7c2_79 (e : Evidence) (i : Position) :
    review check_73ae098bb7c2_79 e i = .fulfilled ↔
    e.applies check_73ae098bb7c2_79 i (words check_73ae098bb7c2_79 i) = .yes ∧
    e.fact check_73ae098bb7c2_79 i (words check_73ae098bb7c2_79 i) = .yes :=
  positive_iff check_73ae098bb7c2_79 e i
example : tests check_73ae098bb7c2_79 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十三条（节选）　本市各级人民政府及其有关部门在履行以下职责时，应当平等对待各类经济组织，不得对民营经济组织进行限制或者设置隐性条件：（一）国民经济和社会发展规划、产业政策的制定与实施；（二）土地、矿产等自然资源开发利用的管理；
按引导语核对前两项的归属
-/
def check_c452535b2b0c_13 : Rule :=
  ⟨"本市各级人民政府及其有关部门在履行以下职责时，应当平等对待各类经济组织，不得对民营经济组织进行限制或者设置隐性条件", .member, "国民经济和社会发展规划、产业政策的制定与实施", "土地、矿产等自然资源开发利用的管理"⟩
theorem rule_c452535b2b0c_13 (e : Evidence) (i : Position) :
    review check_c452535b2b0c_13 e i = .listed ↔
    e.applies check_c452535b2b0c_13 i (words check_c452535b2b0c_13 i) = .yes ∧
    e.fact check_c452535b2b0c_13 i (words check_c452535b2b0c_13 i) = .yes :=
  positive_iff check_c452535b2b0c_13 e i
example : tests check_c452535b2b0c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第八条（节选）　刑事案件的犯罪嫌疑人、被告人属于下列人员之一，没有委托辩护人的，人民法院、人民检察院、公安机关应当通知法律援助机构指派律师担任辩护人：（一）未成年人；（二）视力、听力、言语残疾人；
按引导语核对前两项的归属
-/
def check_3d46e120560d_8 : Rule :=
  ⟨"刑事案件的犯罪嫌疑人、被告人属于下列人员之一，没有委托辩护人的，人民法院、人民检察院、公安机关应当通知法律援助机构指派律师担任辩护人", .member, "未成年人", "视力、听力、言语残疾人"⟩
theorem rule_3d46e120560d_8 (e : Evidence) (i : Position) :
    review check_3d46e120560d_8 e i = .listed ↔
    e.applies check_3d46e120560d_8 i (words check_3d46e120560d_8 i) = .yes ∧
    e.fact check_3d46e120560d_8 i (words check_3d46e120560d_8 i) = .yes :=
  positive_iff check_3d46e120560d_8 e i
example : tests check_3d46e120560d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十条（节选）　市和区人民政府应当履行下列消防工作职责：（一）建立消防工作联席会议制度，研究并协调解决消防工作重大问题；（二）对本级政府有关部门履行消防安全职责的情况进行监督检查；
按引导语核对前两项义务
-/
def check_7fa2c991aff9_10 : Rule :=
  ⟨"市和区人民政府应当履行下列消防工作职责", .must, "建立消防工作联席会议制度，研究并协调解决消防工作重大问题", "对本级政府有关部门履行消防安全职责的情况进行监督检查"⟩
theorem rule_7fa2c991aff9_10 (e : Evidence) (i : Position) :
    review check_7fa2c991aff9_10 e i = .fulfilled ↔
    e.applies check_7fa2c991aff9_10 i (words check_7fa2c991aff9_10 i) = .yes ∧
    e.fact check_7fa2c991aff9_10 i (words check_7fa2c991aff9_10 i) = .yes :=
  positive_iff check_7fa2c991aff9_10 e i
example : tests check_7fa2c991aff9_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第二条（节选）　本市行政区域内旅馆业等特种行业和下列采取特定管理措施的公共场所治安管理相关工作，适用本条例：（一）营业性棋牌室；（二）提供歌舞娱乐服务的酒吧；
按引导语核对前两项的归属
-/
def check_645beb1a974f_2 : Rule :=
  ⟨"本市行政区域内旅馆业等特种行业和下列采取特定管理措施的公共场所治安管理相关工作，适用本条例", .member, "营业性棋牌室", "提供歌舞娱乐服务的酒吧"⟩
theorem rule_645beb1a974f_2 (e : Evidence) (i : Position) :
    review check_645beb1a974f_2 e i = .listed ↔
    e.applies check_645beb1a974f_2 i (words check_645beb1a974f_2 i) = .yes ∧
    e.fact check_645beb1a974f_2 i (words check_645beb1a974f_2 i) = .yes :=
  positive_iff check_645beb1a974f_2 e i
example : tests check_645beb1a974f_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十条（节选）　对下列单位和个人，市或者区人民政府和红十字会给予表彰奖励：（一）无偿献血累计一千毫升以上的个人；（二）连续三年超额完成年度献血计划的单位；
按引导语核对前两项的归属
-/
def check_467b73f31d73_30 : Rule :=
  ⟨"对下列单位和个人，市或者区人民政府和红十字会给予表彰奖励", .member, "无偿献血累计一千毫升以上的个人", "连续三年超额完成年度献血计划的单位"⟩
theorem rule_467b73f31d73_30 (e : Evidence) (i : Position) :
    review check_467b73f31d73_30 e i = .listed ↔
    e.applies check_467b73f31d73_30 i (words check_467b73f31d73_30 i) = .yes ∧
    e.fact check_467b73f31d73_30 i (words check_467b73f31d73_30 i) = .yes :=
  positive_iff check_467b73f31d73_30 e i
example : tests check_467b73f31d73_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十条（节选）　收集、运输单位应当执行行业规范和操作规范，并遵守下列规定：（一）使用专用车辆、船舶分类运输生活垃圾；专用车辆、船舶应当清晰标示所运输生活垃圾的类别，实行密闭运输，并安装在线监测系统。（二）不得将已分类投放的生活垃圾混合收集、运输，不得将危险废物、工业固体废物、建筑垃圾等混入生活垃圾。
按引导语核对前两项的归属
-/
def check_247de5fb2342_30 : Rule :=
  ⟨"收集、运输单位应当执行行业规范和操作规范，并遵守下列规定", .member, "使用专用车辆、船舶分类运输生活垃圾；专用车辆、船舶应当清晰标示所运输生活垃圾的类别，实行密闭运输，并安装在线监测系统", "不得将已分类投放的生活垃圾混合收集、运输，不得将危险废物、工业固体废物、建筑垃圾等混入生活垃圾"⟩
theorem rule_247de5fb2342_30 (e : Evidence) (i : Position) :
    review check_247de5fb2342_30 e i = .listed ↔
    e.applies check_247de5fb2342_30 i (words check_247de5fb2342_30 i) = .yes ∧
    e.fact check_247de5fb2342_30 i (words check_247de5fb2342_30 i) = .yes :=
  positive_iff check_247de5fb2342_30 e i
example : tests check_247de5fb2342_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十条（节选）　对违反法定义务和约定义务的失信主体，行政机关在法定权限范围内就相关联的事项可以采取以下惩戒措施：（一）在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等简化程序;（二）在财政资金资助等政策扶持中，作相应限制;
按引导语核对前两项的归属
-/
def check_a75a1106ebe2_30 : Rule :=
  ⟨"对违反法定义务和约定义务的失信主体，行政机关在法定权限范围内就相关联的事项可以采取以下惩戒措施", .member, "在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等简化程序", "在财政资金资助等政策扶持中，作相应限制"⟩
theorem rule_a75a1106ebe2_30 (e : Evidence) (i : Position) :
    review check_a75a1106ebe2_30 e i = .listed ↔
    e.applies check_a75a1106ebe2_30 i (words check_a75a1106ebe2_30 i) = .yes ∧
    e.fact check_a75a1106ebe2_30 i (words check_a75a1106ebe2_30 i) = .yes :=
  positive_iff check_a75a1106ebe2_30 e i
example : tests check_a75a1106ebe2_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十条（节选）　精神卫生服务内容包括：（一）精神障碍的预防；（二）心理咨询；
按引导语核对前两项的归属
-/
def check_fa1fa3a5574d_10 : Rule :=
  ⟨"精神卫生服务内容包括", .member, "精神障碍的预防", "心理咨询"⟩
theorem rule_fa1fa3a5574d_10 (e : Evidence) (i : Position) :
    review check_fa1fa3a5574d_10 e i = .listed ↔
    e.applies check_fa1fa3a5574d_10 i (words check_fa1fa3a5574d_10 i) = .yes ∧
    e.fact check_fa1fa3a5574d_10 i (words check_fa1fa3a5574d_10 i) = .yes :=
  positive_iff check_fa1fa3a5574d_10 e i
example : tests check_fa1fa3a5574d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十六条（节选）　卫生计生等行政部门有下列情形之一的，由本级人民政府或者上级主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）未组织开展心理危机干预工作的；（二）未将心理咨询机构名单向社会公布的；
按引导语核对前两项的归属
-/
def check_fa1fa3a5574d_66 : Rule :=
  ⟨"卫生计生等行政部门有下列情形之一的，由本级人民政府或者上级主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "未组织开展心理危机干预工作的", "未将心理咨询机构名单向社会公布的"⟩
theorem rule_fa1fa3a5574d_66 (e : Evidence) (i : Position) :
    review check_fa1fa3a5574d_66 e i = .listed ↔
    e.applies check_fa1fa3a5574d_66 i (words check_fa1fa3a5574d_66 i) = .yes ∧
    e.fact check_fa1fa3a5574d_66 i (words check_fa1fa3a5574d_66 i) = .yes :=
  positive_iff check_fa1fa3a5574d_66 e i
example : tests check_fa1fa3a5574d_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十条（节选）　红十字会财产主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_ed8919f13dc8_30 : Rule :=
  ⟨"红十字会财产主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_ed8919f13dc8_30 (e : Evidence) (i : Position) :
    review check_ed8919f13dc8_30 e i = .listed ↔
    e.applies check_ed8919f13dc8_30 i (words check_ed8919f13dc8_30 i) = .yes ∧
    e.fact check_ed8919f13dc8_30 i (words check_ed8919f13dc8_30 i) = .yes :=
  positive_iff check_ed8919f13dc8_30 e i
example : tests check_ed8919f13dc8_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十八条（节选）　职工代表的义务：（一）学习、宣传有关法律法规和政策，提高自身素质，增强参与民主管理的能力，做好本职工作；（二）联系选区职工，听取职工的意见和建议，表达职工的意愿和要求；
按引导语核对前两项的归属
-/
def check_2e3e8cbd58a1_18 : Rule :=
  ⟨"职工代表的义务", .member, "学习、宣传有关法律法规和政策，提高自身素质，增强参与民主管理的能力，做好本职工作", "联系选区职工，听取职工的意见和建议，表达职工的意愿和要求"⟩
theorem rule_2e3e8cbd58a1_18 (e : Evidence) (i : Position) :
    review check_2e3e8cbd58a1_18 e i = .listed ↔
    e.applies check_2e3e8cbd58a1_18 i (words check_2e3e8cbd58a1_18 i) = .yes ∧
    e.fact check_2e3e8cbd58a1_18 i (words check_2e3e8cbd58a1_18 i) = .yes :=
  positive_iff check_2e3e8cbd58a1_18 e i
example : tests check_2e3e8cbd58a1_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十一条（节选）　从事船舶污染物接收、转运、处置的单位应当符合国家和本市规定的要求，并遵守下列规定：（一）建立相应的防污染管理制度；（二）组织本单位相关作业人员进行岗位培训；
按引导语核对前两项义务
-/
def check_9a97b3fe4cc8_11 : Rule :=
  ⟨"从事船舶污染物接收、转运、处置的单位应当符合国家和本市规定的要求，并遵守下列规定", .must, "建立相应的防污染管理制度", "组织本单位相关作业人员进行岗位培训"⟩
theorem rule_9a97b3fe4cc8_11 (e : Evidence) (i : Position) :
    review check_9a97b3fe4cc8_11 e i = .fulfilled ↔
    e.applies check_9a97b3fe4cc8_11 i (words check_9a97b3fe4cc8_11 i) = .yes ∧
    e.fact check_9a97b3fe4cc8_11 i (words check_9a97b3fe4cc8_11 i) = .yes :=
  positive_iff check_9a97b3fe4cc8_11 e i
example : tests check_9a97b3fe4cc8_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十条（节选）　行业协会商会可以结合自身实际，通过开展以下活动，履行社会责任：（一）参与乡村振兴、东西部协作和对口支援、对口合作等工作，服务共建“一带一路”高质量发展等国家战略；（二）参与社区治理和民生改善，组织会员开展社区服务、公益慈善、志愿服务等活动；
按引导语核对前两项的归属
-/
def check_3795c534d58a_30 : Rule :=
  ⟨"行业协会商会可以结合自身实际，通过开展以下活动，履行社会责任", .member, "参与乡村振兴、东西部协作和对口支援、对口合作等工作，服务共建“一带一路”高质量发展等国家战略", "参与社区治理和民生改善，组织会员开展社区服务、公益慈善、志愿服务等活动"⟩
theorem rule_3795c534d58a_30 (e : Evidence) (i : Position) :
    review check_3795c534d58a_30 e i = .listed ↔
    e.applies check_3795c534d58a_30 i (words check_3795c534d58a_30 i) = .yes ∧
    e.fact check_3795c534d58a_30 i (words check_3795c534d58a_30 i) = .yes :=
  positive_iff check_3795c534d58a_30 e i
example : tests check_3795c534d58a_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第三十三条（节选）　违反本条例第十七条第四款规定，计量检定人员有下列行为之一的，给予处分；构成犯罪的，依法追究刑事责任：（一）伪造检定数据的；（二）出具错误数据，给送检一方造成损失的；
按引导语核对前两项的归属
-/
def check_65e3201e740e_33 : Rule :=
  ⟨"违反本条例第十七条第四款规定，计量检定人员有下列行为之一的，给予处分；构成犯罪的，依法追究刑事责任", .member, "伪造检定数据的", "出具错误数据，给送检一方造成损失的"⟩
theorem rule_65e3201e740e_33 (e : Evidence) (i : Position) :
    review check_65e3201e740e_33 e i = .listed ↔
    e.applies check_65e3201e740e_33 i (words check_65e3201e740e_33 i) = .yes ∧
    e.fact check_65e3201e740e_33 i (words check_65e3201e740e_33 i) = .yes :=
  positive_iff check_65e3201e740e_33 e i
example : tests check_65e3201e740e_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五十四条（节选）　市交通行政管理部门以及其他有关行政管理部门的工作人员有下列行为之一的，由其所在单位或者上级主管部门依法给予警告、记过或者记大过处分；情节严重的，给予降级、撤职或者开除处分：（一）未依照本条例规定组织轨道交通安全评估的；（二）违法实施轨道交通安全保护区作业许可的；
按引导语核对前两项的归属
-/
def check_a0188ff8101d_54 : Rule :=
  ⟨"市交通行政管理部门以及其他有关行政管理部门的工作人员有下列行为之一的，由其所在单位或者上级主管部门依法给予警告、记过或者记大过处分；情节严重的，给予降级、撤职或者开除处分", .member, "未依照本条例规定组织轨道交通安全评估的", "违法实施轨道交通安全保护区作业许可的"⟩
theorem rule_a0188ff8101d_54 (e : Evidence) (i : Position) :
    review check_a0188ff8101d_54 e i = .listed ↔
    e.applies check_a0188ff8101d_54 i (words check_a0188ff8101d_54 i) = .yes ∧
    e.fact check_a0188ff8101d_54 i (words check_a0188ff8101d_54 i) = .yes :=
  positive_iff check_a0188ff8101d_54 e i
example : tests check_a0188ff8101d_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十九条（节选）　下列车辆，可以上本市道路行驶：（一）经注册登记的机动车，但全挂车、三轮汽车、轻便三轮摩托车、普通正三轮摩托车以及外省市号牌低速货车除外；（二）按照本市有关规定注册登记的非机动车；
按引导语核对前两项的归属
-/
def check_6554fedcb342_29 : Rule :=
  ⟨"下列车辆，可以上本市道路行驶", .member, "经注册登记的机动车，但全挂车、三轮汽车、轻便三轮摩托车、普通正三轮摩托车以及外省市号牌低速货车除外", "按照本市有关规定注册登记的非机动车"⟩
theorem rule_6554fedcb342_29 (e : Evidence) (i : Position) :
    review check_6554fedcb342_29 e i = .listed ↔
    e.applies check_6554fedcb342_29 i (words check_6554fedcb342_29 i) = .yes ∧
    e.fact check_6554fedcb342_29 i (words check_6554fedcb342_29 i) = .yes :=
  positive_iff check_6554fedcb342_29 e i
example : tests check_6554fedcb342_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十三条（节选）　公交专用道在规定时段内供公共汽（电）车专用行驶，其他车辆不得驶入，但下列车辆可以借用公交专用道行驶：（一）执行紧急任务的特种车辆；（二）实施清障施救作业的车辆；
按引导语核对前两项的归属
-/
def check_6554fedcb342_33 : Rule :=
  ⟨"公交专用道在规定时段内供公共汽（电）车专用行驶，其他车辆不得驶入，但下列车辆可以借用公交专用道行驶", .member, "执行紧急任务的特种车辆", "实施清障施救作业的车辆"⟩
theorem rule_6554fedcb342_33 (e : Evidence) (i : Position) :
    review check_6554fedcb342_33 e i = .listed ↔
    e.applies check_6554fedcb342_33 i (words check_6554fedcb342_33 i) = .yes ∧
    e.fact check_6554fedcb342_33 i (words check_6554fedcb342_33 i) = .yes :=
  positive_iff check_6554fedcb342_33 e i
example : tests check_6554fedcb342_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十三条（节选）　禁止经营有下列内容的音像制品：（一）危害国家统一、主权和领土完整的；（二）煽动民族分裂、破坏民族团结的；
按引导语核对前两项禁止事项
-/
def check_1b77d9107148_13 : Rule :=
  ⟨"禁止经营有下列内容的音像制品", .ban, "危害国家统一、主权和领土完整的", "煽动民族分裂、破坏民族团结的"⟩
theorem rule_1b77d9107148_13 (e : Evidence) (i : Position) :
    review check_1b77d9107148_13 e i = .prohibited ↔
    e.applies check_1b77d9107148_13 i (words check_1b77d9107148_13 i) = .yes ∧
    e.fact check_1b77d9107148_13 i (words check_1b77d9107148_13 i) = .yes :=
  positive_iff check_1b77d9107148_13 e i
example : tests check_1b77d9107148_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十条（节选）　未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟、饮酒；（二）多次旷课、逃学；
按引导语核对前两项的归属
-/
def check_861079669184_30 : Rule :=
  ⟨"未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为", .member, "吸烟、饮酒", "多次旷课、逃学"⟩
theorem rule_861079669184_30 (e : Evidence) (i : Position) :
    review check_861079669184_30 e i = .listed ↔
    e.applies check_861079669184_30 i (words check_861079669184_30 i) = .yes ∧
    e.fact check_861079669184_30 i (words check_861079669184_30 i) = .yes :=
  positive_iff check_861079669184_30 e i
example : tests check_861079669184_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十六条（节选）　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定将其送入专门学校接受专门教育：（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；（二）多次实施严重危害社会的行为；
按引导语核对前两项的归属
-/
def check_861079669184_46 : Rule :=
  ⟨"未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定将其送入专门学校接受专门教育", .member, "实施严重危害社会的行为，情节恶劣或者造成严重后果", "多次实施严重危害社会的行为"⟩
theorem rule_861079669184_46 (e : Evidence) (i : Position) :
    review check_861079669184_46 e i = .listed ↔
    e.applies check_861079669184_46 i (words check_861079669184_46 i) = .yes ∧
    e.fact check_861079669184_46 i (words check_861079669184_46 i) = .yes :=
  positive_iff check_861079669184_46 e i
example : tests check_861079669184_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十三条（节选）　食品生产经营者采购食品、食品添加剂、食品相关产品，应当查验供货者的相关许可证件，不得向下列生产经营者采购食品、食品添加剂、食品相关产品用于生产经营：（一）未依法取得相关许可证件或者相关许可证件超过有效期限的生产经营者；（二）超出许可类别和经营项目从事生产经营活动的生产经营者。
按引导语核对前两项的归属
-/
def check_aabc3adf7d85_23 : Rule :=
  ⟨"食品生产经营者采购食品、食品添加剂、食品相关产品，应当查验供货者的相关许可证件，不得向下列生产经营者采购食品、食品添加剂、食品相关产品用于生产经营", .member, "未依法取得相关许可证件或者相关许可证件超过有效期限的生产经营者", "超出许可类别和经营项目从事生产经营活动的生产经营者"⟩
theorem rule_aabc3adf7d85_23 (e : Evidence) (i : Position) :
    review check_aabc3adf7d85_23 e i = .listed ↔
    e.applies check_aabc3adf7d85_23 i (words check_aabc3adf7d85_23 i) = .yes ∧
    e.fact check_aabc3adf7d85_23 i (words check_aabc3adf7d85_23 i) = .yes :=
  positive_iff check_aabc3adf7d85_23 e i
example : tests check_aabc3adf7d85_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第六十一条（节选）　食品生产加工小作坊的生产加工活动，应当符合食品安全地方标准，并遵循下列要求：（一）从业人员持有有效健康证明；（二）使用的食品原料、食品添加剂、食品相关产品应当符合食品安全标准；
按引导语核对前两项义务
-/
def check_aabc3adf7d85_61 : Rule :=
  ⟨"食品生产加工小作坊的生产加工活动，应当符合食品安全地方标准，并遵循下列要求", .must, "从业人员持有有效健康证明", "使用的食品原料、食品添加剂、食品相关产品应当符合食品安全标准"⟩
theorem rule_aabc3adf7d85_61 (e : Evidence) (i : Position) :
    review check_aabc3adf7d85_61 e i = .fulfilled ↔
    e.applies check_aabc3adf7d85_61 i (words check_aabc3adf7d85_61 i) = .yes ∧
    e.fact check_aabc3adf7d85_61 i (words check_aabc3adf7d85_61 i) = .yes :=
  positive_iff check_aabc3adf7d85_61 e i
example : tests check_aabc3adf7d85_61 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百一十二条（节选）　食品经营者履行了《食品安全法》等法律、法规规定的进货查验等义务，并有下列证据证明其不知道所采购的食品不符合食品安全标准，且能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品；造成人身、财产或者其他损害的，依法承担赔偿责任：（一）进货渠道合法，提供的食品生产经营许可证、合格证明、销售票据等真实、有效；（二）采购与收货记录、入库检查验收记录真实完整；
按引导语核对前两项的归属
-/
def check_aabc3adf7d85_112 : Rule :=
  ⟨"食品经营者履行了《食品安全法》等法律、法规规定的进货查验等义务，并有下列证据证明其不知道所采购的食品不符合食品安全标准，且能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品；造成人身、财产或者其他损害的，依法承担赔偿责任", .member, "进货渠道合法，提供的食品生产经营许可证、合格证明、销售票据等真实、有效", "采购与收货记录、入库检查验收记录真实完整"⟩
theorem rule_aabc3adf7d85_112 (e : Evidence) (i : Position) :
    review check_aabc3adf7d85_112 e i = .listed ↔
    e.applies check_aabc3adf7d85_112 i (words check_aabc3adf7d85_112 i) = .yes ∧
    e.fact check_aabc3adf7d85_112 i (words check_aabc3adf7d85_112 i) = .yes :=
  positive_iff check_aabc3adf7d85_112 e i
example : tests check_aabc3adf7d85_112 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十一条（节选）　在饮用水水源一级保护区内，禁止下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）网箱养殖、旅游、游泳、垂钓；
按引导语核对前两项禁止事项
-/
def check_7cffcf441d6c_11 : Rule :=
  ⟨"在饮用水水源一级保护区内，禁止下列活动", .ban, "新建、改建、扩建与供水设施和保护水源无关的建设项目", "网箱养殖、旅游、游泳、垂钓"⟩
theorem rule_7cffcf441d6c_11 (e : Evidence) (i : Position) :
    review check_7cffcf441d6c_11 e i = .prohibited ↔
    e.applies check_7cffcf441d6c_11 i (words check_7cffcf441d6c_11 i) = .yes ∧
    e.fact check_7cffcf441d6c_11 i (words check_7cffcf441d6c_11 i) = .yes :=
  positive_iff check_7cffcf441d6c_11 e i
example : tests check_7cffcf441d6c_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
