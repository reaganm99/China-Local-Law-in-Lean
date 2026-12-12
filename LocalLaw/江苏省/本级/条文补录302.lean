import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文
第十四条　社会用字的书写、印刷、制作应当符合下列要求：
（一）横行的排列由左至右、由上而下，竖行的排列由上至下、由右向左；
（二）在公共场所和公共设施以及企业的名称、招牌，产品的包装、说明和广告中使用汉语拼音的，应当正确、规范并与汉字同时使用，不得单独使用汉语拼音；
（三）广告牌和面向公众的指示牌、标志牌、名称牌、招牌、公告牌等使用中文并同时使用外文的，上为中文，下为外文，竖行排列右为中文，左为外文，不得单独使用外文。
公共场所的手书招牌提倡使用规范汉字。
分项义务 · 「社会用字的书写、印刷、制作应当符合下列要求：」
-/
def check_19eec91bc319_14 := review .obligation 3
theorem rule_19eec91bc319_14 (xs : List Item) :
    check_19eec91bc319_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_19eec91bc319_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_19eec91bc319_14 (List.replicate 3 .yes) = .clear := by decide
example : check_19eec91bc319_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_19eec91bc319_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第二十一条　村民小组组长在村民委员会指导下开展工作，履行下列职责：
（一）负责召集村民小组会议；
（二）组织本村民小组村民执行村民会议、村民代表会议和村民小组会议的决定；
（三）协助村民委员会办理公共事务和兴办公益事业；
（四）收集并向村民委员会反映本村民小组村民的意见、建议；
（五）办理本村民小组生产生活服务等相关事项。
分项义务 · 「村民小组组长在村民委员会指导下开展工作，履行下列职责：」
-/
def check_390bd60ff713_21 := review .obligation 5
theorem rule_390bd60ff713_21 (xs : List Item) :
    check_390bd60ff713_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_390bd60ff713_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_390bd60ff713_21 (List.replicate 5 .yes) = .clear := by decide
example : check_390bd60ff713_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_390bd60ff713_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文
第二条　在本省行政区域内从事母婴保健服务及其监督管理活动，适用本办法。
地域和事项 · 「在本省行政区域内从事母婴保健服务及其监督管理活动，适用本办法。」
-/
def domain_74545fd0383b_2 : Domain := ⟨"江苏省", "", "从事母婴保健服务及其监督管理活动", false⟩
def check_74545fd0383b_2 := route domain_74545fd0383b_2
theorem rule_74545fd0383b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74545fd0383b_2 p c fact other = .included ↔ territory domain_74545fd0383b_2 p c ∧
    fact domain_74545fd0383b_2.subject = .yes ∧ (domain_74545fd0383b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74545fd0383b_2 p c fact other
example : check_74545fd0383b_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_74545fd0383b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74545fd0383b_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文
第二条　本省行政区域内促进家庭农场发展的扶持、指导、服务、规范等活动，适用本条例。
本条例所称家庭农场，是指以家庭为基本经营单元，从事农业适度规模经营，以农业生产经营收入为家庭重要收入来源的新型农业经营主体。
地域和事项 · 「本省行政区域内促进家庭农场发展的扶持、指导、服务、规范等活动，适用本条例。」
-/
def domain_6974c5038d16_2 : Domain := ⟨"江苏省", "", "促进家庭农场发展的扶持、指导、服务、规范等活动", false⟩
def check_6974c5038d16_2 := route domain_6974c5038d16_2
theorem rule_6974c5038d16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6974c5038d16_2 p c fact other = .included ↔ territory domain_6974c5038d16_2 p c ∧
    fact domain_6974c5038d16_2.subject = .yes ∧ (domain_6974c5038d16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6974c5038d16_2 p c fact other
example : check_6974c5038d16_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_6974c5038d16_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6974c5038d16_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文
第三十八条　家庭农场应当遵守农村土地用途管制、耕地保护、农田水利管理、生态环境保护、农产品质量安全管理、植物新品种权保护等相关规定，不得有下列行为：
（一）擅自将流转经营土地再流转给第三方；
（二）损害农田水利、林网等基础设施；
（三）从事掠夺性经营，损害土地、其他农业资源和生态环境；
（四）擅自改变流转经营土地的农业用途；
（五）采取弄虚作假、隐瞒真实情况等手段，套取政府扶持项目和资金；
（六）违反法律、法规的其他行为。
家庭农场有前款所列行为的，依法承担法律责任；三年内不得评定为示范家庭农场，已经被评定为示范家庭农场的，取消其示范家庭农场称号。
分项禁止 · 「家庭农场应当遵守农村土地用途管制、耕地保护、农田水利管理、生态环境保护、农产品质量安全管理、植物新品种权保护等相关规定，不得有下列行为：」
-/
def check_6974c5038d16_38 := review .prohibition 6
theorem rule_6974c5038d16_38 (xs : List Item) :
    check_6974c5038d16_38 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6974c5038d16_38 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6974c5038d16_38 (List.replicate 6 .no) = .clear := by decide
example : check_6974c5038d16_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_6974c5038d16_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文
第二条　本省行政区域内家庭教育的实施、指导和服务等活动，适用本条例。
地域和事项 · 「本省行政区域内家庭教育的实施、指导和服务等活动，适用本条例。」
-/
def domain_fe8beeab724c_2 : Domain := ⟨"江苏省", "", "家庭教育的实施、指导和服务等活动", false⟩
def check_fe8beeab724c_2 := route domain_fe8beeab724c_2
theorem rule_fe8beeab724c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe8beeab724c_2 p c fact other = .included ↔ territory domain_fe8beeab724c_2 p c ∧
    fact domain_fe8beeab724c_2.subject = .yes ∧ (domain_fe8beeab724c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe8beeab724c_2 p c fact other
example : check_fe8beeab724c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_fe8beeab724c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe8beeab724c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文
第十三条　父母应当与未成年子女共同生活，实施家庭教育。
父母确因外出务工或者其他原因无法与未成年子女共同生活，不能履行监护职责的，应当委托有监护能力的其他成年人代为监护，委托时应当听取未成年人的意见并做好心理疏导。代为监护的人应当按照委托要求抚养教育未成年人。
委托他人代为监护的，父母还应当履行下列义务：
（一）及时将委托监护情况、外出地点和联系方式等信息告知未成年子女住所地的村民委员会或者居民委员会和就读学校；
（二）与未成年子女住所地的村民委员会或者居民委员会、就读学校、代为监护的人保持经常联系和交流，了解未成年子女生活、学习和身心状况；
（三）与未成年子女保持日常沟通联系，经常与未成年子女团聚。
分项义务 · 「委托他人代为监护的，父母还应当履行下列义务：」
-/
def check_fe8beeab724c_13 := review .obligation 3
theorem rule_fe8beeab724c_13 (xs : List Item) :
    check_fe8beeab724c_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fe8beeab724c_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fe8beeab724c_13 (List.replicate 3 .yes) = .clear := by decide
example : check_fe8beeab724c_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_fe8beeab724c_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文
第二十一条　教育部门应当履行下列职责：
（一）推进学校的家庭教育指导工作，督促幼儿园、中小学、中等职业学校组建家长学校；
（二）将家庭教育指导纳入教师和教育管理人员培训计划，推动高等教育机构加强家庭教育专业学科建设和科学研究，培养家庭教育指导专门人才；
（三）根据省家庭教育指导大纲和不同年龄段未成年人身心发展特点，确定重点内容，组织编写家庭教育指导读本；
（四）将学校的家庭教育指导工作纳入教育督导范围，依法实施教育督导。
分项义务 · 「教育部门应当履行下列职责：」
-/
def check_fe8beeab724c_21 := review .obligation 4
theorem rule_fe8beeab724c_21 (xs : List Item) :
    check_fe8beeab724c_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fe8beeab724c_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fe8beeab724c_21 (List.replicate 4 .yes) = .clear := by decide
example : check_fe8beeab724c_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe8beeab724c_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文
第二条　本省行政区域内就业促进及其相关服务管理活动，适用本条例。
地域和事项 · 「本省行政区域内就业促进及其相关服务管理活动，适用本条例。」
-/
def domain_496d2491ef89_2 : Domain := ⟨"江苏省", "", "就业促进及其相关服务管理活动", false⟩
def check_496d2491ef89_2 := route domain_496d2491ef89_2
theorem rule_496d2491ef89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_496d2491ef89_2 p c fact other = .included ↔ territory domain_496d2491ef89_2 p c ∧
    fact domain_496d2491ef89_2.subject = .yes ∧ (domain_496d2491ef89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_496d2491ef89_2 p c fact other
example : check_496d2491ef89_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_496d2491ef89_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_496d2491ef89_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文
第九条　地方各级总工会、产业（行业）工会、区域工会的劳动法律监督委员会履行下列职责：
（一）对用人单位遵守劳动法律法规的情况进行监督；
（二）对用人单位违反劳动法律法规、侵害劳动者合法权益的行为组织调查，向同级工会提出处理建议；
（三）向同级工会和上级工会劳动法律监督组织报告用人单位违反劳动法律法规的重要情况；
（四）参与本区域、本产业（行业）内劳动关系重大问题的调查；
（五）办理上级工会劳动法律监督组织交办的事项，指导和支持下级工会劳动法律监督组织开展工作。
分项义务 · 「地方各级总工会、产业（行业）工会、区域工会的劳动法律监督委员会履行下列职责：」
-/
def check_9ceba6c05c3d_9 := review .obligation 5
theorem rule_9ceba6c05c3d_9 (xs : List Item) :
    check_9ceba6c05c3d_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ceba6c05c3d_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ceba6c05c3d_9 (List.replicate 5 .yes) = .clear := by decide
example : check_9ceba6c05c3d_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ceba6c05c3d_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文
第十条　基层工会劳动法律监督委员会履行下列职责：
（一）开展劳动法律法规宣传，对所在单位遵守劳动法律法规的情况进行监督；
（二）接受对所在单位违反劳动法律法规行为的情况反映，进行调查，向同级工会提出处理建议；
（三）向同级工会和上级工会劳动法律监督组织报告所在单位违反劳动法律法规的重要情况；
（四）办理上级工会劳动法律监督组织交办的事项。
不设立劳动法律监督委员会的，由劳动法律监督员履行前款规定的职责。
分项义务 · 「基层工会劳动法律监督委员会履行下列职责：」
-/
def check_9ceba6c05c3d_10 := review .obligation 4
theorem rule_9ceba6c05c3d_10 (xs : List Item) :
    check_9ceba6c05c3d_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ceba6c05c3d_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ceba6c05c3d_10 (List.replicate 4 .yes) = .clear := by decide
example : check_9ceba6c05c3d_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ceba6c05c3d_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第七条　工资分配制度应当包括下列内容：
（一）各岗位的工资分配办法；
（二）工资正常增长分配办法；
（三）奖金分配办法；
（四）津贴、补贴分配办法；
（五）患病、休假等特殊情况下的工资分配办法。
分项义务 · 「工资分配制度应当包括下列内容：」
-/
def check_3a48a7636af6_7 := review .obligation 5
theorem rule_3a48a7636af6_7 (xs : List Item) :
    check_3a48a7636af6_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3a48a7636af6_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3a48a7636af6_7 (List.replicate 5 .yes) = .clear := by decide
example : check_3a48a7636af6_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_3a48a7636af6_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文
第三条　人大街道工委履行下列职责：
（一）协助常务委员会保证宪法、法律、法规和人民代表大会及其常务委员会的决议、决定在街道辖区内的遵守和执行；
（二）组织街道辖区内的市辖区、不设区的市人民代表大会代表，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，开展视察和专题调研；
（三）为街道辖区内的市辖区、不设区的市人民代表大会代表出席代表大会、参加闭会期间活动提供服务保障，协助代表提出议案与建议、批评、意见，督促街道办事处和有关单位办理代表建议、批评和意见；
（四）联系街道辖区内的人民代表大会代表，组织代表开展联系选民和人民群众活动，反映代表和人民群众的意见建议；
（五）组织街道辖区内的市辖区、不设区的市人民代表大会代表向原选区选民报告履职情况；
（六）法律规定的其他职责。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_123c48696ff8_3 := review .obligation 6
theorem rule_123c48696ff8_3 (xs : List Item) :
    check_123c48696ff8_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_123c48696ff8_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_123c48696ff8_3 (List.replicate 6 .yes) = .clear := by decide
example : check_123c48696ff8_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_123c48696ff8_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第十八条　房地产广告应当符合下列规定：
（一）明示房地产开发建设项目位置的，应当准确、清楚，不得以项目到达某一具体参照物的所需时间来表示距离；
（二）涉及的交通、商业、文化、教育、医疗、体育以及电力、环境卫生等公共设施尚处于规划中的，应当注明；
（三）涉及建筑物本身和环境绿化的尺寸、品质的，应当与实际相一致，尚未建成的，应当与规划设计相一致；
（四）使用建筑设计模型照片或者效果图的，应当注明；
（五）不得利用其他项目的形象、环境作为本项目的效果；
（六）法律、行政法规的其他规定。
分项义务 · 「房地产广告应当符合下列规定：」
-/
def check_48cf6f57df5d_18 := review .obligation 6
theorem rule_48cf6f57df5d_18 (xs : List Item) :
    check_48cf6f57df5d_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_48cf6f57df5d_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_48cf6f57df5d_18 (List.replicate 6 .yes) = .clear := by decide
example : check_48cf6f57df5d_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_48cf6f57df5d_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第四十二条　市场监督管理部门依法履行下列职责：
（一）指导广告业发展；
（二）对广告和广告活动进行监督检查，及时查处违法广告和广告活动；
（三）督促、检查广告经营者、广告发布者建立健全广告承接登记、审核、档案管理制度；
（四）指导广告行业组织开展行业规范、政策咨询等工作；
（五）法律、法规规定的其他职责。
分项义务 · 「市场监督管理部门依法履行下列职责：」
-/
def check_48cf6f57df5d_42 := review .obligation 5
theorem rule_48cf6f57df5d_42 (xs : List Item) :
    check_48cf6f57df5d_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48cf6f57df5d_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48cf6f57df5d_42 (List.replicate 5 .yes) = .clear := by decide
example : check_48cf6f57df5d_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_48cf6f57df5d_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第四十三条　广告审查机关依法履行下列职责：
（一）开展广告审查和复审；
（二）根据市场监督管理部门的要求，对涉嫌虚假的广告进行认定；
（三）法律、法规规定的其他职责。
分项义务 · 「广告审查机关依法履行下列职责：」
-/
def check_48cf6f57df5d_43 := review .obligation 3
theorem rule_48cf6f57df5d_43 (xs : List Item) :
    check_48cf6f57df5d_43 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48cf6f57df5d_43 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48cf6f57df5d_43 (List.replicate 3 .yes) = .clear := by decide
example : check_48cf6f57df5d_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_48cf6f57df5d_43 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第二条　本省行政区域内广播电台、电视台、广播电视站的设立，广播电视传输覆盖网的建设和运营，广播电视节目的制作、播放、传输，信息网络传播视听节目服务和公共视听载体播放视听节目等活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内广播电台、电视台、广播电视站的设立，广播电视传输覆盖网的建设和运营，广播电视节目的制作、播放、传输，信息网络传播视听节目服务和公共视听载体播放视听节目等活动及其监督管理，适用本条例。」
-/
def domain_5d84512d94fc_2 : Domain := ⟨"江苏省", "", "广播电台、电视台、广播电视站的设立，广播电视传输覆盖网的建设和运营，广播电视节目的制作、播放、传输，信息网络传播视听节目服务和公共视听载体播放视听节目等活动及其监督管理", false⟩
def check_5d84512d94fc_2 := route domain_5d84512d94fc_2
theorem rule_5d84512d94fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d84512d94fc_2 p c fact other = .included ↔ territory domain_5d84512d94fc_2 p c ∧
    fact domain_5d84512d94fc_2.subject = .yes ∧ (domain_5d84512d94fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d84512d94fc_2 p c fact other
example : check_5d84512d94fc_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_5d84512d94fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d84512d94fc_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第十二条　发包人不得实施下列行为：
（一）强令承包人、中介服务机构从事损害公共安全、公共利益或者违反工程建设程序和标准、规范、规程的活动；
（二）将工程发包给没有资质证书或者不具有相应资质等级的承包人；
（三）要求承包人以低于发包工程成本的价格承包工程或者要求承包人以垫资、变相垫资或者其他不合理条件承包工程；
（四）将应当招标发包的工程直接发包，或者与承包人串通，进行虚假招标；
（五）泄漏标底或者将投标人的投标文件等有关资料提供给其他投标人；
（六）强令总承包人实施分包，或者限定总承包人将工程发包给指定的分包人；
（七）施工图设计未经审查合格进行施工招标；
（八）未依法办理施工许可手续开工建设；
（九）擅自修改勘察设计文件、图纸；
（十）强行要求承包人购买其指定的生产厂、供应商的产品；
（十一）拖欠工程款项；
（十二）法律、法规禁止实施的其他行为。
分项禁止 · 「发包人不得实施下列行为：」
-/
def check_1c8035c2d78a_12 := review .prohibition 12
theorem rule_1c8035c2d78a_12 (xs : List Item) :
    check_1c8035c2d78a_12 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_1c8035c2d78a_12 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_1c8035c2d78a_12 (List.replicate 12 .no) = .clear := by decide
example : check_1c8035c2d78a_12 (List.replicate 12 .unknown) = .pending := by decide
example : check_1c8035c2d78a_12 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第二十一条　承包人不得实施下列行为：
（一）无资质证书、以欺骗手段取得资质证书或者擅自超越资质等级许可的范围承接工程业务；
（二）以受让、借用、盗用资质证书、图章、图签等方式，使用他人名义承接工程业务；
（三）以转让、出借资质证书或者提供图章、图签等方式，允许他人以自己的名义承接工程业务；
（四）以伪造、涂改、复制资质证书、图章、图签等方式承接工程业务；
（五）串通投标，哄抬或者压低标价，或者采用贿赂、给回扣或者其他好处等影响公平竞争的手段承接工程业务；
（六）不按照原设计图纸、文件施工，偷工减料，或者使用不符合质量标准的建筑材料、建筑构配件和设备；
（七）将工程款挪作他用；
（八）使用未经培训或者考核不合格的技术工种和特殊作业工种的人员；
（九）法律、法规禁止实施的其他行为。
分项禁止 · 「承包人不得实施下列行为：」
-/
def check_1c8035c2d78a_21 := review .prohibition 9
theorem rule_1c8035c2d78a_21 (xs : List Item) :
    check_1c8035c2d78a_21 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1c8035c2d78a_21 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1c8035c2d78a_21 (List.replicate 9 .no) = .clear := by decide
example : check_1c8035c2d78a_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_1c8035c2d78a_21 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第二十四条　工程建设中介服务机构不得实施下列行为：
（一）以他人名义或者允许他人以自己的名义从事中介服务活动；
（二）同时接受发包人和承包人对同一工程项目的有关业务委托；
（三）与发包人或者承包人串通，谋取非法利益；
（四）法律、法规禁止实施的其他行为。
工程建设中介服务机构不得与委托人的相对方有隶属关系或者其他利害关系。
分项禁止 · 「工程建设中介服务机构不得实施下列行为：」
-/
def check_1c8035c2d78a_24 := review .prohibition 4
theorem rule_1c8035c2d78a_24 (xs : List Item) :
    check_1c8035c2d78a_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1c8035c2d78a_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1c8035c2d78a_24 (List.replicate 4 .no) = .clear := by decide
example : check_1c8035c2d78a_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c8035c2d78a_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文
第二条　本省行政区域内开发区的规划建设、管理服务以及相关活动，适用本条例。
本条例所称开发区，包括经国务院批准设立的国家级经济技术开发区、高新技术产业开发区和省人民政府批准设立的省级经济开发区、高新技术产业开发区。
地域和事项 · 「本省行政区域内开发区的规划建设、管理服务以及相关活动，适用本条例。」
-/
def domain_4b9c0512a750_2 : Domain := ⟨"江苏省", "", "开发区的规划建设、管理服务以及相关活动", false⟩
def check_4b9c0512a750_2 := route domain_4b9c0512a750_2
theorem rule_4b9c0512a750_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b9c0512a750_2 p c fact other = .included ↔ territory domain_4b9c0512a750_2 p c ∧
    fact domain_4b9c0512a750_2.subject = .yes ∧ (domain_4b9c0512a750_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b9c0512a750_2 p c fact other
example : check_4b9c0512a750_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b9c0512a750_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b9c0512a750_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文
第十三条　志愿者提供志愿服务，应当履行下列义务：
（一）履行志愿服务承诺；
（二）尊重志愿服务对象的人格尊严，不得损害志愿服务对象的合法权益，不得侵害志愿服务对象的个人隐私；
（三）保守志愿服务中知悉的国家秘密、商业秘密；
（四）不得向志愿服务对象收取或者变相收取报酬；
（五）参与志愿服务组织安排的志愿服务活动时，服从志愿服务组织管理，接受必要的培训；
（六）维护志愿服务组织和志愿者的形象，不得以志愿服务名义从事营利性或者违背公序良俗的活动；
（七）法律、法规和志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者提供志愿服务，应当履行下列义务：」
-/
def check_1baaeea07f40_13 := review .obligation 7
theorem rule_1baaeea07f40_13 (xs : List Item) :
    check_1baaeea07f40_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1baaeea07f40_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1baaeea07f40_13 (List.replicate 7 .yes) = .clear := by decide
example : check_1baaeea07f40_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_1baaeea07f40_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文
第十五条　志愿服务组织应当履行下列职责：
（一）按照章程和宗旨开展志愿服务活动；
（二）建立完善志愿服务工作制度；
（三）负责志愿者招募、注册、考核评价、管理等工作；
（四）为志愿者提供志愿服务所需知识、技能培训和安全教育；
（五）为志愿者开展志愿服务提供必要的条件和保障，维护志愿者的合法权益；
（六）建立志愿服务档案，如实记录志愿服务信息；
（七）根据志愿者需要，无偿、如实、及时出具志愿服务记录证明；
（八）不得侵害志愿者和志愿服务对象的个人隐私；
（九）依法筹集、使用、管理用于志愿服务活动的资金、物资；
（十）法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_1baaeea07f40_15 := review .obligation 10
theorem rule_1baaeea07f40_15 (xs : List Item) :
    check_1baaeea07f40_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1baaeea07f40_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1baaeea07f40_15 (List.replicate 10 .yes) = .clear := by decide
example : check_1baaeea07f40_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_1baaeea07f40_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第二条　本条例适用于本省行政区域内惩治生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供条件和便利，利用假冒伪劣商品提供经营性服务的行为（以下简称打假）。
地域和事项 · 「本条例适用于本省行政区域内惩治生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供条件和便利，利用假冒伪劣商品提供经营性服务的行为（以下简称打假）。」
-/
def domain_afb0a8326d07_2 : Domain := ⟨"江苏省", "", "惩治生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供条件和便利，利用假冒伪劣商品提供经营性服务的行为（以下简称打假）", false⟩
def check_afb0a8326d07_2 := route domain_afb0a8326d07_2
theorem rule_afb0a8326d07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afb0a8326d07_2 p c fact other = .included ↔ territory domain_afb0a8326d07_2 p c ∧
    fact domain_afb0a8326d07_2.subject = .yes ∧ (domain_afb0a8326d07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_afb0a8326d07_2 p c fact other
example : check_afb0a8326d07_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_afb0a8326d07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afb0a8326d07_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第二条　在本省行政区域内进行招标投标活动，适用本条例。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本条例。」
-/
def domain_1f012bf1d8d5_2 : Domain := ⟨"江苏省", "", "进行招标投标活动", false⟩
def check_1f012bf1d8d5_2 := route domain_1f012bf1d8d5_2
theorem rule_1f012bf1d8d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f012bf1d8d5_2 p c fact other = .included ↔ territory domain_1f012bf1d8d5_2 p c ∧
    fact domain_1f012bf1d8d5_2.subject = .yes ∧ (domain_1f012bf1d8d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f012bf1d8d5_2 p c fact other
example : check_1f012bf1d8d5_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f012bf1d8d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f012bf1d8d5_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第三十五条　依法必须进行招标的项目有下列情形之一的，招标人应当分析原因，采取改进措施后依法重新招标：
（一）资格预审合格的申请人不足三个；
（二）在投标截止时间届满时提交投标文件的投标人少于三个；
（三）所有投标均不符合招标文件要求，被评标委员会否决；
（四）有效投标不足三个，评标委员会认为缺乏竞争性，决定否决全部投标。
有前款情形重新招标，投标人仍少于三个的，属于必须审批、核准的工程建设项目，报经原审批、核准部门审批、核准后可以不再进行招标；其他工程建设项目，招标人可以自行决定不再进行招标。国家另有规定的，从其规定。
列举情形之一 · 「依法必须进行招标的项目有下列情形之一的，招标人应当分析原因，采取改进措施后依法重新招标：」
-/
def check_1f012bf1d8d5_35 := review .alternative 4
theorem rule_1f012bf1d8d5_35 (xs : List Item) :
    check_1f012bf1d8d5_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1f012bf1d8d5_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1f012bf1d8d5_35 (List.replicate 4 .no) = .clear := by decide
example : check_1f012bf1d8d5_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_1f012bf1d8d5_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第二条　本省行政区域内收费公路的管理，适用本条例。
本条例所称收费公路，是指符合《中华人民共和国公路法》、国务院《收费公路管理条例》规定，经批准依法收取车辆通行费的公路（含桥梁和隧道），包括政府还贷公路和经营性公路。
政府还贷公路是指县级以上地方人民政府交通运输主管部门利用贷款，或者向企业、个人有偿集资建成的收费公路。
经营性公路是指国内外经济组织投资建成，或者依法受让政府还贷公路收费权的收费公路。
地域和事项 · 「本省行政区域内收费公路的管理，适用本条例。」
-/
def domain_1fe930c4113d_2 : Domain := ⟨"江苏省", "", "收费公路的管理", false⟩
def check_1fe930c4113d_2 := route domain_1fe930c4113d_2
theorem rule_1fe930c4113d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fe930c4113d_2 p c fact other = .included ↔ territory domain_1fe930c4113d_2 p c ∧
    fact domain_1fe930c4113d_2.subject = .yes ∧ (domain_1fe930c4113d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fe930c4113d_2 p c fact other
example : check_1fe930c4113d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_1fe930c4113d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fe930c4113d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第七条　教育督导委员会负责组织开展本行政区域教育督导工作，履行下列职责：
（一）明确教育督导委员会成员单位职责，建立成员单位联络机制和年度履职报告制度；
（二）审定督导细则、工作规程、工作计划和有关评价标准等；
（三）审定督学聘任、考核、奖惩方案；
（四）审议本行政区域教育督导工作重大事项，推动解决教育督导工作中发现的重大问题；
（五）法律、法规规定的其他事项。
分项义务 · 「教育督导委员会负责组织开展本行政区域教育督导工作，履行下列职责：」
-/
def check_762e8b9b192b_7 := review .obligation 5
theorem rule_762e8b9b192b_7 (xs : List Item) :
    check_762e8b9b192b_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_762e8b9b192b_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_762e8b9b192b_7 (List.replicate 5 .yes) = .clear := by decide
example : check_762e8b9b192b_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_762e8b9b192b_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第八条　教育督导委员会办公室负责具体实施本行政区域教育督导工作，履行下列职责：
（一）拟订教育督导细则、工作规程、工作计划和有关评价标准等，经教育督导委员会审定后组织实施；
（二）拟订督学聘任、考核、奖惩方案，经教育督导委员会审定后组织实施；
（三）组织督学培训和教育督导研究、交流等工作；
（四）指导下级教育督导委员会办公室开展督导工作；
（五）完成教育督导委员会交办的其他工作。
分项义务 · 「教育督导委员会办公室负责具体实施本行政区域教育督导工作，履行下列职责：」
-/
def check_762e8b9b192b_8 := review .obligation 5
theorem rule_762e8b9b192b_8 (xs : List Item) :
    check_762e8b9b192b_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_762e8b9b192b_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_762e8b9b192b_8 (List.replicate 5 .yes) = .clear := by decide
example : check_762e8b9b192b_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_762e8b9b192b_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第十二条　督学受教育督导机构的指派实施教育督导。
督学有下列情形之一的，应当回避：
（一）与督导事项有利害关系；
（二）是被督导单位负责人的近亲属；
（三）子女、孙子女、外孙子女在被督导单位就读；
（四）是被督导单位工作人员，或者从被督导单位离职不满三年；
（五）可能影响客观公正实施教育督导的其他情形。
督学本人或者被督导单位发现存在前款规定情形，应当向教育督导机构提出回避申请。教育督导机构收到回避申请或者发现督学存在应当回避情形的，应当决定回避。
列举情形之一 · 「督学有下列情形之一的，应当回避：」
-/
def check_762e8b9b192b_12 := review .alternative 5
theorem rule_762e8b9b192b_12 (xs : List Item) :
    check_762e8b9b192b_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_762e8b9b192b_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_762e8b9b192b_12 (List.replicate 5 .no) = .clear := by decide
example : check_762e8b9b192b_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_762e8b9b192b_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第三十二条　被督导单位有下列情形之一的，教育督导机构应当约谈被督导单位相关负责人：
（一）贯彻教育重大决策部署不坚决、不彻底；
（二）履行教育职责不到位；
（三）办学行为不规范；
（四）教育教学质量明显下降；
（五）校园安全问题多发；
（六）校园卫生主体责任落实不到位；
（七）拒不接受教育督导；
（八）不履行、不完全履行或者不正确履行教育职责的其他情形。
教育督导机构约谈被督导单位相关负责人，应当如实记录，并报送被督导单位所在地党委、政府及其上级主管部门备案。
列举情形之一 · 「被督导单位有下列情形之一的，教育督导机构应当约谈被督导单位相关负责人：」
-/
def check_762e8b9b192b_32 := review .alternative 8
theorem rule_762e8b9b192b_32 (xs : List Item) :
    check_762e8b9b192b_32 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_762e8b9b192b_32 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_762e8b9b192b_32 (List.replicate 8 .no) = .clear := by decide
example : check_762e8b9b192b_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_762e8b9b192b_32 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文
第二条　本省行政区域内促进数字经济发展，以及为数字经济提供支撑保障等相关活动，适用本条例。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进公平与效率更加统一的新经济形态。
地域和事项 · 「本省行政区域内促进数字经济发展，以及为数字经济提供支撑保障等相关活动，适用本条例。」
-/
def domain_fbaa91550a49_2 : Domain := ⟨"江苏省", "", "促进数字经济发展，以及为数字经济提供支撑保障等相关活动", false⟩
def check_fbaa91550a49_2 := route domain_fbaa91550a49_2
theorem rule_fbaa91550a49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fbaa91550a49_2 p c fact other = .included ↔ territory domain_fbaa91550a49_2 p c ∧
    fact domain_fbaa91550a49_2.subject = .yes ∧ (domain_fbaa91550a49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fbaa91550a49_2 p c fact other
example : check_fbaa91550a49_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_fbaa91550a49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fbaa91550a49_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文
第二条　本省行政区域内数据权益保护、资源管理、流通交易、产业发展、开发利用、安全和保障等活动，适用本条例。
地域和事项 · 「本省行政区域内数据权益保护、资源管理、流通交易、产业发展、开发利用、安全和保障等活动，适用本条例。」
-/
def domain_6b8312be9606_2 : Domain := ⟨"江苏省", "", "数据权益保护、资源管理、流通交易、产业发展、开发利用、安全和保障等活动", false⟩
def check_6b8312be9606_2 := route domain_6b8312be9606_2
theorem rule_6b8312be9606_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b8312be9606_2 p c fact other = .included ↔ territory domain_6b8312be9606_2 p c ∧
    fact domain_6b8312be9606_2.subject = .yes ∧ (domain_6b8312be9606_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b8312be9606_2 p c fact other
example : check_6b8312be9606_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b8312be9606_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b8312be9606_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第二条　本省行政区域内文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理，适用本条例。」
-/
def domain_42e7901bd425_2 : Domain := ⟨"江苏省", "", "文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理", false⟩
def check_42e7901bd425_2 := route domain_42e7901bd425_2
theorem rule_42e7901bd425_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42e7901bd425_2 p c fact other = .included ↔ territory domain_42e7901bd425_2 p c ∧
    fact domain_42e7901bd425_2.subject = .yes ∧ (domain_42e7901bd425_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_42e7901bd425_2 p c fact other
example : check_42e7901bd425_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_42e7901bd425_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42e7901bd425_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第二条　本省行政区域内旅游者的旅游活动和旅游的资源保护、规划编制、产业促进、公共服务、经营服务以及相关的监督管理，适用本条例。
地域和事项 · 「本省行政区域内旅游者的旅游活动和旅游的资源保护、规划编制、产业促进、公共服务、经营服务以及相关的监督管理，适用本条例。」
-/
def domain_744ed1c0d3b9_2 : Domain := ⟨"江苏省", "", "旅游者的旅游活动和旅游的资源保护、规划编制、产业促进、公共服务、经营服务以及相关的监督管理", false⟩
def check_744ed1c0d3b9_2 := route domain_744ed1c0d3b9_2
theorem rule_744ed1c0d3b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_744ed1c0d3b9_2 p c fact other = .included ↔ territory domain_744ed1c0d3b9_2 p c ∧
    fact domain_744ed1c0d3b9_2.subject = .yes ∧ (domain_744ed1c0d3b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_744ed1c0d3b9_2 p c fact other
example : check_744ed1c0d3b9_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_744ed1c0d3b9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_744ed1c0d3b9_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第四十条　旅游经营者在旅游经营活动中应当履行下列义务：
（一）遵守法律、法规，依照国家标准和行业标准提供规范化的旅游服务；
（二）遵循自愿、平等、公平、诚实信用原则，按照合同约定履行义务；
（三）保护旅游资源和旅游环境；
（四）对旅游从业人员进行法律法规、职业道德、执业规范、业务技能和安全防范培训；
（五）建立并落实旅游安全责任制度，保障旅游者的人身、财产安全；
（六）接受有关行政管理部门的监督管理；
（七）法律、法规规定的其他义务。
分项义务 · 「旅游经营者在旅游经营活动中应当履行下列义务：」
-/
def check_744ed1c0d3b9_40 := review .obligation 7
theorem rule_744ed1c0d3b9_40 (xs : List Item) :
    check_744ed1c0d3b9_40 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_744ed1c0d3b9_40 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_744ed1c0d3b9_40 (List.replicate 7 .yes) = .clear := by decide
example : check_744ed1c0d3b9_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_744ed1c0d3b9_40 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第五十条　旅行社不得以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益。
旅行社为旅游者提供包价旅游服务时，经双方协商一致或者旅游者要求安排购物、另行付费旅游项目的，可以与旅游者订立补充合同，同时应当遵守下列规定：
（一）不得影响其他旅游者行程安排；
（二）不得通过安排购物、另行付费旅游项目获取回扣等不正当利益；
（三）不得向旅游者指定或者推荐不向社会其他公众开放经营的购物场所、另行付费的旅游项目；
（四）事先向旅游者明示约定的购物场所、另行付费的旅游项目的基本信息，同时告知可能存在的风险。
旅游者在与旅行社书面合同约定的购物场所内购买商品，销售者在商品中掺杂、掺假，以假充真，以次充好，以不合格商品冒充合格商品，或者销售失效、变质的商品的，旅游者可以要求旅行社赔偿；旅行社赔偿后，有权向商品销售者追偿。
分项义务 · 「旅行社为旅游者提供包价旅游服务时，经双方协商一致或者旅游者要求安排购物、另行付费旅游项目的，可以与旅游者订立补充合同，同时应当遵守下列规定：」
-/
def check_744ed1c0d3b9_50 := review .obligation 4
theorem rule_744ed1c0d3b9_50 (xs : List Item) :
    check_744ed1c0d3b9_50 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_744ed1c0d3b9_50 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_744ed1c0d3b9_50 (List.replicate 4 .yes) = .clear := by decide
example : check_744ed1c0d3b9_50 (List.replicate 4 .unknown) = .pending := by decide
example : check_744ed1c0d3b9_50 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文
第二十五条　各级未成年人保护委员会应当履行下列职责：
（一）协调、督促和指导有关部门做好未成年人保护工作；
（二）宣传有关未成年人保护的法律、法规和政策，并对其贯彻实施情况进行监督检查；
（三）研究未成年人保护工作的重大问题，并向政府及有关部门提出意见和建议，参与制定和修改未成年人保护的法规、规章和政策；
（四）受理对侵害未成年人合法权益行为的投诉、举报，督促有关部门查处；
（五）联系有关部门为未成年人提供帮助和救助；
（六）表彰和奖励未成年人保护工作成绩突出的组织和个人；
（七）调查研究和协调处理其他有关未成年人保护工作的事项。
分项义务 · 「各级未成年人保护委员会应当履行下列职责：」
-/
def check_46d6ebc11c89_25 := review .obligation 7
theorem rule_46d6ebc11c89_25 (xs : List Item) :
    check_46d6ebc11c89_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_46d6ebc11c89_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_46d6ebc11c89_25 (List.replicate 7 .yes) = .clear := by decide
example : check_46d6ebc11c89_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_46d6ebc11c89_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第二十六条　机动车排放检验机构应当遵守下列规定：
（一）使用经依法检定合格的排放检验设备及配套软件、计量器具，配备符合国家规定要求的专业检验技术人员；
（二）公开检验程序、检验方法、排放限值、收费标准和监督投诉电话；
（三）按照国家和省规定的排放检验方法、技术规范和排放标准进行检验，出具由生态环境主管部门统一编码的排放检验报告；
（四）实时上传排放检验数据、视频监控数据及其他相关管理数据和资料；
（五）建立机动车排放检验档案，按照相关规定期限保存纸质档案、电子档案和检验视频；
（六）如实填写检验信息，按照规定记录机动车及其所有人的相关信息；
（七）在机动车排放测试过程中，不得擅自终止检验活动；
（八）法律、法规、规章、标准、技术规范规定的其他要求。
机动车排放检验机构及其工作人员不得限定或者变相限定送检机动车到其指定的维修企业维修。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_8efdf5b0b9d4_26 := review .obligation 8
theorem rule_8efdf5b0b9d4_26 (xs : List Item) :
    check_8efdf5b0b9d4_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8efdf5b0b9d4_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8efdf5b0b9d4_26 (List.replicate 8 .yes) = .clear := by decide
example : check_8efdf5b0b9d4_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_8efdf5b0b9d4_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第三十一条　汽车排放性能维护（维修）站应当遵守下列规定：
（一）按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准；
（二）与交通运输主管部门联网，如实记录机动车排放达标维修情况，将机动车排放维修信息及时上传到汽车维修电子健康档案系统，并注明是超标排放维护机动车；
（三）建立完整的维修档案，实行档案电子化管理。
汽车排放性能维护（维修）站不得破坏机动车车载排放诊断系统。
分项义务 · 「汽车排放性能维护（维修）站应当遵守下列规定：」
-/
def check_8efdf5b0b9d4_31 := review .obligation 3
theorem rule_8efdf5b0b9d4_31 (xs : List Item) :
    check_8efdf5b0b9d4_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8efdf5b0b9d4_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8efdf5b0b9d4_31 (List.replicate 3 .yes) = .clear := by decide
example : check_8efdf5b0b9d4_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_8efdf5b0b9d4_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第十条　村民选举委员会履行下列职责：
（一）宣传有关法律、法规和政策，告知村民选举事项，咨询、解答选举问题；
（二）制定村具体选举办法，经村民会议或者村民代表会议通过，向乡镇换届选举领导和工作机制报告后在选民登记前公布；
（三）准备候选人提名表、选票和其他相关材料；
（四）提名监票人、发票人、计票人、唱票人、公共代写人等选举工作人员，经村民会议或者村民代表会议通过；
（五）开展选举工作人员培训；
（六）组织选民登记，审查选民资格，公布选民名单、受理申诉，接受和审查委托投票申请，发放选民证、委托投票证；
（七）确定候选人名额，组织有选举权的村民提名候选人，对候选人等资格进行审查，依法确定、公布候选人名单，组织候选人介绍履职设想；
（八）主持召开选举大会，组织投票选举，公布选举结果；
（九）总结选举工作，建立健全选举工作档案；
（十）主持原村民委员会与新一届村民委员会的工作移交；
（十一）依法处理选举工作中的其他事项。
村民选举委员会履行职责从成立之日起至村民委员会完成工作移交时止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_64d5cea611c1_10 := review .obligation 11
theorem rule_64d5cea611c1_10 (xs : List Item) :
    check_64d5cea611c1_10 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_64d5cea611c1_10 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_64d5cea611c1_10 (List.replicate 11 .yes) = .clear := by decide
example : check_64d5cea611c1_10 (List.replicate 11 .unknown) = .pending := by decide
example : check_64d5cea611c1_10 (List.replicate 10 .no) = .wrongCount := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第二十八条　有下列情形之一的，选票无效：
（一）选票所选人数多于应选人数；
（二）选举同一人担任两项以上职位；
（三）书写内容无法辨认或者未按照规定方式填写；
（四）其他应当认定选票无效的情形。
选举工作人员对选票是否有效存在争议的，应当提交村民选举委员会决定。
无效选票计入选票总数。
列举情形之一 · 「有下列情形之一的，选票无效：」
-/
def check_64d5cea611c1_28 := review .alternative 4
theorem rule_64d5cea611c1_28 (xs : List Item) :
    check_64d5cea611c1_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_64d5cea611c1_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_64d5cea611c1_28 (List.replicate 4 .no) = .clear := by decide
example : check_64d5cea611c1_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_64d5cea611c1_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第四十一条　村民委员会成员在任期内有下列情形之一的，其职务自行终止：
（一）死亡；
（二）被判处刑罚；
（三）丧失行为能力；
（四）连续两次民主评议不称职。
村民委员会成员职务自行终止，村民委员会应当及时向全体村民公布，并向乡镇人民政府和县（市、区）基层群众自治指导监督部门备案。
列举情形之一 · 「村民委员会成员在任期内有下列情形之一的，其职务自行终止：」
-/
def check_64d5cea611c1_41 := review .alternative 4
theorem rule_64d5cea611c1_41 (xs : List Item) :
    check_64d5cea611c1_41 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_64d5cea611c1_41 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_64d5cea611c1_41 (List.replicate 4 .no) = .clear := by decide
example : check_64d5cea611c1_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_64d5cea611c1_41 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第三十七条　松材线虫病疫木管理应当遵守国家有关规定。
利用松材线虫病疫木加工板材的企业，应当依法取得国务院林业主管部门松材线虫病疫木加工板材定点加工企业许可。
采取制作纤维板、刨花板等人造板以及制作颗粒燃料、造纸、制炭等方式利用松材线虫病疫木的企业，应当符合下列要求：
（一）具有符合松材线虫病疫木利用要求的生产设施；
（二）工艺流程符合松材线虫病疫木除害处理要求；
（三）设有健全的松材线虫病疫木利用管理措施和制度；
（四）经营场地具有防止松材线虫病疫情传播扩散的设施。
利用松材线虫病疫木的企业应当于每年的十月一日至次年四月二十日前完成松材线虫病疫木利用和相关剩余物集中除害处理工作，省林业主管部门可以根据本省实际情况适当调整期限并予以公告。
除本条规定的利用松材线虫病疫木的企业外，任何单位和个人不得存放、使用松材线虫病疫木。
林业主管部门、检疫防治机构应当对利用松材线虫病疫木活动实施监督检查。
分项义务 · 「采取制作纤维板、刨花板等人造板以及制作颗粒燃料、造纸、制炭等方式利用松材线虫病疫木的企业，应当符合下列要求：」
-/
def check_e69e766c658f_37 := review .obligation 4
theorem rule_e69e766c658f_37 (xs : List Item) :
    check_e69e766c658f_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e69e766c658f_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e69e766c658f_37 (List.replicate 4 .yes) = .clear := by decide
example : check_e69e766c658f_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_e69e766c658f_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_65364a9ef3d4_2 : Domain := ⟨"江苏省", "", "从事档案收集、整理、保护、利用及其监督管理活动", false⟩
def check_65364a9ef3d4_2 := route domain_65364a9ef3d4_2
theorem rule_65364a9ef3d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65364a9ef3d4_2 p c fact other = .included ↔ territory domain_65364a9ef3d4_2 p c ∧
    fact domain_65364a9ef3d4_2.subject = .yes ∧ (domain_65364a9ef3d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65364a9ef3d4_2 p c fact other
example : check_65364a9ef3d4_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_65364a9ef3d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65364a9ef3d4_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文
第六条　省档案主管部门主管全省档案工作，对全省档案事业实行统筹规划、组织协调、监督指导；设区的市、县（市、区）档案主管部门主管本行政区域内的档案工作，并依法进行监督和指导。
县级以上地方档案主管部门依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导本行政区域档案工作，组织监督检查，依法查处档案违法行为；
（四）组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；
（五）法律、法规规定的其他职责。
分项义务 · 「县级以上地方档案主管部门依法履行下列职责：」
-/
def check_65364a9ef3d4_6 := review .obligation 5
theorem rule_65364a9ef3d4_6 (xs : List Item) :
    check_65364a9ef3d4_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65364a9ef3d4_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65364a9ef3d4_6 (List.replicate 5 .yes) = .clear := by decide
example : check_65364a9ef3d4_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_65364a9ef3d4_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_4db926376db4_2 : Domain := ⟨"江苏省", "", "促进民营经济发展工作", false⟩
def check_4db926376db4_2 := route domain_4db926376db4_2
theorem rule_4db926376db4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4db926376db4_2 p c fact other = .included ↔ territory domain_4db926376db4_2 p c ∧
    fact domain_4db926376db4_2.subject = .yes ∧ (domain_4db926376db4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4db926376db4_2 p c fact other
example : check_4db926376db4_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_4db926376db4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4db926376db4_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第二条　在本省行政区域内的通航水域和国家划定的由本省负责搜寻救助的海域开展水上搜寻救助及其相关活动，适用本条例。
本条例所称水上搜寻救助，是指船舶、设施、航空器及其人员在水上遇险，以及从事水上水下作业或者其他活动，造成或者可能造成人员伤亡、水域污染等突发事件时，水上搜救中心组织、协调搜救力量，搜寻救助遇险人员，控制、减轻水域污染等危害的活动。
地域和事项 · 「在本省行政区域内的通航水域和国家划定的由本省负责搜寻救助的海域开展水上搜寻救助及其相关活动，适用本条例。」
-/
def domain_87c1b1e47fd8_2 : Domain := ⟨"江苏省", "", "的通航水域和国家划定的由本省负责搜寻救助的海域开展水上搜寻救助及其相关活动", false⟩
def check_87c1b1e47fd8_2 := route domain_87c1b1e47fd8_2
theorem rule_87c1b1e47fd8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87c1b1e47fd8_2 p c fact other = .included ↔ territory domain_87c1b1e47fd8_2 p c ∧
    fact domain_87c1b1e47fd8_2.subject = .yes ∧ (domain_87c1b1e47fd8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87c1b1e47fd8_2 p c fact other
example : check_87c1b1e47fd8_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_87c1b1e47fd8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87c1b1e47fd8_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第十一条　水上搜救中心应当根据本搜寻救助区域水上搜寻救助工作实际，组织编制水上搜寻救助应急预案，报本级人民政府批准，并报上一级水上搜救中心备案。
水上搜寻救助应急预案应当包括下列内容：
（一）水上搜寻救助应急组织指挥体系及其职责任务；
（二）水上突发事件的预警和预防机制；
（三）水上突发事件的险情分级与上报；
（四）水上突发事件的应急响应和处置；
（五）水上搜寻救助的应急保障；
（六）水上搜寻救助后期处置。
分项义务 · 「水上搜寻救助应急预案应当包括下列内容：」
-/
def check_87c1b1e47fd8_11 := review .obligation 6
theorem rule_87c1b1e47fd8_11 (xs : List Item) :
    check_87c1b1e47fd8_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_87c1b1e47fd8_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_87c1b1e47fd8_11 (List.replicate 6 .yes) = .clear := by decide
example : check_87c1b1e47fd8_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_87c1b1e47fd8_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第十三条　从事专业搜寻救助和被确定为搜寻救助力量的单位，应当遵守下列规定：
（一）配备水上搜寻救助设施、设备，并进行定期维护，保持良好的状态；
（二）配备专职或者兼职的水上搜寻救助人员，并进行水上搜寻救助知识和技能的培训；
（三）配备必要的安全防护装备和器材；
（四）为水上搜寻救助人员办理保险；
（五）将本单位搜寻救助力量的基本情况定期报当地水上搜救中心备案。
用于专业搜寻救助的船舶和航空器，不得从事与水上搜寻救助和抢险救灾无关的活动。
分项义务 · 「从事专业搜寻救助和被确定为搜寻救助力量的单位，应当遵守下列规定：」
-/
def check_87c1b1e47fd8_13 := review .obligation 5
theorem rule_87c1b1e47fd8_13 (xs : List Item) :
    check_87c1b1e47fd8_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87c1b1e47fd8_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87c1b1e47fd8_13 (List.replicate 5 .yes) = .clear := by decide
example : check_87c1b1e47fd8_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_87c1b1e47fd8_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文
第二条　本条例适用于本省行政区域内的河道、湖泊、堤防、水库、涵闸、抽水站、水电站、灌区、沟渠、塘坝等各类大、中、小型水利工程和设施。
地域和事项 · 「本条例适用于本省行政区域内的河道、湖泊、堤防、水库、涵闸、抽水站、水电站、灌区、沟渠、塘坝等各类大、中、小型水利工程和设施。」
-/
def domain_09d692cefa33_2 : Domain := ⟨"江苏省", "", "的河道、湖泊、堤防、水库、涵闸、抽水站、水电站、灌区、沟渠、塘坝等各类大、中、小型水利工程和设施", false⟩
def check_09d692cefa33_2 := route domain_09d692cefa33_2
theorem rule_09d692cefa33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09d692cefa33_2 p c fact other = .included ↔ territory domain_09d692cefa33_2 p c ∧
    fact domain_09d692cefa33_2.subject = .yes ∧ (domain_09d692cefa33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09d692cefa33_2 p c fact other
example : check_09d692cefa33_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_09d692cefa33_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09d692cefa33_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第二条　本省行政区域内江河、湖泊、水库等水域及其岸坡临水一侧区域，以及岸坡两侧从事水上生产经营活动的企业事业单位的治安管理，适用本条例。
地域和事项 · 「本省行政区域内江河、湖泊、水库等水域及其岸坡临水一侧区域，以及岸坡两侧从事水上生产经营活动的企业事业单位的治安管理，适用本条例。」
-/
def domain_0ff3dfd51d73_2 : Domain := ⟨"江苏省", "", "江河、湖泊、水库等水域及其岸坡临水一侧区域，以及岸坡两侧从事水上生产经营活动的企业事业单位的治安管理", false⟩
def check_0ff3dfd51d73_2 := route domain_0ff3dfd51d73_2
theorem rule_0ff3dfd51d73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ff3dfd51d73_2 p c fact other = .included ↔ territory domain_0ff3dfd51d73_2 p c ∧
    fact domain_0ff3dfd51d73_2.subject = .yes ∧ (domain_0ff3dfd51d73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ff3dfd51d73_2 p c fact other
example : check_0ff3dfd51d73_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_0ff3dfd51d73_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ff3dfd51d73_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十条　有下列情形之一的，公安机关应当通知海事或者渔政渔港监督管理机构，由海事或者渔政渔港监督管理机构责令有关船舶停航、改变航线或者驶离、驶向指定地点：
（一）保护水域重大案（事）件现场需要的；
（二）水域重大安全保卫工作需要的；
（三）发生或者可能发生重大灾害事故的；
（四）法律、法规规定的其他情形。
发生严重危害水域治安秩序的突发事件时，县级以上地方人民政府公安机关经上级公安机关和同级人民政府批准，可以实行水域现场管制，并通知海事或者渔政渔港监督管理机构。
海事或者渔政渔港监督管理机构接到公安机关通知后，应当予以协助。
列举情形之一 · 「有下列情形之一的，公安机关应当通知海事或者渔政渔港监督管理机构，由海事或者渔政渔港监督管理机构责令有关船舶停航、改变航线或者驶离、驶向指定地点：」
-/
def check_0ff3dfd51d73_30 := review .alternative 4
theorem rule_0ff3dfd51d73_30 (xs : List Item) :
    check_0ff3dfd51d73_30 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0ff3dfd51d73_30 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0ff3dfd51d73_30 (List.replicate 4 .no) = .clear := by decide
example : check_0ff3dfd51d73_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_0ff3dfd51d73_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文
第十条　设立专用水文测站，不得与国家基本水文测站重复；在国家基本水文测站覆盖的区域，确需设立专用水文测站的，应当报经省水文机构批准；属于流域管理机构审批的，由省水文机构报流域管理机构批准。
申请设立专用水文测站应当具备下列条件：
（一）具有开展水文监测工作必要的场地和基础设施；
（二）具有必需的水文监测专用技术装备和计量器具；
（三）具有相应专业的技术人员。
专用水文测站由设立单位建设和管理；设立单位无能力管理的，可以委托水文机构管理。
撤销专用水文测站，应当报原批准机关批准。
分项义务 · 「申请设立专用水文测站应当具备下列条件：」
-/
def check_ea3356327426_10 := review .obligation 3
theorem rule_ea3356327426_10 (xs : List Item) :
    check_ea3356327426_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ea3356327426_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ea3356327426_10 (List.replicate 3 .yes) = .clear := by decide
example : check_ea3356327426_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_ea3356327426_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第二条　本省行政区域内的水路交通运输及其监督管理，适用本条例。
本条例所称水路交通运输，包括航道、港口的规划、建设、养护与保护，港口经营和水路运输经营，水路交通安全管理等活动。
地域和事项 · 「本省行政区域内的水路交通运输及其监督管理，适用本条例。」
-/
def domain_cea0c0e1bcaa_2 : Domain := ⟨"江苏省", "", "的水路交通运输及其监督管理", false⟩
def check_cea0c0e1bcaa_2 := route domain_cea0c0e1bcaa_2
theorem rule_cea0c0e1bcaa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cea0c0e1bcaa_2 p c fact other = .included ↔ territory domain_cea0c0e1bcaa_2 p c ∧
    fact domain_cea0c0e1bcaa_2.subject = .yes ∧ (domain_cea0c0e1bcaa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cea0c0e1bcaa_2 p c fact other
example : check_cea0c0e1bcaa_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_cea0c0e1bcaa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cea0c0e1bcaa_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第二条　本省行政区域内河道（包括湖泊、水库、人工水道、行洪区、蓄洪区、滞洪区）的管理、保护和利用，适用本条例。
地域和事项 · 「本省行政区域内河道（包括湖泊、水库、人工水道、行洪区、蓄洪区、滞洪区）的管理、保护和利用，适用本条例。」
-/
def domain_8acff79b0580_2 : Domain := ⟨"江苏省", "", "河道（包括湖泊、水库、人工水道、行洪区、蓄洪区、滞洪区）的管理、保护和利用", false⟩
def check_8acff79b0580_2 := route domain_8acff79b0580_2
theorem rule_8acff79b0580_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8acff79b0580_2 p c fact other = .included ↔ territory domain_8acff79b0580_2 p c ∧
    fact domain_8acff79b0580_2.subject = .yes ∧ (domain_8acff79b0580_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8acff79b0580_2 p c fact other
example : check_8acff79b0580_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_8acff79b0580_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8acff79b0580_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第二条　本省行政区域内的法律援助工作及其保障监督，适用本条例。
本条例所称法律援助，是指依法为经济困难公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的制度，是公共法律服务体系的组成部分。
地域和事项 · 「本省行政区域内的法律援助工作及其保障监督，适用本条例。」
-/
def domain_32614bfcebe5_2 : Domain := ⟨"江苏省", "", "的法律援助工作及其保障监督", false⟩
def check_32614bfcebe5_2 := route domain_32614bfcebe5_2
theorem rule_32614bfcebe5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32614bfcebe5_2 p c fact other = .included ↔ territory domain_32614bfcebe5_2 p c ∧
    fact domain_32614bfcebe5_2.subject = .yes ∧ (domain_32614bfcebe5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32614bfcebe5_2 p c fact other
example : check_32614bfcebe5_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_32614bfcebe5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32614bfcebe5_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文
第十四条　洪泽湖保护范围内禁止下列行为：
（一）弃置废弃船只，擅自弃置清淤弃土；
（二）围湖造地、圈圩种植、圈圩养殖；
（三）新设除城乡生活污水集中处理设施排污口以外的排污口；
（四）设置住家船、餐饮船；
（五）新建、扩建宾馆饭店，开发建设房地产，或者违法建设其他设施；
（六）在洪泽湖迎水侧水域、湖洲、滩地上种植阻碍行洪的林木和高秆作物；
（七）其他缩小水域面积、侵占水域岸线、危害防洪安全、影响河势稳定、破坏水生态和水环境的行为。
洪泽湖保护范围内已有的耕地和永久基本农田应当依法逐步退出。对已有的圈圩，不得加高、加宽圩堤和垫高土地地面，不得新建、扩建硬质道路、涵闸、泵站、房屋等设施；已经列入洪泽湖退圩还湖规划和实施方案的，在退出前不得转作他用。
分项禁止 · 「洪泽湖保护范围内禁止下列行为：」
-/
def check_5e510dac9013_14 := review .prohibition 7
theorem rule_5e510dac9013_14 (xs : List Item) :
    check_5e510dac9013_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5e510dac9013_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5e510dac9013_14 (List.replicate 7 .no) = .clear := by decide
example : check_5e510dac9013_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_5e510dac9013_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第二十九条　海域使用权人在使用海域时，应当履行下列义务：
（一）依法保护和合理利用海域；
（二）不得破坏海洋生态环境；
（三）从事海水养殖应当科学确定养殖密度，合理投饵、施肥，正确使用药物，防止造成海洋环境的污染；
（四）不得擅自改变经批准的海域用途；
（五）对不妨碍其依法使用海域的其他非排他性用海活动，不得阻挠；
（六）所使用海域的自然资源和自然条件发生重大变化的，应当及时报告自然资源行政主管部门；
（七）未经依法批准，不得从事海洋基础测绘；
（八）接受自然资源行政主管部门及其所属的海洋监察机构依法进行的监督检查；
（九）法律、法规规定的其他义务。
分项义务 · 「海域使用权人在使用海域时，应当履行下列义务：」
-/
def check_4a1e892b9c1c_29 := review .obligation 9
theorem rule_4a1e892b9c1c_29 (xs : List Item) :
    check_4a1e892b9c1c_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_4a1e892b9c1c_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_4a1e892b9c1c_29 (List.replicate 9 .yes) = .clear := by decide
example : check_4a1e892b9c1c_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_4a1e892b9c1c_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第五十二条　消费者权益保护委员会除履行《中华人民共和国消费者权益保护法》所规定的公益性职责以外，还应当履行下列职责：
（一）宣传有关保护消费者权益的法律、法规，引导消费者树立科学理性的消费观念；
（二）参加涉及众多消费者利益的商品或者服务价格听证会，并独立发表意见；
（三）对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、比较和分析，并向政府及有关行政部门反映消费者的意见；
（四）针对商品质量或者服务质量等领域存在的影响消费者合法权益的突出问题约谈经营者；
（五）发布消费者投诉分析报告并向社会披露消费者投诉情况，对损害消费者合法权益的行为，提请有关部门或者征信机构记入经营者的信用档案；
（六）引导、协调行业管理组织和经营者就商品售后服务或者经营性服务作出自律性规范。
分项义务 · 「消费者权益保护委员会除履行《中华人民共和国消费者权益保护法》所规定的公益性职责以外，还应当履行下列职责：」
-/
def check_5105daa0642a_52 := review .obligation 6
theorem rule_5105daa0642a_52 (xs : List Item) :
    check_5105daa0642a_52 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5105daa0642a_52 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5105daa0642a_52 (List.replicate 6 .yes) = .clear := by decide
example : check_5105daa0642a_52 (List.replicate 6 .unknown) = .pending := by decide
example : check_5105daa0642a_52 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第二条　本省行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。」
-/
def domain_01a9c73ee46d_2 : Domain := ⟨"江苏省", "", "的火灾预防、扑救和相关应急救援工作", false⟩
def check_01a9c73ee46d_2 := route domain_01a9c73ee46d_2
theorem rule_01a9c73ee46d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01a9c73ee46d_2 p c fact other = .included ↔ territory domain_01a9c73ee46d_2 p c ∧
    fact domain_01a9c73ee46d_2.subject = .yes ∧ (domain_01a9c73ee46d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01a9c73ee46d_2 p c fact other
example : check_01a9c73ee46d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_01a9c73ee46d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01a9c73ee46d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第十二条　县级以上地方人民政府消防救援机构应当履行下列工作职责：
（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（二）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（三）组织开展城乡综合性消防救援，按照规定参与森林、内河火灾扑救和抢险救援、特种灾害事故救援；
（四）承担消防监督管理职责，组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（五）法律、法规、规章规定的其他工作职责。
分项义务 · 「县级以上地方人民政府消防救援机构应当履行下列工作职责：」
-/
def check_01a9c73ee46d_12 := review .obligation 5
theorem rule_01a9c73ee46d_12 (xs : List Item) :
    check_01a9c73ee46d_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_01a9c73ee46d_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_01a9c73ee46d_12 (List.replicate 5 .yes) = .clear := by decide
example : check_01a9c73ee46d_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_01a9c73ee46d_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第十八条　机关、团体、企业、事业等单位除依法履行《中华人民共和国消防法》规定的单位消防安全职责外，还应当履行下列职责：
（一）建立健全全员消防安全责任制，明确负责消防安全工作的机构，配备专职或者兼职消防安全人员；
（二）保障消防安全工作经费投入；
（三）实行消防安全标准化管理，加强消防宣传教育，提高检查消除火灾隐患、组织扑救初起火灾和人员疏散逃生的能力；
（四）法律、法规、规章规定的其他消防安全职责。
机关、团体、企业、事业等单位的主要负责人是本单位的消防安全责任人，对本单位的消防工作全面负责。消防安全责任人、消防安全管理人和其他消防安全管理人员应当参加培训，具备与本单位相适应的消防安全知识和管理能力。
分项义务 · 「机关、团体、企业、事业等单位除依法履行《中华人民共和国消防法》规定的单位消防安全职责外，还应当履行下列职责：」
-/
def check_01a9c73ee46d_18 := review .obligation 4
theorem rule_01a9c73ee46d_18 (xs : List Item) :
    check_01a9c73ee46d_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_01a9c73ee46d_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_01a9c73ee46d_18 (List.replicate 4 .yes) = .clear := by decide
example : check_01a9c73ee46d_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_01a9c73ee46d_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第九十一条　《中华人民共和国消防法》第五十八条第一款由住房和城乡建设主管部门、消防救援机构按照各自的职责依法实施。
有下列情形之一，对经济和社会生活影响较大，责令停产停业、停止使用、停止施工的，报请本级人民政府依法决定：
（一）涉及本地区经济发展的重大项目、重点单位的；
（二）涉及单位、场所、人员数量众多，可能影响社会稳定的；
（三）涉及城市公用事业的；
（四）其他对经济和社会生活影响较大的情形。
住房和城乡建设主管部门、消防救援机构可以委托符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚。
列举情形之一 · 「有下列情形之一，对经济和社会生活影响较大，责令停产停业、停止使用、停止施工的，报请本级人民政府依法决定：」
-/
def check_01a9c73ee46d_91 := review .alternative 4
theorem rule_01a9c73ee46d_91 (xs : List Item) :
    check_01a9c73ee46d_91 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_01a9c73ee46d_91 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_01a9c73ee46d_91 (List.replicate 4 .no) = .clear := by decide
example : check_01a9c73ee46d_91 (List.replicate 4 .unknown) = .pending := by decide
example : check_01a9c73ee46d_91 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第七条　省人民政府渔业渔政主管部门应当根据生产发展需要，统筹全省水产苗种生产体系建设。县级以上地方人民政府应当鼓励、支持水产苗种科学技术研究和水产优良品种选育、培育、推广。水产苗种生产实行生产许可证制度；但是，渔业生产者自育、自用水产苗种的除外。
申领《水产苗种生产许可证》应当具备下列条件：
（一）有固定的生产场地，水源充足，水质符合渔业用水标准；
（二）生产条件和设施符合水产苗种生产技术操作规程的要求；
（三）有与水产苗种生产质量检验相适应的专业技术人员；
（四）繁殖用亲体来源于原种场、良种场，符合质量标准，群体达到一定数量。
分项义务 · 「申领《水产苗种生产许可证》应当具备下列条件：」
-/
def check_9467bd115ba2_7 := review .obligation 4
theorem rule_9467bd115ba2_7 (xs : List Item) :
    check_9467bd115ba2_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9467bd115ba2_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9467bd115ba2_7 (List.replicate 4 .yes) = .clear := by decide
example : check_9467bd115ba2_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_9467bd115ba2_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文
第十二条　湖泊保护范围内禁止下列行为：
（一）排放未经处理或者处理未达标的工业废水；
（二）倾倒、填埋废弃物；
（三）在湖泊滩地和岸坡倾倒、堆放、贮存固体废弃物和其他污染物。
对城市市区内的湖泊应当建设环湖截污管网，并纳入城市污水处理系统。湖泊保护范围内的城市生活污水应当进入城市截污管网进行处理。
分项禁止 · 「湖泊保护范围内禁止下列行为：」
-/
def check_d6e230d5e98c_12 := review .prohibition 3
theorem rule_d6e230d5e98c_12 (xs : List Item) :
    check_d6e230d5e98c_12 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d6e230d5e98c_12 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d6e230d5e98c_12 (List.replicate 3 .no) = .clear := by decide
example : check_d6e230d5e98c_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_d6e230d5e98c_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第二十一条　管道燃气经营者应当遵守下列规定：
（一）按照城镇燃气发展规划投资、建设燃气设施；
（二）在特许经营协议规定的范围内经营；
（三）按照安全生产法律、法规和国家安全生产标准、规范，组织企业安全生产；
（四）履行特许经营协议，为具备安全用气条件的用户提供符合标准的产品和服务；
（五）承担公共燃气设施、设备的运行维护和更新改造责任，保障燃气设施、设备完好，保障用于计量收费的仪器仪表经法定检定合格并处于有效期内；
（六）接受相关部门对经营成本、产品和服务质量的监督检查；
（七）将中长期发展规划、年度经营计划以及相关的年度报告、董事会决议等报燃气主管部门备案；
（八）法律、法规的其他规定。
分项义务 · 「管道燃气经营者应当遵守下列规定：」
-/
def check_bd58f25bb91e_21 := review .obligation 8
theorem rule_bd58f25bb91e_21 (xs : List Item) :
    check_bd58f25bb91e_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bd58f25bb91e_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bd58f25bb91e_21 (List.replicate 8 .yes) = .clear := by decide
example : check_bd58f25bb91e_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_bd58f25bb91e_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第二十二条　管道燃气经营者有下列行为之一的，设区的市、县（市）燃气主管部门报经本级人民政府批准，可以终止特许经营协议：
（一）转让、出租、质押特许经营权的；
（二）存在重大事故隐患且拒不整改的；
（三）对发生重大、特别重大生产安全事故负有责任的；
（四）擅自停业、歇业，严重影响社会公共利益和公共安全的；
（五）法律、法规规定和特许经营协议规定可以终止的其他情形。
设区的市、县（市）人民政府应当及时启动应急保供预案和临时接管方案，保障特许经营协议终止后的燃气供应。
列举情形之一 · 「管道燃气经营者有下列行为之一的，设区的市、县（市）燃气主管部门报经本级人民政府批准，可以终止特许经营协议：」
-/
def check_bd58f25bb91e_22 := review .alternative 5
theorem rule_bd58f25bb91e_22 (xs : List Item) :
    check_bd58f25bb91e_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bd58f25bb91e_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bd58f25bb91e_22 (List.replicate 5 .no) = .clear := by decide
example : check_bd58f25bb91e_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_bd58f25bb91e_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第二十三条　瓶装燃气经营者应当遵守下列规定：
（一）建立健全用户服务信息系统，实行用户档案管理，推行实名制销售，并向用户发放供气使用凭证，定期向燃气主管部门报送用户管理等信息；
（二）不得用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气，不得擅自为非自有气瓶充装燃气；
（三）不得用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（四）不得向未签订供用气合同的用户提供瓶装燃气，不得向餐饮用户提供气液两相瓶装燃气；
（五）存放气瓶的场所与公共建筑和居民住宅建筑的距离必须符合国家和省规定的安全要求；
（六）在充装后的燃气气瓶上标明充装单位和服务电话；
（七）公示服务标准和收费标准；
（八）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_bd58f25bb91e_23 := review .obligation 8
theorem rule_bd58f25bb91e_23 (xs : List Item) :
    check_bd58f25bb91e_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bd58f25bb91e_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bd58f25bb91e_23 (List.replicate 8 .yes) = .clear := by decide
example : check_bd58f25bb91e_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_bd58f25bb91e_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第二十六条　车用燃气经营企业应当遵守下列规定：
（一）在加气场所的明显位置张贴安全须知；
（二）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；
（三）未经许可不得充装车用气瓶以外的其他装置；
（四）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气。
分项义务 · 「车用燃气经营企业应当遵守下列规定：」
-/
def check_bd58f25bb91e_26 := review .obligation 4
theorem rule_bd58f25bb91e_26 (xs : List Item) :
    check_bd58f25bb91e_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bd58f25bb91e_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bd58f25bb91e_26 (List.replicate 4 .yes) = .clear := by decide
example : check_bd58f25bb91e_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_bd58f25bb91e_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第三十七条　用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）加热、摔砸、倒卧、曝晒燃气气瓶或者改换气瓶检验标志、漆色；
（八）倾倒燃气残液或者用气瓶相互倒灌；
（九）使用国家明令淘汰的直排式燃气热水器，燃气热水器未安装烟道或者烟道未出户的；
（十）盗用燃气。
燃气经营者发现用户有前款规定情形的，应当告知用户立即停止违反安全管理的行为，要求用户及时整改。用户拒不整改的，燃气经营者可以按照供用气合同约定对该用户采取暂时停止供应燃气的措施，并应当报告燃气主管部门，属于其他主管部门职责范围的，由燃气主管部门移送相关主管部门。
用户整改后申请恢复用气的，燃气经营者应当在四十八小时内对整改情况进行核查，达到整改要求的，应当在二十四小时内恢复供气。
分项禁止 · 「用户及相关单位和个人不得有下列行为：」
-/
def check_bd58f25bb91e_37 := review .prohibition 10
theorem rule_bd58f25bb91e_37 (xs : List Item) :
    check_bd58f25bb91e_37 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_bd58f25bb91e_37 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_bd58f25bb91e_37 (List.replicate 10 .no) = .clear := by decide
example : check_bd58f25bb91e_37 (List.replicate 10 .unknown) = .pending := by decide
example : check_bd58f25bb91e_37 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文
第二条　本省行政区域内的爱国卫生工作及其监督管理，适用本条例。
本条例所称爱国卫生工作，是指为改善卫生环境，倡导健康行为和生活方式，消除危害健康因素，预防和控制疾病，提高全民健康水平而开展的社会性、群众性卫生活动，包括环境卫生治理（含农村改水改厕）和卫生创建、健康教育与促进、烟草烟雾危害控制、病媒生物预防控制等工作。
地域和事项 · 「本省行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_2229c3ad0e74_2 : Domain := ⟨"江苏省", "", "的爱国卫生工作及其监督管理", false⟩
def check_2229c3ad0e74_2 := route domain_2229c3ad0e74_2
theorem rule_2229c3ad0e74_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2229c3ad0e74_2 p c fact other = .included ↔ territory domain_2229c3ad0e74_2 p c ∧
    fact domain_2229c3ad0e74_2.subject = .yes ∧ (domain_2229c3ad0e74_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2229c3ad0e74_2 p c fact other
example : check_2229c3ad0e74_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_2229c3ad0e74_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2229c3ad0e74_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第二条　本条例适用于本省行政区域内物业的使用、维护、服务及其监督管理活动。
本条例所称物业管理，是指业主通过选聘物业服务企业或者业主自行对物业管理区域内的建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内物业的使用、维护、服务及其监督管理活动。」
-/
def domain_4ba1afce5484_2 : Domain := ⟨"江苏省", "", "物业的使用、维护、服务及其监督管理活动", false⟩
def check_4ba1afce5484_2 := route domain_4ba1afce5484_2
theorem rule_4ba1afce5484_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ba1afce5484_2 p c fact other = .included ↔ territory domain_4ba1afce5484_2 p c ∧
    fact domain_4ba1afce5484_2.subject = .yes ∧ (domain_4ba1afce5484_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ba1afce5484_2 p c fact other
example : check_4ba1afce5484_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_4ba1afce5484_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ba1afce5484_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第二十八条　  同一物业管理区域内有两幢以上房屋的，可以以幢、单元为单位成立业主小组。业主小组由该幢、单元的全体业主组成。
业主小组应当履行下列职责：
（一）推选业主代表出席业主大会会议；
（二）决定本幢、单元范围内住宅共用部分、共用设施设备的维修、养护、更新和改造；
（三）决定本小组范围内的其他事项。
业主小组议事由该业主小组产生的业主代表主持。业主小组履行职责时不得违反业主大会或者业主大会授权的业主委员会作出的决定。业主小组履行职责的程序，参照本物业管理区域业主大会议事规则执行。
分项义务 · 「业主小组应当履行下列职责：」
-/
def check_4ba1afce5484_28 := review .obligation 3
theorem rule_4ba1afce5484_28 (xs : List Item) :
    check_4ba1afce5484_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4ba1afce5484_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4ba1afce5484_28 (List.replicate 3 .yes) = .clear := by decide
example : check_4ba1afce5484_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ba1afce5484_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第六十八条　  物业管理区域内禁止下列行为：
（一）擅自改变物业的规划用途；
（二）损坏或者擅自变动房屋承重结构、主体结构；
（三）违法搭建建筑物、构筑物；
（四）损坏或者擅自占用、改建物业共用部分，损坏或者擅自占用、移装共用设施设备；
（五）存放易燃、易爆、剧毒、放射性物质或者超负重等违反安全规定的物品；
（六）制造超过规定标准的噪音、振动或者影响邻居采光、通风；
（七）任意弃置垃圾、排放污水、抛掷杂物和露天焚烧；
（八）侵占绿地、毁坏绿化和绿化设施；
（九）擅自摆摊设点、占道经营，无序停放车辆；
（十）破坏或者擅自改变房屋外观；
（十一）擅自在建筑物、构筑物上悬挂、张贴、涂写、刻画；
（十二）法律、法规和管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关主管部门，有关主管部门应当及时依法处理；业主、物业使用人对侵害自己合法权益的行为，可以依法向人民法院提起诉讼；业主委员会对侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_4ba1afce5484_68 := review .prohibition 12
theorem rule_4ba1afce5484_68 (xs : List Item) :
    check_4ba1afce5484_68 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_4ba1afce5484_68 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_4ba1afce5484_68 (List.replicate 12 .no) = .clear := by decide
example : check_4ba1afce5484_68 (List.replicate 12 .unknown) = .pending := by decide
example : check_4ba1afce5484_68 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第二条　本省行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理，适用本条例。
本条例所称特种设备，是指国务院批准的特种设备目录确定的对人身和财产安全有较大危险的设备、设施，包括锅炉、压力容器（含气瓶）、压力管道、电梯、起重机械、客运索道、大型游乐设施、场（厂）内专用机动车辆等。
地域和事项 · 「本省行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理，适用本条例。」
-/
def domain_0f7841316b79_2 : Domain := ⟨"江苏省", "", "特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理", false⟩
def check_0f7841316b79_2 := route domain_0f7841316b79_2
theorem rule_0f7841316b79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f7841316b79_2 p c fact other = .included ↔ territory domain_0f7841316b79_2 p c ∧
    fact domain_0f7841316b79_2.subject = .yes ∧ (domain_0f7841316b79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f7841316b79_2 p c fact other
example : check_0f7841316b79_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_0f7841316b79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f7841316b79_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第十三条　特种设备使用单位应当遵守下列要求：
（一）使用取得许可生产并经检验合格的特种设备；
（二）按照国家和省有关规定设置特种设备安全管理机构或者配备专职、兼职安全管理人员；
（三）使用取得相应资格的人员从事特种设备安全管理和作业；
（四）建立特种设备事故隐患排查治理制度，及时消除使用过程中或者检查、检验中发现的异常情况和事故隐患，保证特种设备安全运行。
分项义务 · 「特种设备使用单位应当遵守下列要求：」
-/
def check_0f7841316b79_13 := review .obligation 4
theorem rule_0f7841316b79_13 (xs : List Item) :
    check_0f7841316b79_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0f7841316b79_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0f7841316b79_13 (List.replicate 4 .yes) = .clear := by decide
example : check_0f7841316b79_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_0f7841316b79_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文
第十二条　有下列情形之一的，生产经营单位应当及时组织开展针对性的安全风险辨识、评估，确定或者调整安全风险等级，完善管控措施：
（一）目录调整的；
（二）国家和省对安全风险辨识、管控有新要求的；
（三）生产工艺流程、主要设备设施、主要生产物料发生改变的；
（四）需要开展安全风险辨识、评估的其他情形。
生产经营单位发生死亡一人以上或者重伤三人以上的生产安全事故的，应当及时组织开展全面、系统的安全风险辨识、评估，完善管控措施。
列举情形之一 · 「有下列情形之一的，生产经营单位应当及时组织开展针对性的安全风险辨识、评估，确定或者调整安全风险等级，完善管控措施：」
-/
def check_b926d136596c_12 := review .alternative 4
theorem rule_b926d136596c_12 (xs : List Item) :
    check_b926d136596c_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b926d136596c_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b926d136596c_12 (List.replicate 4 .no) = .clear := by decide
example : check_b926d136596c_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_b926d136596c_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第二条　本省行政区域内集中式供水、二次供水、现制现售饮用水以及涉及饮用水卫生安全的产品（以下简称涉水产品）的卫生监督管理，适用本条例。
地域和事项 · 「本省行政区域内集中式供水、二次供水、现制现售饮用水以及涉及饮用水卫生安全的产品（以下简称涉水产品）的卫生监督管理，适用本条例。」
-/
def domain_9ee561c83228_2 : Domain := ⟨"江苏省", "", "集中式供水、二次供水、现制现售饮用水以及涉及饮用水卫生安全的产品（以下简称涉水产品）的卫生监督管理", false⟩
def check_9ee561c83228_2 := route domain_9ee561c83228_2
theorem rule_9ee561c83228_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ee561c83228_2 p c fact other = .included ↔ territory domain_9ee561c83228_2 p c ∧
    fact domain_9ee561c83228_2.subject = .yes ∧ (domain_9ee561c83228_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ee561c83228_2 p c fact other
example : check_9ee561c83228_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_9ee561c83228_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ee561c83228_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第十一条　集中式供水单位从事生产经营活动，应当依法取得卫生许可。
集中式供水单位申请卫生许可，应当具备下列条件：
（一）生产场所布局合理，水源防护、水处理工艺符合相应卫生要求；
（二）水质符合国家生活饮用水卫生标准；
（三）配备必要的水质净化设施和饮用水消毒设施、设备；
（四）配备与供水规模和水质检验要求相适应的水质检验仪器、水质检验人员；
（五）配备持有健康合格证明的直接从事供、管水人员；
（六）使用的涉水产品符合国家卫生标准和卫生规范，需要取得卫生许可的还应当具有卫生许可批准文件；
（七）建立水质消毒、水质检验、档案管理等生活饮用水卫生管理制度和制水规程。
国家对许可条件另有规定的，从其规定。
分项义务 · 「集中式供水单位申请卫生许可，应当具备下列条件：」
-/
def check_9ee561c83228_11 := review .obligation 7
theorem rule_9ee561c83228_11 (xs : List Item) :
    check_9ee561c83228_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9ee561c83228_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9ee561c83228_11 (List.replicate 7 .yes) = .clear := by decide
example : check_9ee561c83228_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_9ee561c83228_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文
第三十五条　任何单位和个人不得有下列危害电力设施的行为：
（一）在发电厂、变电站围墙外缘三百米和架空电力线路导线两侧各三百米范围内，放飞风筝或者其他空中漂移物以及未采取固定措施敷设塑料薄膜、彩钢瓦等遮盖物；
（二）在架空电力线路保护区内搭建临时设施；围建、侵占电力设施，或者垂钓，组织、经营垂钓活动；
（三）在火力发电设施水工建筑物周围一百米的水域内游泳、划船，以及捕鱼、炸鱼等其他可能危及水工建筑物安全行为；
（四）在电力设施保护区内燃放烟花爆竹或者堆放易燃易爆物品；
（五）在电缆竖井、电缆沟道中堆放杂物、易燃易爆物品或者倾倒垃圾，擅自在电缆沟道中施放各类缆线；
（六）排放导电性粉尘、腐蚀性气体等造成电力设施损害；
（七）堆砌、填埋、取土导致电力设施埋设深度改变，或者在架空电力线路下堆砌物体、抬高地面高程、增加建筑物（构筑物）高度导致安全距离不足；
（八）擅自打开或者损坏电力设施箱门、电缆盖板、井盖；
（九）破坏、侵入电力工控系统网络、电力信息网络，干扰信息网络正常功能，窃取、泄露电力企业和用户网络数据；
（十）擅自攀爬电力设施，或者擅自在架空电力杆、塔等电力设施上搭挂各类缆线、广告牌等外挂装置；
（十一）以封堵、拆卸等方式破坏与电力生产运行有关的供水、排水、供电、供气、通道等设施；
（十二）法律、法规禁止危害电力设施的其他行为。
电力设施保护区范围内不得放飞无人机。因农业、水利、交通、环保、测绘等作业需要放飞无人机的，应当征得电力设施所有人、管理人同意，并采取相应安全措施。
分项禁止 · 「任何单位和个人不得有下列危害电力设施的行为：」
-/
def check_f19cabe5c762_35 := review .prohibition 12
theorem rule_f19cabe5c762_35 (xs : List Item) :
    check_f19cabe5c762_35 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_f19cabe5c762_35 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_f19cabe5c762_35 (List.replicate 12 .no) = .clear := by decide
example : check_f19cabe5c762_35 (List.replicate 12 .unknown) = .pending := by decide
example : check_f19cabe5c762_35 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文
第五十条　用户用电不得危害供电、用电安全和扰乱供电、用电秩序。对危害供电、用电安全和扰乱供电、用电秩序的，供电企业有权制止。
有下列情形之一，供电企业可以依法中断供电并向有关部门报告：
（一）用户的用电设备注入电网的谐波电超过国家规定标准，或者用户的冲击负荷、非对称负荷对电能质量产生干扰与妨碍，在供电企业通知后仍不改正的；
（二）存在重大事故隐患的生产经营单位对依法作出停产停业、停止施工、停止使用相关设施或者设备的决定拒不执行，有发生生产安全事故的现实危险，负有安全生产监督管理职责的部门通知停止供电的；
（三）在电力设施保护区内违法作业，在供电企业通知后仍不改正的；
（四）社会安全事件发生后，公安机关对特定区域内的电力供应进行控制的；
（五）火灾发生后，火灾现场总指挥根据扑救火灾的需要，作出截断电力输送、限制用电决定的；
（六）用户窃电的；
（七）用户未按照有关部门和供电企业安全检查时提出的整改意见消除安全隐患，可能严重影响电力安全的；
（八）其他严重影响电力安全，确需中断供电的情形。
供电企业中断供电前，应当按照国家规定的程序区别不同情形告知用户。引起中断供电的原因消除后，供电企业应当及时恢复供电。
列举情形之一 · 「有下列情形之一，供电企业可以依法中断供电并向有关部门报告：」
-/
def check_f19cabe5c762_50 := review .alternative 8
theorem rule_f19cabe5c762_50 (xs : List Item) :
    check_f19cabe5c762_50 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_f19cabe5c762_50 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_f19cabe5c762_50 (List.replicate 8 .no) = .clear := by decide
example : check_f19cabe5c762_50 (List.replicate 8 .unknown) = .pending := by decide
example : check_f19cabe5c762_50 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文
第二条　在本省行政区域内对社会保险基金进行监督检查的活动，适用本条例。
本条例所称社会保险基金，包括基本养老保险基金、基本医疗保险基金、工伤保险基金、失业保险基金和生育保险基金，以及按照国家和省规定纳入社会保险制度框架筹集、使用并实行社会保险基金财政专户管理的其他社会保险基金。
地域和事项 · 「在本省行政区域内对社会保险基金进行监督检查的活动，适用本条例。」
-/
def domain_c4ffbea6240c_2 : Domain := ⟨"江苏省", "", "对社会保险基金进行监督检查的活动", false⟩
def check_c4ffbea6240c_2 := route domain_c4ffbea6240c_2
theorem rule_c4ffbea6240c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4ffbea6240c_2 p c fact other = .included ↔ territory domain_c4ffbea6240c_2 p c ∧
    fact domain_c4ffbea6240c_2.subject = .yes ∧ (domain_c4ffbea6240c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4ffbea6240c_2 p c fact other
example : check_c4ffbea6240c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_c4ffbea6240c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4ffbea6240c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第二条　本省行政区域内基本养老保险费、基本医疗保险费、失业保险费、工伤保险费和生育保险费（以下统称社会保险费）的征收、缴纳，适用本条例。
地域和事项 · 「本省行政区域内基本养老保险费、基本医疗保险费、失业保险费、工伤保险费和生育保险费（以下统称社会保险费）的征收、缴纳，适用本条例。」
-/
def domain_5503d16dbad6_2 : Domain := ⟨"江苏省", "", "基本养老保险费、基本医疗保险费、失业保险费、工伤保险费和生育保险费（以下统称社会保险费）的征收、缴纳", false⟩
def check_5503d16dbad6_2 := route domain_5503d16dbad6_2
theorem rule_5503d16dbad6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5503d16dbad6_2 p c fact other = .included ↔ territory domain_5503d16dbad6_2 p c ∧
    fact domain_5503d16dbad6_2.subject = .yes ∧ (domain_5503d16dbad6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5503d16dbad6_2 p c fact other
example : check_5503d16dbad6_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_5503d16dbad6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5503d16dbad6_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文
第十九条　社会信用综合管理部门依法履行下列职责：
（一）拟订社会信用体系建设规划；
（二）组织制定社会信用管理制度和标准规范；
（三）指导协调有关部门和行业开展信用建设，推动企业事业单位实施信用管理；
（四）推进公共信用信息系统建设，推动信用信息归集、共享、应用；
（五）培育发展信用服务行业，实施信用服务行业监督管理；
（六）组织协调诚信宣传、信用教育、信用管理和服务人才培训；
（七）法律、法规和规章规定的其他信用管理职责。
分项义务 · 「社会信用综合管理部门依法履行下列职责：」
-/
def check_1e7b9c7ee0a1_19 := review .obligation 7
theorem rule_1e7b9c7ee0a1_19 (xs : List Item) :
    check_1e7b9c7ee0a1_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e7b9c7ee0a1_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e7b9c7ee0a1_19 (List.replicate 7 .yes) = .clear := by decide
example : check_1e7b9c7ee0a1_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e7b9c7ee0a1_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文
第二十条　行业领域信用管理部门依法履行下列职责：
（一）制定行业领域信用管理制度；
（二）记录、归集、共享和公开公共信用信息；
（三）认定信用状况；
（四）对信用主体实行分级分类监督管理；
（五）实施守信激励和失信惩戒；
（六）办理异议处理、信用修复；
（七）法律、法规和规章规定的其他信用管理职责。
分项义务 · 「行业领域信用管理部门依法履行下列职责：」
-/
def check_1e7b9c7ee0a1_20 := review .obligation 7
theorem rule_1e7b9c7ee0a1_20 (xs : List Item) :
    check_1e7b9c7ee0a1_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e7b9c7ee0a1_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e7b9c7ee0a1_20 (List.replicate 7 .yes) = .clear := by decide
example : check_1e7b9c7ee0a1_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e7b9c7ee0a1_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文
第二条　在本省行政区域内开展社会科学普及活动，适用本条例。
本条例所称社会科学普及，是指采取公众易于理解、接受和参与的方式，传播社会科学知识，倡导科学思想，传承文明，弘扬人文精神的活动。
地域和事项 · 「在本省行政区域内开展社会科学普及活动，适用本条例。」
-/
def domain_7c737ddaa256_2 : Domain := ⟨"江苏省", "", "开展社会科学普及活动", false⟩
def check_7c737ddaa256_2 := route domain_7c737ddaa256_2
theorem rule_7c737ddaa256_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c737ddaa256_2 p c fact other = .included ↔ territory domain_7c737ddaa256_2 p c ∧
    fact domain_7c737ddaa256_2.subject = .yes ∧ (domain_7c737ddaa256_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c737ddaa256_2 p c fact other
example : check_7c737ddaa256_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_7c737ddaa256_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c737ddaa256_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文
第九条　省、设区的市、县（市、区）社科联是社会科学普及事业发展的重要力量，在社会科学普及工作中履行下列职责：
（一）协助本级人民政府制定社会科学普及规划、工作计划和政策措施，为本级人民政府的社会科学普及工作决策提供建议；
（二）组织和推动本地区社会科学普及、相关学术研究和人才培训；
（三）开展社会科学普及对外交流与合作；
（四）建立公民人文社会科学素质评估制度并组织实施；
（五）指导其他社会组织、个人开展社会科学普及活动；
（六）承担社会科学普及的其他工作。
分项义务 · 「省、设区的市、县（市、区）社科联是社会科学普及事业发展的重要力量，在社会科学普及工作中履行下列职责：」
-/
def check_7c737ddaa256_9 := review .obligation 6
theorem rule_7c737ddaa256_9 (xs : List Item) :
    check_7c737ddaa256_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7c737ddaa256_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7c737ddaa256_9 (List.replicate 6 .yes) = .clear := by decide
example : check_7c737ddaa256_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_7c737ddaa256_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文
第二条　在本省行政区域内从事种质资源保护与利用、品种选育、种子生产经营和管理等活动，适用本条例。
本条例所称种子，是指农作物和林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事种质资源保护与利用、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_29db3561825c_2 : Domain := ⟨"江苏省", "", "从事种质资源保护与利用、品种选育、种子生产经营和管理等活动", false⟩
def check_29db3561825c_2 := route domain_29db3561825c_2
theorem rule_29db3561825c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29db3561825c_2 p c fact other = .included ↔ territory domain_29db3561825c_2 p c ∧
    fact domain_29db3561825c_2.subject = .yes ∧ (domain_29db3561825c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29db3561825c_2 p c fact other
example : check_29db3561825c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_29db3561825c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29db3561825c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文
第十八条　在本省审定通过的品种有下列情形之一的，经原品种审定委员会审核确认后，撤销审定，由原公告部门发布公告，停止推广、销售：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）未按照要求提供品种标准样品或者标准样品不真实的；
（五）以欺骗、伪造试验数据等不正当方式通过审定的。
撤销审定的农作物品种，自撤销审定公告发布之日起停止生产、发布广告，自撤销审定公告发布一个生产周期后停止推广、销售。农作物品种审定委员会认为有必要的，可以决定自撤销审定公告发布之日起停止推广、销售。
列举情形之一 · 「在本省审定通过的品种有下列情形之一的，经原品种审定委员会审核确认后，撤销审定，由原公告部门发布公告，停止推广、销售：」
-/
def check_29db3561825c_18 := review .alternative 5
theorem rule_29db3561825c_18 (xs : List Item) :
    check_29db3561825c_18 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_29db3561825c_18 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_29db3561825c_18 (List.replicate 5 .no) = .clear := by decide
example : check_29db3561825c_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_29db3561825c_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文
第七条　本条例适用于本省行政区域内的机关、团体、企业事业单位及其他组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的机关、团体、企业事业单位及其他组织和公民。」
-/
def domain_612dcd9a0340_7 : Domain := ⟨"江苏省", "", "的机关、团体、企业事业单位及其他组织和公民", false⟩
def check_612dcd9a0340_7 := route domain_612dcd9a0340_7
theorem rule_612dcd9a0340_7 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_612dcd9a0340_7 p c fact other = .included ↔ territory domain_612dcd9a0340_7 p c ∧
    fact domain_612dcd9a0340_7.subject = .yes ∧ (domain_612dcd9a0340_7.hasReferral = false ∨ other = .no) :=
  included_iff domain_612dcd9a0340_7 p c fact other
example : check_612dcd9a0340_7 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_612dcd9a0340_7 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_612dcd9a0340_7 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文
第二条　在本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。」
-/
def domain_1ee820d50066_2 : Domain := ⟨"江苏省", "", "开展科学技术进步以及相关服务和管理等活动", false⟩
def check_1ee820d50066_2 := route domain_1ee820d50066_2
theorem rule_1ee820d50066_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ee820d50066_2 p c fact other = .included ↔ territory domain_1ee820d50066_2 p c ∧
    fact domain_1ee820d50066_2.subject = .yes ∧ (domain_1ee820d50066_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ee820d50066_2 p c fact other
example : check_1ee820d50066_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_1ee820d50066_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ee820d50066_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文
第八十七条　科学技术研究开发机构、高等学校、企业事业单位及其科学技术人员有下列情形之一的，由有关部门依法予以处理，并依法依规记入科研诚信档案，在该行为被记入科研诚信档案后一定期限内，直接负责的主管人员和其他直接责任人员不得参与申报财政性科学技术资金设立的科研项目：
（一）泄露国家科学技术秘密；
（二）开展危害国家安全、损害社会公共利益、危害人体健康、危害生物安全、危害生态环境安全、违背科研诚信和科技伦理的科学技术活动；
（三）侵害他人知识产权；
（四）窃取科学技术秘密；
（五）违反规定使用财政性科学技术资金；
（六）在科学技术活动中有弄虚作假行为。
列举情形之一 · 「科学技术研究开发机构、高等学校、企业事业单位及其科学技术人员有下列情形之一的，由有关部门依法予以处理，并依法依规记入科研诚信档案，在该行为被记入科研诚信档案后一定期限内，直接负责的主管人员和其他直接责任人员不得参与申报财政性科学技术资金设立的科研项目：」
-/
def check_1ee820d50066_87 := review .alternative 6
theorem rule_1ee820d50066_87 (xs : List Item) :
    check_1ee820d50066_87 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_1ee820d50066_87 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_1ee820d50066_87 (List.replicate 6 .no) = .clear := by decide
example : check_1ee820d50066_87 (List.replicate 6 .unknown) = .pending := by decide
example : check_1ee820d50066_87 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第二条　本省行政区域内粮食流通及其安全保障和监督管理活动，适用本条例。
本条例所称粮食流通，包括粮食收购、储存、运输、加工和销售等活动。
本条例所称粮食，是指小麦、稻谷、玉米、大豆、杂粮及其成品粮。
地域和事项 · 「本省行政区域内粮食流通及其安全保障和监督管理活动，适用本条例。」
-/
def domain_41ab8e815aa6_2 : Domain := ⟨"江苏省", "", "粮食流通及其安全保障和监督管理活动", false⟩
def check_41ab8e815aa6_2 := route domain_41ab8e815aa6_2
theorem rule_41ab8e815aa6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41ab8e815aa6_2 p c fact other = .included ↔ territory domain_41ab8e815aa6_2 p c ∧
    fact domain_41ab8e815aa6_2.subject = .yes ∧ (domain_41ab8e815aa6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41ab8e815aa6_2 p c fact other
example : check_41ab8e815aa6_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_41ab8e815aa6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41ab8e815aa6_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第十一条　从事粮食收购活动，应当遵守下列规定：
（一）在收购场所公示当年收购的粮食品种、质量标准和收购价格等内容；
（二）执行国家粮食质量标准，检验粮食品质，按质论价并准确计量；
（三）及时向售粮者支付售粮款，不得拖欠；
（四）粮食收购企业定期向收购地的县级粮食部门报告粮食收购数量等有关情况。
分项义务 · 「从事粮食收购活动，应当遵守下列规定：」
-/
def check_41ab8e815aa6_11 := review .obligation 4
theorem rule_41ab8e815aa6_11 (xs : List Item) :
    check_41ab8e815aa6_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_41ab8e815aa6_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_41ab8e815aa6_11 (List.replicate 4 .yes) = .clear := by decide
example : check_41ab8e815aa6_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_41ab8e815aa6_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第十二条　从事粮食储存活动，应当遵守下列规定：
（一）仓储设施符合粮食储存技术规范、安全储存要求和污染源、危险源安全距离规定；
（二）不同生产年份、性质以及食用和非食用的粮食分类存放；
（三）保管、使用储粮化学药剂和实施熏蒸作业符合有关规定。
分项义务 · 「从事粮食储存活动，应当遵守下列规定：」
-/
def check_41ab8e815aa6_12 := review .obligation 3
theorem rule_41ab8e815aa6_12 (xs : List Item) :
    check_41ab8e815aa6_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_41ab8e815aa6_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_41ab8e815aa6_12 (List.replicate 3 .yes) = .clear := by decide
example : check_41ab8e815aa6_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_41ab8e815aa6_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第十五条　从事粮食销售活动，应当遵守下列规定：
（一）所销售的粮食符合有关质量、安全标准；
（二）成品粮的包装和标签符合国家食品包装、标签标准；
（三）明码标价，不得垄断市场，不得采取虚假宣传等不正当竞争手段扰乱市场秩序。
分项义务 · 「从事粮食销售活动，应当遵守下列规定：」
-/
def check_41ab8e815aa6_15 := review .obligation 3
theorem rule_41ab8e815aa6_15 (xs : List Item) :
    check_41ab8e815aa6_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_41ab8e815aa6_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_41ab8e815aa6_15 (List.replicate 3 .yes) = .clear := by decide
example : check_41ab8e815aa6_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_41ab8e815aa6_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第五十一条　粮食部门依法履行下列监督管理职责：
（一）负责检查粮食收购、储存、运输活动中的粮食数量、质量和储存安全情况；
（二）负责政策性粮食购销活动的监督检查；
（三）负责对地方储备以及储备政策落实情况的监督检查；
（四）负责国家粮食流通统计制度执行情况的监督检查；
（五）依法应当履行的其他监督管理职责。
分项义务 · 「粮食部门依法履行下列监督管理职责：」
-/
def check_41ab8e815aa6_51 := review .obligation 5
theorem rule_41ab8e815aa6_51 (xs : List Item) :
    check_41ab8e815aa6_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_41ab8e815aa6_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_41ab8e815aa6_51 (List.replicate 5 .yes) = .clear := by decide
example : check_41ab8e815aa6_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_41ab8e815aa6_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文
第二条　本省行政区域内维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等服务与管理活动，适用本条例。
地域和事项 · 「本省行政区域内维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等服务与管理活动，适用本条例。」
-/
def domain_ac36e71ba5c1_2 : Domain := ⟨"江苏省", "", "维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等服务与管理活动", false⟩
def check_ac36e71ba5c1_2 := route domain_ac36e71ba5c1_2
theorem rule_ac36e71ba5c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac36e71ba5c1_2 p c fact other = .included ↔ territory domain_ac36e71ba5c1_2 p c ∧
    fact domain_ac36e71ba5c1_2.subject = .yes ∧ (domain_ac36e71ba5c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac36e71ba5c1_2 p c fact other
example : check_ac36e71ba5c1_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac36e71ba5c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac36e71ba5c1_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文
第三十四条　精神障碍患者的监护人在对精神障碍患者进行照护时，应当依法履行下列职责：
（一）接受必要的精神卫生知识和技能培训；
（二）妥善看护患者，照料其日常生活，防止其伤害自身、危害他人或者社会；
（三）按照规定为患者办理住院、检查、治疗、出院等手续；
（四）按照医嘱督促患者按时服药、接受治疗，配合社区随访；
（五）协助患者接受康复训练；
（六）患者出现伤害自身、危害他人安全的行为或者危险时，及时报告所在地公安机关和村民委员会、居民委员会，协助做好应急处置；
（七）法律、法规规定的其他责任。
成年家庭成员应当协助监护人对精神障碍患者进行照护。
分项义务 · 「精神障碍患者的监护人在对精神障碍患者进行照护时，应当依法履行下列职责：」
-/
def check_ac36e71ba5c1_34 := review .obligation 7
theorem rule_ac36e71ba5c1_34 (xs : List Item) :
    check_ac36e71ba5c1_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ac36e71ba5c1_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ac36e71ba5c1_34 (List.replicate 7 .yes) = .clear := by decide
example : check_ac36e71ba5c1_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_ac36e71ba5c1_34 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
