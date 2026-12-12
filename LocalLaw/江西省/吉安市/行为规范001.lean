import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
-/
/- 原文节选　第十一条　市人民政府应当统筹推进“井冈山”农产品区域公用品牌农产品出口工作，建立健全农业农村、发展改革、财政、商务、交通运输、市场监督管理等部门参与的出口协同联动机制。 -/
def norm_f1694e5fcd24_11 : Norm := ⟨"市人民政府", "统筹推进“井冈山”农产品区域公用品牌农产品出口工作，建立健全农业农村、发展改革、财政、商务、交通运输、市场监督管理等部门参与的出口协同联动机制", .require⟩
theorem cases_f1694e5fcd24_11 : Cases norm_f1694e5fcd24_11 .aligned .opposed := obligation _ _

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
-/
/- 原文节选　第二十条　业主委员会成员应当由具有完全民事行为能力，奉公守法、品行良好、热心公益、责任心强，有一定的组织能力和协调沟通能力，具备与履行职责相适应的时间的本物业服务区域内的业主担任。 -/
def norm_a557d4ea7abe_20 : Norm := ⟨"业主委员会成员", "由具有完全民事行为能力，奉公守法、品行良好、热心公益、责任心强，有一定的组织能力和协调沟通能力，具备与履行职责相适应的时间的本物业服务区域内的业主担任", .require⟩
theorem cases_a557d4ea7abe_20 : Cases norm_a557d4ea7abe_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府物业管理主管部门应当制定、公布前期物业服务合同和临时管理规约示范文本。 -/
def norm_a557d4ea7abe_29 : Norm := ⟨"市人民政府物业管理主管部门", "制定、公布前期物业服务合同和临时管理规约示范文本", .require⟩
theorem cases_a557d4ea7abe_29 : Cases norm_a557d4ea7abe_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　物业服务企业不得在物业服务合同履行期限内擅自调整物业服务收费标准。 -/
def norm_a557d4ea7abe_45 : Norm := ⟨"物业服务企业", "在物业服务合同履行期限内擅自调整物业服务收费标准", .forbid⟩
theorem cases_a557d4ea7abe_45 : Cases norm_a557d4ea7abe_45 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　市人民政府物业管理主管部门应当建立物业服务企业信用管理制度，对物业服务企业及物业服务项目负责人从事物业服务活动实施动态监督管理，定期对物业服务企业及物业服务项目负责人开展信用评价，定期向社会公布评价结果，并提供查询。 -/
def norm_a557d4ea7abe_48 : Norm := ⟨"市人民政府物业管理主管部门", "建立物业服务企业信用管理制度，对物业服务企业及物业服务项目负责人从事物业服务活动实施动态监督管理，定期对物业服务企业及物业服务项目负责人开展信用评价，定期向社会公布评价结果，并提供查询", .require⟩
theorem cases_a557d4ea7abe_48 : Cases norm_a557d4ea7abe_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　建设单位应当按照国家规定和合同约定的保修期限、范围，承担物业保修责任，并在物业服务区域内公布维修联系电话和地址。 -/
def norm_a557d4ea7abe_59 : Norm := ⟨"建设单位", "按照国家规定和合同约定的保修期限、范围，承担物业保修责任，并在物业服务区域内公布维修联系电话和地址", .require⟩
theorem cases_a557d4ea7abe_59 : Cases norm_a557d4ea7abe_59 .aligned .opposed := obligation _ _

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
-/
/- 原文节选　第六条　市容和环境卫生主管部门应当会同有关部门加强市容和环境卫生法律、法规和科学知识的宣传教育，增强公民维护市容和环境卫生的意识。 -/
def norm_8c7b31f3f7b5_6 : Norm := ⟨"市容和环境卫生主管部门", "会同有关部门加强市容和环境卫生法律、法规和科学知识的宣传教育，增强公民维护市容和环境卫生的意识", .require⟩
theorem cases_8c7b31f3f7b5_6 : Cases norm_8c7b31f3f7b5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用城市道路、地下通道、人行天桥等公共场所从事摆摊设点、散发广告等活动。 -/
def norm_8c7b31f3f7b5_15 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、地下通道、人行天桥等公共场所从事摆摊设点、散发广告等活动", .forbid⟩
theorem cases_8c7b31f3f7b5_15 : Cases norm_8c7b31f3f7b5_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得在城市道路、广场、人行天桥等公共区域以及建筑物、构筑物、地面、树木或者其他公共设施上张贴、刻画、涂写。 -/
def norm_8c7b31f3f7b5_20 : Norm := ⟨"任何单位和个人", "在城市道路、广场、人行天桥等公共区域以及建筑物、构筑物、地面、树木或者其他公共设施上张贴、刻画、涂写", .forbid⟩
theorem cases_8c7b31f3f7b5_20 : Cases norm_8c7b31f3f7b5_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　市容和环境卫生主管部门应当会同有关部门编制环境卫生设施专项规划及年度环境卫生设施建设投资计划，并组织实施。 -/
def norm_8c7b31f3f7b5_25 : Norm := ⟨"市容和环境卫生主管部门", "会同有关部门编制环境卫生设施专项规划及年度环境卫生设施建设投资计划，并组织实施", .require⟩
theorem cases_8c7b31f3f7b5_25 : Cases norm_8c7b31f3f7b5_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得将餐厨垃圾随意倾倒、抛撒、堆放。 -/
def norm_8c7b31f3f7b5_31 : Norm := ⟨"任何单位和个人", "将餐厨垃圾随意倾倒、抛撒、堆放", .forbid⟩
theorem cases_8c7b31f3f7b5_31 : Cases norm_8c7b31f3f7b5_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_8c7b31f3f7b5_32 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_8c7b31f3f7b5_32 : Cases norm_8c7b31f3f7b5_32 .aligned .opposed := obligation _ _

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
-/
/- 原文节选　第九条　生态环境主管部门应当加强工业固体废物污染环境防治数字化建设，推进工业固体废物全过程监控和信息化追溯。 -/
def norm_eae65785ef36_9 : Norm := ⟨"生态环境主管部门", "加强工业固体废物污染环境防治数字化建设，推进工业固体废物全过程监控和信息化追溯", .require⟩
theorem cases_eae65785ef36_9 : Cases norm_eae65785ef36_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　产生工业固体废物的单位应当建立工业固体废物管理台账，明确台账记录的责任人，如实记录产生工业固体废物的种类、数量、流向、贮存、利用、处置等信息。 -/
def norm_eae65785ef36_15 : Norm := ⟨"产生工业固体废物的单位", "建立工业固体废物管理台账，明确台账记录的责任人，如实记录产生工业固体废物的种类、数量、流向、贮存、利用、处置等信息", .require⟩
theorem cases_eae65785ef36_15 : Cases norm_eae65785ef36_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　产生工业固体废物的单位应当依法向生态环境主管部门申请领取排污许可证，并按照排污许可证要求管理所产生的工业固体废物。 -/
def norm_eae65785ef36_16 : Norm := ⟨"产生工业固体废物的单位", "依法向生态环境主管部门申请领取排污许可证，并按照排污许可证要求管理所产生的工业固体废物", .require⟩
theorem cases_eae65785ef36_16 : Cases norm_eae65785ef36_16 .aligned .opposed := obligation _ _

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
-/
/- 原文节选　第九条　殡葬行业协会应当加强行业自律，促进殡葬服务机构和殡葬服务从业人员守法、诚信、安全经营，提高殡葬行业服务水平。 -/
def norm_2015f1aeed8e_9 : Norm := ⟨"殡葬行业协会", "加强行业自律，促进殡葬服务机构和殡葬服务从业人员守法、诚信、安全经营，提高殡葬行业服务水平", .require⟩
theorem cases_2015f1aeed8e_9 : Cases norm_2015f1aeed8e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　殡葬服务机构应当凭死亡证明和丧事承办人签署的同意火化确认书进行遗体火化，并出具火化证明。 -/
def norm_2015f1aeed8e_20 : Norm := ⟨"殡葬服务机构", "凭死亡证明和丧事承办人签署的同意火化确认书进行遗体火化，并出具火化证明", .require⟩
theorem cases_2015f1aeed8e_20 : Cases norm_2015f1aeed8e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　殡葬服务机构应当在服务场所醒目位置展示免费殡葬服务用品并公示法人登记证书、殡葬服务经营许可证书、服务项目、收费依据、收费标准、惠民政策、监督机关和监督电话等内容。 -/
def norm_2015f1aeed8e_27 : Norm := ⟨"殡葬服务机构", "在服务场所醒目位置展示免费殡葬服务用品并公示法人登记证书、殡葬服务经营许可证书、服务项目、收费依据、收费标准、惠民政策、监督机关和监督电话等内容", .require⟩
theorem cases_2015f1aeed8e_27 : Cases norm_2015f1aeed8e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　殡葬服务机构应当建立因自然灾害、突发事件、公共卫生事件等导致的死亡人员殡葬服务和重大祭扫日的应急预案。 -/
def norm_2015f1aeed8e_29 : Norm := ⟨"殡葬服务机构", "建立因自然灾害、突发事件、公共卫生事件等导致的死亡人员殡葬服务和重大祭扫日的应急预案", .require⟩
theorem cases_2015f1aeed8e_29 : Cases norm_2015f1aeed8e_29 .aligned .opposed := obligation _ _

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
-/
/- 原文节选　第五条　各级人民政府应当加强对水库水质保护工作的领导，对本行政区域内的水库水环境质量负责。 -/
def norm_63b72d68c5c6_5 : Norm := ⟨"各级人民政府", "加强对水库水质保护工作的领导，对本行政区域内的水库水环境质量负责", .require⟩
theorem cases_63b72d68c5c6_5 : Cases norm_63b72d68c5c6_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府及其有关部门应当制定和完善水库水质异常、水污染等突发事件应急预案，落实责任主体，明确预警预报与响应程序、应急处置及保障措施等内容。 -/
def norm_63b72d68c5c6_37 : Norm := ⟨"各级人民政府及其有关部门", "制定和完善水库水质异常、水污染等突发事件应急预案，落实责任主体，明确预警预报与响应程序、应急处置及保障措施等内容", .require⟩
theorem cases_63b72d68c5c6_37 : Cases norm_63b72d68c5c6_37 .aligned .opposed := obligation _ _

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
-/
/- 原文节选　第十五条　提请机关应当成立地方性法规草案起草小组，及时制定工作方案，拟定起草进度，落实工作经费，并报送有关的专门委员会或者常务委员会工作机构。 -/
def norm_66c67b599b06_15 : Norm := ⟨"提请机关", "成立地方性法规草案起草小组，及时制定工作方案，拟定起草进度，落实工作经费，并报送有关的专门委员会或者常务委员会工作机构", .require⟩
theorem cases_66c67b599b06_15 : Cases norm_66c67b599b06_15 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。 -/
def norm_66c67b599b06_56 : Norm := ⟨"常务委员会法制工作机构", "对地方性法规的解释要求进行审查，认为有必要作出解释的，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程", .require⟩
theorem cases_66c67b599b06_56 : Cases norm_66c67b599b06_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　常务委员会应当拓宽公民有序参与立法途径，建立基层立法联系点，发挥基层单位和公民在立法中的作用。 -/
def norm_66c67b599b06_61 : Norm := ⟨"常务委员会", "拓宽公民有序参与立法途径，建立基层立法联系点，发挥基层单位和公民在立法中的作用", .require⟩
theorem cases_66c67b599b06_61 : Cases norm_66c67b599b06_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　常务委员会法制工作机构应当定期将已公布施行的地方性法规汇编成册。 -/
def norm_66c67b599b06_65 : Norm := ⟨"常务委员会法制工作机构", "定期将已公布施行的地方性法规汇编成册", .require⟩
theorem cases_66c67b599b06_65 : Cases norm_66c67b599b06_65 .aligned .opposed := obligation _ _

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
-/
/- 原文节选　第四条　市人民政府应当统筹协调吉安武功山景区保护工作，制定和实施有关推进吉安武功山景区资源整合、产业融合的政策措施。 -/
def norm_1c5f80e3536d_4 : Norm := ⟨"市人民政府", "统筹协调吉安武功山景区保护工作，制定和实施有关推进吉安武功山景区资源整合、产业融合的政策措施", .require⟩
theorem cases_1c5f80e3536d_4 : Cases norm_1c5f80e3536d_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当对在吉安武功山景区的规划与管理、保护与利用、协同与合作等活动中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。 -/
def norm_1c5f80e3536d_8 : Norm := ⟨"市人民政府", "对在吉安武功山景区的规划与管理、保护与利用、协同与合作等活动中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励", .require⟩
theorem cases_1c5f80e3536d_8 : Cases norm_1c5f80e3536d_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当与萍乡市人民政府、宜春市人民政府联合协商推进环江西武功山旅游快速通道建设，采取[多种]{.mark}方式串联各景区，提高游览效率并为周边乡村旅游提供服务。 -/
def norm_1c5f80e3536d_39 : Norm := ⟨"市人民政府", "与萍乡市人民政府、宜春市人民政府联合协商推进环江西武功山旅游快速通道建设，采取[多种]{.mark}方式串联各景区，提高游览效率并为周边乡村旅游提供服务", .require⟩
theorem cases_1c5f80e3536d_39 : Cases norm_1c5f80e3536d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民代表大会常务委员会应当与萍乡市人民代表大会常务委员会、宜春市人民代表大会常务委员会协商建立协同监督机制，采取听取和审议专项工作报告、执法检查、质询或者特定问题调查等方式监督武功山风景名胜区保护和管理情况，并向社会公布。 -/
def norm_1c5f80e3536d_40 : Norm := ⟨"市人民代表大会常务委员会", "与萍乡市人民代表大会常务委员会、宜春市人民代表大会常务委员会协商建立协同监督机制，采取听取和审议专项工作报告、执法检查、质询或者特定问题调查等方式监督武功山风景名胜区保护和管理情况，并向社会公布", .require⟩
theorem cases_1c5f80e3536d_40 : Cases norm_1c5f80e3536d_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
