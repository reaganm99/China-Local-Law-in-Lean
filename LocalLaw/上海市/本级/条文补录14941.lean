import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十条（节选）　发展改革、卫生健康、统计以及其他有关部门负责开展人口总量、人口出生、人口死亡、人口结构、人口迁移等人口发展趋势的中、长期预测，为制定人口发展规划和人口综合调控决策提供依据。
明示公共机构与工作事项核对
-/
def check_638d23623fa4_10 : Rule :=
  ⟨"发展改革、卫生健康、统计以及其他有关部门", "负责开展人口总量、人口出生、人口死亡、人口结构、人口迁移等人口发展趋势的中、长期预测，为制定人口发展规划和人口综合调控决策提供依据", .responsible⟩
theorem rule_638d23623fa4_10 (e : Evidence) :
    review check_638d23623fa4_10 e = finding check_638d23623fa4_10.role true ↔ e.sameCase = true ∧
    e.identity check_638d23623fa4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_638d23623fa4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_638d23623fa4_10.office check_638d23623fa4_10.remit = .yes :=
  seen_iff check_638d23623fa4_10 e
example : tests check_638d23623fa4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十条（节选）　统计、卫生健康、公安等部门按照各自职责，对本市户籍人口和在本市居住一定期限的非本市户籍人口开展常规统计、抽样调查、专项调查，并定期向社会公布统计分析数据。
明示公共机构与工作事项核对
-/
def check_638d23623fa4_20 : Rule :=
  ⟨"统计、卫生健康、公安等部门", "按照各自职责，对本市户籍人口和在本市居住一定期限的非本市户籍人口开展常规统计、抽样调查、专项调查，并定期向社会公布统计分析数据", .responsible⟩
theorem rule_638d23623fa4_20 (e : Evidence) :
    review check_638d23623fa4_20 e = finding check_638d23623fa4_20.role true ↔ e.sameCase = true ∧
    e.identity check_638d23623fa4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_638d23623fa4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_638d23623fa4_20.office check_638d23623fa4_20.remit = .yes :=
  seen_iff check_638d23623fa4_20 e
example : tests check_638d23623fa4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十四条（节选）　财政经济委员会、有关专门委员会对国民经济和社会发展五年规划编制情况及其中期评估报告，国民经济和社会发展计划、预算执行和编制情况、国有资产管理情况等开展监督调研，提出意见。
明示公共机构与工作事项核对
-/
def check_67e45eb19923_14 : Rule :=
  ⟨"财政经济委员会、有关专门委员会", "对国民经济和社会发展五年规划编制情况及其中期评估报告，国民经济和社会发展计划、预算执行和编制情况、国有资产管理情况等开展监督调研，提出意见", .responsible⟩
theorem rule_67e45eb19923_14 (e : Evidence) :
    review check_67e45eb19923_14 e = finding check_67e45eb19923_14.role true ↔ e.sameCase = true ∧
    e.identity check_67e45eb19923_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67e45eb19923_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67e45eb19923_14.office check_67e45eb19923_14.remit = .yes :=
  seen_iff check_67e45eb19923_14 e
example : tests check_67e45eb19923_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十八条（节选）　专门委员会加强与各区人民代表大会专门委员会、常务委员会工作机构的工作联动，形成立法、监督、代表等工作合力。
明示公共机构与工作事项核对
-/
def check_67e45eb19923_18 : Rule :=
  ⟨"专门委员会", "加强与各区人民代表大会专门委员会、常务委员会工作机构的工作联动，形成立法、监督、代表等工作合力", .responsible⟩
theorem rule_67e45eb19923_18 (e : Evidence) :
    review check_67e45eb19923_18 e = finding check_67e45eb19923_18.role true ↔ e.sameCase = true ∧
    e.identity check_67e45eb19923_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67e45eb19923_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67e45eb19923_18.office check_67e45eb19923_18.remit = .yes :=
  seen_iff check_67e45eb19923_18 e
example : tests check_67e45eb19923_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第七条（节选）　常委会工作机构加强与市委办公厅、市政府办公厅、市监察委员会、市高级人民法院和市人民检察院备案审查工作机构的联系和协作，形成备案审查衔接联动机制，在移交处理、征求意见、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查制度合力，增强备案审查制度整体成效。
明示公共机构与工作事项核对
-/
def check_5b5b877011dc_7 : Rule :=
  ⟨"常委会工作机构", "加强与市委办公厅、市政府办公厅、市监察委员会、市高级人民法院和市人民检察院备案审查工作机构的联系和协作，形成备案审查衔接联动机制，在移交处理、征求意见、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查制度合力，增强备案审查制度整体成效", .responsible⟩
theorem rule_5b5b877011dc_7 (e : Evidence) :
    review check_5b5b877011dc_7 e = finding check_5b5b877011dc_7.role true ↔ e.sameCase = true ∧
    e.identity check_5b5b877011dc_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b5b877011dc_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b5b877011dc_7.office check_5b5b877011dc_7.remit = .yes :=
  seen_iff check_5b5b877011dc_7 e
example : tests check_5b5b877011dc_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十二条（节选）　房屋管理部门与公安部门加强协作，推动住房租赁、实有人口信息的协同采集和共享使用，为租赁当事人办理合同备案、居住登记等事项提供集中、便捷的服务。
明示公共机构与工作事项核对
-/
def check_c9246deba8e8_42 : Rule :=
  ⟨"房屋管理部门与公安部门", "加强协作，推动住房租赁、实有人口信息的协同采集和共享使用，为租赁当事人办理合同备案、居住登记等事项提供集中、便捷的服务", .responsible⟩
theorem rule_c9246deba8e8_42 (e : Evidence) :
    review check_c9246deba8e8_42 e = finding check_c9246deba8e8_42.role true ↔ e.sameCase = true ∧
    e.identity check_c9246deba8e8_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c9246deba8e8_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c9246deba8e8_42.office check_c9246deba8e8_42.remit = .yes :=
  seen_iff check_c9246deba8e8_42 e
example : tests check_c9246deba8e8_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十六条（节选）　执委会会同江苏省、浙江省、本市有关部门制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群。
明示公共机构与工作事项核对
-/
def check_5179785fa92b_36 : Rule :=
  ⟨"执委会会同江苏省、浙江省、本市有关部门", "制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群", .responsible⟩
theorem rule_5179785fa92b_36 (e : Evidence) :
    review check_5179785fa92b_36 e = finding check_5179785fa92b_36.role true ↔ e.sameCase = true ∧
    e.identity check_5179785fa92b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5179785fa92b_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5179785fa92b_36.office check_5179785fa92b_36.remit = .yes :=
  seen_iff check_5179785fa92b_36 e
example : tests check_5179785fa92b_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十五条（节选）　市卫生健康部门会同相关部门根据国家有关规划与监测方案要求，结合实际情况，制定本市公共卫生监测方案与工作计划，组织疾控机构和医疗机构等单位开展监测工作。
明示公共机构与工作事项核对
-/
def check_ebc060a6c84f_35 : Rule :=
  ⟨"市卫生健康部门", "会同相关部门根据国家有关规划与监测方案要求，结合实际情况，制定本市公共卫生监测方案与工作计划，组织疾控机构和医疗机构等单位开展监测工作", .responsible⟩
theorem rule_ebc060a6c84f_35 (e : Evidence) :
    review check_ebc060a6c84f_35 e = finding check_ebc060a6c84f_35.role true ↔ e.sameCase = true ∧
    e.identity check_ebc060a6c84f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebc060a6c84f_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebc060a6c84f_35.office check_ebc060a6c84f_35.remit = .yes :=
  seen_iff check_ebc060a6c84f_35 e
example : tests check_ebc060a6c84f_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第四条（节选）　教育、文化旅游、体育、市场监管、交通、商务、公安、城管执法等行政管理部门按照本条例和其他相关规定，做好控烟监督管理工作。
明示公共机构与工作事项核对
-/
def check_e3130a318148_4 : Rule :=
  ⟨"教育、文化旅游、体育、市场监管、交通、商务、公安、城管执法等行政管理部门", "按照本条例和其他相关规定，做好控烟监督管理工作", .responsible⟩
theorem rule_e3130a318148_4 (e : Evidence) :
    review check_e3130a318148_4 e = finding check_e3130a318148_4.role true ↔ e.sameCase = true ∧
    e.identity check_e3130a318148_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e3130a318148_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e3130a318148_4.office check_e3130a318148_4.remit = .yes :=
  seen_iff check_e3130a318148_4 e
example : tests check_e3130a318148_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六条（节选）　医疗保障部门负责组织实施长期护理保险制度，完善医养结合相关医疗保险政策。
明示公共机构与工作事项核对
-/
def check_47edc0560861_6 : Rule :=
  ⟨"医疗保障部门", "负责组织实施长期护理保险制度，完善医养结合相关医疗保险政策", .responsible⟩
theorem rule_47edc0560861_6 (e : Evidence) :
    review check_47edc0560861_6 e = finding check_47edc0560861_6.role true ↔ e.sameCase = true ∧
    e.identity check_47edc0560861_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47edc0560861_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47edc0560861_6.office check_47edc0560861_6.remit = .yes :=
  seen_iff check_47edc0560861_6 e
example : tests check_47edc0560861_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十八条（节选）　市医疗保障部门按照全国统一的技术标准和规范，建立全市医疗保障信息系统。
明示公共机构与工作事项核对
-/
def check_ce5b2d44e722_48 : Rule :=
  ⟨"市医疗保障部门", "按照全国统一的技术标准和规范，建立全市医疗保障信息系统", .responsible⟩
theorem rule_ce5b2d44e722_48 (e : Evidence) :
    review check_ce5b2d44e722_48 e = finding check_ce5b2d44e722_48.role true ↔ e.sameCase = true ∧
    e.identity check_ce5b2d44e722_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce5b2d44e722_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce5b2d44e722_48.office check_ce5b2d44e722_48.remit = .yes :=
  seen_iff check_ce5b2d44e722_48 e
example : tests check_ce5b2d44e722_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十五条（节选）　医疗保障部门按照国家规定实施异地就医医疗费用监督管理，通过异地结算数据交换、医疗费用联查互审、举报线索协同互查，对异地就医人员进行监管。
明示公共机构与工作事项核对
-/
def check_ce5b2d44e722_55 : Rule :=
  ⟨"医疗保障部门", "按照国家规定实施异地就医医疗费用监督管理，通过异地结算数据交换、医疗费用联查互审、举报线索协同互查，对异地就医人员进行监管", .responsible⟩
theorem rule_ce5b2d44e722_55 (e : Evidence) :
    review check_ce5b2d44e722_55 e = finding check_ce5b2d44e722_55.role true ↔ e.sameCase = true ∧
    e.identity check_ce5b2d44e722_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce5b2d44e722_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce5b2d44e722_55.office check_ce5b2d44e722_55.remit = .yes :=
  seen_iff check_ce5b2d44e722_55 e
example : tests check_ce5b2d44e722_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第五条（节选）　本市国家机关鼓励、支持和保护一切组织和个人对不正当竞争行为进行社会监督。
明示公共机构与工作事项核对
-/
def check_e8af45c92c0a_5 : Rule :=
  ⟨"本市国家机关", "鼓励、支持和保护一切组织和个人对不正当竞争行为进行社会监督", .responsible⟩
theorem rule_e8af45c92c0a_5 (e : Evidence) :
    review check_e8af45c92c0a_5 e = finding check_e8af45c92c0a_5.role true ↔ e.sameCase = true ∧
    e.identity check_e8af45c92c0a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8af45c92c0a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8af45c92c0a_5.office check_e8af45c92c0a_5.remit = .yes :=
  seen_iff check_e8af45c92c0a_5 e
example : tests check_e8af45c92c0a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十二条（节选）　市和区人民政府按照国家和本市有关规定，对重度和生活困难残疾人参加城镇居民社会养老保险、城镇居民基本医疗保险、新型农村社会养老保险、新型农村合作医疗个人缴费部分给予适当补贴。
明示公共机构与工作事项核对
-/
def check_017a46b6a220_42 : Rule :=
  ⟨"市和区人民政府", "按照国家和本市有关规定，对重度和生活困难残疾人参加城镇居民社会养老保险、城镇居民基本医疗保险、新型农村社会养老保险、新型农村合作医疗个人缴费部分给予适当补贴", .responsible⟩
theorem rule_017a46b6a220_42 (e : Evidence) :
    review check_017a46b6a220_42 e = finding check_017a46b6a220_42.role true ↔ e.sameCase = true ∧
    e.identity check_017a46b6a220_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_017a46b6a220_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_017a46b6a220_42.office check_017a46b6a220_42.remit = .yes :=
  seen_iff check_017a46b6a220_42 e
example : tests check_017a46b6a220_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第十九条（节选）　居民委员会依法设立的人民调解委员会以法律、法规、国家的政策和社会公德规范为依据，通过说服、疏导等方法，在自愿、平等的基础上，及时化解与居民有关的矛盾、纠纷，促进居民区的和谐、稳定。
明示公共机构与工作事项核对
-/
def check_142b5a1330fc_19 : Rule :=
  ⟨"居民委员会", "依法设立的人民调解委员会以法律、法规、国家的政策和社会公德规范为依据，通过说服、疏导等方法，在自愿、平等的基础上，及时化解与居民有关的矛盾、纠纷，促进居民区的和谐、稳定", .responsible⟩
theorem rule_142b5a1330fc_19 (e : Evidence) :
    review check_142b5a1330fc_19 e = finding check_142b5a1330fc_19.role true ↔ e.sameCase = true ∧
    e.identity check_142b5a1330fc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_142b5a1330fc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_142b5a1330fc_19.office check_142b5a1330fc_19.remit = .yes :=
  seen_iff check_142b5a1330fc_19 e
example : tests check_142b5a1330fc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十七条（节选）　市和区卫生健康行政部门建立应对突发事件的应急医疗专家库。
明示公共机构与工作事项核对
-/
def check_28c4a859cadc_57 : Rule :=
  ⟨"市和区卫生健康行政部门", "建立应对突发事件的应急医疗专家库", .responsible⟩
theorem rule_28c4a859cadc_57 (e : Evidence) :
    review check_28c4a859cadc_57 e = finding check_28c4a859cadc_57.role true ↔ e.sameCase = true ∧
    e.identity check_28c4a859cadc_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28c4a859cadc_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28c4a859cadc_57.office check_28c4a859cadc_57.remit = .yes :=
  seen_iff check_28c4a859cadc_57 e
example : tests check_28c4a859cadc_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十九条（节选）　市地方金融部门会同中央金融管理部门在沪机构，与司法、监察等机关以及仲裁机构、调解组织建立金融风险防控机制，在信息共享、风险研判及处置等方面强化协同联动。
明示公共机构与工作事项核对
-/
def check_7d11432b70f0_49 : Rule :=
  ⟨"市地方金融部门", "会同中央金融管理部门在沪机构，与司法、监察等机关以及仲裁机构、调解组织建立金融风险防控机制，在信息共享、风险研判及处置等方面强化协同联动", .responsible⟩
theorem rule_7d11432b70f0_49 (e : Evidence) :
    review check_7d11432b70f0_49 e = finding check_7d11432b70f0_49.role true ↔ e.sameCase = true ∧
    e.identity check_7d11432b70f0_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d11432b70f0_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d11432b70f0_49.office check_7d11432b70f0_49.remit = .yes :=
  seen_iff check_7d11432b70f0_49 e
example : tests check_7d11432b70f0_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第四条（节选）　市和区人民政府推进本级机关运行保障工作集中统一管理，依法依规设置机关事务管理部门，集中调配保障资源，明确保障范围，统一制度标准，促进机关运行保障规范均衡。
明示公共机构与工作事项核对
-/
def check_374ee63cd649_4 : Rule :=
  ⟨"市和区人民政府", "推进本级机关运行保障工作集中统一管理，依法依规设置机关事务管理部门，集中调配保障资源，明确保障范围，统一制度标准，促进机关运行保障规范均衡", .responsible⟩
theorem rule_374ee63cd649_4 (e : Evidence) :
    review check_374ee63cd649_4 e = finding check_374ee63cd649_4.role true ↔ e.sameCase = true ∧
    e.identity check_374ee63cd649_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_374ee63cd649_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_374ee63cd649_4.office check_374ee63cd649_4.remit = .yes :=
  seen_iff check_374ee63cd649_4 e
example : tests check_374ee63cd649_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第三十三条（节选）　区人民代表大会及其常务委员会和乡、镇人民代表大会对村民委员会选举进行监督、检查，在本行政区域内保证本办法的实施，保障村民依法行使自治权利。
明示公共机构与工作事项核对
-/
def check_c9dfe2428413_33 : Rule :=
  ⟨"区人民代表大会及其常务委员会和乡、镇人民代表大会", "对村民委员会选举进行监督、检查，在本行政区域内保证本办法的实施，保障村民依法行使自治权利", .responsible⟩
theorem rule_c9dfe2428413_33 (e : Evidence) :
    review check_c9dfe2428413_33 e = finding check_c9dfe2428413_33.role true ↔ e.sameCase = true ∧
    e.identity check_c9dfe2428413_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c9dfe2428413_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c9dfe2428413_33.office check_c9dfe2428413_33.remit = .yes :=
  seen_iff check_c9dfe2428413_33 e
example : tests check_c9dfe2428413_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十三条（节选）　市标准化行政主管部门对地方标准制定项目计划的执行情况进行跟踪检查，对有关行政管理部门开展评估、复审等情况进行指导和监督。
明示公共机构与工作事项核对
-/
def check_d4b3f4024383_33 : Rule :=
  ⟨"市标准化行政主管部门", "对地方标准制定项目计划的执行情况进行跟踪检查，对有关行政管理部门开展评估、复审等情况进行指导和监督", .responsible⟩
theorem rule_d4b3f4024383_33 (e : Evidence) :
    review check_d4b3f4024383_33 e = finding check_d4b3f4024383_33.role true ↔ e.sameCase = true ∧
    e.identity check_d4b3f4024383_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4b3f4024383_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4b3f4024383_33.office check_d4b3f4024383_33.remit = .yes :=
  seen_iff check_d4b3f4024383_33 e
example : tests check_d4b3f4024383_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十六条（节选）　市场监管等部门按照职责权限，预防和制止市场经济活动中的垄断和不正当竞争行为，对滥用行政权力排除、限制竞争的行为依法处理，为民营经济组织提供良好的市场环境。
明示公共机构与工作事项核对
-/
def check_c452535b2b0c_16 : Rule :=
  ⟨"市场监管等部门", "按照职责权限，预防和制止市场经济活动中的垄断和不正当竞争行为，对滥用行政权力排除、限制竞争的行为依法处理，为民营经济组织提供良好的市场环境", .responsible⟩
theorem rule_c452535b2b0c_16 (e : Evidence) :
    review check_c452535b2b0c_16 e = finding check_c452535b2b0c_16.role true ↔ e.sameCase = true ∧
    e.identity check_c452535b2b0c_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c452535b2b0c_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c452535b2b0c_16.office check_c452535b2b0c_16.remit = .yes :=
  seen_iff check_c452535b2b0c_16 e
example : tests check_c452535b2b0c_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十五条（节选）　本市公安机关与其他地区公安机关加强异地执法协作，规范涉企异地执法行为。
明示公共机构与工作事项核对
-/
def check_c452535b2b0c_75 : Rule :=
  ⟨"本市公安机关与其他地区公安机关", "加强异地执法协作，规范涉企异地执法行为", .responsible⟩
theorem rule_c452535b2b0c_75 (e : Evidence) :
    review check_c452535b2b0c_75 e = finding check_c452535b2b0c_75.role true ↔ e.sameCase = true ∧
    e.identity check_c452535b2b0c_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c452535b2b0c_75.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c452535b2b0c_75.office check_c452535b2b0c_75.remit = .yes :=
  seen_iff check_c452535b2b0c_75 e
example : tests check_c452535b2b0c_75 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第七条（节选）　开发区所在地的区人民政府负责开发区内的公安、消防、文化、教育、卫生健康、绿化市容、生态环境和市场监管等区政工作。
明示公共机构与工作事项核对
-/
def check_572b20767c6d_7 : Rule :=
  ⟨"开发区所在地的区人民政府", "负责开发区内的公安、消防、文化、教育、卫生健康、绿化市容、生态环境和市场监管等区政工作", .responsible⟩
theorem rule_572b20767c6d_7 (e : Evidence) :
    review check_572b20767c6d_7 e = finding check_572b20767c6d_7.role true ↔ e.sameCase = true ∧
    e.identity check_572b20767c6d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_572b20767c6d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_572b20767c6d_7.office check_572b20767c6d_7.remit = .yes :=
  seen_iff check_572b20767c6d_7 e
example : tests check_572b20767c6d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十一条（节选）　粮食物资储备部门推动与粮食主产区开展产销合作，支持粮食经营者在粮食主产区建立稳定的粮源基地，拓展粮源供应渠道。
明示公共机构与工作事项核对
-/
def check_184b7bdb6999_11 : Rule :=
  ⟨"粮食物资储备部门", "推动与粮食主产区开展产销合作，支持粮食经营者在粮食主产区建立稳定的粮源基地，拓展粮源供应渠道", .responsible⟩
theorem rule_184b7bdb6999_11 (e : Evidence) :
    review check_184b7bdb6999_11 e = finding check_184b7bdb6999_11.role true ↔ e.sameCase = true ∧
    e.identity check_184b7bdb6999_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_184b7bdb6999_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_184b7bdb6999_11.office check_184b7bdb6999_11.remit = .yes :=
  seen_iff check_184b7bdb6999_11 e
example : tests check_184b7bdb6999_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十条（节选）　市、区政府财政部门对突出问题屡审屡犯、未整改或者整改不力的部门、单位，在安排下一年度预算时，依据其整改情况，予以重点审核。
明示公共机构与工作事项核对
-/
def check_9b22b1f1488f_60 : Rule :=
  ⟨"市、区政府财政部门", "对突出问题屡审屡犯、未整改或者整改不力的部门、单位，在安排下一年度预算时，依据其整改情况，予以重点审核", .responsible⟩
theorem rule_9b22b1f1488f_60 (e : Evidence) :
    review check_9b22b1f1488f_60 e = finding check_9b22b1f1488f_60.role true ↔ e.sameCase = true ∧
    e.identity check_9b22b1f1488f_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b22b1f1488f_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b22b1f1488f_60.office check_9b22b1f1488f_60.remit = .yes :=
  seen_iff check_9b22b1f1488f_60 e
example : tests check_9b22b1f1488f_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
