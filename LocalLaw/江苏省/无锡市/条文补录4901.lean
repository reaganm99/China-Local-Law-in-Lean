import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五十二条（节选）　已建节水设施的产权单位或者管理单位应当按照规定维护、更新、改造节水设施，保证节水设施正常运行，不得擅自停止使用节水设施。
先义务后禁止分句核对
-/
def check_6c0c2b241c1d_52 : Rule :=
  ⟨⟨"已建节水设施的产权单位或者管理单位", .must, "按照规定维护、更新、改造节水设施，保证节水设施正常运行"⟩, ⟨"已建节水设施的产权单位或者管理单位", .mustNot, "擅自停止使用节水设施"⟩⟩
theorem rule_6c0c2b241c1d_52 (e : Evidence) :
    review check_6c0c2b241c1d_52 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6c0c2b241c1d_52.first = .yes ∧ e.happened true check_6c0c2b241c1d_52.first = desired .must) ∧
      (e.applies false check_6c0c2b241c1d_52.second = .yes ∧ e.happened false check_6c0c2b241c1d_52.second = desired .mustNot) :=
  both_iff check_6c0c2b241c1d_52 e
example : tests check_6c0c2b241c1d_52 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十七条（节选）　公共汽车驾驶员应当具有相应的车辆驾驶证件，身心健康，无职业禁忌，三年内无交通责任死亡事故。公共汽车驾驶员应当接受公共交通运营服务规范、车辆维修和安全应急等知识技能培训。
两项义务分句核对
-/
def check_2d1b19d5a5cd_27 : Rule :=
  ⟨⟨"公共汽车驾驶员", .must, "具有相应的车辆驾驶证件，身心健康，无职业禁忌，三年内无交通责任死亡事故"⟩, ⟨"公共汽车驾驶员", .must, "接受公共交通运营服务规范、车辆维修和安全应急等知识技能培训"⟩⟩
theorem rule_2d1b19d5a5cd_27 (e : Evidence) :
    review check_2d1b19d5a5cd_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2d1b19d5a5cd_27.first = .yes ∧ e.happened true check_2d1b19d5a5cd_27.first = desired .must) ∧
      (e.applies false check_2d1b19d5a5cd_27.second = .yes ∧ e.happened false check_2d1b19d5a5cd_27.second = desired .must) :=
  both_iff check_2d1b19d5a5cd_27 e
example : tests check_2d1b19d5a5cd_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第九条（节选）　市、不设区的市、区总工会应当与同级劳动保障行政部门、企业方面代表建立劳动关系三方协商制度，共同研究解决涉及辖区内劳动关系的重大问题。镇、街道、村、社区、产业工会应当帮助和指导用人单位协调劳动关系、协商和签订集体合同。
两项义务分句核对
-/
def check_1537a836cdbf_9 : Rule :=
  ⟨⟨"市、不设区的市、区总工会", .must, "与同级劳动保障行政部门、企业方面代表建立劳动关系三方协商制度，共同研究解决涉及辖区内劳动关系的重大问题"⟩, ⟨"镇、街道、村、社区、产业工会", .must, "帮助和指导用人单位协调劳动关系、协商和签订集体合同"⟩⟩
theorem rule_1537a836cdbf_9 (e : Evidence) :
    review check_1537a836cdbf_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1537a836cdbf_9.first = .yes ∧ e.happened true check_1537a836cdbf_9.first = desired .must) ∧
      (e.applies false check_1537a836cdbf_9.second = .yes ∧ e.happened false check_1537a836cdbf_9.second = desired .must) :=
  both_iff check_1537a836cdbf_9 e
example : tests check_1537a836cdbf_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第九条（节选）　市、县级市、区人民代表大会常务委员会应当将开发区人大工作列入年度工作要点。市、县级市、区人民代表大会开发区委员会应当会同其他专门委员会、常务委员会工作机构按照本级人民代表大会常务委员会年度工作要点，制定开发区人大工作计划。
两项义务分句核对
-/
def check_c940665d0840_9 : Rule :=
  ⟨⟨"市、县级市、区人民代表大会常务委员会", .must, "将开发区人大工作列入年度工作要点"⟩, ⟨"市、县级市、区人民代表大会开发区委员会", .must, "会同其他专门委员会、常务委员会工作机构按照本级人民代表大会常务委员会年度工作要点，制定开发区人大工作计划"⟩⟩
theorem rule_c940665d0840_9 (e : Evidence) :
    review check_c940665d0840_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c940665d0840_9.first = .yes ∧ e.happened true check_c940665d0840_9.first = desired .must) ∧
      (e.applies false check_c940665d0840_9.second = .yes ∧ e.happened false check_c940665d0840_9.second = desired .must) :=
  both_iff check_c940665d0840_9 e
example : tests check_c940665d0840_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十八条（节选）　洗浴、洗车、游泳馆、高尔夫球场等特种用水行业经营者应当采用低耗水、循环用水等节水技术、设备或者设施。餐饮、娱乐、宾馆等服务性企业应当采用节水型器具，逐步淘汰耗水量高的用水器具。
两项义务分句核对
-/
def check_27c77244cd8b_18 : Rule :=
  ⟨⟨"洗浴、洗车、游泳馆、高尔夫球场等特种用水行业经营者", .must, "采用低耗水、循环用水等节水技术、设备或者设施"⟩, ⟨"餐饮、娱乐、宾馆等服务性企业", .must, "采用节水型器具，逐步淘汰耗水量高的用水器具"⟩⟩
theorem rule_27c77244cd8b_18 (e : Evidence) :
    review check_27c77244cd8b_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_27c77244cd8b_18.first = .yes ∧ e.happened true check_27c77244cd8b_18.first = desired .must) ∧
      (e.applies false check_27c77244cd8b_18.second = .yes ∧ e.happened false check_27c77244cd8b_18.second = desired .must) :=
  both_iff check_27c77244cd8b_18 e
example : tests check_27c77244cd8b_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三十条（节选）　测绘项目出资人或者承担国家投资的测绘项目的单位应当在测绘项目检验合格后三个月内汇交测绘成果副本或者目录。测绘单位应当对其提交的测绘成果资料的真实性和完整性负责。
两项义务分句核对
-/
def check_e4502911af3b_30 : Rule :=
  ⟨⟨"测绘项目出资人或者承担国家投资的测绘项目的单位", .must, "在测绘项目检验合格后三个月内汇交测绘成果副本或者目录"⟩, ⟨"测绘单位", .must, "对其提交的测绘成果资料的真实性和完整性负责"⟩⟩
theorem rule_e4502911af3b_30 (e : Evidence) :
    review check_e4502911af3b_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e4502911af3b_30.first = .yes ∧ e.happened true check_e4502911af3b_30.first = desired .must) ∧
      (e.applies false check_e4502911af3b_30.second = .yes ∧ e.happened false check_e4502911af3b_30.second = desired .must) :=
  both_iff check_e4502911af3b_30 e
example : tests check_e4502911af3b_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十九条（节选）　机关、团体、企业事业单位和其他组织应当丰富宣传载体和形式，加强对社会治理工作的宣传。广播、电视、报刊等新闻媒体应当开设社会治理宣传教育栏目，营造全社会关心、支持、参与社会治理的良好氛围。
两项义务分句核对
-/
def check_db966d46a0bc_69 : Rule :=
  ⟨⟨"机关、团体、企业事业单位和其他组织", .must, "丰富宣传载体和形式，加强对社会治理工作的宣传"⟩, ⟨"广播、电视、报刊等新闻媒体", .must, "开设社会治理宣传教育栏目，营造全社会关心、支持、参与社会治理的良好氛围"⟩⟩
theorem rule_db966d46a0bc_69 (e : Evidence) :
    review check_db966d46a0bc_69 e = (.satisfied, .satisfied) ↔
      (e.applies true check_db966d46a0bc_69.first = .yes ∧ e.happened true check_db966d46a0bc_69.first = desired .must) ∧
      (e.applies false check_db966d46a0bc_69.second = .yes ∧ e.happened false check_db966d46a0bc_69.second = desired .must) :=
  both_iff check_db966d46a0bc_69 e
example : tests check_db966d46a0bc_69 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
