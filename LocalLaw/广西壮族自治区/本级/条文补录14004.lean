import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第六条（节选）　自治区人民政府和有关单位应当支持产业园区开展创新实践，并提供必要的条件。
同一义务下的连续要求记录
-/
def check_d28d182bb973_6 : Rule :=
  ⟨"自治区人民政府和有关单位", ["支持产业园区开展创新实践", "并提供必要的条件"]⟩
theorem rule_d28d182bb973_6 (e : Evidence) :
    complete check_d28d182bb973_6 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_6.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_6.actions, documented check_d28d182bb973_6 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_6.actions, e.applicable a = .no ∨ documented check_d28d182bb973_6 e a = true :=
  complete_iff check_d28d182bb973_6 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第八条（节选）　产业园区应当建立决策、执行、监督体系，创新管理方式，建立权责明确、管理高效、信息公开、运转协调的管理体制机制。
同一义务下的连续要求记录
-/
def check_d28d182bb973_8 : Rule :=
  ⟨"产业园区", ["建立决策、执行、监督体系", "创新管理方式", "建立权责明确、管理高效、信息公开、运转协调的管理体制机制"]⟩
theorem rule_d28d182bb973_8 (e : Evidence) :
    complete check_d28d182bb973_8 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_8.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_8.actions, documented check_d28d182bb973_8 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_8.actions, e.applicable a = .no ∨ documented check_d28d182bb973_8 e a = true :=
  complete_iff check_d28d182bb973_8 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十六条（节选）　自治区、钦州市人民政府应当支持产业园区财政改革和发展，确保产业园区财政独立高效运转。
同一义务下的连续要求记录
-/
def check_d28d182bb973_16 : Rule :=
  ⟨"自治区、钦州市人民政府", ["支持产业园区财政改革和发展", "确保产业园区财政独立高效运转"]⟩
theorem rule_d28d182bb973_16 (e : Evidence) :
    complete check_d28d182bb973_16 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_16.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_16.actions, documented check_d28d182bb973_16 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_16.actions, e.applicable a = .no ∨ documented check_d28d182bb973_16 e a = true :=
  complete_iff check_d28d182bb973_16 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十七条（节选）　自治区人民政府应当支持产业园区改革和完善国有资产管理体制，建立符合国际合作园区发展要求的国有资本投资运营和监管体制。
同一义务下的连续要求记录
-/
def check_d28d182bb973_17 : Rule :=
  ⟨"自治区人民政府", ["支持产业园区改革和完善国有资产管理体制", "建立符合国际合作园区发展要求的国有资本投资运营和监管体制"]⟩
theorem rule_d28d182bb973_17 (e : Evidence) :
    complete check_d28d182bb973_17 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_17.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_17.actions, documented check_d28d182bb973_17 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_17.actions, e.applicable a = .no ∨ documented check_d28d182bb973_17 e a = true :=
  complete_iff check_d28d182bb973_17 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十四条（节选）　产业园区应当合理安排开发用地，科学控制开发强度，提高土地利用效率，实现可持续发展。
同一义务下的连续要求记录
-/
def check_d28d182bb973_24 : Rule :=
  ⟨"产业园区", ["合理安排开发用地", "科学控制开发强度", "提高土地利用效率", "实现可持续发展"]⟩
theorem rule_d28d182bb973_24 (e : Evidence) :
    complete check_d28d182bb973_24 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_24.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_24.actions, documented check_d28d182bb973_24 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_24.actions, e.applicable a = .no ∨ documented check_d28d182bb973_24 e a = true :=
  complete_iff check_d28d182bb973_24 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十五条（节选）　产业园区土地出让收益应当按照规定用于产业园区土地开发、基础设施建设等方面，并按照中国与马来西亚双方有关协议使用。
同一义务下的连续要求记录
-/
def check_d28d182bb973_25 : Rule :=
  ⟨"产业园区土地出让收益", ["按照规定用于产业园区土地开发、基础设施建设等方面", "并按照中国与马来西亚双方有关协议使用"]⟩
theorem rule_d28d182bb973_25 (e : Evidence) :
    complete check_d28d182bb973_25 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_25.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_25.actions, documented check_d28d182bb973_25 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_25.actions, e.applicable a = .no ∨ documented check_d28d182bb973_25 e a = true :=
  complete_iff check_d28d182bb973_25 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十三条（节选）　产业园区应当建立便于管理的税收征管机制，按照规定落实国家和自治区出台的各项税收优惠政策，创造有利于产业园区发展的税收环境。
同一义务下的连续要求记录
-/
def check_d28d182bb973_33 : Rule :=
  ⟨"产业园区", ["建立便于管理的税收征管机制", "按照规定落实国家和自治区出台的各项税收优惠政策", "创造有利于产业园区发展的税收环境"]⟩
theorem rule_d28d182bb973_33 (e : Evidence) :
    complete check_d28d182bb973_33 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_33.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_33.actions, documented check_d28d182bb973_33 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_33.actions, e.applicable a = .no ∨ documented check_d28d182bb973_33 e a = true :=
  complete_iff check_d28d182bb973_33 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十六条（节选）　自治区人民政府、园区管委会应当推动完善“两国双园”联合合作理事会协调工作机制，建立产业合作、科技创新、互联互通、人文交流、联合招商等合作促进机制，协调推进重大项目。
同一义务下的连续要求记录
-/
def check_d28d182bb973_36 : Rule :=
  ⟨"自治区人民政府、园区管委会", ["推动完善“两国双园”联合合作理事会协调工作机制", "建立产业合作、科技创新、互联互通、人文交流、联合招商等合作促进机制", "协调推进重大项目"]⟩
theorem rule_d28d182bb973_36 (e : Evidence) :
    complete check_d28d182bb973_36 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_36.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_36.actions, documented check_d28d182bb973_36 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_36.actions, e.applicable a = .no ∨ documented check_d28d182bb973_36 e a = true :=
  complete_iff check_d28d182bb973_36 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十七条（节选）　产业园区应当与境内先进园区完善合作发展机制，建立产业开发、科技创新、政策法规、人事人才、管理经验、自贸区建设等交流合作机制。
同一义务下的连续要求记录
-/
def check_d28d182bb973_37 : Rule :=
  ⟨"产业园区", ["与境内先进园区完善合作发展机制", "建立产业开发、科技创新、政策法规、人事人才、管理经验、自贸区建设等交流合作机制"]⟩
theorem rule_d28d182bb973_37 (e : Evidence) :
    complete check_d28d182bb973_37 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_37.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_37.actions, documented check_d28d182bb973_37 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_37.actions, e.applicable a = .no ∨ documented check_d28d182bb973_37 e a = true :=
  complete_iff check_d28d182bb973_37 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十四条（节选）　自治区、钦州市人民政府和园区管委会应当统筹产业园区与周边基础设施、公共设施和其他配套设施的建设与管理，实施交通、管网综合同步建设，完善配套服务功能。
同一义务下的连续要求记录
-/
def check_d28d182bb973_44 : Rule :=
  ⟨"自治区、钦州市人民政府和园区管委会", ["统筹产业园区与周边基础设施、公共设施和其他配套设施的建设与管理", "实施交通、管网综合同步建设", "完善配套服务功能"]⟩
theorem rule_d28d182bb973_44 (e : Evidence) :
    complete check_d28d182bb973_44 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_44.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_44.actions, documented check_d28d182bb973_44 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_44.actions, e.applicable a = .no ∨ documented check_d28d182bb973_44 e a = true :=
  complete_iff check_d28d182bb973_44 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十八条（节选）　产业园区应当推动人才工作体制机制、政策措施、服务保障、人才载体等创新，建设中国—东盟开放合作人才特区。
同一义务下的连续要求记录
-/
def check_d28d182bb973_48 : Rule :=
  ⟨"产业园区", ["推动人才工作体制机制、政策措施、服务保障、人才载体等创新", "建设中国—东盟开放合作人才特区"]⟩
theorem rule_d28d182bb973_48 (e : Evidence) :
    complete check_d28d182bb973_48 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_48.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_48.actions, documented check_d28d182bb973_48 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_48.actions, e.applicable a = .no ∨ documented check_d28d182bb973_48 e a = true :=
  complete_iff check_d28d182bb973_48 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_48 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十条（节选）　园区管委会应当建立完善政务信息公开制度和一站式服务机制，主动公开产业园区优惠政策、管理事项、收费项目和标准、办事程序、服务承诺等信息。
同一义务下的连续要求记录
-/
def check_d28d182bb973_50 : Rule :=
  ⟨"园区管委会", ["建立完善政务信息公开制度和一站式服务机制", "主动公开产业园区优惠政策、管理事项、收费项目和标准、办事程序、服务承诺等信息"]⟩
theorem rule_d28d182bb973_50 (e : Evidence) :
    complete check_d28d182bb973_50 e = true ↔ e.sameCase = true ∧ e.context check_d28d182bb973_50.subject = .yes ∧
      (∃ a ∈ check_d28d182bb973_50.actions, documented check_d28d182bb973_50 e a = true) ∧
      ∀ a ∈ check_d28d182bb973_50.actions, e.applicable a = .no ∨ documented check_d28d182bb973_50 e a = true :=
  complete_iff check_d28d182bb973_50 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_50 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十八条（节选）　自治区人民政府和北部湾经济区县级以上人民政府应当出台政策措施，引导社会力量参与规划实施和区域经济合作，鼓励并支持外国资本、港澳台地区资本、国内民间资本以及国内外各类企业以全额投资、控股、参股、兼并重组等方式参与北部湾经济区开发建设。
同一义务下的连续要求记录
-/
def check_2448ebc1a6ee_18 : Rule :=
  ⟨"自治区人民政府和北部湾经济区县级以上人民政府", ["出台政策措施", "引导社会力量参与规划实施和区域经济合作", "鼓励并支持外国资本、港澳台地区资本、国内民间资本以及国内外各类企业以全额投资、控股、参股、兼并重组等方式参与北部湾经济区开发建设"]⟩
theorem rule_2448ebc1a6ee_18 (e : Evidence) :
    complete check_2448ebc1a6ee_18 e = true ↔ e.sameCase = true ∧ e.context check_2448ebc1a6ee_18.subject = .yes ∧
      (∃ a ∈ check_2448ebc1a6ee_18.actions, documented check_2448ebc1a6ee_18 e a = true) ∧
      ∀ a ∈ check_2448ebc1a6ee_18.actions, e.applicable a = .no ∨ documented check_2448ebc1a6ee_18 e a = true :=
  complete_iff check_2448ebc1a6ee_18 e
set_option maxRecDepth 4096 in
example : tests check_2448ebc1a6ee_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第九条（节选）　自治区人民政府科学技术行政主管部门应当会同有关部门编制经济社会发展需要的关键技术和重要产品研究开发项目目录，并定期向社会公布。
同一义务下的连续要求记录
-/
def check_eff5ff5e8164_9 : Rule :=
  ⟨"自治区人民政府科学技术行政主管部门", ["会同有关部门编制经济社会发展需要的关键技术和重要产品研究开发项目目录", "并定期向社会公布"]⟩
theorem rule_eff5ff5e8164_9 (e : Evidence) :
    complete check_eff5ff5e8164_9 e = true ↔ e.sameCase = true ∧ e.context check_eff5ff5e8164_9.subject = .yes ∧
      (∃ a ∈ check_eff5ff5e8164_9.actions, documented check_eff5ff5e8164_9 e a = true) ∧
      ∀ a ∈ check_eff5ff5e8164_9.actions, e.applicable a = .no ∨ documented check_eff5ff5e8164_9 e a = true :=
  complete_iff check_eff5ff5e8164_9 e
set_option maxRecDepth 4096 in
example : tests check_eff5ff5e8164_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当制定和完善本地区中小企业产业集群发展规划和专项扶持政策，加强对中小企业产业集群的财政、金融、产业、创新、土地、人才支持，促进以中小企业集聚为特征的产业集群健康发展。
同一义务下的连续要求记录
-/
def check_1d5c2d7c2c8b_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["制定和完善本地区中小企业产业集群发展规划和专项扶持政策", "加强对中小企业产业集群的财政、金融、产业、创新、土地、人才支持", "促进以中小企业集聚为特征的产业集群健康发展"]⟩
theorem rule_1d5c2d7c2c8b_30 (e : Evidence) :
    complete check_1d5c2d7c2c8b_30 e = true ↔ e.sameCase = true ∧ e.context check_1d5c2d7c2c8b_30.subject = .yes ∧
      (∃ a ∈ check_1d5c2d7c2c8b_30.actions, documented check_1d5c2d7c2c8b_30 e a = true) ∧
      ∀ a ∈ check_1d5c2d7c2c8b_30.actions, e.applicable a = .no ∨ documented check_1d5c2d7c2c8b_30 e a = true :=
  complete_iff check_1d5c2d7c2c8b_30 e
set_option maxRecDepth 4096 in
example : tests check_1d5c2d7c2c8b_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十七条（节选）　村庄规划应当从农村实际出发，尊重村民意愿，体现地方和农村特色。
同一义务下的连续要求记录
-/
def check_0506156c8070_17 : Rule :=
  ⟨"村庄规划", ["从农村实际出发", "尊重村民意愿", "体现地方和农村特色"]⟩
theorem rule_0506156c8070_17 (e : Evidence) :
    complete check_0506156c8070_17 e = true ↔ e.sameCase = true ∧ e.context check_0506156c8070_17.subject = .yes ∧
      (∃ a ∈ check_0506156c8070_17.actions, documented check_0506156c8070_17 e a = true) ∧
      ∀ a ∈ check_0506156c8070_17.actions, e.applicable a = .no ∨ documented check_0506156c8070_17 e a = true :=
  complete_iff check_0506156c8070_17 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十七条（节选）　县级以上人民政府应当制定扶持激励政策，加强人力资源服务业队伍建设，提高人力资源服务从业人员专业化、职业化水平。
同一义务下的连续要求记录
-/
def check_9384ca51bc0b_17 : Rule :=
  ⟨"县级以上人民政府", ["制定扶持激励政策", "加强人力资源服务业队伍建设", "提高人力资源服务从业人员专业化、职业化水平"]⟩
theorem rule_9384ca51bc0b_17 (e : Evidence) :
    complete check_9384ca51bc0b_17 e = true ↔ e.sameCase = true ∧ e.context check_9384ca51bc0b_17.subject = .yes ∧
      (∃ a ∈ check_9384ca51bc0b_17.actions, documented check_9384ca51bc0b_17 e a = true) ∧
      ∀ a ∈ check_9384ca51bc0b_17.actions, e.applicable a = .no ∨ documented check_9384ca51bc0b_17 e a = true :=
  complete_iff check_9384ca51bc0b_17 e
set_option maxRecDepth 4096 in
example : tests check_9384ca51bc0b_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十八条（节选）　自治区人民政府人力资源社会保障行政部门应当加强人力资源服务标准化建设，建立健全人力资源服务标准的宣传、推行以及实施情况评估等的工作体系，发挥人力资源服务标准在行业引导、服务规范、机构自律、市场监督管理等方面的规范引领作用。
同一义务下的连续要求记录
-/
def check_9384ca51bc0b_18 : Rule :=
  ⟨"自治区人民政府人力资源社会保障行政部门", ["加强人力资源服务标准化建设", "建立健全人力资源服务标准的宣传、推行以及实施情况评估等的工作体系", "发挥人力资源服务标准在行业引导、服务规范、机构自律、市场监督管理等方面的规范引领作用"]⟩
theorem rule_9384ca51bc0b_18 (e : Evidence) :
    complete check_9384ca51bc0b_18 e = true ↔ e.sameCase = true ∧ e.context check_9384ca51bc0b_18.subject = .yes ∧
      (∃ a ∈ check_9384ca51bc0b_18.actions, documented check_9384ca51bc0b_18 e a = true) ∧
      ∀ a ∈ check_9384ca51bc0b_18.actions, e.applicable a = .no ∨ documented check_9384ca51bc0b_18 e a = true :=
  complete_iff check_9384ca51bc0b_18 e
set_option maxRecDepth 4096 in
example : tests check_9384ca51bc0b_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第九条（节选）　代表应当主要围绕本自治区行政区域内关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织的工作提出建议、批评和意见。
同一义务下的连续要求记录
-/
def check_0dc394c97bb9_9 : Rule :=
  ⟨"代表", ["主要围绕本自治区行政区域内关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题", "对自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织的工作提出建议、批评和意见"]⟩
theorem rule_0dc394c97bb9_9 (e : Evidence) :
    complete check_0dc394c97bb9_9 e = true ↔ e.sameCase = true ∧ e.context check_0dc394c97bb9_9.subject = .yes ∧
      (∃ a ∈ check_0dc394c97bb9_9.actions, documented check_0dc394c97bb9_9 e a = true) ∧
      ∀ a ∈ check_0dc394c97bb9_9.actions, e.applicable a = .no ∨ documented check_0dc394c97bb9_9 e a = true :=
  complete_iff check_0dc394c97bb9_9 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十二条（节选）　自治区人民代表大会常务委员会代表工作机构应当及时将确定的代表建议、批评和意见承办单位告知代表，并抄送有关设区的市人民代表大会常务委员会。
同一义务下的连续要求记录
-/
def check_0dc394c97bb9_22 : Rule :=
  ⟨"自治区人民代表大会常务委员会代表工作机构", ["及时将确定的代表建议、批评和意见承办单位告知代表", "并抄送有关设区的市人民代表大会常务委员会"]⟩
theorem rule_0dc394c97bb9_22 (e : Evidence) :
    complete check_0dc394c97bb9_22 e = true ↔ e.sameCase = true ∧ e.context check_0dc394c97bb9_22.subject = .yes ∧
      (∃ a ∈ check_0dc394c97bb9_22.actions, documented check_0dc394c97bb9_22 e a = true) ∧
      ∀ a ∈ check_0dc394c97bb9_22.actions, e.applicable a = .no ∨ documented check_0dc394c97bb9_22 e a = true :=
  complete_iff check_0dc394c97bb9_22 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十一条（节选）　负责督促办理的单位应当加强对重点督办代表建议、批评和意见工作的统筹协调、监督检查，加强对办理工作的综合分析，加大重点督办力度。
同一义务下的连续要求记录
-/
def check_0dc394c97bb9_41 : Rule :=
  ⟨"负责督促办理的单位", ["加强对重点督办代表建议、批评和意见工作的统筹协调、监督检查", "加强对办理工作的综合分析", "加大重点督办力度"]⟩
theorem rule_0dc394c97bb9_41 (e : Evidence) :
    complete check_0dc394c97bb9_41 e = true ↔ e.sameCase = true ∧ e.context check_0dc394c97bb9_41.subject = .yes ∧
      (∃ a ∈ check_0dc394c97bb9_41.actions, documented check_0dc394c97bb9_41 e a = true) ∧
      ∀ a ∈ check_0dc394c97bb9_41.actions, e.applicable a = .no ∨ documented check_0dc394c97bb9_41 e a = true :=
  complete_iff check_0dc394c97bb9_41 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_41 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十三条（节选）　自治区人民代表大会常务委员会应当加强与承办单位和相关代表的联系，督促代表建议、批评和意见办理工作的落实。
同一义务下的连续要求记录
-/
def check_0dc394c97bb9_43 : Rule :=
  ⟨"自治区人民代表大会常务委员会", ["加强与承办单位和相关代表的联系", "督促代表建议、批评和意见办理工作的落实"]⟩
theorem rule_0dc394c97bb9_43 (e : Evidence) :
    complete check_0dc394c97bb9_43 e = true ↔ e.sameCase = true ∧ e.context check_0dc394c97bb9_43.subject = .yes ∧
      (∃ a ∈ check_0dc394c97bb9_43.actions, documented check_0dc394c97bb9_43 e a = true) ∧
      ∀ a ∈ check_0dc394c97bb9_43.actions, e.applicable a = .no ∨ documented check_0dc394c97bb9_43 e a = true :=
  complete_iff check_0dc394c97bb9_43 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_43 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第十二条（节选）　常委会组成人员应当参加代表小组活动和“混合编组、多级联动、履职为民”活动，通过走访、座谈、调研、信函、电话、社交媒介、代表履职网络平台等方式，加强同代表的联系。
同一义务下的连续要求记录
-/
def check_254c8ffc1a27_12 : Rule :=
  ⟨"常委会组成人员", ["参加代表小组活动和“混合编组、多级联动、履职为民”活动", "通过走访、座谈、调研、信函、电话、社交媒介、代表履职网络平台等方式", "加强同代表的联系"]⟩
theorem rule_254c8ffc1a27_12 (e : Evidence) :
    complete check_254c8ffc1a27_12 e = true ↔ e.sameCase = true ∧ e.context check_254c8ffc1a27_12.subject = .yes ∧
      (∃ a ∈ check_254c8ffc1a27_12.actions, documented check_254c8ffc1a27_12 e a = true) ∧
      ∀ a ∈ check_254c8ffc1a27_12.actions, e.applicable a = .no ∨ documented check_254c8ffc1a27_12 e a = true :=
  complete_iff check_254c8ffc1a27_12 e
set_option maxRecDepth 4096 in
example : tests check_254c8ffc1a27_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第九条（节选）　常委会应当围绕本自治区的中心工作安排会议议题，将关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题列入常委会会议议程。
同一义务下的连续要求记录
-/
def check_20a0ab9dc7a3_9 : Rule :=
  ⟨"常委会", ["围绕本自治区的中心工作安排会议议题", "将关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题列入常委会会议议程"]⟩
theorem rule_20a0ab9dc7a3_9 (e : Evidence) :
    complete check_20a0ab9dc7a3_9 e = true ↔ e.sameCase = true ∧ e.context check_20a0ab9dc7a3_9.subject = .yes ∧
      (∃ a ∈ check_20a0ab9dc7a3_9.actions, documented check_20a0ab9dc7a3_9 e a = true) ∧
      ∀ a ∈ check_20a0ab9dc7a3_9.actions, e.applicable a = .no ∨ documented check_20a0ab9dc7a3_9 e a = true :=
  complete_iff check_20a0ab9dc7a3_9 e
set_option maxRecDepth 4096 in
example : tests check_20a0ab9dc7a3_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四条（节选）　职工应当支持企业依法生产经营管理，合法地开展工资集体协商。
同一义务下的连续要求记录
-/
def check_666f3d3ea3ae_4 : Rule :=
  ⟨"职工", ["支持企业依法生产经营管理", "合法地开展工资集体协商"]⟩
theorem rule_666f3d3ea3ae_4 (e : Evidence) :
    complete check_666f3d3ea3ae_4 e = true ↔ e.sameCase = true ∧ e.context check_666f3d3ea3ae_4.subject = .yes ∧
      (∃ a ∈ check_666f3d3ea3ae_4.actions, documented check_666f3d3ea3ae_4 e a = true) ∧
      ∀ a ∈ check_666f3d3ea3ae_4.actions, e.applicable a = .no ∨ documented check_666f3d3ea3ae_4 e a = true :=
  complete_iff check_666f3d3ea3ae_4 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第四条（节选）　设区的市、县级人民政府应当制定具体实施方案，推进企业投资项目承诺制实施。
同一义务下的连续要求记录
-/
def check_971ee6c30b3c_4 : Rule :=
  ⟨"设区的市、县级人民政府", ["制定具体实施方案", "推进企业投资项目承诺制实施"]⟩
theorem rule_971ee6c30b3c_4 (e : Evidence) :
    complete check_971ee6c30b3c_4 e = true ↔ e.sameCase = true ∧ e.context check_971ee6c30b3c_4.subject = .yes ∧
      (∃ a ∈ check_971ee6c30b3c_4.actions, documented check_971ee6c30b3c_4 e a = true) ∧
      ∀ a ∈ check_971ee6c30b3c_4.actions, e.applicable a = .no ∨ documented check_971ee6c30b3c_4 e a = true :=
  complete_iff check_971ee6c30b3c_4 e
set_option maxRecDepth 4096 in
example : tests check_971ee6c30b3c_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三条（节选）　企业应当依法建立民主管理制度，通过职工（代表）大会、企业事务公开、职工董事和职工监事、平等协商和集体合同等形式，保障职工行使民主管理权利。
同一义务下的连续要求记录
-/
def check_b25e711425e5_3 : Rule :=
  ⟨"企业", ["依法建立民主管理制度", "通过职工（代表）大会、企业事务公开、职工董事和职工监事、平等协商和集体合同等形式", "保障职工行使民主管理权利"]⟩
theorem rule_b25e711425e5_3 (e : Evidence) :
    complete check_b25e711425e5_3 e = true ↔ e.sameCase = true ∧ e.context check_b25e711425e5_3.subject = .yes ∧
      (∃ a ∈ check_b25e711425e5_3.actions, documented check_b25e711425e5_3 e a = true) ∧
      ∀ a ∈ check_b25e711425e5_3.actions, e.applicable a = .no ∨ documented check_b25e711425e5_3 e a = true :=
  complete_iff check_b25e711425e5_3 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四条（节选）　企业法定代表人和其他管理人员应当尊重和保障职工依法享有的知情权、参与权、表达权和监督权等民主权利，支持职工依法开展民主管理活动，接受职工（代表）大会的监督。
同一义务下的连续要求记录
-/
def check_b25e711425e5_4 : Rule :=
  ⟨"企业法定代表人和其他管理人员", ["尊重和保障职工依法享有的知情权、参与权、表达权和监督权等民主权利", "支持职工依法开展民主管理活动", "接受职工（代表）大会的监督"]⟩
theorem rule_b25e711425e5_4 (e : Evidence) :
    complete check_b25e711425e5_4 e = true ↔ e.sameCase = true ∧ e.context check_b25e711425e5_4.subject = .yes ∧
      (∃ a ∈ check_b25e711425e5_4.actions, documented check_b25e711425e5_4 e a = true) ∧
      ∀ a ∈ check_b25e711425e5_4.actions, e.applicable a = .no ∨ documented check_b25e711425e5_4 e a = true :=
  complete_iff check_b25e711425e5_4 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五条（节选）　职工应当尊重和支持企业法定代表人和其他管理人员依法行使经营管理职权，依法参加企业民主管理活动。
同一义务下的连续要求记录
-/
def check_b25e711425e5_5 : Rule :=
  ⟨"职工", ["尊重和支持企业法定代表人和其他管理人员依法行使经营管理职权", "依法参加企业民主管理活动"]⟩
theorem rule_b25e711425e5_5 (e : Evidence) :
    complete check_b25e711425e5_5 e = true ↔ e.sameCase = true ∧ e.context check_b25e711425e5_5.subject = .yes ∧
      (∃ a ∈ check_b25e711425e5_5.actions, documented check_b25e711425e5_5 e a = true) ∧
      ∀ a ∈ check_b25e711425e5_5.actions, e.applicable a = .no ∨ documented check_b25e711425e5_5 e a = true :=
  complete_iff check_b25e711425e5_5 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十四条（节选）　自治区人民政府及其有关部门应当采取措施吸引银行、证券、保险、信托、基金等金融机构来本自治区设立机构，鼓励设立和发展财务公司、金融租赁公司、金融资产管理公司、信托公司、基金公司、私募股权投资基金管理机构等非银行金融机构和产业投资基金、创业投资基金、并购基金等各类股权投资基金公司。
同一义务下的连续要求记录
-/
def check_07de1756cc35_24 : Rule :=
  ⟨"自治区人民政府及其有关部门", ["采取措施吸引银行、证券、保险、信托、基金等金融机构来本自治区设立机构", "鼓励设立和发展财务公司、金融租赁公司、金融资产管理公司、信托公司、基金公司、私募股权投资基金管理机构等非银行金融机构和产业投资基金、创业投资基金、并购基金等各类股权投资基金公司"]⟩
theorem rule_07de1756cc35_24 (e : Evidence) :
    complete check_07de1756cc35_24 e = true ↔ e.sameCase = true ∧ e.context check_07de1756cc35_24.subject = .yes ∧
      (∃ a ∈ check_07de1756cc35_24.actions, documented check_07de1756cc35_24 e a = true) ∧
      ∀ a ∈ check_07de1756cc35_24.actions, e.applicable a = .no ∨ documented check_07de1756cc35_24 e a = true :=
  complete_iff check_07de1756cc35_24 e
set_option maxRecDepth 4096 in
example : tests check_07de1756cc35_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十七条（节选）　自治区人民政府应当建立跨省域协同发展、共同优化营商环境合作机制，建立公共物流服务平台，加强跨省域通关协作、多式联运、质量资质互认，加快社会保障统筹和社会保险关系跨省域转移接续。
同一义务下的连续要求记录
-/
def check_07de1756cc35_27 : Rule :=
  ⟨"自治区人民政府", ["建立跨省域协同发展、共同优化营商环境合作机制", "建立公共物流服务平台", "加强跨省域通关协作、多式联运、质量资质互认", "加快社会保障统筹和社会保险关系跨省域转移接续"]⟩
theorem rule_07de1756cc35_27 (e : Evidence) :
    complete check_07de1756cc35_27 e = true ↔ e.sameCase = true ∧ e.context check_07de1756cc35_27.subject = .yes ∧
      (∃ a ∈ check_07de1756cc35_27.actions, documented check_07de1756cc35_27 e a = true) ∧
      ∀ a ∈ check_07de1756cc35_27.actions, e.applicable a = .no ∨ documented check_07de1756cc35_27 e a = true :=
  complete_iff check_07de1756cc35_27 e
set_option maxRecDepth 4096 in
example : tests check_07de1756cc35_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第三条（节选）　水泥生产和使用应当坚持鼓励散装、限制袋装的原则，并通过推广应用预拌混凝土和预拌砂浆，促进散装水泥的发展和应用。
同一义务下的连续要求记录
-/
def check_bb61ac1fccbc_3 : Rule :=
  ⟨"水泥生产和使用", ["坚持鼓励散装、限制袋装的原则", "并通过推广应用预拌混凝土和预拌砂浆", "促进散装水泥的发展和应用"]⟩
theorem rule_bb61ac1fccbc_3 (e : Evidence) :
    complete check_bb61ac1fccbc_3 e = true ↔ e.sameCase = true ∧ e.context check_bb61ac1fccbc_3.subject = .yes ∧
      (∃ a ∈ check_bb61ac1fccbc_3.actions, documented check_bb61ac1fccbc_3 e a = true) ∧
      ∀ a ∈ check_bb61ac1fccbc_3.actions, e.applicable a = .no ∨ documented check_bb61ac1fccbc_3 e a = true :=
  complete_iff check_bb61ac1fccbc_3 e
set_option maxRecDepth 4096 in
example : tests check_bb61ac1fccbc_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十条（节选）　自治区人民政府住房城乡建设主管部门应当按照国家有关规定，编制和发布使用散装水泥、预拌混凝土和预拌砂浆的设计标准、施工技术规程、预算定额标准和标准图集。
同一义务下的连续要求记录
-/
def check_bb61ac1fccbc_10 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", ["按照国家有关规定", "编制和发布使用散装水泥、预拌混凝土和预拌砂浆的设计标准、施工技术规程、预算定额标准和标准图集"]⟩
theorem rule_bb61ac1fccbc_10 (e : Evidence) :
    complete check_bb61ac1fccbc_10 e = true ↔ e.sameCase = true ∧ e.context check_bb61ac1fccbc_10.subject = .yes ∧
      (∃ a ∈ check_bb61ac1fccbc_10.actions, documented check_bb61ac1fccbc_10 e a = true) ∧
      ∀ a ∈ check_bb61ac1fccbc_10.actions, e.applicable a = .no ∨ documented check_bb61ac1fccbc_10 e a = true :=
  complete_iff check_bb61ac1fccbc_10 e
set_option maxRecDepth 4096 in
example : tests check_bb61ac1fccbc_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第八条（节选）　自治区人民政府农业农村主管部门和六堡茶产区人民政府茶产业发展主管部门应当支持完善茶园基础设施，推广绿色生产技术和机械化生产，推进茶园标准化、智慧化、生态化建设。
同一义务下的连续要求记录
-/
def check_8100787380ef_8 : Rule :=
  ⟨"自治区人民政府农业农村主管部门和六堡茶产区人民政府茶产业发展主管部门", ["支持完善茶园基础设施", "推广绿色生产技术和机械化生产", "推进茶园标准化、智慧化、生态化建设"]⟩
theorem rule_8100787380ef_8 (e : Evidence) :
    complete check_8100787380ef_8 e = true ↔ e.sameCase = true ∧ e.context check_8100787380ef_8.subject = .yes ∧
      (∃ a ∈ check_8100787380ef_8.actions, documented check_8100787380ef_8 e a = true) ∧
      ∀ a ∈ check_8100787380ef_8.actions, e.applicable a = .no ∨ documented check_8100787380ef_8 e a = true :=
  complete_iff check_8100787380ef_8 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十六条（节选）　茶仓应当具备温湿度调控和通风条件，保证储存陈化环境清洁卫生、无污染。
同一义务下的连续要求记录
-/
def check_8100787380ef_16 : Rule :=
  ⟨"茶仓", ["具备温湿度调控和通风条件", "保证储存陈化环境清洁卫生、无污染"]⟩
theorem rule_8100787380ef_16 (e : Evidence) :
    complete check_8100787380ef_16 e = true ↔ e.sameCase = true ∧ e.context check_8100787380ef_16.subject = .yes ∧
      (∃ a ∈ check_8100787380ef_16.actions, documented check_8100787380ef_16 e a = true) ∧
      ∀ a ∈ check_8100787380ef_16.actions, e.applicable a = .no ∨ documented check_8100787380ef_16 e a = true :=
  complete_iff check_8100787380ef_16 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十八条（节选）　自治区人民政府和六堡茶产区人民政府应当加强六堡茶品牌建设和保护，支持推广六堡茶相关区域公用品牌、地理标志产品，提升六堡茶知名度、影响力和市场竞争力。
同一义务下的连续要求记录
-/
def check_8100787380ef_18 : Rule :=
  ⟨"自治区人民政府和六堡茶产区人民政府", ["加强六堡茶品牌建设和保护", "支持推广六堡茶相关区域公用品牌、地理标志产品", "提升六堡茶知名度、影响力和市场竞争力"]⟩
theorem rule_8100787380ef_18 (e : Evidence) :
    complete check_8100787380ef_18 e = true ↔ e.sameCase = true ∧ e.context check_8100787380ef_18.subject = .yes ∧
      (∃ a ∈ check_8100787380ef_18.actions, documented check_8100787380ef_18 e a = true) ∧
      ∀ a ∈ check_8100787380ef_18.actions, e.applicable a = .no ∨ documented check_8100787380ef_18 e a = true :=
  complete_iff check_8100787380ef_18 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十四条（节选）　自治区人民政府和六堡茶产区人民政府应当支持六堡茶产业科技创新，支持六堡茶生产经营主体与高等院校、科研院所建立科研创新平台，开展品种选育繁育、茶园栽培技术集成创新、加工工艺创新、高值化功能性产品研发、仓储陈化技术创新、保健功效研究等领域科技攻关，推动科技成果转化，实现产业化应用。
同一义务下的连续要求记录
-/
def check_8100787380ef_24 : Rule :=
  ⟨"自治区人民政府和六堡茶产区人民政府", ["支持六堡茶产业科技创新", "支持六堡茶生产经营主体与高等院校、科研院所建立科研创新平台", "开展品种选育繁育、茶园栽培技术集成创新、加工工艺创新、高值化功能性产品研发、仓储陈化技术创新、保健功效研究等领域科技攻关", "推动科技成果转化", "实现产业化应用"]⟩
theorem rule_8100787380ef_24 (e : Evidence) :
    complete check_8100787380ef_24 e = true ↔ e.sameCase = true ∧ e.context check_8100787380ef_24.subject = .yes ∧
      (∃ a ∈ check_8100787380ef_24.actions, documented check_8100787380ef_24 e a = true) ∧
      ∀ a ∈ check_8100787380ef_24.actions, e.applicable a = .no ∨ documented check_8100787380ef_24 e a = true :=
  complete_iff check_8100787380ef_24 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十五条（节选）　自治区人民政府农业农村、人力资源社会保障等有关部门应当加强茶树种植、茶叶加工等方面人才的培训，对六堡茶加工、评茶、茶艺等技能人才开展职业技能等级认定鉴定。
同一义务下的连续要求记录
-/
def check_8100787380ef_25 : Rule :=
  ⟨"自治区人民政府农业农村、人力资源社会保障等有关部门", ["加强茶树种植、茶叶加工等方面人才的培训", "对六堡茶加工、评茶、茶艺等技能人才开展职业技能等级认定鉴定"]⟩
theorem rule_8100787380ef_25 (e : Evidence) :
    complete check_8100787380ef_25 e = true ↔ e.sameCase = true ∧ e.context check_8100787380ef_25.subject = .yes ∧
      (∃ a ∈ check_8100787380ef_25.actions, documented check_8100787380ef_25 e a = true) ∧
      ∀ a ∈ check_8100787380ef_25.actions, e.applicable a = .no ∨ documented check_8100787380ef_25 e a = true :=
  complete_iff check_8100787380ef_25 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六条（节选）　自治区人民政府民政部门应当根据老年人能力综合评估国家标准，组织制定本自治区老年人能力综合评估的实施办法。
同一义务下的连续要求记录
-/
def check_9d2660b36a4d_6 : Rule :=
  ⟨"自治区人民政府民政部门", ["根据老年人能力综合评估国家标准", "组织制定本自治区老年人能力综合评估的实施办法"]⟩
theorem rule_9d2660b36a4d_6 (e : Evidence) :
    complete check_9d2660b36a4d_6 e = true ↔ e.sameCase = true ∧ e.context check_9d2660b36a4d_6.subject = .yes ∧
      (∃ a ∈ check_9d2660b36a4d_6.actions, documented check_9d2660b36a4d_6 e a = true) ∧
      ∀ a ∈ check_9d2660b36a4d_6.actions, e.applicable a = .no ∨ documented check_9d2660b36a4d_6 e a = true :=
  complete_iff check_9d2660b36a4d_6 e
set_option maxRecDepth 4096 in
example : tests check_9d2660b36a4d_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十八条（节选）　社会力量举办的公益性养老机构的养老服务收费项目和标准应当与其公益性质和服务质量相适应，接受政府有关部门对其收费项目和标准的监督。
同一义务下的连续要求记录
-/
def check_9d2660b36a4d_38 : Rule :=
  ⟨"社会力量举办的公益性养老机构的养老服务收费项目和标准", ["与其公益性质和服务质量相适应", "接受政府有关部门对其收费项目和标准的监督"]⟩
theorem rule_9d2660b36a4d_38 (e : Evidence) :
    complete check_9d2660b36a4d_38 e = true ↔ e.sameCase = true ∧ e.context check_9d2660b36a4d_38.subject = .yes ∧
      (∃ a ∈ check_9d2660b36a4d_38.actions, documented check_9d2660b36a4d_38 e a = true) ∧
      ∀ a ∈ check_9d2660b36a4d_38.actions, e.applicable a = .no ∨ documented check_9d2660b36a4d_38 e a = true :=
  complete_iff check_9d2660b36a4d_38 e
set_option maxRecDepth 4096 in
example : tests check_9d2660b36a4d_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十三条（节选）　县级人民政府应当设置公益性岗位，在非营利性的养老服务机构和社区优先安排从事养老服务的公益性岗位。
同一义务下的连续要求记录
-/
def check_9d2660b36a4d_53 : Rule :=
  ⟨"县级人民政府", ["设置公益性岗位", "在非营利性的养老服务机构和社区优先安排从事养老服务的公益性岗位"]⟩
theorem rule_9d2660b36a4d_53 (e : Evidence) :
    complete check_9d2660b36a4d_53 e = true ↔ e.sameCase = true ∧ e.context check_9d2660b36a4d_53.subject = .yes ∧
      (∃ a ∈ check_9d2660b36a4d_53.actions, documented check_9d2660b36a4d_53 e a = true) ∧
      ∀ a ∈ check_9d2660b36a4d_53.actions, e.applicable a = .no ∨ documented check_9d2660b36a4d_53 e a = true :=
  complete_iff check_9d2660b36a4d_53 e
set_option maxRecDepth 4096 in
example : tests check_9d2660b36a4d_53 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十条（节选）　自治区应当组织推行长期护理保险制度，重点保障重度失能老年人长期基本护理需求，建立实施长期护理保险制度的多渠道筹资机制、待遇保障机制。
同一义务下的连续要求记录
-/
def check_9d2660b36a4d_60 : Rule :=
  ⟨"自治区", ["组织推行长期护理保险制度", "重点保障重度失能老年人长期基本护理需求", "建立实施长期护理保险制度的多渠道筹资机制、待遇保障机制"]⟩
theorem rule_9d2660b36a4d_60 (e : Evidence) :
    complete check_9d2660b36a4d_60 e = true ↔ e.sameCase = true ∧ e.context check_9d2660b36a4d_60.subject = .yes ∧
      (∃ a ∈ check_9d2660b36a4d_60.actions, documented check_9d2660b36a4d_60 e a = true) ∧
      ∀ a ∈ check_9d2660b36a4d_60.actions, e.applicable a = .no ∨ documented check_9d2660b36a4d_60 e a = true :=
  complete_iff check_9d2660b36a4d_60 e
set_option maxRecDepth 4096 in
example : tests check_9d2660b36a4d_60 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十条（节选）　农业机械生产者、销售者和维修者应当保证农业机械常用零配件的正常供应，及时处理农业机械故障。
同一义务下的连续要求记录
-/
def check_b059cde410f3_20 : Rule :=
  ⟨"农业机械生产者、销售者和维修者", ["保证农业机械常用零配件的正常供应", "及时处理农业机械故障"]⟩
theorem rule_b059cde410f3_20 (e : Evidence) :
    complete check_b059cde410f3_20 e = true ↔ e.sameCase = true ∧ e.context check_b059cde410f3_20.subject = .yes ∧
      (∃ a ∈ check_b059cde410f3_20.actions, documented check_b059cde410f3_20 e a = true) ∧
      ∀ a ∈ check_b059cde410f3_20.actions, e.applicable a = .no ∨ documented check_b059cde410f3_20 e a = true :=
  complete_iff check_b059cde410f3_20 e
set_option maxRecDepth 4096 in
example : tests check_b059cde410f3_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第九条（节选）　农村供水规划应当符合国土空间总体规划,并与村庄规划、城市供水规划等有关规划相衔接，统筹规划地表水水源和地下水水源，优先开发利用地表水水源，优先建设规模化供水工程。
同一义务下的连续要求记录
-/
def check_a762b80d8c52_9 : Rule :=
  ⟨"农村供水规划", ["符合国土空间总体规划,并与村庄规划、城市供水规划等有关规划相衔接", "统筹规划地表水水源和地下水水源", "优先开发利用地表水水源", "优先建设规模化供水工程"]⟩
theorem rule_a762b80d8c52_9 (e : Evidence) :
    complete check_a762b80d8c52_9 e = true ↔ e.sameCase = true ∧ e.context check_a762b80d8c52_9.subject = .yes ∧
      (∃ a ∈ check_a762b80d8c52_9.actions, documented check_a762b80d8c52_9 e a = true) ∧
      ∀ a ∈ check_a762b80d8c52_9.actions, e.applicable a = .no ∨ documented check_a762b80d8c52_9 e a = true :=
  complete_iff check_a762b80d8c52_9 e
set_option maxRecDepth 4096 in
example : tests check_a762b80d8c52_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十七条（节选）　农村公路新建、改建、扩建项目应当按照国家规定的基本建设程序和有关规定进行建设，并实行合同管理制。
同一义务下的连续要求记录
-/
def check_b794883fe0ab_17 : Rule :=
  ⟨"农村公路新建、改建、扩建项目", ["按照国家规定的基本建设程序和有关规定进行建设", "并实行合同管理制"]⟩
theorem rule_b794883fe0ab_17 (e : Evidence) :
    complete check_b794883fe0ab_17 e = true ↔ e.sameCase = true ∧ e.context check_b794883fe0ab_17.subject = .yes ∧
      (∃ a ∈ check_b794883fe0ab_17.actions, documented check_b794883fe0ab_17 e a = true) ∧
      ∀ a ∈ check_b794883fe0ab_17.actions, e.applicable a = .no ∨ documented check_b794883fe0ab_17 e a = true :=
  complete_iff check_b794883fe0ab_17 e
set_option maxRecDepth 4096 in
example : tests check_b794883fe0ab_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十二条（节选）　各级人民政府应当制定有关扶持政策，建立运营补助机制，促进农村客运发展，保障农村客运持续运营，为居民出行提供便利服务。
同一义务下的连续要求记录
-/
def check_b794883fe0ab_32 : Rule :=
  ⟨"各级人民政府", ["制定有关扶持政策", "建立运营补助机制", "促进农村客运发展", "保障农村客运持续运营", "为居民出行提供便利服务"]⟩
theorem rule_b794883fe0ab_32 (e : Evidence) :
    complete check_b794883fe0ab_32 e = true ↔ e.sameCase = true ∧ e.context check_b794883fe0ab_32.subject = .yes ∧
      (∃ a ∈ check_b794883fe0ab_32.actions, documented check_b794883fe0ab_32 e a = true) ∧
      ∀ a ∈ check_b794883fe0ab_32.actions, e.applicable a = .no ∨ documented check_b794883fe0ab_32 e a = true :=
  complete_iff check_b794883fe0ab_32 e
set_option maxRecDepth 4096 in
example : tests check_b794883fe0ab_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十六条（节选）　仲裁委员会裁决劳动人事争议案件应当组成仲裁庭，实行一案一庭制。
同一义务下的连续要求记录
-/
def check_ee0877faad2f_36 : Rule :=
  ⟨"仲裁委员会裁决劳动人事争议案件", ["组成仲裁庭", "实行一案一庭制"]⟩
theorem rule_ee0877faad2f_36 (e : Evidence) :
    complete check_ee0877faad2f_36 e = true ↔ e.sameCase = true ∧ e.context check_ee0877faad2f_36.subject = .yes ∧
      (∃ a ∈ check_ee0877faad2f_36.actions, documented check_ee0877faad2f_36 e a = true) ∧
      ∀ a ∈ check_ee0877faad2f_36.actions, e.applicable a = .no ∨ documented check_ee0877faad2f_36 e a = true :=
  complete_iff check_ee0877faad2f_36 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十六条（节选）　自治区人民政府应当根据古树名木的保护级别，组织、协调古树名木主管部门制定养护技术规范和相应的保护措施，并向社会公布。
同一义务下的连续要求记录
-/
def check_84cb87b14cc1_16 : Rule :=
  ⟨"自治区人民政府", ["根据古树名木的保护级别", "组织、协调古树名木主管部门制定养护技术规范和相应的保护措施", "并向社会公布"]⟩
theorem rule_84cb87b14cc1_16 (e : Evidence) :
    complete check_84cb87b14cc1_16 e = true ↔ e.sameCase = true ∧ e.context check_84cb87b14cc1_16.subject = .yes ∧
      (∃ a ∈ check_84cb87b14cc1_16.actions, documented check_84cb87b14cc1_16 e a = true) ∧
      ∀ a ∈ check_84cb87b14cc1_16.actions, e.applicable a = .no ∨ documented check_84cb87b14cc1_16 e a = true :=
  complete_iff check_84cb87b14cc1_16 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四条（节选）　自治区和设区的市人民政府应当根据经济社会发展状况统筹规划本行政区域的司法鉴定事业，建立司法鉴定管理、司法鉴定法律援助、司法鉴定行业重大专项和民族地区司法鉴定机构专项经费保障机制，推动司法鉴定事业健康发展。
同一义务下的连续要求记录
-/
def check_31a6894971ec_4 : Rule :=
  ⟨"自治区和设区的市人民政府", ["根据经济社会发展状况统筹规划本行政区域的司法鉴定事业", "建立司法鉴定管理、司法鉴定法律援助、司法鉴定行业重大专项和民族地区司法鉴定机构专项经费保障机制", "推动司法鉴定事业健康发展"]⟩
theorem rule_31a6894971ec_4 (e : Evidence) :
    complete check_31a6894971ec_4 e = true ↔ e.sameCase = true ∧ e.context check_31a6894971ec_4.subject = .yes ∧
      (∃ a ∈ check_31a6894971ec_4.actions, documented check_31a6894971ec_4 e a = true) ∧
      ∀ a ∈ check_31a6894971ec_4.actions, e.applicable a = .no ∨ documented check_31a6894971ec_4 e a = true :=
  complete_iff check_31a6894971ec_4 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四条（节选）　开展备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，依照法定权限和程序，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量。
同一义务下的连续要求记录
-/
def check_e2d3e0481cbb_4 : Rule :=
  ⟨"开展备案审查工作", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "依照法定权限和程序", "坚持有件必备、有备必审、有错必纠", "保证党中央决策部署贯彻落实", "保障宪法和法律实施", "保护公民、法人和其他组织的合法权益", "维护国家法制统一", "促进制定机关提高规范性文件质量"]⟩
theorem rule_e2d3e0481cbb_4 (e : Evidence) :
    complete check_e2d3e0481cbb_4 e = true ↔ e.sameCase = true ∧ e.context check_e2d3e0481cbb_4.subject = .yes ∧
      (∃ a ∈ check_e2d3e0481cbb_4.actions, documented check_e2d3e0481cbb_4 e a = true) ∧
      ∀ a ∈ check_e2d3e0481cbb_4.actions, e.applicable a = .no ∨ documented check_e2d3e0481cbb_4 e a = true :=
  complete_iff check_e2d3e0481cbb_4 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三条（节选）　固体废物污染环境防治应当坚持源头防治优先，实行减量化、资源化、无害化和污染担责的原则。
同一义务下的连续要求记录
-/
def check_1bb91f5e4999_3 : Rule :=
  ⟨"固体废物污染环境防治", ["坚持源头防治优先", "实行减量化、资源化、无害化和污染担责的原则"]⟩
theorem rule_1bb91f5e4999_3 (e : Evidence) :
    complete check_1bb91f5e4999_3 e = true ↔ e.sameCase = true ∧ e.context check_1bb91f5e4999_3.subject = .yes ∧
      (∃ a ∈ check_1bb91f5e4999_3.actions, documented check_1bb91f5e4999_3 e a = true) ∧
      ∀ a ∈ check_1bb91f5e4999_3.actions, e.applicable a = .no ∨ documented check_1bb91f5e4999_3 e a = true :=
  complete_iff check_1bb91f5e4999_3 e
set_option maxRecDepth 4096 in
example : tests check_1bb91f5e4999_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第九条（节选）　县级以上人民政府应当制定和实施有利于固体废物污染环境防治的经济、技术政策和措施，将固体废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划，统筹规划固体废物收集、贮存、运输、利用、防治、处置设施建设，提高固体废物源头减量、综合利用以及污染环境防治能力。
同一义务下的连续要求记录
-/
def check_1bb91f5e4999_9 : Rule :=
  ⟨"县级以上人民政府", ["制定和实施有利于固体废物污染环境防治的经济、技术政策和措施", "将固体废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划", "统筹规划固体废物收集、贮存、运输、利用、防治、处置设施建设", "提高固体废物源头减量、综合利用以及污染环境防治能力"]⟩
theorem rule_1bb91f5e4999_9 (e : Evidence) :
    complete check_1bb91f5e4999_9 e = true ↔ e.sameCase = true ∧ e.context check_1bb91f5e4999_9.subject = .yes ∧
      (∃ a ∈ check_1bb91f5e4999_9.actions, documented check_1bb91f5e4999_9 e a = true) ∧
      ∀ a ∈ check_1bb91f5e4999_9.actions, e.applicable a = .no ∨ documented check_1bb91f5e4999_9 e a = true :=
  complete_iff check_1bb91f5e4999_9 e
set_option maxRecDepth 4096 in
example : tests check_1bb91f5e4999_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十条（节选）　自治区人民政府应当推动建立固体废物污染环境防治联防联控机制，统筹协调固体废物污染防治跨区域合作，推动固体废物污染防治。
同一义务下的连续要求记录
-/
def check_1bb91f5e4999_10 : Rule :=
  ⟨"自治区人民政府", ["推动建立固体废物污染环境防治联防联控机制", "统筹协调固体废物污染防治跨区域合作", "推动固体废物污染防治"]⟩
theorem rule_1bb91f5e4999_10 (e : Evidence) :
    complete check_1bb91f5e4999_10 e = true ↔ e.sameCase = true ∧ e.context check_1bb91f5e4999_10.subject = .yes ∧
      (∃ a ∈ check_1bb91f5e4999_10.actions, documented check_1bb91f5e4999_10 e a = true) ∧
      ∀ a ∈ check_1bb91f5e4999_10.actions, e.applicable a = .no ∨ documented check_1bb91f5e4999_10 e a = true :=
  complete_iff check_1bb91f5e4999_10 e
set_option maxRecDepth 4096 in
example : tests check_1bb91f5e4999_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十九条（节选）　县级以上人民政府应当制定、实施秸秆综合利用方案，建立健全秸秆收集、储存、运输、转化、利用体系，推进秸秆肥料化、饲料化、能源化、原料化、基料化等综合利用，并加强对秸秆的综合利用实施监督管理。
同一义务下的连续要求记录
-/
def check_1bb91f5e4999_19 : Rule :=
  ⟨"县级以上人民政府", ["制定、实施秸秆综合利用方案", "建立健全秸秆收集、储存、运输、转化、利用体系", "推进秸秆肥料化、饲料化、能源化、原料化、基料化等综合利用", "并加强对秸秆的综合利用实施监督管理"]⟩
theorem rule_1bb91f5e4999_19 (e : Evidence) :
    complete check_1bb91f5e4999_19 e = true ↔ e.sameCase = true ∧ e.context check_1bb91f5e4999_19.subject = .yes ∧
      (∃ a ∈ check_1bb91f5e4999_19.actions, documented check_1bb91f5e4999_19 e a = true) ∧
      ∀ a ∈ check_1bb91f5e4999_19.actions, e.applicable a = .no ∨ documented check_1bb91f5e4999_19 e a = true :=
  complete_iff check_1bb91f5e4999_19 e
set_option maxRecDepth 4096 in
example : tests check_1bb91f5e4999_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第九条（节选）　各级人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强土壤污染防治的宣传教育，普及土壤污染防治相关科学知识，提高全社会的土壤污染防治意识，引导公众依法参与土壤污染防治工作。
同一义务下的连续要求记录
-/
def check_47c7ed41ecfb_9 : Rule :=
  ⟨"各级人民政府及其有关部门、基层群众性自治组织和新闻媒体", ["加强土壤污染防治的宣传教育", "普及土壤污染防治相关科学知识", "提高全社会的土壤污染防治意识", "引导公众依法参与土壤污染防治工作"]⟩
theorem rule_47c7ed41ecfb_9 (e : Evidence) :
    complete check_47c7ed41ecfb_9 e = true ↔ e.sameCase = true ∧ e.context check_47c7ed41ecfb_9.subject = .yes ∧
      (∃ a ∈ check_47c7ed41ecfb_9.actions, documented check_47c7ed41ecfb_9 e a = true) ∧
      ∀ a ∈ check_47c7ed41ecfb_9.actions, e.applicable a = .no ∨ documented check_47c7ed41ecfb_9 e a = true :=
  complete_iff check_47c7ed41ecfb_9 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十四条（节选）　自治区人民政府生态环境主管部门应当会同自然资源主管部门制定建设用地土壤污染风险管控和修复名录，按照规定向社会公开，并根据风险管控、修复情况适时更新。
同一义务下的连续要求记录
-/
def check_47c7ed41ecfb_44 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", ["会同自然资源主管部门制定建设用地土壤污染风险管控和修复名录", "按照规定向社会公开", "并根据风险管控、修复情况适时更新"]⟩
theorem rule_47c7ed41ecfb_44 (e : Evidence) :
    complete check_47c7ed41ecfb_44 e = true ↔ e.sameCase = true ∧ e.context check_47c7ed41ecfb_44.subject = .yes ∧
      (∃ a ∈ check_47c7ed41ecfb_44.actions, documented check_47c7ed41ecfb_44 e a = true) ∧
      ∀ a ∈ check_47c7ed41ecfb_44.actions, e.applicable a = .no ∨ documented check_47c7ed41ecfb_44 e a = true :=
  complete_iff check_47c7ed41ecfb_44 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十六条（节选）　自治区人民政府生态环境主管部门应当会同自然资源主管部门对土壤污染风险评估报告进行评审，及时将经评审需要实施风险管控、修复的地块纳入建设用地土壤污染风险管控和修复名录，并定期向国务院生态环境主管部门报告。
同一义务下的连续要求记录
-/
def check_47c7ed41ecfb_46 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", ["会同自然资源主管部门对土壤污染风险评估报告进行评审", "及时将经评审需要实施风险管控、修复的地块纳入建设用地土壤污染风险管控和修复名录", "并定期向国务院生态环境主管部门报告"]⟩
theorem rule_47c7ed41ecfb_46 (e : Evidence) :
    complete check_47c7ed41ecfb_46 e = true ↔ e.sameCase = true ∧ e.context check_47c7ed41ecfb_46.subject = .yes ∧
      (∃ a ∈ check_47c7ed41ecfb_46.actions, documented check_47c7ed41ecfb_46 e a = true) ∧
      ∀ a ∈ check_47c7ed41ecfb_46.actions, e.applicable a = .no ∨ documented check_47c7ed41ecfb_46 e a = true :=
  complete_iff check_47c7ed41ecfb_46 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三条（节选）　地方金融监督管理应当遵循积极稳妥、安全审慎、创新发展的原则，坚持促进发展与防范风险相结合，积极引导地方金融组织合法合规经营，保持地方金融安全、高效、稳健运行，推动金融服务实体经济，促进经济社会高质量发展。
同一义务下的连续要求记录
-/
def check_5d3eb1b531dd_3 : Rule :=
  ⟨"地方金融监督管理", ["遵循积极稳妥、安全审慎、创新发展的原则", "坚持促进发展与防范风险相结合", "积极引导地方金融组织合法合规经营", "保持地方金融安全、高效、稳健运行", "推动金融服务实体经济", "促进经济社会高质量发展"]⟩
theorem rule_5d3eb1b531dd_3 (e : Evidence) :
    complete check_5d3eb1b531dd_3 e = true ↔ e.sameCase = true ∧ e.context check_5d3eb1b531dd_3.subject = .yes ∧
      (∃ a ∈ check_5d3eb1b531dd_3.actions, documented check_5d3eb1b531dd_3 e a = true) ∧
      ∀ a ∈ check_5d3eb1b531dd_3.actions, e.applicable a = .no ∨ documented check_5d3eb1b531dd_3 e a = true :=
  complete_iff check_5d3eb1b531dd_3 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十二条（节选）　自治区人民政府地方金融监督管理部门应当建立地方金融组织信息公示制度，公布并定期更新地方金融组织名单以及相关行政许可、授权、备案等信息。
同一义务下的连续要求记录
-/
def check_5d3eb1b531dd_22 : Rule :=
  ⟨"自治区人民政府地方金融监督管理部门", ["建立地方金融组织信息公示制度", "公布并定期更新地方金融组织名单以及相关行政许可、授权、备案等信息"]⟩
theorem rule_5d3eb1b531dd_22 (e : Evidence) :
    complete check_5d3eb1b531dd_22 e = true ↔ e.sameCase = true ∧ e.context check_5d3eb1b531dd_22.subject = .yes ∧
      (∃ a ∈ check_5d3eb1b531dd_22.actions, documented check_5d3eb1b531dd_22 e a = true) ∧
      ∀ a ∈ check_5d3eb1b531dd_22.actions, e.applicable a = .no ∨ documented check_5d3eb1b531dd_22 e a = true :=
  complete_iff check_5d3eb1b531dd_22 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十七条（节选）　县级以上人民政府应当制定并完善金融发展政策和措施，完善社会信用体系建设，统筹直接融资与间接融资、传统金融业态与新型金融业态协调发展，支持发展普惠金融、绿色金融和科技金融，推进地方金融产业高质量发展。
同一义务下的连续要求记录
-/
def check_5d3eb1b531dd_27 : Rule :=
  ⟨"县级以上人民政府", ["制定并完善金融发展政策和措施", "完善社会信用体系建设", "统筹直接融资与间接融资、传统金融业态与新型金融业态协调发展", "支持发展普惠金融、绿色金融和科技金融", "推进地方金融产业高质量发展"]⟩
theorem rule_5d3eb1b531dd_27 (e : Evidence) :
    complete check_5d3eb1b531dd_27 e = true ↔ e.sameCase = true ∧ e.context check_5d3eb1b531dd_27.subject = .yes ∧
      (∃ a ∈ check_5d3eb1b531dd_27.actions, documented check_5d3eb1b531dd_27 e a = true) ∧
      ∀ a ∈ check_5d3eb1b531dd_27.actions, e.applicable a = .no ∨ documented check_5d3eb1b531dd_27 e a = true :=
  complete_iff check_5d3eb1b531dd_27 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十八条（节选）　自治区、设区的市人民政府应当根据国民经济和社会发展规划以及上级金融发展规划，制定本行政区域的金融发展规划。
同一义务下的连续要求记录
-/
def check_5d3eb1b531dd_28 : Rule :=
  ⟨"自治区、设区的市人民政府", ["根据国民经济和社会发展规划以及上级金融发展规划", "制定本行政区域的金融发展规划"]⟩
theorem rule_5d3eb1b531dd_28 (e : Evidence) :
    complete check_5d3eb1b531dd_28 e = true ↔ e.sameCase = true ∧ e.context check_5d3eb1b531dd_28.subject = .yes ∧
      (∃ a ∈ check_5d3eb1b531dd_28.actions, documented check_5d3eb1b531dd_28 e a = true) ∧
      ∀ a ∈ check_5d3eb1b531dd_28.actions, e.applicable a = .no ∨ documented check_5d3eb1b531dd_28 e a = true :=
  complete_iff check_5d3eb1b531dd_28 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第四条（节选）　房地产开发必须坚持由城市人民政府统一管理，按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设。
同一义务下的连续要求记录
-/
def check_9dd09d1d19e5_4 : Rule :=
  ⟨"房地产开发", ["坚持由城市人民政府统一管理", "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"]⟩
theorem rule_9dd09d1d19e5_4 (e : Evidence) :
    complete check_9dd09d1d19e5_4 e = true ↔ e.sameCase = true ∧ e.context check_9dd09d1d19e5_4.subject = .yes ∧
      (∃ a ∈ check_9dd09d1d19e5_4.actions, documented check_9dd09d1d19e5_4 e a = true) ∧
      ∀ a ∈ check_9dd09d1d19e5_4.actions, e.applicable a = .no ∨ documented check_9dd09d1d19e5_4 e a = true :=
  complete_iff check_9dd09d1d19e5_4 e
set_option maxRecDepth 4096 in
example : tests check_9dd09d1d19e5_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第七条（节选）　边境地区应当建立完善边境多元化解矛盾纠纷机制，健全边境调解组织和服务机构，为边民纠纷、边境旅游、边境贸易等提供化解矛盾纠纷服务。
同一义务下的连续要求记录
-/
def check_e482dc81a3c5_7 : Rule :=
  ⟨"边境地区", ["建立完善边境多元化解矛盾纠纷机制", "健全边境调解组织和服务机构", "为边民纠纷、边境旅游、边境贸易等提供化解矛盾纠纷服务"]⟩
theorem rule_e482dc81a3c5_7 (e : Evidence) :
    complete check_e482dc81a3c5_7 e = true ↔ e.sameCase = true ∧ e.context check_e482dc81a3c5_7.subject = .yes ∧
      (∃ a ∈ check_e482dc81a3c5_7.actions, documented check_e482dc81a3c5_7 e a = true) ∧
      ∀ a ∈ check_e482dc81a3c5_7.actions, e.applicable a = .no ∨ documented check_e482dc81a3c5_7 e a = true :=
  complete_iff check_e482dc81a3c5_7 e
set_option maxRecDepth 4096 in
example : tests check_e482dc81a3c5_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第九条（节选）　负责统筹协调多元化解矛盾纠纷的机构应当加强协调指导、调查研究、督促落实等工作，健全多元化解矛盾纠纷工作综合机制，统筹建立本地区一站式矛盾纠纷调处中心，促进多种化解途径有效衔接。
同一义务下的连续要求记录
-/
def check_e482dc81a3c5_9 : Rule :=
  ⟨"负责统筹协调多元化解矛盾纠纷的机构", ["加强协调指导、调查研究、督促落实等工作", "健全多元化解矛盾纠纷工作综合机制", "统筹建立本地区一站式矛盾纠纷调处中心", "促进多种化解途径有效衔接"]⟩
theorem rule_e482dc81a3c5_9 (e : Evidence) :
    complete check_e482dc81a3c5_9 e = true ↔ e.sameCase = true ∧ e.context check_e482dc81a3c5_9.subject = .yes ∧
      (∃ a ∈ check_e482dc81a3c5_9.actions, documented check_e482dc81a3c5_9 e a = true) ∧
      ∀ a ∈ check_e482dc81a3c5_9.actions, e.applicable a = .no ∨ documented check_e482dc81a3c5_9 e a = true :=
  complete_iff check_e482dc81a3c5_9 e
set_option maxRecDepth 4096 in
example : tests check_e482dc81a3c5_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十一条（节选）　自治区人民政府大数据主管部门应当会同有关部门推进自治区公共数据标准体系建设，制定和完善公共数据处理和安全管理标准并推动实施。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_21 : Rule :=
  ⟨"自治区人民政府大数据主管部门", ["会同有关部门推进自治区公共数据标准体系建设", "制定和完善公共数据处理和安全管理标准并推动实施"]⟩
theorem rule_78b8edc354ce_21 (e : Evidence) :
    complete check_78b8edc354ce_21 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_21.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_21.actions, documented check_78b8edc354ce_21 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_21.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_21 e a = true :=
  complete_iff check_78b8edc354ce_21 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十八条（节选）　公共数据开放应当遵循分类分级、公正公平、需求导向、安全可控、便捷高效的原则，在法律、法规允许范围内最大程度开放。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_38 : Rule :=
  ⟨"公共数据开放", ["遵循分类分级、公正公平、需求导向、安全可控、便捷高效的原则", "在法律、法规允许范围内最大程度开放"]⟩
theorem rule_78b8edc354ce_38 (e : Evidence) :
    complete check_78b8edc354ce_38 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_38.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_38.actions, documented check_78b8edc354ce_38 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_38.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_38 e a = true :=
  complete_iff check_78b8edc354ce_38 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十一条（节选）　自然人、法人和非法人组织应当依法开展数据交易活动，遵循自愿、平等、公平和诚实信用原则，遵守数据交易相关法律法规和商业道德，履行数据安全保护、个人信息保护等义务。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_51 : Rule :=
  ⟨"自然人、法人和非法人组织", ["依法开展数据交易活动", "遵循自愿、平等、公平和诚实信用原则", "遵守数据交易相关法律法规和商业道德", "履行数据安全保护、个人信息保护等义务"]⟩
theorem rule_78b8edc354ce_51 (e : Evidence) :
    complete check_78b8edc354ce_51 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_51.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_51.actions, documented check_78b8edc354ce_51 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_51.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_51 e a = true :=
  complete_iff check_78b8edc354ce_51 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_51 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十六条（节选）　自治区人民政府应当组织有关部门依法制定数据市场监管标准，完善数据市场监管程序。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_56 : Rule :=
  ⟨"自治区人民政府", ["组织有关部门依法制定数据市场监管标准", "完善数据市场监管程序"]⟩
theorem rule_78b8edc354ce_56 (e : Evidence) :
    complete check_78b8edc354ce_56 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_56.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_56.actions, documented check_78b8edc354ce_56 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_56.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_56 e a = true :=
  complete_iff check_78b8edc354ce_56 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_56 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十八条（节选）　自治区有关部门应当围绕数据的产生、传输、存储、计算与应用环节，推动数字技术创新，加强关键核心技术攻关、技术基础研究和技术成果转化，推动数字领域科技创新平台建设。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_58 : Rule :=
  ⟨"自治区有关部门", ["围绕数据的产生、传输、存储、计算与应用环节", "推动数字技术创新", "加强关键核心技术攻关、技术基础研究和技术成果转化", "推动数字领域科技创新平台建设"]⟩
theorem rule_78b8edc354ce_58 (e : Evidence) :
    complete check_78b8edc354ce_58 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_58.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_58.actions, documented check_78b8edc354ce_58 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_58.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_58 e a = true :=
  complete_iff check_78b8edc354ce_58 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_58 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十九条（节选）　自治区人民政府大数据主管部门应当会同有关部门按照国家规定建立重要数据目录管理机制，对列入目录的数据进行重点保护。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_69 : Rule :=
  ⟨"自治区人民政府大数据主管部门", ["会同有关部门按照国家规定建立重要数据目录管理机制", "对列入目录的数据进行重点保护"]⟩
theorem rule_78b8edc354ce_69 (e : Evidence) :
    complete check_78b8edc354ce_69 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_69.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_69.actions, documented check_78b8edc354ce_69 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_69.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_69 e a = true :=
  complete_iff check_78b8edc354ce_69 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_69 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十四条（节选）　数据安全责任主体应当根据国家数据安全保护有关要求，建立数据销毁处置机制，合理确定销毁方式。
同一义务下的连续要求记录
-/
def check_78b8edc354ce_74 : Rule :=
  ⟨"数据安全责任主体", ["根据国家数据安全保护有关要求", "建立数据销毁处置机制", "合理确定销毁方式"]⟩
theorem rule_78b8edc354ce_74 (e : Evidence) :
    complete check_78b8edc354ce_74 e = true ↔ e.sameCase = true ∧ e.context check_78b8edc354ce_74.subject = .yes ∧
      (∃ a ∈ check_78b8edc354ce_74.actions, documented check_78b8edc354ce_74 e a = true) ∧
      ∀ a ∈ check_78b8edc354ce_74.actions, e.applicable a = .no ∨ documented check_78b8edc354ce_74 e a = true :=
  complete_iff check_78b8edc354ce_74 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_74 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十九条（节选）　县级以上人民政府每年应当对义务教育经费安排使用情况进行审计并及时公告，接受社会的监督。
同一义务下的连续要求记录
-/
def check_ef1d1c65a24d_29 : Rule :=
  ⟨"县级以上人民政府每年", ["对义务教育经费安排使用情况进行审计并及时公告", "接受社会的监督"]⟩
theorem rule_ef1d1c65a24d_29 (e : Evidence) :
    complete check_ef1d1c65a24d_29 e = true ↔ e.sameCase = true ∧ e.context check_ef1d1c65a24d_29.subject = .yes ∧
      (∃ a ∈ check_ef1d1c65a24d_29.actions, documented check_ef1d1c65a24d_29 e a = true) ∧
      ∀ a ∈ check_ef1d1c65a24d_29.actions, e.applicable a = .no ∨ documented check_ef1d1c65a24d_29 e a = true :=
  complete_iff check_ef1d1c65a24d_29 e
set_option maxRecDepth 4096 in
example : tests check_ef1d1c65a24d_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第五条（节选）　本行政区域内的国家机关、社会团体、企业事业单位等组织和个人应当尊重代表的权利，支持代表依法执行代表职务，为代表执行代表职务提供保障。
同一义务下的连续要求记录
-/
def check_ffa403c61c12_5 : Rule :=
  ⟨"本行政区域内的国家机关、社会团体、企业事业单位等组织和个人", ["尊重代表的权利", "支持代表依法执行代表职务", "为代表执行代表职务提供保障"]⟩
theorem rule_ffa403c61c12_5 (e : Evidence) :
    complete check_ffa403c61c12_5 e = true ↔ e.sameCase = true ∧ e.context check_ffa403c61c12_5.subject = .yes ∧
      (∃ a ∈ check_ffa403c61c12_5.actions, documented check_ffa403c61c12_5 e a = true) ∧
      ∀ a ∈ check_ffa403c61c12_5.actions, e.applicable a = .no ∨ documented check_ffa403c61c12_5 e a = true :=
  complete_iff check_ffa403c61c12_5 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第七条（节选）　代表应当围绕会议议题发表意见，遵守议事规则。
同一义务下的连续要求记录
-/
def check_ffa403c61c12_7 : Rule :=
  ⟨"代表", ["围绕会议议题发表意见", "遵守议事规则"]⟩
theorem rule_ffa403c61c12_7 (e : Evidence) :
    complete check_ffa403c61c12_7 e = true ↔ e.sameCase = true ∧ e.context check_ffa403c61c12_7.subject = .yes ∧
      (∃ a ∈ check_ffa403c61c12_7.actions, documented check_ffa403c61c12_7 e a = true) ∧
      ∀ a ∈ check_ffa403c61c12_7.actions, e.applicable a = .no ∨ documented check_ffa403c61c12_7 e a = true :=
  complete_iff check_ffa403c61c12_7 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十二条（节选）　规划区内的各项建设用地和建设工程应当符合城乡规划，依法取得规划许可。
同一义务下的连续要求记录
-/
def check_eb01f3285929_22 : Rule :=
  ⟨"规划区内的各项建设用地和建设工程", ["符合城乡规划", "依法取得规划许可"]⟩
theorem rule_eb01f3285929_22 (e : Evidence) :
    complete check_eb01f3285929_22 e = true ↔ e.sameCase = true ∧ e.context check_eb01f3285929_22.subject = .yes ∧
      (∃ a ∈ check_eb01f3285929_22.actions, documented check_eb01f3285929_22 e a = true) ∧
      ∀ a ∈ check_eb01f3285929_22.actions, e.applicable a = .no ∨ documented check_eb01f3285929_22 e a = true :=
  complete_iff check_eb01f3285929_22 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十二条（节选）　社区应当建立居务监督委员会，对居民委员会工作进行监督。
同一义务下的连续要求记录
-/
def check_f322ead241b9_22 : Rule :=
  ⟨"社区", ["建立居务监督委员会", "对居民委员会工作进行监督"]⟩
theorem rule_f322ead241b9_22 (e : Evidence) :
    complete check_f322ead241b9_22 e = true ↔ e.sameCase = true ∧ e.context check_f322ead241b9_22.subject = .yes ∧
      (∃ a ∈ check_f322ead241b9_22.actions, documented check_f322ead241b9_22 e a = true) ∧
      ∀ a ∈ check_f322ead241b9_22.actions, e.applicable a = .no ∨ documented check_f322ead241b9_22 e a = true :=
  complete_iff check_f322ead241b9_22 e
set_option maxRecDepth 4096 in
example : tests check_f322ead241b9_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十四条（节选）　收支账目应当及时公布，接受居民监督。
同一义务下的连续要求记录
-/
def check_f322ead241b9_24 : Rule :=
  ⟨"收支账目", ["及时公布", "接受居民监督"]⟩
theorem rule_f322ead241b9_24 (e : Evidence) :
    complete check_f322ead241b9_24 e = true ↔ e.sameCase = true ∧ e.context check_f322ead241b9_24.subject = .yes ∧
      (∃ a ∈ check_f322ead241b9_24.actions, documented check_f322ead241b9_24 e a = true) ∧
      ∀ a ∈ check_f322ead241b9_24.actions, e.applicable a = .no ∨ documented check_f322ead241b9_24 e a = true :=
  complete_iff check_f322ead241b9_24 e
set_option maxRecDepth 4096 in
example : tests check_f322ead241b9_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十三条（节选）　工会应当关心职工生活，开展互助互济活动，对困难职工进行救济和帮扶。
同一义务下的连续要求记录
-/
def check_2b85398524fc_23 : Rule :=
  ⟨"工会", ["关心职工生活", "开展互助互济活动", "对困难职工进行救济和帮扶"]⟩
theorem rule_2b85398524fc_23 (e : Evidence) :
    complete check_2b85398524fc_23 e = true ↔ e.sameCase = true ∧ e.context check_2b85398524fc_23.subject = .yes ∧
      (∃ a ∈ check_2b85398524fc_23.actions, documented check_2b85398524fc_23 e a = true) ∧
      ∀ a ∈ check_2b85398524fc_23.actions, e.applicable a = .no ∨ documented check_2b85398524fc_23 e a = true :=
  complete_iff check_2b85398524fc_23 e
set_option maxRecDepth 4096 in
example : tests check_2b85398524fc_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、青年联合会、学生联合会、少年先锋队、关心下一代工作委员会、居民委员会、村民委员会以及其他组织应当发挥各自作用，协助各级人民政府做好未成年人保护工作。
同一义务下的连续要求记录
-/
def check_8874921c0d76_4 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、青年联合会、学生联合会、少年先锋队、关心下一代工作委员会、居民委员会、村民委员会以及其他组织", ["发挥各自作用", "协助各级人民政府做好未成年人保护工作"]⟩
theorem rule_8874921c0d76_4 (e : Evidence) :
    complete check_8874921c0d76_4 e = true ↔ e.sameCase = true ∧ e.context check_8874921c0d76_4.subject = .yes ∧
      (∃ a ∈ check_8874921c0d76_4.actions, documented check_8874921c0d76_4 e a = true) ∧
      ∀ a ∈ check_8874921c0d76_4.actions, e.applicable a = .no ∨ documented check_8874921c0d76_4 e a = true :=
  complete_iff check_8874921c0d76_4 e
set_option maxRecDepth 4096 in
example : tests check_8874921c0d76_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十七条（节选）　学校应当对未成年学生进行爱国主义、民族团结、思想道德、法律知识、健康知识、优秀传统文化、环境保护、安全避险和公共秩序等教育，并将其纳入学校教学计划。
同一义务下的连续要求记录
-/
def check_8874921c0d76_17 : Rule :=
  ⟨"学校", ["对未成年学生进行爱国主义、民族团结、思想道德、法律知识、健康知识、优秀传统文化、环境保护、安全避险和公共秩序等教育", "并将其纳入学校教学计划"]⟩
theorem rule_8874921c0d76_17 (e : Evidence) :
    complete check_8874921c0d76_17 e = true ↔ e.sameCase = true ∧ e.context check_8874921c0d76_17.subject = .yes ∧
      (∃ a ∈ check_8874921c0d76_17.actions, documented check_8874921c0d76_17 e a = true) ∧
      ∀ a ∈ check_8874921c0d76_17.actions, e.applicable a = .no ∨ documented check_8874921c0d76_17 e a = true :=
  complete_iff check_8874921c0d76_17 e
set_option maxRecDepth 4096 in
example : tests check_8874921c0d76_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第二十一条（节选）　县级以上红十字会应当建立财务管理、内部控制、审计公开和监督检查等制度，建立健全监事会等内部监督制约机制。
同一义务下的连续要求记录
-/
def check_bedbd3cbe742_21 : Rule :=
  ⟨"县级以上红十字会", ["建立财务管理、内部控制、审计公开和监督检查等制度", "建立健全监事会等内部监督制约机制"]⟩
theorem rule_bedbd3cbe742_21 (e : Evidence) :
    complete check_bedbd3cbe742_21 e = true ↔ e.sameCase = true ∧ e.context check_bedbd3cbe742_21.subject = .yes ∧
      (∃ a ∈ check_bedbd3cbe742_21.actions, documented check_bedbd3cbe742_21 e a = true) ∧
      ∀ a ∈ check_bedbd3cbe742_21.actions, e.applicable a = .no ∨ documented check_bedbd3cbe742_21 e a = true :=
  complete_iff check_bedbd3cbe742_21 e
set_option maxRecDepth 4096 in
example : tests check_bedbd3cbe742_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十二条（节选）　已经开垦的河流沿岸坡地、水土流失严重地区应当按照退耕还林规划逐步退耕还林还草，防止水土流失。
同一义务下的连续要求记录
-/
def check_43f787d9297f_22 : Rule :=
  ⟨"已经开垦的河流沿岸坡地、水土流失严重地区", ["按照退耕还林规划逐步退耕还林还草", "防止水土流失"]⟩
theorem rule_43f787d9297f_22 (e : Evidence) :
    complete check_43f787d9297f_22 e = true ↔ e.sameCase = true ∧ e.context check_43f787d9297f_22.subject = .yes ∧
      (∃ a ∈ check_43f787d9297f_22.actions, documented check_43f787d9297f_22 e a = true) ∧
      ∀ a ∈ check_43f787d9297f_22.actions, e.applicable a = .no ∨ documented check_43f787d9297f_22 e a = true :=
  complete_iff check_43f787d9297f_22 e
set_option maxRecDepth 4096 in
example : tests check_43f787d9297f_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十九条（节选）　石山景点的开发应当符合巴马盘阳河流域生态环境保护总体规划，维护自然山体的完整性。
同一义务下的连续要求记录
-/
def check_43f787d9297f_49 : Rule :=
  ⟨"石山景点的开发", ["符合巴马盘阳河流域生态环境保护总体规划", "维护自然山体的完整性"]⟩
theorem rule_43f787d9297f_49 (e : Evidence) :
    complete check_43f787d9297f_49 e = true ↔ e.sameCase = true ∧ e.context check_43f787d9297f_49.subject = .yes ∧
      (∃ a ∈ check_43f787d9297f_49.actions, documented check_43f787d9297f_49 e a = true) ∧
      ∀ a ∈ check_43f787d9297f_49.actions, e.applicable a = .no ∨ documented check_43f787d9297f_49 e a = true :=
  complete_iff check_43f787d9297f_49 e
set_option maxRecDepth 4096 in
example : tests check_43f787d9297f_49 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十五条（节选）　自治区人民政府广播电视等有关行政主管部门应当组织开展广播电视传输运营服务质量评价活动，对广播电视传输运营服务提供者的服务质量进行不定期抽查，并向社会公布抽查结果。
同一义务下的连续要求记录
-/
def check_8980488282e3_25 : Rule :=
  ⟨"自治区人民政府广播电视等有关行政主管部门", ["组织开展广播电视传输运营服务质量评价活动", "对广播电视传输运营服务提供者的服务质量进行不定期抽查", "并向社会公布抽查结果"]⟩
theorem rule_8980488282e3_25 (e : Evidence) :
    complete check_8980488282e3_25 e = true ↔ e.sameCase = true ∧ e.context check_8980488282e3_25.subject = .yes ∧
      (∃ a ∈ check_8980488282e3_25.actions, documented check_8980488282e3_25 e a = true) ∧
      ∀ a ∈ check_8980488282e3_25.actions, e.applicable a = .no ∨ documented check_8980488282e3_25 e a = true :=
  complete_iff check_8980488282e3_25 e
set_option maxRecDepth 4096 in
example : tests check_8980488282e3_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十九条（节选）　承包方在工程建设中必须执行国家和自治区有关建设工程招标投标、质量、安全、现场管理和环境保护的法律、法规和规章规定，并接受有关行政主管部门的监督和检查。
同一义务下的连续要求记录
-/
def check_6dcfe50c32d3_19 : Rule :=
  ⟨"承包方在工程建设中", ["执行国家和自治区有关建设工程招标投标、质量、安全、现场管理和环境保护的法律、法规和规章规定", "并接受有关行政主管部门的监督和检查"]⟩
theorem rule_6dcfe50c32d3_19 (e : Evidence) :
    complete check_6dcfe50c32d3_19 e = true ↔ e.sameCase = true ∧ e.context check_6dcfe50c32d3_19.subject = .yes ∧
      (∃ a ∈ check_6dcfe50c32d3_19.actions, documented check_6dcfe50c32d3_19 e a = true) ∧
      ∀ a ∈ check_6dcfe50c32d3_19.actions, e.applicable a = .no ∨ documented check_6dcfe50c32d3_19 e a = true :=
  complete_iff check_6dcfe50c32d3_19 e
set_option maxRecDepth 4096 in
example : tests check_6dcfe50c32d3_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第九条（节选）　从事工程勘察设计活动的专业技术人员应当依法取得相应的执业资格证书，并在执业资格证书许可的范围内从事工程勘察设计活动。
同一义务下的连续要求记录
-/
def check_992dd5d68951_9 : Rule :=
  ⟨"从事工程勘察设计活动的专业技术人员", ["依法取得相应的执业资格证书", "并在执业资格证书许可的范围内从事工程勘察设计活动"]⟩
theorem rule_992dd5d68951_9 (e : Evidence) :
    complete check_992dd5d68951_9 e = true ↔ e.sameCase = true ∧ e.context check_992dd5d68951_9.subject = .yes ∧
      (∃ a ∈ check_992dd5d68951_9.actions, documented check_992dd5d68951_9 e a = true) ∧
      ∀ a ∈ check_992dd5d68951_9.actions, e.applicable a = .no ∨ documented check_992dd5d68951_9 e a = true :=
  complete_iff check_992dd5d68951_9 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十一条（节选）　工程勘察设计文件的编制应当依据批准的项目工程可行性研究报告，符合有关法律、法规和规章的规定，执行国家和自治区工程建设的技术标准、规范、规程，并遵守合同的约定。
同一义务下的连续要求记录
-/
def check_992dd5d68951_21 : Rule :=
  ⟨"工程勘察设计文件的编制", ["依据批准的项目工程可行性研究报告", "符合有关法律、法规和规章的规定", "执行国家和自治区工程建设的技术标准、规范、规程", "并遵守合同的约定"]⟩
theorem rule_992dd5d68951_21 (e : Evidence) :
    complete check_992dd5d68951_21 e = true ↔ e.sameCase = true ∧ e.context check_992dd5d68951_21.subject = .yes ∧
      (∃ a ∈ check_992dd5d68951_21.actions, documented check_992dd5d68951_21 e a = true) ∧
      ∀ a ∈ check_992dd5d68951_21.actions, e.applicable a = .no ∨ documented check_992dd5d68951_21 e a = true :=
  complete_iff check_992dd5d68951_21 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十二条（节选）　工程勘察阶段划分应当与工程建设实际需要相适应，符合规划选址、可行性研究、设计、施工等要求。
同一义务下的连续要求记录
-/
def check_992dd5d68951_22 : Rule :=
  ⟨"工程勘察阶段划分", ["与工程建设实际需要相适应", "符合规划选址、可行性研究、设计、施工等要求"]⟩
theorem rule_992dd5d68951_22 (e : Evidence) :
    complete check_992dd5d68951_22 e = true ↔ e.sameCase = true ∧ e.context check_992dd5d68951_22.subject = .yes ∧
      (∃ a ∈ check_992dd5d68951_22.actions, documented check_992dd5d68951_22 e a = true) ∧
      ∀ a ∈ check_992dd5d68951_22.actions, e.applicable a = .no ∨ documented check_992dd5d68951_22 e a = true :=
  complete_iff check_992dd5d68951_22 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十条（节选）　开发区应当合理安排开发用地，科学控制开发强度，提高土地利用效率，实现可持续发展。
同一义务下的连续要求记录
-/
def check_be749c895b3d_10 : Rule :=
  ⟨"开发区", ["合理安排开发用地", "科学控制开发强度", "提高土地利用效率", "实现可持续发展"]⟩
theorem rule_be749c895b3d_10 (e : Evidence) :
    complete check_be749c895b3d_10 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_10.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_10.actions, documented check_be749c895b3d_10 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_10.actions, e.applicable a = .no ∨ documented check_be749c895b3d_10 e a = true :=
  complete_iff check_be749c895b3d_10 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十一条（节选）　开发区应当依法合理、节约集约开发利用土地、水域、空域资源，统筹地上地下空间，鼓励建设多层标准厂房。
同一义务下的连续要求记录
-/
def check_be749c895b3d_11 : Rule :=
  ⟨"开发区", ["依法合理、节约集约开发利用土地、水域、空域资源", "统筹地上地下空间", "鼓励建设多层标准厂房"]⟩
theorem rule_be749c895b3d_11 (e : Evidence) :
    complete check_be749c895b3d_11 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_11.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_11.actions, documented check_be749c895b3d_11 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_11.actions, e.applicable a = .no ∨ documented check_be749c895b3d_11 e a = true :=
  complete_iff check_be749c895b3d_11 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十一条（节选）　实行法定机构治理的开发区应当建立决策、执行、监督体系，创新管理方式，建立权责明确、管理高效、信息公开、运转协调的管理体制机制。
同一义务下的连续要求记录
-/
def check_be749c895b3d_21 : Rule :=
  ⟨"实行法定机构治理的开发区", ["建立决策、执行、监督体系", "创新管理方式", "建立权责明确、管理高效、信息公开、运转协调的管理体制机制"]⟩
theorem rule_be749c895b3d_21 (e : Evidence) :
    complete check_be749c895b3d_21 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_21.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_21.actions, documented check_be749c895b3d_21 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_21.actions, e.applicable a = .no ∨ documented check_be749c895b3d_21 e a = true :=
  complete_iff check_be749c895b3d_21 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十四条（节选）　自治区、设区的市人民政府应当对授权事项实行目录管理，向本级人民代表大会常务委员会备案，并向社会公布。
同一义务下的连续要求记录
-/
def check_be749c895b3d_24 : Rule :=
  ⟨"自治区、设区的市人民政府", ["对授权事项实行目录管理", "向本级人民代表大会常务委员会备案", "并向社会公布"]⟩
theorem rule_be749c895b3d_24 (e : Evidence) :
    complete check_be749c895b3d_24 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_24.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_24.actions, documented check_be749c895b3d_24 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_24.actions, e.applicable a = .no ∨ documented check_be749c895b3d_24 e a = true :=
  complete_iff check_be749c895b3d_24 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十六条（节选）　开发区应当加快产业结构优化，通过优化开发区功能、强化产业链条、扶持重大项目、支持科技研发等措施，主动培育战略性新兴产业、先进制造业和现代服务业等业态，促进信息技术、人工智能与制造业结合，支持传统制造业转型升级。
同一义务下的连续要求记录
-/
def check_be749c895b3d_36 : Rule :=
  ⟨"开发区", ["加快产业结构优化", "通过优化开发区功能、强化产业链条、扶持重大项目、支持科技研发等措施", "主动培育战略性新兴产业、先进制造业和现代服务业等业态", "促进信息技术、人工智能与制造业结合", "支持传统制造业转型升级"]⟩
theorem rule_be749c895b3d_36 (e : Evidence) :
    complete check_be749c895b3d_36 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_36.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_36.actions, documented check_be749c895b3d_36 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_36.actions, e.applicable a = .no ∨ documented check_be749c895b3d_36 e a = true :=
  complete_iff check_be749c895b3d_36 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十七条（节选）　开发区应当依法实施市场准入和外商投资负面清单制度，加强对建设项目产业政策、规划选址、环境评价、安全评价、用地标准等内容的审查。
同一义务下的连续要求记录
-/
def check_be749c895b3d_37 : Rule :=
  ⟨"开发区", ["依法实施市场准入和外商投资负面清单制度", "加强对建设项目产业政策、规划选址、环境评价、安全评价、用地标准等内容的审查"]⟩
theorem rule_be749c895b3d_37 (e : Evidence) :
    complete check_be749c895b3d_37 e = true ↔ e.sameCase = true ∧ e.context check_be749c895b3d_37.subject = .yes ∧
      (∃ a ∈ check_be749c895b3d_37.actions, documented check_be749c895b3d_37 e a = true) ∧
      ∀ a ∈ check_be749c895b3d_37.actions, e.applicable a = .no ∨ documented check_be749c895b3d_37 e a = true :=
  complete_iff check_be749c895b3d_37 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第八条（节选）　社会公众应当增强志愿服务意识，尊重、支持志愿者和志愿服务组织开展志愿服务活动，弘扬志愿精神。
同一义务下的连续要求记录
-/
def check_36cb7aec25a5_8 : Rule :=
  ⟨"社会公众", ["增强志愿服务意识", "尊重、支持志愿者和志愿服务组织开展志愿服务活动", "弘扬志愿精神"]⟩
theorem rule_36cb7aec25a5_8 (e : Evidence) :
    complete check_36cb7aec25a5_8 e = true ↔ e.sameCase = true ∧ e.context check_36cb7aec25a5_8.subject = .yes ∧
      (∃ a ∈ check_36cb7aec25a5_8.actions, documented check_36cb7aec25a5_8 e a = true) ∧
      ∀ a ∈ check_36cb7aec25a5_8.actions, e.applicable a = .no ∨ documented check_36cb7aec25a5_8 e a = true :=
  complete_iff check_36cb7aec25a5_8 e
set_option maxRecDepth 4096 in
example : tests check_36cb7aec25a5_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五条（节选）　扶贫开发应当与区域发展相结合，实现扶贫开发促进区域发展、区域发展带动扶贫开发的目标。
同一义务下的连续要求记录
-/
def check_cc06983fe49c_5 : Rule :=
  ⟨"扶贫开发", ["与区域发展相结合", "实现扶贫开发促进区域发展、区域发展带动扶贫开发的目标"]⟩
theorem rule_cc06983fe49c_5 (e : Evidence) :
    complete check_cc06983fe49c_5 e = true ↔ e.sameCase = true ∧ e.context check_cc06983fe49c_5.subject = .yes ∧
      (∃ a ∈ check_cc06983fe49c_5.actions, documented check_cc06983fe49c_5 e a = true) ∧
      ∀ a ∈ check_cc06983fe49c_5.actions, e.applicable a = .no ∨ documented check_cc06983fe49c_5 e a = true :=
  complete_iff check_cc06983fe49c_5 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十七条（节选）　扶贫开发资金使用情况应当纳入政务公开、村务公开范围，接受社会监督。
同一义务下的连续要求记录
-/
def check_cc06983fe49c_57 : Rule :=
  ⟨"扶贫开发资金使用情况", ["纳入政务公开、村务公开范围", "接受社会监督"]⟩
theorem rule_cc06983fe49c_57 (e : Evidence) :
    complete check_cc06983fe49c_57 e = true ↔ e.sameCase = true ∧ e.context check_cc06983fe49c_57.subject = .yes ∧
      (∃ a ∈ check_cc06983fe49c_57.actions, documented check_cc06983fe49c_57 e a = true) ∧
      ∀ a ∈ check_cc06983fe49c_57.actions, e.applicable a = .no ∨ documented check_cc06983fe49c_57 e a = true :=
  complete_iff check_cc06983fe49c_57 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_57 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第八条（节选）　编制投资促进规划及其专项计划应当统筹考虑当地功能定位、产业发展以及资源环境承载力，坚持构建重点突出、错位发展、有序竞争的空间格局，引导投资向环境优、效率高、配套好的区域集聚，促进产业融合发展。
同一义务下的连续要求记录
-/
def check_589507efeda6_8 : Rule :=
  ⟨"编制投资促进规划及其专项计划", ["统筹考虑当地功能定位、产业发展以及资源环境承载力", "坚持构建重点突出、错位发展、有序竞争的空间格局", "引导投资向环境优、效率高、配套好的区域集聚", "促进产业融合发展"]⟩
theorem rule_589507efeda6_8 (e : Evidence) :
    complete check_589507efeda6_8 e = true ↔ e.sameCase = true ∧ e.context check_589507efeda6_8.subject = .yes ∧
      (∃ a ∈ check_589507efeda6_8.actions, documented check_589507efeda6_8 e a = true) ∧
      ∀ a ∈ check_589507efeda6_8.actions, e.applicable a = .no ∨ documented check_589507efeda6_8 e a = true :=
  complete_iff check_589507efeda6_8 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第九条（节选）　开展投资促进工作应当根据投资促进规划和专项计划，以改造提升传统优势产业、大力发展战略性新兴产业和现代特色农业、先进制造业、现代服务业以及优化完善基础设施为目标。
同一义务下的连续要求记录
-/
def check_589507efeda6_9 : Rule :=
  ⟨"开展投资促进工作", ["根据投资促进规划和专项计划", "以改造提升传统优势产业、大力发展战略性新兴产业和现代特色农业、先进制造业、现代服务业以及优化完善基础设施为目标"]⟩
theorem rule_589507efeda6_9 (e : Evidence) :
    complete check_589507efeda6_9 e = true ↔ e.sameCase = true ∧ e.context check_589507efeda6_9.subject = .yes ∧
      (∃ a ∈ check_589507efeda6_9.actions, documented check_589507efeda6_9 e a = true) ∧
      ∀ a ∈ check_589507efeda6_9.actions, e.applicable a = .no ∨ documented check_589507efeda6_9 e a = true :=
  complete_iff check_589507efeda6_9 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十五条（节选）　县级以上人民政府负责投资促进工作的机构应当每年梳理重点企业、重点项目清单和问题清单，编制领导协调推进重点企业、重点项目联系清单，明确责任人、责任部门和时限，积极协调解决问题。
同一义务下的连续要求记录
-/
def check_589507efeda6_25 : Rule :=
  ⟨"县级以上人民政府负责投资促进工作的机构", ["每年梳理重点企业、重点项目清单和问题清单", "编制领导协调推进重点企业、重点项目联系清单", "明确责任人、责任部门和时限", "积极协调解决问题"]⟩
theorem rule_589507efeda6_25 (e : Evidence) :
    complete check_589507efeda6_25 e = true ↔ e.sameCase = true ∧ e.context check_589507efeda6_25.subject = .yes ∧
      (∃ a ∈ check_589507efeda6_25.actions, documented check_589507efeda6_25 e a = true) ∧
      ∀ a ∈ check_589507efeda6_25.actions, e.applicable a = .no ∨ documented check_589507efeda6_25 e a = true :=
  complete_iff check_589507efeda6_25 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
