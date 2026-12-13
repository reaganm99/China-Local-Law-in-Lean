import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第七条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全生产、质量保障、劳动者权益保护、消费者权益保护、生态环境保护、知识产权保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
明示主体的整句履行义务
-/
def check_dbcf27b4b922_7 : Rule :=
  ⟨"市场主体", "市场主体", "", "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全生产、质量保障、劳动者权益保护、消费者权益保护、生态环境保护、知识产权保护等方面的法定义务，在国际经贸活动中遵循国际通行规则", .duty⟩
theorem rule_dbcf27b4b922_7 (e : Evidence) :
    review check_dbcf27b4b922_7 e = outcome check_dbcf27b4b922_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_7.context = .yes ∧ e.party check_dbcf27b4b922_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_7.action = .yes ∧ qualification check_dbcf27b4b922_7 e = .yes :=
  review_iff check_dbcf27b4b922_7 e
example : tests check_dbcf27b4b922_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十七条（节选）　司法行政部门应当会同人民法院、人民检察院、公安、人力资源社会保障、民政、工商联等部门和单位建立健全公共法律服务管理体制和工作机制，整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，加强涉外商事法律服务，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务。
明示主体的整句履行义务
-/
def check_dbcf27b4b922_57 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "", "会同人民法院、人民检察院、公安、人力资源社会保障、民政、工商联等部门和单位建立健全公共法律服务管理体制和工作机制，整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，加强涉外商事法律服务，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务", .duty⟩
theorem rule_dbcf27b4b922_57 (e : Evidence) :
    review check_dbcf27b4b922_57 e = outcome check_dbcf27b4b922_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_57.context = .yes ∧ e.party check_dbcf27b4b922_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_57.action = .yes ∧ qualification check_dbcf27b4b922_57 e = .yes :=
  review_iff check_dbcf27b4b922_57 e
example : tests check_dbcf27b4b922_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第四十六条（节选）　各级政府应当通过购买服务、定额补助等方式，对社会举办的营利性医疗机构承担公共卫生等非营利性服务项目时给予补偿。
明示主体的整句履行义务
-/
def check_eb51bd8a8dac_46 : Rule :=
  ⟨"各级政府", "各级政府", "", "通过购买服务、定额补助等方式，对社会举办的营利性医疗机构承担公共卫生等非营利性服务项目时给予补偿", .duty⟩
theorem rule_eb51bd8a8dac_46 (e : Evidence) :
    review check_eb51bd8a8dac_46 e = outcome check_eb51bd8a8dac_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_46.context = .yes ∧ e.party check_eb51bd8a8dac_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_46.action = .yes ∧ qualification check_eb51bd8a8dac_46 e = .yes :=
  review_iff check_eb51bd8a8dac_46 e
example : tests check_eb51bd8a8dac_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当确定专门机构或者指定专门人员负责办理未成年人案件，根据案件情况开展社会调查、社会观护、心理干预、法庭教育、法律援助、司法救助、延伸帮教等工作，依法给予未成年人特殊保护、优先保护，保障其合法权益。
明示主体的整句履行义务
-/
def check_56303d26da9f_38 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "确定专门机构或者指定专门人员负责办理未成年人案件，根据案件情况开展社会调查、社会观护、心理干预、法庭教育、法律援助、司法救助、延伸帮教等工作，依法给予未成年人特殊保护、优先保护，保障其合法权益", .duty⟩
theorem rule_56303d26da9f_38 (e : Evidence) :
    review check_56303d26da9f_38 e = outcome check_56303d26da9f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_38.context = .yes ∧ e.party check_56303d26da9f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_38.action = .yes ∧ qualification check_56303d26da9f_38 e = .yes :=
  review_iff check_56303d26da9f_38 e
example : tests check_56303d26da9f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十七条（节选）　各级人民法院、人民检察院、公安、司法行政和其他国家机关应当根据实际需要，为不通晓国家通用语言文字的少数民族公民提供翻译服务。
明示主体的整句履行义务
-/
def check_8eb53944d164_17 : Rule :=
  ⟨"各级人民法院、人民检察院、公安、司法行政和其他国家机关", "各级人民法院、人民检察院、公安、司法行政和其他国家机关", "", "根据实际需要，为不通晓国家通用语言文字的少数民族公民提供翻译服务", .duty⟩
theorem rule_8eb53944d164_17 (e : Evidence) :
    review check_8eb53944d164_17 e = outcome check_8eb53944d164_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb53944d164_17.context = .yes ∧ e.party check_8eb53944d164_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb53944d164_17.action = .yes ∧ qualification check_8eb53944d164_17 e = .yes :=
  review_iff check_8eb53944d164_17 e
example : tests check_8eb53944d164_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第五条（节选）　昭通市人民政府应当在水库保护区的边界设立明确的地理界标和明显的警示标志。
明示主体的整句履行义务
-/
def check_bd7f344690f6_5 : Rule :=
  ⟨"昭通市人民政府", "昭通市人民政府", "", "在水库保护区的边界设立明确的地理界标和明显的警示标志", .duty⟩
theorem rule_bd7f344690f6_5 (e : Evidence) :
    review check_bd7f344690f6_5 e = outcome check_bd7f344690f6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd7f344690f6_5.context = .yes ∧ e.party check_bd7f344690f6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd7f344690f6_5.action = .yes ∧ qualification check_bd7f344690f6_5 e = .yes :=
  review_iff check_bd7f344690f6_5 e
example : tests check_bd7f344690f6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三十五条（节选）　县级以上人民政府及其发展改革、商务、公安等部门应当统筹推进各类开放型园区建设，推动民族地区、边境地区发挥区位和人文资源优势，发展边境贸易，加强电子口岸建设，推进通关便利化，加快兴边富民和沿边开发开放，增强面向南亚东南亚辐射能力。
明示主体的整句履行义务
-/
def check_2591f34581ed_35 : Rule :=
  ⟨"县级以上人民政府及其发展改革、商务、公安等部门", "县级以上人民政府及其发展改革、商务、公安等部门", "", "统筹推进各类开放型园区建设，推动民族地区、边境地区发挥区位和人文资源优势，发展边境贸易，加强电子口岸建设，推进通关便利化，加快兴边富民和沿边开发开放，增强面向南亚东南亚辐射能力", .duty⟩
theorem rule_2591f34581ed_35 (e : Evidence) :
    review check_2591f34581ed_35 e = outcome check_2591f34581ed_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2591f34581ed_35.context = .yes ∧ e.party check_2591f34581ed_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2591f34581ed_35.action = .yes ∧ qualification check_2591f34581ed_35 e = .yes :=
  review_iff check_2591f34581ed_35 e
example : tests check_2591f34581ed_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十条（节选）　基础电信运营企业应当按照政府及其有关部门的要求，及时向灾害预警区域手机用户免费发布预警信息。
明示主体的整句履行义务
-/
def check_f9edccf1ee61_30 : Rule :=
  ⟨"基础电信运营企业", "基础电信运营企业", "", "按照政府及其有关部门的要求，及时向灾害预警区域手机用户免费发布预警信息", .duty⟩
theorem rule_f9edccf1ee61_30 (e : Evidence) :
    review check_f9edccf1ee61_30 e = outcome check_f9edccf1ee61_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9edccf1ee61_30.context = .yes ∧ e.party check_f9edccf1ee61_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9edccf1ee61_30.action = .yes ∧ qualification check_f9edccf1ee61_30 e = .yes :=
  review_iff check_f9edccf1ee61_30 e
example : tests check_f9edccf1ee61_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十五条（节选）　公安、劳动等部门及用人单位应当根据各自的职责，对暂住人口和待业人员进行法制宣传教育。
明示主体的整句履行义务
-/
def check_1b19e59470e3_15 : Rule :=
  ⟨"公安、劳动等部门及用人单位", "公安、劳动等部门及用人单位", "", "根据各自的职责，对暂住人口和待业人员进行法制宣传教育", .duty⟩
theorem rule_1b19e59470e3_15 (e : Evidence) :
    review check_1b19e59470e3_15 e = outcome check_1b19e59470e3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b19e59470e3_15.context = .yes ∧ e.party check_1b19e59470e3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b19e59470e3_15.action = .yes ∧ qualification check_1b19e59470e3_15 e = .yes :=
  review_iff check_1b19e59470e3_15 e
example : tests check_1b19e59470e3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十二条（节选）　乡（镇）人民政府、城市街道办事处应当落实消防工作经费，督促村（居）民委员会和有关单位落实消防安全责任制，检查消除火灾隐患。
明示主体的整句履行义务
-/
def check_0495550ab552_12 : Rule :=
  ⟨"乡（镇）人民政府、城市街道办事处", "乡（镇）人民政府、城市街道办事处", "", "落实消防工作经费，督促村（居）民委员会和有关单位落实消防安全责任制，检查消除火灾隐患", .duty⟩
theorem rule_0495550ab552_12 (e : Evidence) :
    review check_0495550ab552_12 e = outcome check_0495550ab552_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_12.context = .yes ∧ e.party check_0495550ab552_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_12.action = .yes ∧ qualification check_0495550ab552_12 e = .yes :=
  review_iff check_0495550ab552_12 e
example : tests check_0495550ab552_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十八条（节选）　专职消防队所在单位应当为消防队员办理基本养老、医疗、工伤、失业、生育等社会保险和购买人身意外伤亡商业保险。
明示主体的整句履行义务
-/
def check_0495550ab552_38 : Rule :=
  ⟨"专职消防队所在单位", "专职消防队所在单位", "", "为消防队员办理基本养老、医疗、工伤、失业、生育等社会保险和购买人身意外伤亡商业保险", .duty⟩
theorem rule_0495550ab552_38 (e : Evidence) :
    review check_0495550ab552_38 e = outcome check_0495550ab552_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_38.context = .yes ∧ e.party check_0495550ab552_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_38.action = .yes ∧ qualification check_0495550ab552_38 e = .yes :=
  review_iff check_0495550ab552_38 e
example : tests check_0495550ab552_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十五条（节选）　信用主体有权知晓自身信用信息的采集、归集、公开、共享、查询、修复和使用情况，以及信用报告载明的信息来源和变动理由。
明示主体的整句行使权利
-/
def check_646339c1cae0_35 : Rule :=
  ⟨"信用主体", "信用主体", "", "知晓自身信用信息的采集、归集、公开、共享、查询、修复和使用情况，以及信用报告载明的信息来源和变动理由", .right⟩
theorem rule_646339c1cae0_35 (e : Evidence) :
    review check_646339c1cae0_35 e = outcome check_646339c1cae0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_646339c1cae0_35.context = .yes ∧ e.party check_646339c1cae0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_646339c1cae0_35.action = .yes ∧ qualification check_646339c1cae0_35 e = .yes :=
  review_iff check_646339c1cae0_35 e
example : tests check_646339c1cae0_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第三十一条（节选）　省社会治安综合治理委员会可以根据需要制定实施本条例的具体规定。
明示主体的整句选择办理
-/
def check_7782c8f83ee5_31 : Rule :=
  ⟨"省社会治安综合治理委员会", "省社会治安综合治理委员会", "", "根据需要制定实施本条例的具体规定", .choice⟩
theorem rule_7782c8f83ee5_31 (e : Evidence) :
    review check_7782c8f83ee5_31 e = outcome check_7782c8f83ee5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_31.context = .yes ∧ e.party check_7782c8f83ee5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_31.action = .yes ∧ qualification check_7782c8f83ee5_31 e = .yes :=
  review_iff check_7782c8f83ee5_31 e
example : tests check_7782c8f83ee5_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十一条（节选）　县级以上人民政府野生植物保护主管部门和公安、市场监管、海关、网信、邮政、交通运输、铁路、民航、水运等部门和单位应当按照职责分工对野生植物及其制品的出售、收购、运输、携带、寄递、进出口等活动进行监督管理。
明示主体的整句履行义务
-/
def check_e51433ff7a1e_21 : Rule :=
  ⟨"县级以上人民政府野生植物保护主管部门和公安、市场监管、海关、网信、邮政、交通运输、铁路、民航、水运等部门和单位", "县级以上人民政府野生植物保护主管部门和公安、市场监管、海关、网信、邮政、交通运输、铁路、民航、水运等部门和单位", "", "按照职责分工对野生植物及其制品的出售、收购、运输、携带、寄递、进出口等活动进行监督管理", .duty⟩
theorem rule_e51433ff7a1e_21 (e : Evidence) :
    review check_e51433ff7a1e_21 e = outcome check_e51433ff7a1e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e51433ff7a1e_21.context = .yes ∧ e.party check_e51433ff7a1e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e51433ff7a1e_21.action = .yes ∧ qualification check_e51433ff7a1e_21 e = .yes :=
  review_iff check_e51433ff7a1e_21 e
example : tests check_e51433ff7a1e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
