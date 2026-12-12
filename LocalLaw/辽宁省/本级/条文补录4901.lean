import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十三条（节选）　省、市、县人民政府应当因地制宜促进农业转移人口自愿有序进城落户，保障进城落户农民合法土地权益，不得以退出土地承包经营权、宅基地使用权、集体收益分配权等作为农民进城落户的条件；
先义务后禁止分句核对
-/
def check_eb0bbe4c8b6d_43 : Rule :=
  ⟨⟨"省、市、县人民政府", .must, "因地制宜促进农业转移人口自愿有序进城落户，保障进城落户农民合法土地权益"⟩, ⟨"省、市、县人民政府", .mustNot, "以退出土地承包经营权、宅基地使用权、集体收益分配权等作为农民进城落户的条件"⟩⟩
theorem rule_eb0bbe4c8b6d_43 (e : Evidence) :
    review check_eb0bbe4c8b6d_43 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eb0bbe4c8b6d_43.first = .yes ∧ e.happened true check_eb0bbe4c8b6d_43.first = desired .must) ∧
      (e.applies false check_eb0bbe4c8b6d_43.second = .yes ∧ e.happened false check_eb0bbe4c8b6d_43.second = desired .mustNot) :=
  both_iff check_eb0bbe4c8b6d_43 e
example : tests check_eb0bbe4c8b6d_43 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十二条（节选）　企业代表组织、工会组织应当不断完善各自行业的组织体系，为行业自我管理、开展行业工资集体协商给予指导。行业工会应当配备专职人员，所需经费由工会系统内部调剂解决。
两项义务分句核对
-/
def check_872e9c994410_32 : Rule :=
  ⟨⟨"企业代表组织、工会组织", .must, "不断完善各自行业的组织体系，为行业自我管理、开展行业工资集体协商给予指导"⟩, ⟨"行业工会", .must, "配备专职人员，所需经费由工会系统内部调剂解决"⟩⟩
theorem rule_872e9c994410_32 (e : Evidence) :
    review check_872e9c994410_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_872e9c994410_32.first = .yes ∧ e.happened true check_872e9c994410_32.first = desired .must) ∧
      (e.applies false check_872e9c994410_32.second = .yes ∧ e.happened false check_872e9c994410_32.second = desired .must) :=
  both_iff check_872e9c994410_32 e
example : tests check_872e9c994410_32 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十条（节选）　人民法院应当加强和改进执行监督工作。上级人民法院应当适时成立督查组，对下级人民法院应用执行案件流程信息管理系统、清理执行案款、办理重点督办案件等方面的落实情况，全面督查指导，发现问题及时纠正，依纪依法问责。
两项义务分句核对
-/
def check_40647c718fb4_40 : Rule :=
  ⟨⟨"人民法院", .must, "加强和改进执行监督工作"⟩, ⟨"上级人民法院", .must, "适时成立督查组，对下级人民法院应用执行案件流程信息管理系统、清理执行案款、办理重点督办案件等方面的落实情况，全面督查指导，发现问题及时纠正，依纪依法问责"⟩⟩
theorem rule_40647c718fb4_40 (e : Evidence) :
    review check_40647c718fb4_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_40647c718fb4_40.first = .yes ∧ e.happened true check_40647c718fb4_40.first = desired .must) ∧
      (e.applies false check_40647c718fb4_40.second = .yes ∧ e.happened false check_40647c718fb4_40.second = desired .must) :=
  both_iff check_40647c718fb4_40 e
example : tests check_40647c718fb4_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十三条（节选）　市场监督管理、国有资产监督管理、工业和信息化、税务、文化和旅游等部门及行业协会应当对管理或者服务的生产经营者进行法治宣传教育和培训，增强其诚信守法、依法经营、依法维权的意识和能力。生产经营者应当对从业人员开展法治宣传教育，增强其法治意识。
两项义务分句核对
-/
def check_5723ff26baf8_23 : Rule :=
  ⟨⟨"市场监督管理、国有资产监督管理、工业和信息化、税务、文化和旅游等部门及行业协会", .must, "对管理或者服务的生产经营者进行法治宣传教育和培训，增强其诚信守法、依法经营、依法维权的意识和能力"⟩, ⟨"生产经营者", .must, "对从业人员开展法治宣传教育，增强其法治意识"⟩⟩
theorem rule_5723ff26baf8_23 (e : Evidence) :
    review check_5723ff26baf8_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5723ff26baf8_23.first = .yes ∧ e.happened true check_5723ff26baf8_23.first = desired .must) ∧
      (e.applies false check_5723ff26baf8_23.second = .yes ∧ e.happened false check_5723ff26baf8_23.second = desired .must) :=
  both_iff check_5723ff26baf8_23 e
example : tests check_5723ff26baf8_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五十条（节选）　司法行政部门应当依法对符合法律援助条件的当事人提供法律援助；人民法院应当依法对符合司法救助条件的救助对象提供司法救助；
两项义务分句核对
-/
def check_6eb7027b236e_50 : Rule :=
  ⟨⟨"司法行政部门", .must, "依法对符合法律援助条件的当事人提供法律援助"⟩, ⟨"人民法院", .must, "依法对符合司法救助条件的救助对象提供司法救助"⟩⟩
theorem rule_6eb7027b236e_50 (e : Evidence) :
    review check_6eb7027b236e_50 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6eb7027b236e_50.first = .yes ∧ e.happened true check_6eb7027b236e_50.first = desired .must) ∧
      (e.applies false check_6eb7027b236e_50.second = .yes ∧ e.happened false check_6eb7027b236e_50.second = desired .must) :=
  both_iff check_6eb7027b236e_50 e
example : tests check_6eb7027b236e_50 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三十条（节选）　住宅小区的物业服务单位应当为邮政企业投递邮件提供便利，协助邮政从业人员完成邮件投递任务，不得收取任何费用。
先义务后禁止分句核对
-/
def check_d654b16c1caf_30 : Rule :=
  ⟨⟨"住宅小区的物业服务单位", .must, "为邮政企业投递邮件提供便利，协助邮政从业人员完成邮件投递任务"⟩, ⟨"住宅小区的物业服务单位", .mustNot, "收取任何费用"⟩⟩
theorem rule_d654b16c1caf_30 (e : Evidence) :
    review check_d654b16c1caf_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d654b16c1caf_30.first = .yes ∧ e.happened true check_d654b16c1caf_30.first = desired .must) ∧
      (e.applies false check_d654b16c1caf_30.second = .yes ∧ e.happened false check_d654b16c1caf_30.second = desired .mustNot) :=
  both_iff check_d654b16c1caf_30 e
example : tests check_d654b16c1caf_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十六条（节选）　省地方金融监管部门和市、县人民政府金融管理部门应当加强与所在地驻辽金融管理部门的信息沟通和协调，对金融风险进行实时监测、识别和预警，提高金融风险防范能力。省地方金融监管部门和市、县人民政府金融管理部门应当将发现的金融机构风险信息及时通报有关驻辽金融管理部门或者报送国家有关金融管理部门。
两项义务分句核对
-/
def check_319c27a2b260_16 : Rule :=
  ⟨⟨"省地方金融监管部门和市、县人民政府金融管理部门", .must, "加强与所在地驻辽金融管理部门的信息沟通和协调，对金融风险进行实时监测、识别和预警，提高金融风险防范能力"⟩, ⟨"省地方金融监管部门和市、县人民政府金融管理部门", .must, "将发现的金融机构风险信息及时通报有关驻辽金融管理部门或者报送国家有关金融管理部门"⟩⟩
theorem rule_319c27a2b260_16 (e : Evidence) :
    review check_319c27a2b260_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_319c27a2b260_16.first = .yes ∧ e.happened true check_319c27a2b260_16.first = desired .must) ∧
      (e.applies false check_319c27a2b260_16.second = .yes ∧ e.happened false check_319c27a2b260_16.second = desired .must) :=
  both_iff check_319c27a2b260_16 e
example : tests check_319c27a2b260_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第十二条（节选）　建设单位应当将建设专用地震监测台网或者强震动监测设施的情况报省地震工作主管部门备案。地震工作主管部门应当对专用地震监测台网和强震动监测设施的建设和运行给予技术指导。
两项义务分句核对
-/
def check_9b485d3d8e26_12 : Rule :=
  ⟨⟨"建设单位", .must, "将建设专用地震监测台网或者强震动监测设施的情况报省地震工作主管部门备案"⟩, ⟨"地震工作主管部门", .must, "对专用地震监测台网和强震动监测设施的建设和运行给予技术指导"⟩⟩
theorem rule_9b485d3d8e26_12 (e : Evidence) :
    review check_9b485d3d8e26_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9b485d3d8e26_12.first = .yes ∧ e.happened true check_9b485d3d8e26_12.first = desired .must) ∧
      (e.applies false check_9b485d3d8e26_12.second = .yes ∧ e.happened false check_9b485d3d8e26_12.second = desired .must) :=
  both_iff check_9b485d3d8e26_12 e
example : tests check_9b485d3d8e26_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
