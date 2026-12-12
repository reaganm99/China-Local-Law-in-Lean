import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十二条（节选）　省人民政府以及边境市、县级人民政府应当对依法设置在边境县（市、区）的动物疫病监测站点配备必要的设施设备和专业技术人员，健全监测工作机制，防范境外动物疫病传入。有关部门应当加强外来动物疫病联防联控，按照各自职责做好动物疫病监测、预警工作。
两项义务分句核对
-/
def check_d327951cded6_12 : Rule :=
  ⟨⟨"省人民政府以及边境市、县级人民政府", .must, "对依法设置在边境县（市、区）的动物疫病监测站点配备必要的设施设备和专业技术人员，健全监测工作机制，防范境外动物疫病传入"⟩, ⟨"有关部门", .must, "加强外来动物疫病联防联控，按照各自职责做好动物疫病监测、预警工作"⟩⟩
theorem rule_d327951cded6_12 (e : Evidence) :
    review check_d327951cded6_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d327951cded6_12.first = .yes ∧ e.happened true check_d327951cded6_12.first = desired .must) ∧
      (e.applies false check_d327951cded6_12.second = .yes ∧ e.happened false check_d327951cded6_12.second = desired .must) :=
  both_iff check_d327951cded6_12 e
example : tests check_d327951cded6_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第二十七条（节选）　电力行政管理部门应当按照以热定电的原则，以满足热负荷为主要目标制定热电厂的电力生产、供应计划，不得以电量指标限制热电厂对外供热。
先义务后禁止分句核对
-/
def check_4e963ceef32e_27 : Rule :=
  ⟨⟨"电力行政管理部门", .must, "按照以热定电的原则，以满足热负荷为主要目标制定热电厂的电力生产、供应计划"⟩, ⟨"电力行政管理部门", .mustNot, "以电量指标限制热电厂对外供热"⟩⟩
theorem rule_4e963ceef32e_27 (e : Evidence) :
    review check_4e963ceef32e_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4e963ceef32e_27.first = .yes ∧ e.happened true check_4e963ceef32e_27.first = desired .must) ∧
      (e.applies false check_4e963ceef32e_27.second = .yes ∧ e.happened false check_4e963ceef32e_27.second = desired .mustNot) :=
  both_iff check_4e963ceef32e_27 e
example : tests check_4e963ceef32e_27 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第八条（节选）　设区的市级、县级人民政府应当编制、更新招商产业清单、招商项目清单、目标企业清单和招商政策清单，引导投资向环境优、效率高、配套好的区域集聚，打造形成特色投资品牌。省人民政府发展和改革、教育、科学技术、工业和信息化、农业农村、商务、文化和旅游等有关部门应当制定所负责领域的产业招商指导意见，加强产业项目谋划，组织开展专业化产业招商活动，跟踪推进项目落地。
两项义务分句核对
-/
def check_bd7007b3b854_8 : Rule :=
  ⟨⟨"设区的市级、县级人民政府", .must, "编制、更新招商产业清单、招商项目清单、目标企业清单和招商政策清单，引导投资向环境优、效率高、配套好的区域集聚，打造形成特色投资品牌"⟩, ⟨"省人民政府发展和改革、教育、科学技术、工业和信息化、农业农村、商务、文化和旅游等有关部门", .must, "制定所负责领域的产业招商指导意见，加强产业项目谋划，组织开展专业化产业招商活动，跟踪推进项目落地"⟩⟩
theorem rule_bd7007b3b854_8 (e : Evidence) :
    review check_bd7007b3b854_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bd7007b3b854_8.first = .yes ∧ e.happened true check_bd7007b3b854_8.first = desired .must) ∧
      (e.applies false check_bd7007b3b854_8.second = .yes ∧ e.happened false check_bd7007b3b854_8.second = desired .must) :=
  both_iff check_bd7007b3b854_8 e
example : tests check_bd7007b3b854_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十条（节选）　父母或者其他监护人应当教育未成年人爱祖国、爱人民、爱科学，尊老爱幼、文明礼貌、诚信友善、遵纪守法、勤劳节俭、爱护环境。父母或者其他监护人应当学习科学的家庭教育知识，提高自身素质，关注未成年人青春期的心理、生理、行为习惯的变化，并与学校配合，及时给予指导。
两项义务分句核对
-/
def check_8e306630cda0_10 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "教育未成年人爱祖国、爱人民、爱科学，尊老爱幼、文明礼貌、诚信友善、遵纪守法、勤劳节俭、爱护环境"⟩, ⟨"父母或者其他监护人", .must, "学习科学的家庭教育知识，提高自身素质，关注未成年人青春期的心理、生理、行为习惯的变化，并与学校配合，及时给予指导"⟩⟩
theorem rule_8e306630cda0_10 (e : Evidence) :
    review check_8e306630cda0_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8e306630cda0_10.first = .yes ∧ e.happened true check_8e306630cda0_10.first = desired .must) ∧
      (e.applies false check_8e306630cda0_10.second = .yes ∧ e.happened false check_8e306630cda0_10.second = desired .must) :=
  both_iff check_8e306630cda0_10 e
example : tests check_8e306630cda0_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十三条（节选）　教师应当关心、爱护未成年学生，不得对未成年学生进行讽刺、侮辱、歧视、谩骂、体罚或者变相体罚。
先义务后禁止分句核对
-/
def check_8e306630cda0_23 : Rule :=
  ⟨⟨"教师", .must, "关心、爱护未成年学生"⟩, ⟨"教师", .mustNot, "对未成年学生进行讽刺、侮辱、歧视、谩骂、体罚或者变相体罚"⟩⟩
theorem rule_8e306630cda0_23 (e : Evidence) :
    review check_8e306630cda0_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8e306630cda0_23.first = .yes ∧ e.happened true check_8e306630cda0_23.first = desired .must) ∧
      (e.applies false check_8e306630cda0_23.second = .yes ∧ e.happened false check_8e306630cda0_23.second = desired .mustNot) :=
  both_iff check_8e306630cda0_23 e
example : tests check_8e306630cda0_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十五条（节选）　畜禽散养密集区所在地县级人民政府应当组织对畜禽粪污进行分户收集、集中处理利用，督促乡镇人民政府建设或者配备污染防治配套设施。畜禽散养密集区所在地乡镇人民政府应当加强畜禽养殖户管理，建设或者配备相应的防雨、防渗、防溢流的畜禽粪污收集、贮存等污染防治设施，组织对畜禽粪污进行分户收集、集中处理利用。
两项义务分句核对
-/
def check_2c25f6946a96_35 : Rule :=
  ⟨⟨"畜禽散养密集区所在地县级人民政府", .must, "组织对畜禽粪污进行分户收集、集中处理利用，督促乡镇人民政府建设或者配备污染防治配套设施"⟩, ⟨"畜禽散养密集区所在地乡镇人民政府", .must, "加强畜禽养殖户管理，建设或者配备相应的防雨、防渗、防溢流的畜禽粪污收集、贮存等污染防治设施，组织对畜禽粪污进行分户收集、集中处理利用"⟩⟩
theorem rule_2c25f6946a96_35 (e : Evidence) :
    review check_2c25f6946a96_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2c25f6946a96_35.first = .yes ∧ e.happened true check_2c25f6946a96_35.first = desired .must) ∧
      (e.applies false check_2c25f6946a96_35.second = .yes ∧ e.happened false check_2c25f6946a96_35.second = desired .must) :=
  both_iff check_2c25f6946a96_35 e
example : tests check_2c25f6946a96_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第四十六条（节选）　律师协会、基层法律服务工作者协会、公证协会、司法鉴定人协会、人民调解协会等行业协会应当配合司法行政部门、法律援助机构开展法律援助宣传、人员培训等工作，对在法律援助服务中表现突出的机构和人员，在表彰奖励工作中依法给予优先考虑。律师协会应当将履行法律援助义务的情况纳入年度考核内容，对拒不履行或者怠于履行法律援助义务的律师事务所、律师，依照有关规定进行惩戒。
两项义务分句核对
-/
def check_f3f7af0b30d0_46 : Rule :=
  ⟨⟨"律师协会、基层法律服务工作者协会、公证协会、司法鉴定人协会、人民调解协会等行业协会", .must, "配合司法行政部门、法律援助机构开展法律援助宣传、人员培训等工作，对在法律援助服务中表现突出的机构和人员，在表彰奖励工作中依法给予优先考虑"⟩, ⟨"律师协会", .must, "将履行法律援助义务的情况纳入年度考核内容，对拒不履行或者怠于履行法律援助义务的律师事务所、律师，依照有关规定进行惩戒"⟩⟩
theorem rule_f3f7af0b30d0_46 (e : Evidence) :
    review check_f3f7af0b30d0_46 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f3f7af0b30d0_46.first = .yes ∧ e.happened true check_f3f7af0b30d0_46.first = desired .must) ∧
      (e.applies false check_f3f7af0b30d0_46.second = .yes ∧ e.happened false check_f3f7af0b30d0_46.second = desired .must) :=
  both_iff check_f3f7af0b30d0_46 e
example : tests check_f3f7af0b30d0_46 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十九条（节选）　中介服务经营者应当于提供服务前与委托人签订委托协议书，在收费场所显著位置公示服务项目、收费标准、服务程序等，不得采取提供虚假信息、隐瞒真实情况及价格欺诈等手段侵害消费者合法权益。
先义务后禁止分句核对
-/
def check_5f56872ff003_39 : Rule :=
  ⟨⟨"中介服务经营者", .must, "于提供服务前与委托人签订委托协议书，在收费场所显著位置公示服务项目、收费标准、服务程序等"⟩, ⟨"中介服务经营者", .mustNot, "采取提供虚假信息、隐瞒真实情况及价格欺诈等手段侵害消费者合法权益"⟩⟩
theorem rule_5f56872ff003_39 (e : Evidence) :
    review check_5f56872ff003_39 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5f56872ff003_39.first = .yes ∧ e.happened true check_5f56872ff003_39.first = desired .must) ∧
      (e.applies false check_5f56872ff003_39.second = .yes ∧ e.happened false check_5f56872ff003_39.second = desired .mustNot) :=
  both_iff check_5f56872ff003_39 e
example : tests check_5f56872ff003_39 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二十七条（节选）　人民法院应当深入推进知识产权民事、行政和刑事案件三合一审判机制改革，实行知识产权案件繁简分流，为当事人参与诉讼提供便利。人民法院应当落实知识产权侵权惩罚性赔偿制度，综合考虑知识产权市场价值、侵权人主观过错以及侵权行为的持续时间、影响范围、后果严重程度等因素，合理确定惩罚性赔偿数额。
两项义务分句核对
-/
def check_7035628d2f11_27 : Rule :=
  ⟨⟨"人民法院", .must, "深入推进知识产权民事、行政和刑事案件三合一审判机制改革，实行知识产权案件繁简分流，为当事人参与诉讼提供便利"⟩, ⟨"人民法院", .must, "落实知识产权侵权惩罚性赔偿制度，综合考虑知识产权市场价值、侵权人主观过错以及侵权行为的持续时间、影响范围、后果严重程度等因素，合理确定惩罚性赔偿数额"⟩⟩
theorem rule_7035628d2f11_27 (e : Evidence) :
    review check_7035628d2f11_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7035628d2f11_27.first = .yes ∧ e.happened true check_7035628d2f11_27.first = desired .must) ∧
      (e.applies false check_7035628d2f11_27.second = .yes ∧ e.happened false check_7035628d2f11_27.second = desired .must) :=
  both_iff check_7035628d2f11_27 e
example : tests check_7035628d2f11_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十三条（节选）　县级以上农业农村、自然资源行政主管部门应当分别建立耕地质量数据库、数量数据库、耕地等级评价与监测数据库，与相关部门实现互联互通、信息共享。县级以上农业农村、自然资源行政主管部门应当相互通报非农业建设占用耕地和补充耕地的区位、面积、质量状况等信息。
两项义务分句核对
-/
def check_cb770fcd9e39_53 : Rule :=
  ⟨⟨"县级以上农业农村、自然资源行政主管部门", .must, "分别建立耕地质量数据库、数量数据库、耕地等级评价与监测数据库，与相关部门实现互联互通、信息共享"⟩, ⟨"县级以上农业农村、自然资源行政主管部门", .must, "相互通报非农业建设占用耕地和补充耕地的区位、面积、质量状况等信息"⟩⟩
theorem rule_cb770fcd9e39_53 (e : Evidence) :
    review check_cb770fcd9e39_53 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cb770fcd9e39_53.first = .yes ∧ e.happened true check_cb770fcd9e39_53.first = desired .must) ∧
      (e.applies false check_cb770fcd9e39_53.second = .yes ∧ e.happened false check_cb770fcd9e39_53.second = desired .must) :=
  both_iff check_cb770fcd9e39_53 e
example : tests check_cb770fcd9e39_53 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十二条（节选）　道路货物运输站（场）经营者应当建立并执行货物验视、装载、配载登记等管理制度，按照规定配备安全设施、设备和相关指示标志，不得擅自改变站（场）用途和服务功能。
先义务后禁止分句核对
-/
def check_12453068b92d_42 : Rule :=
  ⟨⟨"道路货物运输站（场）经营者", .must, "建立并执行货物验视、装载、配载登记等管理制度，按照规定配备安全设施、设备和相关指示标志"⟩, ⟨"道路货物运输站（场）经营者", .mustNot, "擅自改变站（场）用途和服务功能"⟩⟩
theorem rule_12453068b92d_42 (e : Evidence) :
    review check_12453068b92d_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_12453068b92d_42.first = .yes ∧ e.happened true check_12453068b92d_42.first = desired .must) ∧
      (e.applies false check_12453068b92d_42.second = .yes ∧ e.happened false check_12453068b92d_42.second = desired .mustNot) :=
  both_iff check_12453068b92d_42 e
example : tests check_12453068b92d_42 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第八十三条（节选）　设区的市级、县级人民政府应当统一规划、建设适宜食品摊贩经营的固定场所，完善配套设施，制定相关鼓励措施，引导食品摊贩进入集中交易市场、店铺等固定场所经营。设区的市级、县级人民政府应当对食品摊贩进行综合治理，按照方便群众、合理布局、保障安全的原则，划定食品摊贩经营区域或者临时经营场所（以下称食品摊区），规定经营时段，并向社会公布。
两项义务分句核对
-/
def check_0060519ef94d_83 : Rule :=
  ⟨⟨"设区的市级、县级人民政府", .must, "统一规划、建设适宜食品摊贩经营的固定场所，完善配套设施，制定相关鼓励措施，引导食品摊贩进入集中交易市场、店铺等固定场所经营"⟩, ⟨"设区的市级、县级人民政府", .must, "对食品摊贩进行综合治理，按照方便群众、合理布局、保障安全的原则，划定食品摊贩经营区域或者临时经营场所（以下称食品摊区），规定经营时段，并向社会公布"⟩⟩
theorem rule_0060519ef94d_83 (e : Evidence) :
    review check_0060519ef94d_83 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0060519ef94d_83.first = .yes ∧ e.happened true check_0060519ef94d_83.first = desired .must) ∧
      (e.applies false check_0060519ef94d_83.second = .yes ∧ e.happened false check_0060519ef94d_83.second = desired .must) :=
  both_iff check_0060519ef94d_83 e
example : tests check_0060519ef94d_83 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
