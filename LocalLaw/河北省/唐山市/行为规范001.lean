import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
-/
/- 原文节选　第九条　县级以上人民政府应当将清东陵文物保护事业所需经费列入本级财政预算。 -/
def norm_6b15441ca0f6_9 : Norm := ⟨"县级以上人民政府", "将清东陵文物保护事业所需经费列入本级财政预算", .require⟩
theorem cases_6b15441ca0f6_9 : Cases norm_6b15441ca0f6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　清东陵文物管理机构应当建立遗产监测保护体系，并就保护与管理工作加强国际间的交流与合作。 -/
def norm_6b15441ca0f6_11 : Norm := ⟨"清东陵文物管理机构", "建立遗产监测保护体系，并就保护与管理工作加强国际间的交流与合作", .require⟩
theorem cases_6b15441ca0f6_11 : Cases norm_6b15441ca0f6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　清东陵文物管理机构应当做好文物建筑的防火、防盗、防雷、防腐、防潮、防水、防蛀、防破坏等保护管理和文物建筑的保养维修工作。 -/
def norm_6b15441ca0f6_13 : Norm := ⟨"清东陵文物管理机构", "做好文物建筑的防火、防盗、防雷、防腐、防潮、防水、防蛀、防破坏等保护管理和文物建筑的保养维修工作", .require⟩
theorem cases_6b15441ca0f6_13 : Cases norm_6b15441ca0f6_13 .aligned .opposed := obligation _ _

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
-/
/- 原文节选　第七条　市人民政府应当将本市除紧急热线外的其他政务服务、公共服务便民热线归并至12345热线平台统一管理，提供便捷、高效、规范、智慧的政务服务和公共服务，确保诉求人提出的合理诉求得到处置和办理。 -/
def norm_1880feb9a82f_7 : Norm := ⟨"市人民政府", "将本市除紧急热线外的其他政务服务、公共服务便民热线归并至12345热线平台统一管理，提供便捷、高效、规范、智慧的政务服务和公共服务，确保诉求人提出的合理诉求得到处置和办理", .require⟩
theorem cases_1880feb9a82f_7 : Cases norm_1880feb9a82f_7 .aligned .opposed := obligation _ _

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
-/
/- 原文节选　第七条　陶瓷行业协会应当加强行业指导和行业自律，参与制定行业标准，规范行业经营行为，调解行业内部争议，维护会员合法权益，促进行业健康发展。 -/
def norm_138f7bc1137a_7 : Norm := ⟨"陶瓷行业协会", "加强行业指导和行业自律，参与制定行业标准，规范行业经营行为，调解行业内部争议，维护会员合法权益，促进行业健康发展", .require⟩
theorem cases_138f7bc1137a_7 : Cases norm_138f7bc1137a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当加强陶瓷博物馆的建设与管理，展示唐山陶瓷历史，弘扬陶瓷文化，提升中国北方瓷都文化影响力。 -/
def norm_138f7bc1137a_14 : Norm := ⟨"市人民政府", "加强陶瓷博物馆的建设与管理，展示唐山陶瓷历史，弘扬陶瓷文化，提升中国北方瓷都文化影响力", .require⟩
theorem cases_138f7bc1137a_14 : Cases norm_138f7bc1137a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　陶瓷企业应当主动适应产业转型升级新要求，推广应用绿色制造、治理等技术，推进绿色节能项目建设，开发多功能、绿色环保型陶瓷产品，创建绿色工厂、绿色供应链和环保绩效引领性企业。 -/
def norm_138f7bc1137a_22 : Norm := ⟨"陶瓷企业", "主动适应产业转型升级新要求，推广应用绿色制造、治理等技术，推进绿色节能项目建设，开发多功能、绿色环保型陶瓷产品，创建绿色工厂、绿色供应链和环保绩效引领性企业", .require⟩
theorem cases_138f7bc1137a_22 : Cases norm_138f7bc1137a_22 .aligned .opposed := obligation _ _

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
-/
/- 原文节选　第二条　各级人民政府应当加强对优化营商环境工作的组织领导，建立健全工作机制，完善优化营商环境的政策措施，解决优化营商环境工作中的重大问题。 -/
def norm_e0e297951f33_2 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，建立健全工作机制，完善优化营商环境的政策措施，解决优化营商环境工作中的重大问题", .require⟩
theorem cases_e0e297951f33_2 : Cases norm_e0e297951f33_2 .aligned .opposed := obligation _ _

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
-/
/- 原文节选　第十四条　金融机构应当对从事科技进步活动的企业优先给予信贷支持。 -/
def norm_e5b6c16f48c5_14 : Norm := ⟨"金融机构", "对从事科技进步活动的企业优先给予信贷支持", .require⟩
theorem cases_e5b6c16f48c5_14 : Cases norm_e5b6c16f48c5_14 .aligned .opposed := obligation _ _

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
-/
/- 原文节选　第十条　景区管理机构应当在景区开发建设前，根据全域旅游发展规划编制景区规划，对景区内旅游资源的保护、开发、利用，旅游服务与经营管理，旅游要素配套与旅游设施建设等进行具体安排，提请上一级旅游主管部门会同有关部门审查并组织专家评审后，报本级人民政府批准。 -/
def norm_7d91180beef9_10 : Norm := ⟨"景区管理机构", "在景区开发建设前，根据全域旅游发展规划编制景区规划，对景区内旅游资源的保护、开发、利用，旅游服务与经营管理，旅游要素配套与旅游设施建设等进行具体安排，提请上一级旅游主管部门会同有关部门审查并组织专家评审后，报本级人民政府批准", .require⟩
theorem cases_7d91180beef9_10 : Cases norm_7d91180beef9_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　旅游主管部门和有关部门应当加强旅游市场诚信体系建设，建立和完善旅游经营者、从业人员的诚信记录及信息共享机制，公开旅游经营者资质、经营服务质量、失信惩戒记录等信息，公布严重违法经营者和从业人员名单。 -/
def norm_7d91180beef9_37 : Norm := ⟨"旅游主管部门和有关部门", "加强旅游市场诚信体系建设，建立和完善旅游经营者、从业人员的诚信记录及信息共享机制，公开旅游经营者资质、经营服务质量、失信惩戒记录等信息，公布严重违法经营者和从业人员名单", .require⟩
theorem cases_7d91180beef9_37 : Cases norm_7d91180beef9_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　导游人员应当与旅行社或者景区管理机构签订劳动合同。 -/
def norm_7d91180beef9_43 : Norm := ⟨"导游人员", "与旅行社或者景区管理机构签订劳动合同", .require⟩
theorem cases_7d91180beef9_43 : Cases norm_7d91180beef9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　旅游经营者应当依法接受各相关行政部门的监督检查。 -/
def norm_7d91180beef9_48 : Norm := ⟨"旅游经营者", "依法接受各相关行政部门的监督检查", .require⟩
theorem cases_7d91180beef9_48 : Cases norm_7d91180beef9_48 .aligned .opposed := obligation _ _

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
-/
/- 原文节选　第十三条　学校应当按照教育行政部门的规定开设体育课，保证学生每天参加体育活动时间不少于国家规定的时间，并按学生体质健康标准，依法对学生体质进行监测。 -/
def norm_3a09da08384f_13 : Norm := ⟨"学校", "按照教育行政部门的规定开设体育课，保证学生每天参加体育活动时间不少于国家规定的时间，并按学生体质健康标准，依法对学生体质进行监测", .require⟩
theorem cases_3a09da08384f_13 : Cases norm_3a09da08384f_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得侵占、破坏公共健身设施或者擅自改变其使用性质。 -/
def norm_3a09da08384f_27 : Norm := ⟨"任何单位和个人", "侵占、破坏公共健身设施或者擅自改变其使用性质", .forbid⟩
theorem cases_3a09da08384f_27 : Cases norm_3a09da08384f_27 .opposed .aligned := prohibition _ _

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
-/
/- 原文节选　第七条　公安机关应当会同有关部门和单位每年组织开展依法、文明、科学养犬知识的集中宣传教育和养犬专项整治行动。 -/
def norm_95c68c1d4b17_7 : Norm := ⟨"公安机关", "会同有关部门和单位每年组织开展依法、文明、科学养犬知识的集中宣传教育和养犬专项整治行动", .require⟩
theorem cases_95c68c1d4b17_7 : Cases norm_95c68c1d4b17_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当建立养犬管理信息系统，并将养犬登记事项定期向相关部门以及养犬人所在地的基层组织反馈，或者开放养犬管理信息系统内容查询权限，实现信息共享。 -/
def norm_95c68c1d4b17_15 : Norm := ⟨"公安机关", "建立养犬管理信息系统，并将养犬登记事项定期向相关部门以及养犬人所在地的基层组织反馈，或者开放养犬管理信息系统内容查询权限，实现信息共享", .require⟩
theorem cases_95c68c1d4b17_15 : Cases norm_95c68c1d4b17_15 .aligned .opposed := obligation _ _

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
-/
/- 原文节选　第六条　市人民政府交通运输主管部门应当加强全市农村公路工作的监督和指导。 -/
def norm_ac3e881e7463_6 : Norm := ⟨"市人民政府交通运输主管部门", "加强全市农村公路工作的监督和指导", .require⟩
theorem cases_ac3e881e7463_6 : Cases norm_ac3e881e7463_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农村公路养护管理机构应当建立农村公路养护巡查制度，及时记录养护作业、巡查、检测和其他相关信息。 -/
def norm_ac3e881e7463_24 : Norm := ⟨"农村公路养护管理机构", "建立农村公路养护巡查制度，及时记录养护作业、巡查、检测和其他相关信息", .require⟩
theorem cases_ac3e881e7463_24 : Cases norm_ac3e881e7463_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府交通运输主管部门和乡镇人民政府应当编制农村公路年度养护计划，并组织实施。 -/
def norm_ac3e881e7463_25 : Norm := ⟨"县级人民政府交通运输主管部门和乡镇人民政府", "编制农村公路年度养护计划，并组织实施", .require⟩
theorem cases_ac3e881e7463_25 : Cases norm_ac3e881e7463_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当加大农村公路建设、养护资金投入，建立农村公路建设与养护资金补助机制。 -/
def norm_ac3e881e7463_29 : Norm := ⟨"市人民政府", "加大农村公路建设、养护资金投入，建立农村公路建设与养护资金补助机制", .require⟩
theorem cases_ac3e881e7463_29 : Cases norm_ac3e881e7463_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级人民政府交通运输主管部门应当认真履行职责，依法做好农村公路保护工作，并努力采用科学的管理方法和先进的技术手段，提高农村公路管理水平，逐步完善农村公路服务设施，保障农村公路的完好、安全和畅通。 -/
def norm_ac3e881e7463_31 : Norm := ⟨"县级人民政府交通运输主管部门", "认真履行职责，依法做好农村公路保护工作，并努力采用科学的管理方法和先进的技术手段，提高农村公路管理水平，逐步完善农村公路服务设施，保障农村公路的完好、安全和畅通", .require⟩
theorem cases_ac3e881e7463_31 : Cases norm_ac3e881e7463_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级人民政府应当确定农村公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米的农村公路用地。 -/
def norm_ac3e881e7463_33 : Norm := ⟨"县级人民政府", "确定农村公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米的农村公路用地", .require⟩
theorem cases_ac3e881e7463_33 : Cases norm_ac3e881e7463_33 .aligned .opposed := obligation _ _

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
-/
/- 原文节选　第十条　乡村两级农村集体经济组织应当建立健全集体资产经营管理制度，按照有关法律、法规规范经营行为，确保集体资产安全运营，保值增值。 -/
def norm_0ddfff664a6d_10 : Norm := ⟨"乡村两级农村集体经济组织", "建立健全集体资产经营管理制度，按照有关法律、法规规范经营行为，确保集体资产安全运营，保值增值", .require⟩
theorem cases_0ddfff664a6d_10 : Cases norm_0ddfff664a6d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村集体经济组织应当建立健全固定资产登记、保管和使用制度。 -/
def norm_0ddfff664a6d_18 : Norm := ⟨"农村集体经济组织", "建立健全固定资产登记、保管和使用制度", .require⟩
theorem cases_0ddfff664a6d_18 : Cases norm_0ddfff664a6d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农村集体经济组织应当严格执行固定资产折旧制度，对集体生产经营性固定资产要按照国家的有关规定定期提取折旧费。 -/
def norm_0ddfff664a6d_19 : Norm := ⟨"农村集体经济组织", "严格执行固定资产折旧制度，对集体生产经营性固定资产要按照国家的有关规定定期提取折旧费", .require⟩
theorem cases_0ddfff664a6d_19 : Cases norm_0ddfff664a6d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农村集体经济组织应当建立健全现金管理制度。 -/
def norm_0ddfff664a6d_22 : Norm := ⟨"农村集体经济组织", "建立健全现金管理制度", .require⟩
theorem cases_0ddfff664a6d_22 : Cases norm_0ddfff664a6d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村集体经济组织应当建立收益分配制度，年终清理财务。 -/
def norm_0ddfff664a6d_23 : Norm := ⟨"农村集体经济组织", "建立收益分配制度，年终清理财务", .require⟩
theorem cases_0ddfff664a6d_23 : Cases norm_0ddfff664a6d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农村集体经济组织应当建立农村集体资产报告制度，按照规定向乡（镇）人民政府如实填报资产统计报表。 -/
def norm_0ddfff664a6d_24 : Norm := ⟨"农村集体经济组织", "建立农村集体资产报告制度，按照规定向乡（镇）人民政府如实填报资产统计报表", .require⟩
theorem cases_0ddfff664a6d_24 : Cases norm_0ddfff664a6d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农村集体经济组织的财会人员应当具备相应的财务会计专业知识，并取得任职资格证书。 -/
def norm_0ddfff664a6d_25 : Norm := ⟨"农村集体经济组织的财会人员", "具备相应的财务会计专业知识，并取得任职资格证书", .require⟩
theorem cases_0ddfff664a6d_25 : Cases norm_0ddfff664a6d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级人民政府农经管理部门应当建立农村集体资产运营监测制度、年度报告制度、年度审查制度及保值增值考核体系和资产增量投向监测机制。 -/
def norm_0ddfff664a6d_27 : Norm := ⟨"县级人民政府农经管理部门", "建立农村集体资产运营监测制度、年度报告制度、年度审查制度及保值增值考核体系和资产增量投向监测机制", .require⟩
theorem cases_0ddfff664a6d_27 : Cases norm_0ddfff664a6d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府农经管理部门应当依据国家、省有关规定，对农村集体资产进行产权登记。 -/
def norm_0ddfff664a6d_28 : Norm := ⟨"县级以上人民政府农经管理部门", "依据国家、省有关规定，对农村集体资产进行产权登记", .require⟩
theorem cases_0ddfff664a6d_28 : Cases norm_0ddfff664a6d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府农经管理部门应当对农村集体经济组织财务会计人员定期进行任职资格考核审查。 -/
def norm_0ddfff664a6d_29 : Norm := ⟨"县级以上人民政府农经管理部门", "对农村集体经济组织财务会计人员定期进行任职资格考核审查", .require⟩
theorem cases_0ddfff664a6d_29 : Cases norm_0ddfff664a6d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农村集体经济组织应当建立农村集体资产民主监督小组。 -/
def norm_0ddfff664a6d_30 : Norm := ⟨"农村集体经济组织", "建立农村集体资产民主监督小组", .require⟩
theorem cases_0ddfff664a6d_30 : Cases norm_0ddfff664a6d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　农村集体经济组织应当建立健全资产管理民主监督制度，定期向本组织成员公布资产底数、资产运营和财务收支情况，主动接受监督。 -/
def norm_0ddfff664a6d_31 : Norm := ⟨"农村集体经济组织", "建立健全资产管理民主监督制度，定期向本组织成员公布资产底数、资产运营和财务收支情况，主动接受监督", .require⟩
theorem cases_0ddfff664a6d_31 : Cases norm_0ddfff664a6d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农村集体经济组织应当建立健全内部定期审计监督制度，主动接受农经管理部门的监督和指导。 -/
def norm_0ddfff664a6d_32 : Norm := ⟨"农村集体经济组织", "建立健全内部定期审计监督制度，主动接受农经管理部门的监督和指导", .require⟩
theorem cases_0ddfff664a6d_32 : Cases norm_0ddfff664a6d_32 .aligned .opposed := obligation _ _

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
-/
/- 原文节选　第三十七条　交通运输主管部门应当依法对出租汽车经营服务实施监督检查，并会同公安、城市管理综合行政执法、市场监督管理等部门建立出租汽车行业联合监管机制，制定风险监测研判、重大事项联合督办、联合约谈、违法犯罪记录定期移送等工作制度，加强部门间信息共享和执法协同。 -/
def norm_339beb2e424b_37 : Norm := ⟨"交通运输主管部门", "依法对出租汽车经营服务实施监督检查，并会同公安、城市管理综合行政执法、市场监督管理等部门建立出租汽车行业联合监管机制，制定风险监测研判、重大事项联合督办、联合约谈、违法犯罪记录定期移送等工作制度，加强部门间信息共享和执法协同", .require⟩
theorem cases_339beb2e424b_37 : Cases norm_339beb2e424b_37 .aligned .opposed := obligation _ _

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
-/
/- 原文节选　第十九条　任何单位和个人不得擅自设置、拆除、移动、涂改、遮挡、损毁地名标志。 -/
def norm_314aa3062457_19 : Norm := ⟨"任何单位和个人", "擅自设置、拆除、移动、涂改、遮挡、损毁地名标志", .forbid⟩
theorem cases_314aa3062457_19 : Cases norm_314aa3062457_19 .opposed .aligned := prohibition _ _

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
-/
/- 原文节选　第八条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_67ab0d795a1d_8 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_67ab0d795a1d_8 : Cases norm_67ab0d795a1d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当鼓励开展城乡规划研究，提升城乡科学规划水平。 -/
def norm_67ab0d795a1d_9 : Norm := ⟨"各级人民政府", "鼓励开展城乡规划研究，提升城乡科学规划水平", .require⟩
theorem cases_67ab0d795a1d_9 : Cases norm_67ab0d795a1d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城乡规划主管部门应当加强地理信息数据库的建设和管理，促进信息资源共建共享，提高城乡规划实施及监督管理的效能。 -/
def norm_67ab0d795a1d_10 : Norm := ⟨"城乡规划主管部门", "加强地理信息数据库的建设和管理，促进信息资源共建共享，提高城乡规划实施及监督管理的效能", .require⟩
theorem cases_67ab0d795a1d_10 : Cases norm_67ab0d795a1d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城乡规划组织编制机关应当按照国家规定及时公布经依法批准的城乡规划。 -/
def norm_67ab0d795a1d_12 : Norm := ⟨"城乡规划组织编制机关", "按照国家规定及时公布经依法批准的城乡规划", .require⟩
theorem cases_67ab0d795a1d_12 : Cases norm_67ab0d795a1d_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城乡规划组织编制机关应当委托具备相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_67ab0d795a1d_26 : Norm := ⟨"城乡规划组织编制机关", "委托具备相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_67ab0d795a1d_26 : Cases norm_67ab0d795a1d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城乡规划编制单位应当在资质等级许可的范围内从事城乡规划编制工作。 -/
def norm_67ab0d795a1d_27 : Norm := ⟨"城乡规划编制单位", "在资质等级许可的范围内从事城乡规划编制工作", .require⟩
theorem cases_67ab0d795a1d_27 : Cases norm_67ab0d795a1d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府有关部门应当根据编制城乡规划的需要，及时向城乡规划组织编制机关提供有关基础资料。 -/
def norm_67ab0d795a1d_29 : Norm := ⟨"各级人民政府有关部门", "根据编制城乡规划的需要，及时向城乡规划组织编制机关提供有关基础资料", .require⟩
theorem cases_67ab0d795a1d_29 : Cases norm_67ab0d795a1d_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　任何单位和个人不得擅自变更规划条件。 -/
def norm_67ab0d795a1d_46 : Norm := ⟨"任何单位和个人", "擅自变更规划条件", .forbid⟩
theorem cases_67ab0d795a1d_46 : Cases norm_67ab0d795a1d_46 .opposed .aligned := prohibition _ _

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
-/
/- 原文节选　第十一条　供水单位应当按照国家规定使用符合标准的净水剂、消毒剂等涉及饮用水卫生安全的产品。 -/
def norm_8f7c494d0a49_11 : Norm := ⟨"供水单位", "按照国家规定使用符合标准的净水剂、消毒剂等涉及饮用水卫生安全的产品", .require⟩
theorem cases_8f7c494d0a49_11 : Cases norm_8f7c494d0a49_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供水单位应当按照合同约定为用户安装结算水表。 -/
def norm_8f7c494d0a49_31 : Norm := ⟨"供水单位", "按照合同约定为用户安装结算水表", .require⟩
theorem cases_8f7c494d0a49_31 : Cases norm_8f7c494d0a49_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　供水单位应当按照价格主管部门确定的水价标准收取水费，并使用统一收费凭证。 -/
def norm_8f7c494d0a49_34 : Norm := ⟨"供水单位", "按照价格主管部门确定的水价标准收取水费，并使用统一收费凭证", .require⟩
theorem cases_8f7c494d0a49_34 : Cases norm_8f7c494d0a49_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供水单位应当对其负责管理的城市供水设施定期进行检查维护，并按照规定进行巡检。 -/
def norm_8f7c494d0a49_36 : Norm := ⟨"供水单位", "对其负责管理的城市供水设施定期进行检查维护，并按照规定进行巡检", .require⟩
theorem cases_8f7c494d0a49_36 : Cases norm_8f7c494d0a49_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　二次供水设施维护单位应当建立水质管理制度和检测档案。 -/
def norm_8f7c494d0a49_47 : Norm := ⟨"二次供水设施维护单位", "建立水质管理制度和检测档案", .require⟩
theorem cases_8f7c494d0a49_47 : Cases norm_8f7c494d0a49_47 .aligned .opposed := obligation _ _

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
-/
/- 原文节选　第八条　城市市容和环境卫生主管部门应当建立投诉举报制度。 -/
def norm_2c9bd2872cb0_8 : Norm := ⟨"城市市容和环境卫生主管部门", "建立投诉举报制度", .require⟩
theorem cases_2c9bd2872cb0_8 : Cases norm_2c9bd2872cb0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市市容和环境卫生主管部门应当对城市市容和环境卫生工作实行科学管理，对城市市容和环境卫生责任人进行业务指导。 -/
def norm_2c9bd2872cb0_10 : Norm := ⟨"城市市容和环境卫生主管部门", "对城市市容和环境卫生工作实行科学管理，对城市市容和环境卫生责任人进行业务指导", .require⟩
theorem cases_2c9bd2872cb0_10 : Cases norm_2c9bd2872cb0_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市市容和环境卫生主管部门应当按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识。 -/
def norm_2c9bd2872cb0_27 : Norm := ⟨"城市市容和环境卫生主管部门", "按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识", .require⟩
theorem cases_2c9bd2872cb0_27 : Cases norm_2c9bd2872cb0_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市市容和环境卫生主管部门应当加强行政执法队伍建设，对执法人员加强教育、培训、监督，提高执法人员素质，规范执法行为，遵守法定程序，做到严格公正文明执法。 -/
def norm_2c9bd2872cb0_39 : Norm := ⟨"城市市容和环境卫生主管部门", "加强行政执法队伍建设，对执法人员加强教育、培训、监督，提高执法人员素质，规范执法行为，遵守法定程序，做到严格公正文明执法", .require⟩
theorem cases_2c9bd2872cb0_39 : Cases norm_2c9bd2872cb0_39 .aligned .opposed := obligation _ _

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
-/
/- 原文节选　第十条　自然资源和规划行政主管部门应当根据有关规定，遵循管道、线路、交通安全的原则和树木正常生长的自然规律，统筹科学规划。 -/
def norm_5a6112abb562_10 : Norm := ⟨"自然资源和规划行政主管部门", "根据有关规定，遵循管道、线路、交通安全的原则和树木正常生长的自然规律，统筹科学规划", .require⟩
theorem cases_5a6112abb562_10 : Cases norm_5a6112abb562_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市绿化行政主管部门应当做好城市绿地植物病虫害的监测、预报和防治工作，建立有害生物预警、预防控制体系，推广无公害防治，防止环境污染，保证生态安全。 -/
def norm_5a6112abb562_28 : Norm := ⟨"城市绿化行政主管部门", "做好城市绿地植物病虫害的监测、预报和防治工作，建立有害生物预警、预防控制体系，推广无公害防治，防止环境污染，保证生态安全", .require⟩
theorem cases_5a6112abb562_28 : Cases norm_5a6112abb562_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市绿化行政主管部门应当加强城市绿化资源调查、监测监控，建立城市绿化相关信用考核体系，完善城市绿化管理信息系统，依法公布绿化建设、养护和管理的相关信息。 -/
def norm_5a6112abb562_31 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测监控，建立城市绿化相关信用考核体系，完善城市绿化管理信息系统，依法公布绿化建设、养护和管理的相关信息", .require⟩
theorem cases_5a6112abb562_31 : Cases norm_5a6112abb562_31 .aligned .opposed := obligation _ _

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
-/
/- 原文节选　第十二条　市人民政府工业和信息化主管部门应当建立工业遗产保护专家库，由工业、文物、历史、文化、旅游、科技、城乡规划、建筑、国土资源、法律和经济等方面的专业人士组成，为工业遗产的认定、调整、撤销以及保护、利用等有关事项决策提供咨询意见。 -/
def norm_ea45c1d5c9d0_12 : Norm := ⟨"市人民政府工业和信息化主管部门", "建立工业遗产保护专家库，由工业、文物、历史、文化、旅游、科技、城乡规划、建筑、国土资源、法律和经济等方面的专业人士组成，为工业遗产的认定、调整、撤销以及保护、利用等有关事项决策提供咨询意见", .require⟩
theorem cases_ea45c1d5c9d0_12 : Cases norm_ea45c1d5c9d0_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当把工业遗产保护与利用作为推动本市高质量发展的重要内容，培育新型文化业态及产业模式，推动工业遗产保护与利用、文化保护传承、产业创新发展、城市功能提升协同互进，打造一批集城市记忆、知识传播、创意文化、休闲体验于一体的生活秀带。 -/
def norm_ea45c1d5c9d0_21 : Norm := ⟨"市人民政府", "把工业遗产保护与利用作为推动本市高质量发展的重要内容，培育新型文化业态及产业模式，推动工业遗产保护与利用、文化保护传承、产业创新发展、城市功能提升协同互进，打造一批集城市记忆、知识传播、创意文化、休闲体验于一体的生活秀带", .require⟩
theorem cases_ea45c1d5c9d0_21 : Cases norm_ea45c1d5c9d0_21 .aligned .opposed := obligation _ _

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
-/
/- 原文节选　第二十一条　市政工程设施主管部门应当在过车桥涵两端设置限载、限高标志。 -/
def norm_935e61382b9c_21 : Norm := ⟨"市政工程设施主管部门", "在过车桥涵两端设置限载、限高标志", .require⟩
theorem cases_935e61382b9c_21 : Cases norm_935e61382b9c_21 .aligned .opposed := obligation _ _

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
-/
/- 原文节选　第二十五条　任何组织和个人不得利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义从事非法活动、非公益性活动、违背社会公德以及与志愿服务无关的其他活动。 -/
def norm_871dc37d252a_25 : Norm := ⟨"任何组织和个人", "利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义从事非法活动、非公益性活动、违背社会公德以及与志愿服务无关的其他活动", .forbid⟩
theorem cases_871dc37d252a_25 : Cases norm_871dc37d252a_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　各级人民政府应当将志愿服务事业纳入国民经济和社会发展规划，制定鼓励政策、保障措施，每年为志愿服务事业发展提供必要的资金支持，引导、促进志愿服务事业发展。 -/
def norm_871dc37d252a_26 : Norm := ⟨"各级人民政府", "将志愿服务事业纳入国民经济和社会发展规划，制定鼓励政策、保障措施，每年为志愿服务事业发展提供必要的资金支持，引导、促进志愿服务事业发展", .require⟩
theorem cases_871dc37d252a_26 : Cases norm_871dc37d252a_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　志愿服务组织应当建立志愿者激励机制。 -/
def norm_871dc37d252a_30 : Norm := ⟨"志愿服务组织", "建立志愿者激励机制", .require⟩
theorem cases_871dc37d252a_30 : Cases norm_871dc37d252a_30 .aligned .opposed := obligation _ _

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
-/
/- 原文节选　第四条　市人民政府应当加强对截瘫疗养院的保护利用工作，建立协调机制，协调解决保护利用的重要事项。 -/
def norm_b49eaeb42fd1_4 : Norm := ⟨"市人民政府", "加强对截瘫疗养院的保护利用工作，建立协调机制，协调解决保护利用的重要事项", .require⟩
theorem cases_b49eaeb42fd1_4 : Cases norm_b49eaeb42fd1_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当将截瘫疗养院列入历史建筑保护名录，建立历史建筑档案，编制历史建筑保护图则，设置相应的保护标志。 -/
def norm_b49eaeb42fd1_5 : Norm := ⟨"市人民政府", "将截瘫疗养院列入历史建筑保护名录，建立历史建筑档案，编制历史建筑保护图则，设置相应的保护标志", .require⟩
theorem cases_b49eaeb42fd1_5 : Cases norm_b49eaeb42fd1_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将截瘫疗养院的保护利用专项资金纳入财政预算，实行专款专用。 -/
def norm_b49eaeb42fd1_6 : Norm := ⟨"市人民政府", "将截瘫疗养院的保护利用专项资金纳入财政预算，实行专款专用", .require⟩
theorem cases_b49eaeb42fd1_6 : Cases norm_b49eaeb42fd1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当统筹规划截瘫疗养院的发展建设，支持利用截瘫疗养院开展与保护要求相适应的文化、旅游、宣传、教育等活动，将截瘫疗养院打造成爱国主义的教育基地、宣传基地，传承和弘扬唐山抗震精神。 -/
def norm_b49eaeb42fd1_13 : Norm := ⟨"市人民政府", "统筹规划截瘫疗养院的发展建设，支持利用截瘫疗养院开展与保护要求相适应的文化、旅游、宣传、教育等活动，将截瘫疗养院打造成爱国主义的教育基地、宣传基地，传承和弘扬唐山抗震精神", .require⟩
theorem cases_b49eaeb42fd1_13 : Cases norm_b49eaeb42fd1_13 .aligned .opposed := obligation _ _

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
-/
/- 原文节选　第十七条　房地产主管部门应当实时公布商品房预售许可证发证情况，接受社会监督。 -/
def norm_988c0010ec3c_17 : Norm := ⟨"房地产主管部门", "实时公布商品房预售许可证发证情况，接受社会监督", .require⟩
theorem cases_988c0010ec3c_17 : Cases norm_988c0010ec3c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　房地产交易管理机构和不动产登记机构应当加强预售和网签合同等楼盘表信息和自然状况、权属状况等不动产登记簿信息的互通共享。 -/
def norm_988c0010ec3c_25 : Norm := ⟨"房地产交易管理机构和不动产登记机构", "加强预售和网签合同等楼盘表信息和自然状况、权属状况等不动产登记簿信息的互通共享", .require⟩
theorem cases_988c0010ec3c_25 : Cases norm_988c0010ec3c_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　房地产主管部门应当建立房地产中介服务信用档案，向社会公布房地产中介服务从业信用情况。 -/
def norm_988c0010ec3c_49 : Norm := ⟨"房地产主管部门", "建立房地产中介服务信用档案，向社会公布房地产中介服务从业信用情况", .require⟩
theorem cases_988c0010ec3c_49 : Cases norm_988c0010ec3c_49 .aligned .opposed := obligation _ _

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
-/
/- 原文节选　第五条　公民应当做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献，自觉践行社会主义核心价值观。 -/
def norm_0630051f09c8_5 : Norm := ⟨"公民", "做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献，自觉践行社会主义核心价值观", .require⟩
theorem cases_0630051f09c8_5 : Cases norm_0630051f09c8_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　教育行政主管部门和各类教育机构应当将文明行为教育纳入教学内容，推进文明校园建设，营造尊师重教、崇志尚学的浓厚氛围，鼓励和表扬文明行为，培养师生的文明习惯和文明风气。 -/
def norm_0630051f09c8_10 : Norm := ⟨"教育行政主管部门和各类教育机构", "将文明行为教育纳入教学内容，推进文明校园建设，营造尊师重教、崇志尚学的浓厚氛围，鼓励和表扬文明行为，培养师生的文明习惯和文明风气", .require⟩
theorem cases_0630051f09c8_10 : Cases norm_0630051f09c8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市管理综合执法部门应当对损害市容环境卫生、损坏市政基础设施、损毁园林绿地等不文明行为加强监管，依法处罚。 -/
def norm_0630051f09c8_12 : Norm := ⟨"城市管理综合执法部门", "对损害市容环境卫生、损坏市政基础设施、损毁园林绿地等不文明行为加强监管，依法处罚", .require⟩
theorem cases_0630051f09c8_12 : Cases norm_0630051f09c8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关应当加强社会治安管理、网络安全监管、公共秩序维护，加强智慧交通建设，推动文明出行，及时查处违法行为和不文明行为。 -/
def norm_0630051f09c8_13 : Norm := ⟨"公安机关", "加强社会治安管理、网络安全监管、公共秩序维护，加强智慧交通建设，推动文明出行，及时查处违法行为和不文明行为", .require⟩
theorem cases_0630051f09c8_13 : Cases norm_0630051f09c8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　互联网信息管理机构应当加强网络文明建设，完善互联网信息管理和监督机制，监测网络不文明行为，协助公安机关查处网络信息传播违法行为。 -/
def norm_0630051f09c8_18 : Norm := ⟨"互联网信息管理机构", "加强网络文明建设，完善互联网信息管理和监督机制，监测网络不文明行为，协助公安机关查处网络信息传播违法行为", .require⟩
theorem cases_0630051f09c8_18 : Cases norm_0630051f09c8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理综合执法部门应当会同有关部门做好互联网租赁自行车管理工作，根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁自行车运营总量，引导企业合理投放车辆，防止盲目扩张，干扰城市正常运行，实现有序发展。 -/
def norm_0630051f09c8_22 : Norm := ⟨"城市管理综合执法部门", "会同有关部门做好互联网租赁自行车管理工作，根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁自行车运营总量，引导企业合理投放车辆，防止盲目扩张，干扰城市正常运行，实现有序发展", .require⟩
theorem cases_0630051f09c8_22 : Cases norm_0630051f09c8_22 .aligned .opposed := obligation _ _

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
-/
/- 原文节选　第十五条　任何单位和个人不得擅自出卖或者转让国家所有的档案。 -/
def norm_1ee9238dac74_15 : Norm := ⟨"任何单位和个人", "擅自出卖或者转让国家所有的档案", .forbid⟩
theorem cases_1ee9238dac74_15 : Cases norm_1ee9238dac74_15 .opposed .aligned := prohibition _ _

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
-/
/- 原文节选　第六条　各级人民政府应当加大对水利工程管理的投入，加强水利工程设施的养护、维修和更新保障水利工程各项功能的正常发挥。 -/
def norm_1e9999bb8be1_6 : Norm := ⟨"各级人民政府", "加大对水利工程管理的投入，加强水利工程设施的养护、维修和更新保障水利工程各项功能的正常发挥", .require⟩
theorem cases_1e9999bb8be1_6 : Cases norm_1e9999bb8be1_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　水利工程管理单位应当充分利用管理范围内的水土资源，依法开展综合经营。 -/
def norm_1e9999bb8be1_22 : Norm := ⟨"水利工程管理单位", "充分利用管理范围内的水土资源，依法开展综合经营", .require⟩
theorem cases_1e9999bb8be1_22 : Cases norm_1e9999bb8be1_22 .aligned .opposed := obligation _ _

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
-/
/- 原文节选　第六条　施工单位应当按照国家消防安全管理制度和操作规程，在施工现场设置消防车通道并在施工现场入口处设置明显标志保证畅通。 -/
def norm_aabb976844c2_6 : Norm := ⟨"施工单位", "按照国家消防安全管理制度和操作规程，在施工现场设置消防车通道并在施工现场入口处设置明显标志保证畅通", .require⟩
theorem cases_aabb976844c2_6 : Cases norm_aabb976844c2_6 .aligned .opposed := obligation _ _

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
-/
/- 原文节选　第五条　市人民政府应当将港口发展纳入国民经济和社会发展规划，依法保护和合理开发利用港口资源，调整优化港口功能结构，优先建设专业化的公共服务港口设施，促进港口设施、生产要素整合，加快建设完善以铁路运输为主、多种运输方式有机结合的港口集疏运体系，发展集约化、专业化、现代化港区。 -/
def norm_931d96bd138a_5 : Norm := ⟨"市人民政府", "将港口发展纳入国民经济和社会发展规划，依法保护和合理开发利用港口资源，调整优化港口功能结构，优先建设专业化的公共服务港口设施，促进港口设施、生产要素整合，加快建设完善以铁路运输为主、多种运输方式有机结合的港口集疏运体系，发展集约化、专业化、现代化港区", .require⟩
theorem cases_931d96bd138a_5 : Cases norm_931d96bd138a_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　港口经营人应当根据市或者有关县区人民政府的指令优先安排抢险物资、救灾物资和国防建设急需物资的作业。 -/
def norm_931d96bd138a_23 : Norm := ⟨"港口经营人", "根据市或者有关县区人民政府的指令优先安排抢险物资、救灾物资和国防建设急需物资的作业", .require⟩
theorem cases_931d96bd138a_23 : Cases norm_931d96bd138a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市海洋口岸和港航行政管理部门应当建立健全公平高效统一的港口公共调度服务体系，保障港口经营人、船舶经营人及代理人合法权益，维护港口正常生产秩序，提高港口运营效率。 -/
def norm_931d96bd138a_24 : Norm := ⟨"市海洋口岸和港航行政管理部门", "建立健全公平高效统一的港口公共调度服务体系，保障港口经营人、船舶经营人及代理人合法权益，维护港口正常生产秩序，提高港口运营效率", .require⟩
theorem cases_931d96bd138a_24 : Cases norm_931d96bd138a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当制定并实施内陆港建设规划，建设以交通节点为依托的物流体系、铁海联运体系和数据交换信息系统。 -/
def norm_931d96bd138a_26 : Norm := ⟨"市人民政府", "制定并实施内陆港建设规划，建设以交通节点为依托的物流体系、铁海联运体系和数据交换信息系统", .require⟩
theorem cases_931d96bd138a_26 : Cases norm_931d96bd138a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　港口经营人应当遵守《中华人民共和国安全生产法》和其他有关安全生产的法律、法规，加强安全生产管理，建立健全安全生产责任制和安全生产规章制度，改善安全生产条件，推进安全生产标准化、智慧化建设，提高安全生产水平，确保生产安全。 -/
def norm_931d96bd138a_29 : Norm := ⟨"港口经营人", "遵守《中华人民共和国安全生产法》和其他有关安全生产的法律、法规，加强安全生产管理，建立健全安全生产责任制和安全生产规章制度，改善安全生产条件，推进安全生产标准化、智慧化建设，提高安全生产水平，确保生产安全", .require⟩
theorem cases_931d96bd138a_29 : Cases norm_931d96bd138a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　港口经营人应当依照港口设施维护管理规定和维护技术规范，定期维护港口设施，保障港口设施正常使用和安全运行。 -/
def norm_931d96bd138a_36 : Norm := ⟨"港口经营人", "依照港口设施维护管理规定和维护技术规范，定期维护港口设施，保障港口设施正常使用和安全运行", .require⟩
theorem cases_931d96bd138a_36 : Cases norm_931d96bd138a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　海事管理机构应当建立船舶进出港口动态数据信息服务平台，并向市海洋口岸和港航行政管理等有关部门开放，实现资源共享。 -/
def norm_931d96bd138a_37 : Norm := ⟨"海事管理机构", "建立船舶进出港口动态数据信息服务平台，并向市海洋口岸和港航行政管理等有关部门开放，实现资源共享", .require⟩
theorem cases_931d96bd138a_37 : Cases norm_931d96bd138a_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市海洋口岸和港航行政管理部门应当设立举报电话、信箱和电子邮箱，接受公民、法人和其他组织的举报。 -/
def norm_931d96bd138a_40 : Norm := ⟨"市海洋口岸和港航行政管理部门", "设立举报电话、信箱和电子邮箱，接受公民、法人和其他组织的举报", .require⟩
theorem cases_931d96bd138a_40 : Cases norm_931d96bd138a_40 .aligned .opposed := obligation _ _

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生与健康促进工作的领导，将其纳入国民经济和社会发展规划，加强工作体系建设，建立工作考核评价制度，配备与工作任务相适应的工作人员，提供必要的工作条件，所需经费列入本级财政预算。 -/
def norm_7a147b275d23_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生与健康促进工作的领导，将其纳入国民经济和社会发展规划，加强工作体系建设，建立工作考核评价制度，配备与工作任务相适应的工作人员，提供必要的工作条件，所需经费列入本级财政预算", .require⟩
theorem cases_7a147b275d23_4 : Cases norm_7a147b275d23_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　单位和个人应当参加爱国卫生与健康促进活动，爱护公共卫生设施，维护公共环境卫生，践行合理膳食、科学运动、心理平衡等文明健康绿色环保生活方式。 -/
def norm_7a147b275d23_5 : Norm := ⟨"单位和个人", "参加爱国卫生与健康促进活动，爱护公共卫生设施，维护公共环境卫生，践行合理膳食、科学运动、心理平衡等文明健康绿色环保生活方式", .require⟩
theorem cases_7a147b275d23_5 : Cases norm_7a147b275d23_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当对爱国卫生与健康促进工作开展监督考核，实行属地管理和分级负责的原则，构建政府监管、社会监督、行业自律、单位自治、个人自觉的爱国卫生综合监管制度。 -/
def norm_7a147b275d23_10 : Norm := ⟨"各级人民政府", "对爱国卫生与健康促进工作开展监督考核，实行属地管理和分级负责的原则，构建政府监管、社会监督、行业自律、单位自治、个人自觉的爱国卫生综合监管制度", .require⟩
theorem cases_7a147b275d23_10 : Cases norm_7a147b275d23_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强城乡垃圾、污水、厕所等公共卫生环境基础设施建设，将卫生环境改善纳入城市更新工作，组织开展城乡人居环境综合治理，推进城乡环境卫生优质均衡发展。 -/
def norm_7a147b275d23_12 : Norm := ⟨"各级人民政府", "加强城乡垃圾、污水、厕所等公共卫生环境基础设施建设，将卫生环境改善纳入城市更新工作，组织开展城乡人居环境综合治理，推进城乡环境卫生优质均衡发展", .require⟩
theorem cases_7a147b275d23_12 : Cases norm_7a147b275d23_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当把人民健康放在优先发展战略地位，将健康理念融入各项政策，把全生命周期健康管理贯穿城乡规划、建设、管理全过程各环节，建立健康影响评估制度，不断提升社会健康综合治理能力，推动从环境卫生治理向全面社会健康管理转变，提升健康唐山建设水平。 -/
def norm_7a147b275d23_18 : Norm := ⟨"各级人民政府", "把人民健康放在优先发展战略地位，将健康理念融入各项政策，把全生命周期健康管理贯穿城乡规划、建设、管理全过程各环节，建立健康影响评估制度，不断提升社会健康综合治理能力，推动从环境卫生治理向全面社会健康管理转变，提升健康唐山建设水平", .require⟩
theorem cases_7a147b275d23_18 : Cases norm_7a147b275d23_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当按照有关法律、法规规定，采取有效措施，推进公共场所和公共交通工具的控制吸烟等工作。 -/
def norm_7a147b275d23_26 : Norm := ⟨"各级人民政府", "按照有关法律、法规规定，采取有效措施，推进公共场所和公共交通工具的控制吸烟等工作", .require⟩
theorem cases_7a147b275d23_26 : Cases norm_7a147b275d23_26 .aligned .opposed := obligation _ _

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
-/
/- 原文节选　第十条　物业服务行业协会应当依法制定和组织实施自律性规范，实行自律管理，调解行业纠纷，组织业务培训，维护物业服务人合法权益，推动行业健康有序发展。 -/
def norm_25c00395baee_10 : Norm := ⟨"物业服务行业协会", "依法制定和组织实施自律性规范，实行自律管理，调解行业纠纷，组织业务培训，维护物业服务人合法权益，推动行业健康有序发展", .require⟩
theorem cases_25c00395baee_10 : Cases norm_25c00395baee_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市住房城乡建设主管部门应当牵头建立联席会议制度，对物业管理区域内发生的，涉及多个行政执法部门职责的复杂、重大违法行为，或者相关行政执法部门对职责界定存在争议的事项，召开联席会议，明确执行部门与处置方案。 -/
def norm_25c00395baee_11 : Norm := ⟨"市住房城乡建设主管部门", "牵头建立联席会议制度，对物业管理区域内发生的，涉及多个行政执法部门职责的复杂、重大违法行为，或者相关行政执法部门对职责界定存在争议的事项，召开联席会议，明确执行部门与处置方案", .require⟩
theorem cases_25c00395baee_11 : Cases norm_25c00395baee_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当在物业管理区域内，按照不低于建筑总面积千分之三且不少于五十平方米的标准无偿配置物业服务用房。 -/
def norm_25c00395baee_17 : Norm := ⟨"建设单位", "在物业管理区域内，按照不低于建筑总面积千分之三且不少于五十平方米的标准无偿配置物业服务用房", .require⟩
theorem cases_25c00395baee_17 : Cases norm_25c00395baee_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　物业服务企业应当按照前期物业服务合同约定的收费标准收取前期物业服务费。 -/
def norm_25c00395baee_20 : Norm := ⟨"物业服务企业", "按照前期物业服务合同约定的收费标准收取前期物业服务费", .require⟩
theorem cases_25c00395baee_20 : Cases norm_25c00395baee_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　建设单位和前期物业服务企业应当按照县级住房城乡建设主管部门或者街道办事处、乡镇人民政府的要求，及时将筹备首次业主大会会议所需的文件资料报送筹备组，并提供必要的工作条件。 -/
def norm_25c00395baee_31 : Norm := ⟨"建设单位和前期物业服务企业", "按照县级住房城乡建设主管部门或者街道办事处、乡镇人民政府的要求，及时将筹备首次业主大会会议所需的文件资料报送筹备组，并提供必要的工作条件", .require⟩
theorem cases_25c00395baee_31 : Cases norm_25c00395baee_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级住房城乡建设主管部门应当建立物业服务企业应急备选库，按照自愿、公平、择优的原则，选取相应的物业服务企业纳入库中以供选择。 -/
def norm_25c00395baee_42 : Norm := ⟨"县级住房城乡建设主管部门", "建立物业服务企业应急备选库，按照自愿、公平、择优的原则，选取相应的物业服务企业纳入库中以供选择", .require⟩
theorem cases_25c00395baee_42 : Cases norm_25c00395baee_42 .aligned .opposed := obligation _ _

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
-/
/- 原文节选　第九条　设立采供血机构应当经省人民政府卫生行政主管部门批准。 -/
def norm_effd397e1e1c_9 : Norm := ⟨"设立采供血机构", "经省人民政府卫生行政主管部门批准", .require⟩
theorem cases_effd397e1e1c_9 : Cases norm_effd397e1e1c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　采供血机构应当建立健全献血公民档案。 -/
def norm_effd397e1e1c_11 : Norm := ⟨"采供血机构", "建立健全献血公民档案", .require⟩
theorem cases_effd397e1e1c_11 : Cases norm_effd397e1e1c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　采供血机构不得向医疗机构提供未经检测或者检测不合格的血液。 -/
def norm_effd397e1e1c_15 : Norm := ⟨"采供血机构", "向医疗机构提供未经检测或者检测不合格的血液", .forbid⟩
theorem cases_effd397e1e1c_15 : Cases norm_effd397e1e1c_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　具备输血条件的医疗机构应当设立输血科（血库），负责临床用血计划的申报和血液的储存发放，并对临床用血情况定期检查。 -/
def norm_effd397e1e1c_23 : Norm := ⟨"具备输血条件的医疗机构", "设立输血科（血库），负责临床用血计划的申报和血液的储存发放，并对临床用血情况定期检查", .require⟩
theorem cases_effd397e1e1c_23 : Cases norm_effd397e1e1c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗机构应当采取必要措施保证输血安全。 -/
def norm_effd397e1e1c_25 : Norm := ⟨"医疗机构", "采取必要措施保证输血安全", .require⟩
theorem cases_effd397e1e1c_25 : Cases norm_effd397e1e1c_25 .aligned .opposed := obligation _ _

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
-/
/- 原文节选　第五条　各级人民政府应当加大保护和改善生态环境、防治污染和其他公害的财政投入，提高财政资金的使用效益。 -/
def norm_f9474c35c808_5 : Norm := ⟨"各级人民政府", "加大保护和改善生态环境、防治污染和其他公害的财政投入，提高财政资金的使用效益", .require⟩
theorem cases_f9474c35c808_5 : Cases norm_f9474c35c808_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　生态环境主管部门应当会同有关部门，根据国家和省生态环境保护规划的要求，编制本行政区域的生态环境保护规划，报本级人民政府批准后公布实施。 -/
def norm_f9474c35c808_6 : Norm := ⟨"生态环境主管部门", "会同有关部门，根据国家和省生态环境保护规划的要求，编制本行政区域的生态环境保护规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_f9474c35c808_6 : Cases norm_f9474c35c808_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当创新生态环境保护体制机制，建立绿色低碳循环发展经济体系，积极稳妥推进碳达峰碳中和，严格执行生态环境保护制度，推动形成绿色低碳的生产方式和生活方式。 -/
def norm_f9474c35c808_11 : Norm := ⟨"各级人民政府", "创新生态环境保护体制机制，建立绿色低碳循环发展经济体系，积极稳妥推进碳达峰碳中和，严格执行生态环境保护制度，推动形成绿色低碳的生产方式和生活方式", .require⟩
theorem cases_f9474c35c808_11 : Cases norm_f9474c35c808_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国家机关和使用财政资金的其他组织应当厉行节约，在技术、服务等指标满足采购需求的前提下，依法优先采购和使用节能、节水、节材等有利于资源节约、生态环境保护的产品、设备和设施，推行电子化办公。 -/
def norm_f9474c35c808_15 : Norm := ⟨"国家机关和使用财政资金的其他组织", "厉行节约，在技术、服务等指标满足采购需求的前提下，依法优先采购和使用节能、节水、节材等有利于资源节约、生态环境保护的产品、设备和设施，推行电子化办公", .require⟩
theorem cases_f9474c35c808_15 : Cases norm_f9474c35c808_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当加强乡村生态环境保护设施建设，科学合理确定农村污水治理模式，统筹规划建设农村垃圾收集处置设施、污水处理设施和排水管网，推进农村厕所改造，提高农村生态环境保护公共服务水平，改善农村人居环境。 -/
def norm_f9474c35c808_25 : Norm := ⟨"各级人民政府", "加强乡村生态环境保护设施建设，科学合理确定农村污水治理模式，统筹规划建设农村垃圾收集处置设施、污水处理设施和排水管网，推进农村厕所改造，提高农村生态环境保护公共服务水平，改善农村人居环境", .require⟩
theorem cases_f9474c35c808_25 : Cases norm_f9474c35c808_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　农业农村等部门应当指导农业生产经营者科学合理施用农药、化肥等化学投入品，加强农药包装废弃物回收和废弃农用薄膜回收利用，防止农业面源污染。 -/
def norm_f9474c35c808_33 : Norm := ⟨"农业农村等部门", "指导农业生产经营者科学合理施用农药、化肥等化学投入品，加强农药包装废弃物回收和废弃农用薄膜回收利用，防止农业面源污染", .require⟩
theorem cases_f9474c35c808_33 : Cases norm_f9474c35c808_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得生产、销售挥发性有机溶剂等有害物质超过国家标准的建筑材料、装饰装修材料和家具。 -/
def norm_f9474c35c808_35 : Norm := ⟨"任何单位和个人", "生产、销售挥发性有机溶剂等有害物质超过国家标准的建筑材料、装饰装修材料和家具", .forbid⟩
theorem cases_f9474c35c808_35 : Cases norm_f9474c35c808_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　沿海各级人民政府应当采取措施防止和减少对海洋生态环境的污染损害，推进沿岸直排海洋污染源整治、海洋垃圾污染防治。 -/
def norm_f9474c35c808_37 : Norm := ⟨"沿海各级人民政府", "采取措施防止和减少对海洋生态环境的污染损害，推进沿岸直排海洋污染源整治、海洋垃圾污染防治", .require⟩
theorem cases_f9474c35c808_37 : Cases norm_f9474c35c808_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　重点排污单位应当按照规定如实向社会公开其主要污染物的名称、排放方式、执行标准、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况、突发生态环境事件应急预案等环境信息，接受社会监督，并对公开信息的真实性、准确性和完整性负责。 -/
def norm_f9474c35c808_43 : Norm := ⟨"重点排污单位", "按照规定如实向社会公开其主要污染物的名称、排放方式、执行标准、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况、突发生态环境事件应急预案等环境信息，接受社会监督，并对公开信息的真实性、准确性和完整性负责", .require⟩
theorem cases_f9474c35c808_43 : Cases norm_f9474c35c808_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当加强生态文化建设，鼓励和引导生态文化研究、生态文化作品创作，建设生态文化传播教育平台，提高全民生态文化素养。 -/
def norm_f9474c35c808_46 : Norm := ⟨"各级人民政府", "加强生态文化建设，鼓励和引导生态文化研究、生态文化作品创作，建设生态文化传播教育平台，提高全民生态文化素养", .require⟩
theorem cases_f9474c35c808_46 : Cases norm_f9474c35c808_46 .aligned .opposed := obligation _ _

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当依法履行职责，建立健全守信践诺、诚信评价、失信问责等机制，加强招商引资、政府采购、政府债务、与社会资本合作、招标投标、拖欠治理等重点领域政务诚信建设。 -/
def norm_a34b40b41280_9 : Norm := ⟨"各级人民政府及其有关部门", "依法履行职责，建立健全守信践诺、诚信评价、失信问责等机制，加强招商引资、政府采购、政府债务、与社会资本合作、招标投标、拖欠治理等重点领域政务诚信建设", .require⟩
theorem cases_a34b40b41280_9 : Cases norm_a34b40b41280_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　司法机关应当加强司法公信建设，加大司法公开力度，提高司法公信力，维护法律权威和社会公平正义。 -/
def norm_a34b40b41280_11 : Norm := ⟨"司法机关", "加强司法公信建设，加大司法公开力度，提高司法公信力，维护法律权威和社会公平正义", .require⟩
theorem cases_a34b40b41280_11 : Cases norm_a34b40b41280_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　社会信用主管部门应当建立健全个人诚信积分管理制度。 -/
def norm_a34b40b41280_15 : Norm := ⟨"社会信用主管部门", "建立健全个人诚信积分管理制度", .require⟩
theorem cases_a34b40b41280_15 : Cases norm_a34b40b41280_15 .aligned .opposed := obligation _ _

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
-/
/- 原文节选　第七条　人力资源社会保障行政部门应当会同工会和企业方面代表，建立健全协调劳动关系三方机制，共同研究解决有关工资集体协商的相关问题。 -/
def norm_eebbfd0624f9_7 : Norm := ⟨"人力资源社会保障行政部门", "会同工会和企业方面代表，建立健全协调劳动关系三方机制，共同研究解决有关工资集体协商的相关问题", .require⟩
theorem cases_eebbfd0624f9_7 : Cases norm_eebbfd0624f9_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　企业应当为协商代表提供开展工资集体协商所必需的工作条件和工作时间。 -/
def norm_eebbfd0624f9_21 : Norm := ⟨"企业", "为协商代表提供开展工资集体协商所必需的工作条件和工作时间", .require⟩
theorem cases_eebbfd0624f9_21 : Cases norm_eebbfd0624f9_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　人力资源社会保障行政部门应当将本地区企业签订、履行工资集体合同情况纳入劳动保障监察范围，记入劳动保障守法诚信档案，并进行监督检查，及时纠正和处理违法行为，依法向社会公布。 -/
def norm_eebbfd0624f9_35 : Norm := ⟨"人力资源社会保障行政部门", "将本地区企业签订、履行工资集体合同情况纳入劳动保障监察范围，记入劳动保障守法诚信档案，并进行监督检查，及时纠正和处理违法行为，依法向社会公布", .require⟩
theorem cases_eebbfd0624f9_35 : Cases norm_eebbfd0624f9_35 .aligned .opposed := obligation _ _

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
-/
/- 原文节选　第九条　邮政企业应当采用先进科技和管理手段，增强普遍服务能力，发挥邮政网络优势，拓展信息传递、实物配送、金融服务和其他服务领域，满足经济和社会发展的需求。 -/
def norm_6489091798a8_9 : Norm := ⟨"邮政企业", "采用先进科技和管理手段，增强普遍服务能力，发挥邮政网络优势，拓展信息传递、实物配送、金融服务和其他服务领域，满足经济和社会发展的需求", .require⟩
theorem cases_6489091798a8_9 : Cases norm_6489091798a8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　邮政企业应当加强安全生产管理，建立健全安全生产责任制度，完善安全生产条件，确保生产安全。 -/
def norm_6489091798a8_10 : Norm := ⟨"邮政企业", "加强安全生产管理，建立健全安全生产责任制度，完善安全生产条件，确保生产安全", .require⟩
theorem cases_6489091798a8_10 : Cases norm_6489091798a8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　快递企业应当按照快递服务标准，规范快递分拣作业活动。 -/
def norm_6489091798a8_18 : Norm := ⟨"快递企业", "按照快递服务标准，规范快递分拣作业活动", .require⟩
theorem cases_6489091798a8_18 : Cases norm_6489091798a8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　快递企业应当对其从业人员加强法制、职业道德教育，对从业人员进行档案管理和业务技能培训。 -/
def norm_6489091798a8_23 : Norm := ⟨"快递企业", "对其从业人员加强法制、职业道德教育，对从业人员进行档案管理和业务技能培训", .require⟩
theorem cases_6489091798a8_23 : Cases norm_6489091798a8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　邮政管理部门应当加强企业诚信体系建设与管理，建立对邮政企业和快递企业的服务质量测评体系，每年定期将测评结果向社会公示。 -/
def norm_6489091798a8_26 : Norm := ⟨"邮政管理部门", "加强企业诚信体系建设与管理，建立对邮政企业和快递企业的服务质量测评体系，每年定期将测评结果向社会公示", .require⟩
theorem cases_6489091798a8_26 : Cases norm_6489091798a8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　邮政管理部门应当依法制定突发事件应急预案。 -/
def norm_6489091798a8_29 : Norm := ⟨"邮政管理部门", "依法制定突发事件应急预案", .require⟩
theorem cases_6489091798a8_29 : Cases norm_6489091798a8_29 .aligned .opposed := obligation _ _

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
-/
/- 原文节选　第十二条　各级防灾减灾救灾委员会应当根据自然灾害风险普查情况，结合当地实际，组织有关部门制定自然灾害专项应急预案，报本级人民政府批准后实施。 -/
def norm_bd806be771ec_12 : Norm := ⟨"各级防灾减灾救灾委员会", "根据自然灾害风险普查情况，结合当地实际，组织有关部门制定自然灾害专项应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_bd806be771ec_12 : Cases norm_bd806be771ec_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立全市统一的自然灾害监测预警信息平台，汇集、储存、分析、传输自然灾害信息。 -/
def norm_bd806be771ec_30 : Norm := ⟨"市人民政府", "建立全市统一的自然灾害监测预警信息平台，汇集、储存、分析、传输自然灾害信息", .require⟩
theorem cases_bd806be771ec_30 : Cases norm_bd806be771ec_30 .aligned .opposed := obligation _ _

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
-/
/- 原文节选　第十条　市人民政府地震工作主管部门应当根据省级地震监测台网规划，制定本行政区域内的地震监测台网规划，报本级人民政府批准后实施。 -/
def norm_514c960d3cd1_10 : Norm := ⟨"市人民政府地震工作主管部门", "根据省级地震监测台网规划，制定本行政区域内的地震监测台网规划，报本级人民政府批准后实施", .require⟩
theorem cases_514c960d3cd1_10 : Cases norm_514c960d3cd1_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　设计单位应当按照抗震设防要求进行抗震设计，对抗震设计的质量标准和出具的施工图设计文件的准确性负责。 -/
def norm_514c960d3cd1_26 : Norm := ⟨"设计单位", "按照抗震设防要求进行抗震设计，对抗震设计的质量标准和出具的施工图设计文件的准确性负责", .require⟩
theorem cases_514c960d3cd1_26 : Cases norm_514c960d3cd1_26 .aligned .opposed := obligation _ _

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
-/
/- 原文节选　第七条　各级人民政府及其有关部门应当组织开展饮用水水源保护管理宣传教育，普及相关法律、法规和科学知识，增强社会公众自觉参与意识。 -/
def norm_481b91635ff2_7 : Norm := ⟨"各级人民政府及其有关部门", "组织开展饮用水水源保护管理宣传教育，普及相关法律、法规和科学知识，增强社会公众自觉参与意识", .require⟩
theorem cases_481b91635ff2_7 : Cases norm_481b91635ff2_7 .aligned .opposed := obligation _ _

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
-/
/- 原文节选　第二十八条　学校应当成立学生欺凌治理委员会，制定和完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的各种隐患，接受学生欺凌事件的举报与申诉，及时开展调查与认定。 -/
def norm_81ba530044de_28 : Norm := ⟨"学校", "成立学生欺凌治理委员会，制定和完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的各种隐患，接受学生欺凌事件的举报与申诉，及时开展调查与认定", .require⟩
theorem cases_81ba530044de_28 : Cases norm_81ba530044de_28 .aligned .opposed := obligation _ _

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
-/
/- 已复核分支 · 原文节选　第十五条　非国家所有，但对国家和社会具有保存价值的档案或者应当保密的档案及其复制件，档案所有者向境内综合档案馆和专门档案馆以外的单位或者个人出卖的，必须经市、县（市、区）档案行政管理部门批准。 -/
/- 限非国家所有档案及复制件，保存价值或保密条件符合其一，所有人向境内综合档案馆和专门档案馆以外的主体出卖，核对是否欠缺指定机关批准。其他禁令另核。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def archivesApproval_1ee9238dac74_15 (notStateOwned preservationValue confidential ownerSale outsideArchives approved : Bool) : Bool :=
  notStateOwned && ((preservationValue || confidential) && (ownerSale && (outsideArchives && !approved)))
theorem archivesApproval_1ee9238dac74_15_iff (notStateOwned preservationValue confidential ownerSale outsideArchives approved : Bool) :
    archivesApproval_1ee9238dac74_15 notStateOwned preservationValue confidential ownerSale outsideArchives approved = true ↔
      notStateOwned = true ∧ ((preservationValue = true ∨ confidential = true) ∧ (ownerSale = true ∧ (outsideArchives = true ∧ approved = false))) := by
  simp [archivesApproval_1ee9238dac74_15]
example : archivesApproval_1ee9238dac74_15 true false true true true false = true := by decide
example : archivesApproval_1ee9238dac74_15 false false true true true false = false := by decide
example : archivesApproval_1ee9238dac74_15 true true false true true false = true := by decide
example : archivesApproval_1ee9238dac74_15 true false false true true false = false := by decide
example : archivesApproval_1ee9238dac74_15 true false true false true false = false := by decide
example : archivesApproval_1ee9238dac74_15 true false true true false false = false := by decide
example : archivesApproval_1ee9238dac74_15 true false true true true true = false := by decide

end LocalLaw.Duty
