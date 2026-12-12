import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
-/
/- 原文节选　第八条　优化营商环境工作的主管部门应当依托政务服务中心，推动涉企服务事项进驻，打造一站集成的企业综合服务中心，将业务相关的涉企服务事项整合至单一服务窗口办理，为企业提供全产业链、全生命周期的服务。 -/
def norm_99ca78556179_8 : Norm := ⟨"优化营商环境工作的主管部门", "依托政务服务中心，推动涉企服务事项进驻，打造一站集成的企业综合服务中心，将业务相关的涉企服务事项整合至单一服务窗口办理，为企业提供全产业链、全生命周期的服务", .require⟩
theorem cases_99ca78556179_8 : Cases norm_99ca78556179_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市优化营商环境工作的主管部门应当会同有关部门优化涉企服务综合平台，及时更新涉企服务资源，推动涉企服务综合平台与企业综合服务中心的对接融合，为企业办理涉企服务事项提供便利。 -/
def norm_99ca78556179_9 : Norm := ⟨"市优化营商环境工作的主管部门", "会同有关部门优化涉企服务综合平台，及时更新涉企服务资源，推动涉企服务综合平台与企业综合服务中心的对接融合，为企业办理涉企服务事项提供便利", .require⟩
theorem cases_99ca78556179_9 : Cases norm_99ca78556179_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　住房和城乡建设部门应当会同发展改革、自然资源和规划、生态环境等部门，优化工程建设项目的审批环节和事项，压缩审批时间，实现立项、规划、施工、竣工等事项全流程网上办理。 -/
def norm_99ca78556179_13 : Norm := ⟨"住房和城乡建设部门", "会同发展改革、自然资源和规划、生态环境等部门，优化工程建设项目的审批环节和事项，压缩审批时间，实现立项、规划、施工、竣工等事项全流程网上办理", .require⟩
theorem cases_99ca78556179_13 : Cases norm_99ca78556179_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　发展改革部门和供电企业应当加强企业厂区内生产、生活用电分类计价政策的宣传，引导企业降低用电成本。 -/
def norm_99ca78556179_15 : Norm := ⟨"发展改革部门和供电企业", "加强企业厂区内生产、生活用电分类计价政策的宣传，引导企业降低用电成本", .require⟩
theorem cases_99ca78556179_15 : Cases norm_99ca78556179_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　司法行政部门应当整合律师、公证、司法鉴定、人民调解等公共法律服务资源，在企业合规、知识产权保护、股权融资、涉外法律服务等领域创新服务内容和供给模式，提升涉企法律服务能力和水平。 -/
def norm_99ca78556179_18 : Norm := ⟨"司法行政部门", "整合律师、公证、司法鉴定、人民调解等公共法律服务资源，在企业合规、知识产权保护、股权融资、涉外法律服务等领域创新服务内容和供给模式，提升涉企法律服务能力和水平", .require⟩
theorem cases_99ca78556179_18 : Cases norm_99ca78556179_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市优化营商环境工作的主管部门应当会同有关部门编制涉企审批中介服务事项清单，并动态更新。 -/
def norm_99ca78556179_20 : Norm := ⟨"市优化营商环境工作的主管部门", "会同有关部门编制涉企审批中介服务事项清单，并动态更新", .require⟩
theorem cases_99ca78556179_20 : Cases norm_99ca78556179_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　优化营商环境工作的主管部门应当会同有关部门，按照企业所在地域、所属行业，划分企业（行业）社区和网格，建立健全一体化、系统化、数字化服务企业工作机制，及时了解企业遇到的困难和问题，并依法进行分级分类分层闭环处置。 -/
def norm_99ca78556179_28 : Norm := ⟨"优化营商环境工作的主管部门", "会同有关部门，按照企业所在地域、所属行业，划分企业（行业）社区和网格，建立健全一体化、系统化、数字化服务企业工作机制，及时了解企业遇到的困难和问题，并依法进行分级分类分层闭环处置", .require⟩
theorem cases_99ca78556179_28 : Cases norm_99ca78556179_28 .aligned .opposed := obligation _ _

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当加强宣传教育，提高公民自觉保护信安湖的意识，并对在信安湖保护工作中做出显著成绩的单位和个人依照国家和省有关规定给予表彰和奖励。 -/
def norm_13b9d075f0b8_8 : Norm := ⟨"各级人民政府及其有关部门", "加强宣传教育，提高公民自觉保护信安湖的意识，并对在信安湖保护工作中做出显著成绩的单位和个人依照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_13b9d075f0b8_8 : Cases norm_13b9d075f0b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　住房和城乡建设主管部门应当按照城镇污水处理设施建设相关规划，加强污水集中处理设施及配套管网建设。 -/
def norm_13b9d075f0b8_16 : Norm := ⟨"住房和城乡建设主管部门", "按照城镇污水处理设施建设相关规划，加强污水集中处理设施及配套管网建设", .require⟩
theorem cases_13b9d075f0b8_16 : Cases norm_13b9d075f0b8_16 .aligned .opposed := obligation _ _

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
-/
/- 原文节选　第八条　市综合行政执法部门应当加强养犬管理数字化建设，整合养犬登记、防疫等服务功能，完善养犬管理智能系统，提升养犬管理的数字化、智能化水平。 -/
def norm_19c6fb9332c4_8 : Norm := ⟨"市综合行政执法部门", "加强养犬管理数字化建设，整合养犬登记、防疫等服务功能，完善养犬管理智能系统，提升养犬管理的数字化、智能化水平", .require⟩
theorem cases_19c6fb9332c4_8 : Cases norm_19c6fb9332c4_8 .aligned .opposed := obligation _ _

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
-/
/- 原文节选　第六条　村集体经济组织和村民委员会应当按照有关法律法规和本条例的规定负责农村住房建设的相关管理工作。 -/
def norm_b7005fb61a04_6 : Norm := ⟨"村集体经济组织和村民委员会", "按照有关法律法规和本条例的规定负责农村住房建设的相关管理工作", .require⟩
theorem cases_b7005fb61a04_6 : Cases norm_b7005fb61a04_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建房村民应当与建筑施工企业或者农村建筑工匠订立农村住房建设施工合同，在定位放线前报送乡（镇）人民政府、街道办事处备案。 -/
def norm_b7005fb61a04_25 : Norm := ⟨"建房村民", "与建筑施工企业或者农村建筑工匠订立农村住房建设施工合同，在定位放线前报送乡（镇）人民政府、街道办事处备案", .require⟩
theorem cases_b7005fb61a04_25 : Cases norm_b7005fb61a04_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建房村民应当在施工现场显著位置放置乡（镇）人民政府、街道办事处制作的公示牌。 -/
def norm_b7005fb61a04_26 : Norm := ⟨"建房村民", "在施工现场显著位置放置乡（镇）人民政府、街道办事处制作的公示牌", .require⟩
theorem cases_b7005fb61a04_26 : Cases norm_b7005fb61a04_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当建立农村宅基地和住房建设管理信息化平台。 -/
def norm_b7005fb61a04_37 : Norm := ⟨"县级以上人民政府", "建立农村宅基地和住房建设管理信息化平台", .require⟩
theorem cases_b7005fb61a04_37 : Cases norm_b7005fb61a04_37 .aligned .opposed := obligation _ _

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_d830d133f043_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_d830d133f043_5 : Cases norm_d830d133f043_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民代表大会常务委员会应当根据需要组织开展地方性法规清理工作。 -/
def norm_d830d133f043_55 : Norm := ⟨"市人民代表大会常务委员会", "根据需要组织开展地方性法规清理工作", .require⟩
theorem cases_d830d133f043_55 : Cases norm_d830d133f043_55 .aligned .opposed := obligation _ _

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
-/
/- 原文节选　第十六条　市文化旅游主管部门应当在南孔文化资源名录公布之日起六个月内，对不可移动南孔文化资源设置保护标识。 -/
def norm_a7216d840af1_16 : Norm := ⟨"市文化旅游主管部门", "在南孔文化资源名录公布之日起六个月内，对不可移动南孔文化资源设置保护标识", .require⟩
theorem cases_a7216d840af1_16 : Cases norm_a7216d840af1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化旅游等主管部门应当加强对可移动南孔文化资源的科学监测、抢救修复和日常维护，进行系统整理和造册，制定保护方案，落实保护责任。 -/
def norm_a7216d840af1_19 : Norm := ⟨"文化旅游等主管部门", "加强对可移动南孔文化资源的科学监测、抢救修复和日常维护，进行系统整理和造册，制定保护方案，落实保护责任", .require⟩
theorem cases_a7216d840af1_19 : Cases norm_a7216d840af1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　文化旅游主管部门应当加强对祭孔仪式、传统礼仪、民俗活动等非物质南孔文化资源的挖掘、保护和申报。 -/
def norm_a7216d840af1_21 : Norm := ⟨"文化旅游主管部门", "加强对祭孔仪式、传统礼仪、民俗活动等非物质南孔文化资源的挖掘、保护和申报", .require⟩
theorem cases_a7216d840af1_21 : Cases norm_a7216d840af1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市文化旅游主管部门应当会同有关部门运用现代技术建立南孔文化资源数据库，实现对南孔文化资源的永久性保存和数字化保护，并依法开放。 -/
def norm_a7216d840af1_23 : Norm := ⟨"市文化旅游主管部门", "会同有关部门运用现代技术建立南孔文化资源数据库，实现对南孔文化资源的永久性保存和数字化保护，并依法开放", .require⟩
theorem cases_a7216d840af1_23 : Cases norm_a7216d840af1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府及其有关部门应当做好“南孔圣地·衢州有礼”城市品牌的推广工作，依法使用城市品牌标识，加强对外宣传，持续提升城市品牌影响力。 -/
def norm_a7216d840af1_24 : Norm := ⟨"市人民政府及其有关部门", "做好“南孔圣地·衢州有礼”城市品牌的推广工作，依法使用城市品牌标识，加强对外宣传，持续提升城市品牌影响力", .require⟩
theorem cases_a7216d840af1_24 : Cases norm_a7216d840af1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　干部教育培训机构应当将南孔文化作为中华优秀传统文化的内容纳入相关班次教学，开展勤政清廉等方面的思想教育活动。 -/
def norm_a7216d840af1_27 : Norm := ⟨"干部教育培训机构", "将南孔文化作为中华优秀传统文化的内容纳入相关班次教学，开展勤政清廉等方面的思想教育活动", .require⟩
theorem cases_a7216d840af1_27 : Cases norm_a7216d840af1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　文化旅游主管部门应当加强南孔文化的研究、活化和转化工作。 -/
def norm_a7216d840af1_30 : Norm := ⟨"文化旅游主管部门", "加强南孔文化的研究、活化和转化工作", .require⟩
theorem cases_a7216d840af1_30 : Cases norm_a7216d840af1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　文化旅游主管部门应当推动建立南孔文化人文交流平台，加强国内国际合作交流，举办各类文化交流活动，提升南孔文化影响力。 -/
def norm_a7216d840af1_31 : Norm := ⟨"文化旅游主管部门", "推动建立南孔文化人文交流平台，加强国内国际合作交流，举办各类文化交流活动，提升南孔文化影响力", .require⟩
theorem cases_a7216d840af1_31 : Cases norm_a7216d840af1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　文化旅游主管部门应当将南孔文化产业发展纳入本级文化和旅游发展规划，推动南孔文化与相关文化、旅游产业深度融合发展。 -/
def norm_a7216d840af1_34 : Norm := ⟨"文化旅游主管部门", "将南孔文化产业发展纳入本级文化和旅游发展规划，推动南孔文化与相关文化、旅游产业深度融合发展", .require⟩
theorem cases_a7216d840af1_34 : Cases norm_a7216d840af1_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　知识产权主管部门应当加强对南孔文化知识产权的保护，推动南孔文化形象标识依法申请注册商标、办理作品登记。 -/
def norm_a7216d840af1_40 : Norm := ⟨"知识产权主管部门", "加强对南孔文化知识产权的保护，推动南孔文化形象标识依法申请注册商标、办理作品登记", .require⟩
theorem cases_a7216d840af1_40 : Cases norm_a7216d840af1_40 .aligned .opposed := obligation _ _

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
-/
/- 原文节选　第七条　市人民政府应当设立市历史文化街区保护专家委员会，承担市历史文化街区和历史建筑的审查、调整、撤销及其规划、保护等有关事项的论证工作，为市人民政府决策提供咨询意见。 -/
def norm_4b0f51f78fb4_7 : Norm := ⟨"市人民政府", "设立市历史文化街区保护专家委员会，承担市历史文化街区和历史建筑的审查、调整、撤销及其规划、保护等有关事项的论证工作，为市人民政府决策提供咨询意见", .require⟩
theorem cases_4b0f51f78fb4_7 : Cases norm_4b0f51f78fb4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市住房和城乡建设部门应当会同市文物部门自收到报批的市历史文化街区保护规划之日起三个月内，组织有关部门、专家进行审查，提出审查意见，报市人民政府批准。 -/
def norm_4b0f51f78fb4_16 : Norm := ⟨"市住房和城乡建设部门", "会同市文物部门自收到报批的市历史文化街区保护规划之日起三个月内，组织有关部门、专家进行审查，提出审查意见，报市人民政府批准", .require⟩
theorem cases_4b0f51f78fb4_16 : Cases norm_4b0f51f78fb4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市住房和城乡建设部门应当会同市文物、自然资源和规划等部门对历史文化街区保护状况和保护规划编制及实施情况进行定期检查和跟踪监测。 -/
def norm_4b0f51f78fb4_20 : Norm := ⟨"市住房和城乡建设部门", "会同市文物、自然资源和规划等部门对历史文化街区保护状况和保护规划编制及实施情况进行定期检查和跟踪监测", .require⟩
theorem cases_4b0f51f78fb4_20 : Cases norm_4b0f51f78fb4_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　住房和城乡建设部门应当会同消防救援、自然资源和规划、文物等部门制订市历史文化街区的消防安全保障方案，确保达到消防安全要求。 -/
def norm_4b0f51f78fb4_34 : Norm := ⟨"住房和城乡建设部门", "会同消防救援、自然资源和规划、文物等部门制订市历史文化街区的消防安全保障方案，确保达到消防安全要求", .require⟩
theorem cases_4b0f51f78fb4_34 : Cases norm_4b0f51f78fb4_34 .aligned .opposed := obligation _ _

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
-/
/- 原文节选　第十三条　市人民政府应当确定烂柯围棋文化统一的品牌标识、吉祥物等。 -/
def norm_1c458dddcc82_13 : Norm := ⟨"市人民政府", "确定烂柯围棋文化统一的品牌标识、吉祥物等", .require⟩
theorem cases_1c458dddcc82_13 : Cases norm_1c458dddcc82_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当将围棋人才纳入市高层次人才分类认定目录，对符合相关政策的围棋人才，在就业、入学、落户和购房等方面给予优惠和便利。 -/
def norm_1c458dddcc82_24 : Norm := ⟨"市人民政府", "将围棋人才纳入市高层次人才分类认定目录，对符合相关政策的围棋人才，在就业、入学、落户和购房等方面给予优惠和便利", .require⟩
theorem cases_1c458dddcc82_24 : Cases norm_1c458dddcc82_24 .aligned .opposed := obligation _ _

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
-/
/- 原文节选　第十六条　市人民政府应当科学编制国土空间规划，统筹布局各类用地，构建“两屏三江、十带一园”和谐共生生态空间。 -/
def norm_6479b605db2b_16 : Norm := ⟨"市人民政府", "科学编制国土空间规划，统筹布局各类用地，构建“两屏三江、十带一园”和谐共生生态空间", .require⟩
theorem cases_6479b605db2b_16 : Cases norm_6479b605db2b_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立国际花园城市专家咨询委员会，为国际花园城市促进工作提供智力支持。 -/
def norm_6479b605db2b_32 : Norm := ⟨"市人民政府", "建立国际花园城市专家咨询委员会，为国际花园城市促进工作提供智力支持", .require⟩
theorem cases_6479b605db2b_32 : Cases norm_6479b605db2b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　文化旅游部门应当加强公共文化服务，构建场馆服务、流动服务和数字服务相结合的公共文化服务网络，丰富公众文化生活。 -/
def norm_6479b605db2b_38 : Norm := ⟨"文化旅游部门", "加强公共文化服务，构建场馆服务、流动服务和数字服务相结合的公共文化服务网络，丰富公众文化生活", .require⟩
theorem cases_6479b605db2b_38 : Cases norm_6479b605db2b_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　文化旅游部门应当整合国际花园城市旅游资源，编制全域旅游发展规划，改善基础设施，完善旅游要素链接，提升旅游服务能力，营造优质旅游环境。 -/
def norm_6479b605db2b_39 : Norm := ⟨"文化旅游部门", "整合国际花园城市旅游资源，编制全域旅游发展规划，改善基础设施，完善旅游要素链接，提升旅游服务能力，营造优质旅游环境", .require⟩
theorem cases_6479b605db2b_39 : Cases norm_6479b605db2b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　卫生健康部门应当制定卫生健康发展有关规划，推进爱国卫生运动和健康衢州建设，定期开展全民健康调查、健康公益宣传等活动，提供高质量的全生命周期健康服务，提高居民健康素养水平。 -/
def norm_6479b605db2b_40 : Norm := ⟨"卫生健康部门", "制定卫生健康发展有关规划，推进爱国卫生运动和健康衢州建设，定期开展全民健康调查、健康公益宣传等活动，提供高质量的全生命周期健康服务，提高居民健康素养水平", .require⟩
theorem cases_6479b605db2b_40 : Cases norm_6479b605db2b_40 .aligned .opposed := obligation _ _

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
-/
/- 原文节选　第二十一条　社会治理综合指挥机构应当建立健全信息安全保障体系，建立和实施信息使用管理分级准入授权制度，确保数据及服务管理对象个人信息安全。 -/
def norm_5846782de0c8_21 : Norm := ⟨"社会治理综合指挥机构", "建立健全信息安全保障体系，建立和实施信息使用管理分级准入授权制度，确保数据及服务管理对象个人信息安全", .require⟩
theorem cases_5846782de0c8_21 : Cases norm_5846782de0c8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府及财政部门应当按照事权与支出责任相适应的要求，统筹整合城乡网格化服务管理工作经费，保障城乡网格化服务管理工作顺利开展。 -/
def norm_5846782de0c8_22 : Norm := ⟨"各级人民政府及财政部门", "按照事权与支出责任相适应的要求，统筹整合城乡网格化服务管理工作经费，保障城乡网格化服务管理工作顺利开展", .require⟩
theorem cases_5846782de0c8_22 : Cases norm_5846782de0c8_22 .aligned .opposed := obligation _ _

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
-/
/- 原文节选　第二十三条　单位和个人应当按照有关规定分类投放生活垃圾。 -/
def norm_982e4f2c8726_23 : Norm := ⟨"单位和个人", "按照有关规定分类投放生活垃圾", .require⟩
theorem cases_982e4f2c8726_23 : Cases norm_982e4f2c8726_23 .aligned .opposed := obligation _ _

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
-/
/- 原文节选　第十七条　城市绿化行政主管部门应当会同相关主管部门建立诚信信息平台，定期发布城市绿化工程设计、施工、养护、监理单位遵守法律法规、工程质量、诚信等情况。 -/
def norm_18d95c5a4659_17 : Norm := ⟨"城市绿化行政主管部门", "会同相关主管部门建立诚信信息平台，定期发布城市绿化工程设计、施工、养护、监理单位遵守法律法规、工程质量、诚信等情况", .require⟩
theorem cases_18d95c5a4659_17 : Cases norm_18d95c5a4659_17 .aligned .opposed := obligation _ _

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
-/
/- 原文节选　第二十七条　各级人民政府应当将居家养老服务事业所需经费列入本级财政预算，建立与老年人口增加和居家养老服务发展需求相适应的财政投入机制。 -/
def norm_e7d352b9b692_27 : Norm := ⟨"各级人民政府", "将居家养老服务事业所需经费列入本级财政预算，建立与老年人口增加和居家养老服务发展需求相适应的财政投入机制", .require⟩
theorem cases_e7d352b9b692_27 : Cases norm_e7d352b9b692_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政部门应当运用智慧养老综合服务平台，定期公布、动态调整政府提供的基本养老服务项目、居家养老服务组织名录等信息，为老年人提供政策咨询、信息查询、供需对接等服务，并依托平台做好居家养老服务质量监督评价工作。 -/
def norm_e7d352b9b692_29 : Norm := ⟨"民政部门", "运用智慧养老综合服务平台，定期公布、动态调整政府提供的基本养老服务项目、居家养老服务组织名录等信息，为老年人提供政策咨询、信息查询、供需对接等服务，并依托平台做好居家养老服务质量监督评价工作", .require⟩
theorem cases_e7d352b9b692_29 : Cases norm_e7d352b9b692_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　设立居家养老服务机构应当符合国家规定的有关条件，并依法办理相应的登记手续。 -/
def norm_e7d352b9b692_36 : Norm := ⟨"设立居家养老服务机构", "符合国家规定的有关条件，并依法办理相应的登记手续", .require⟩
theorem cases_e7d352b9b692_36 : Cases norm_e7d352b9b692_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　居家养老服务机构应当按照居家养老服务规范开展服务，在乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心的显著位置公示服务项目、服务内容、收费标准、投诉渠道等。 -/
def norm_e7d352b9b692_37 : Norm := ⟨"居家养老服务机构", "按照居家养老服务规范开展服务，在乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心的显著位置公示服务项目、服务内容、收费标准、投诉渠道等", .require⟩
theorem cases_e7d352b9b692_37 : Cases norm_e7d352b9b692_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市民政部门应当会同市市场监督管理部门依法制定居家养老服务规范。 -/
def norm_e7d352b9b692_38 : Norm := ⟨"市民政部门", "会同市市场监督管理部门依法制定居家养老服务规范", .require⟩
theorem cases_e7d352b9b692_38 : Cases norm_e7d352b9b692_38 .aligned .opposed := obligation _ _

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
-/
/- 原文节选　第十条　生态环境主管部门应当依托省固体废物治理系统，实现工业固体废物污染防治全流程数字化管理。 -/
def norm_411f5f8d79e5_10 : Norm := ⟨"生态环境主管部门", "依托省固体废物治理系统，实现工业固体废物污染防治全流程数字化管理", .require⟩
theorem cases_411f5f8d79e5_10 : Cases norm_411f5f8d79e5_10 .aligned .opposed := obligation _ _

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
-/
/- 原文节选　第七条　市人民政府应当建立省际毗邻地区电动自行车管理协作机制，推动电动自行车信息数据共享、业务协同。 -/
def norm_1fa2ea23285b_7 : Norm := ⟨"市人民政府", "建立省际毗邻地区电动自行车管理协作机制，推动电动自行车信息数据共享、业务协同", .require⟩
theorem cases_1fa2ea23285b_7 : Cases norm_1fa2ea23285b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电动自行车行业协会应当加强行业自律，制定行业规则，规范会员行为，引导会员生产、销售不低于国家标准的电动自行车，协助有关部门做好电动自行车的管理工作。 -/
def norm_1fa2ea23285b_9 : Norm := ⟨"电动自行车行业协会", "加强行业自律，制定行业规则，规范会员行为，引导会员生产、销售不低于国家标准的电动自行车，协助有关部门做好电动自行车的管理工作", .require⟩
theorem cases_1fa2ea23285b_9 : Cases norm_1fa2ea23285b_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　电动自行车驾驶人和乘坐人员应当佩戴安全头盔。 -/
def norm_1fa2ea23285b_22 : Norm := ⟨"电动自行车驾驶人和乘坐人员", "佩戴安全头盔", .require⟩
theorem cases_1fa2ea23285b_22 : Cases norm_1fa2ea23285b_22 .aligned .opposed := obligation _ _

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
-/
/- 原文节选　第八条　单位和个人应当遵守法律法规、公序良俗、文明公约以及其他文明行为规范，弘扬社会公德、职业道德、家庭美德，提升个人品德，践行社会主义核心价值观。 -/
def norm_96feec3a0e45_8 : Norm := ⟨"单位和个人", "遵守法律法规、公序良俗、文明公约以及其他文明行为规范，弘扬社会公德、职业道德、家庭美德，提升个人品德，践行社会主义核心价值观", .require⟩
theorem cases_96feec3a0e45_8 : Cases norm_96feec3a0e45_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当建立文明行为激励机制，建立文明行为积分制度，对公民文明行为给予激励。 -/
def norm_96feec3a0e45_28 : Norm := ⟨"市人民政府", "建立文明行为激励机制，建立文明行为积分制度，对公民文明行为给予激励", .require⟩
theorem cases_96feec3a0e45_28 : Cases norm_96feec3a0e45_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　商务部门应当组织、督促餐饮服务机构配备公筷公勺和提供分餐服务，开展日常监管。 -/
def norm_96feec3a0e45_32 : Norm := ⟨"商务部门", "组织、督促餐饮服务机构配备公筷公勺和提供分餐服务，开展日常监管", .require⟩
theorem cases_96feec3a0e45_32 : Cases norm_96feec3a0e45_32 .aligned .opposed := obligation _ _

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
-/
/- 原文节选　第六条　市人民政府负责残疾人工作的机构应当组织有关部门编制残疾人基本公共社会服务目录和社会多元供给服务指引，明确残疾人社会服务的主体、对象、内容和方式。 -/
def norm_fd92070b0ad0_6 : Norm := ⟨"市人民政府负责残疾人工作的机构", "组织有关部门编制残疾人基本公共社会服务目录和社会多元供给服务指引，明确残疾人社会服务的主体、对象、内容和方式", .require⟩
theorem cases_fd92070b0ad0_6 : Cases norm_fd92070b0ad0_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　司法行政部门应当在市、县（市、区）残疾人联合会设立公共法律服务点，选派律师、基层法律服务工作者等法律服务人员提供公益法律服务。 -/
def norm_fd92070b0ad0_27 : Norm := ⟨"司法行政部门", "在市、县（市、区）残疾人联合会设立公共法律服务点，选派律师、基层法律服务工作者等法律服务人员提供公益法律服务", .require⟩
theorem cases_fd92070b0ad0_27 : Cases norm_fd92070b0ad0_27 .aligned .opposed := obligation _ _

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
-/
/- 原文节选　第九条　住房和城乡建设主管部门应当会同有关部门，根据海绵城市专项规划要求，制定海绵城市建设实施方案。 -/
def norm_bf81089d071e_9 : Norm := ⟨"住房和城乡建设主管部门", "会同有关部门，根据海绵城市专项规划要求，制定海绵城市建设实施方案", .require⟩
theorem cases_bf81089d071e_9 : Cases norm_bf81089d071e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市住房和城乡建设主管部门应当会同自然资源和规划、水利等有关部门，按照国家、省有关规定，制定海绵城市建设设计、施工图审查、施工、验收、运行维护等技术规范。 -/
def norm_bf81089d071e_10 : Norm := ⟨"市住房和城乡建设主管部门", "会同自然资源和规划、水利等有关部门，按照国家、省有关规定，制定海绵城市建设设计、施工图审查、施工、验收、运行维护等技术规范", .require⟩
theorem cases_bf81089d071e_10 : Cases norm_bf81089d071e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当制定海绵城市建设豁免清单管理办法，并向社会公布。 -/
def norm_bf81089d071e_18 : Norm := ⟨"市人民政府", "制定海绵城市建设豁免清单管理办法，并向社会公布", .require⟩
theorem cases_bf81089d071e_18 : Cases norm_bf81089d071e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市住房和城乡建设主管部门应当建立海绵城市专家库，组织专家参与海绵城市建设技术研究、技术指导、技术评审和人员培训等工作。 -/
def norm_bf81089d071e_26 : Norm := ⟨"市住房和城乡建设主管部门", "建立海绵城市专家库，组织专家参与海绵城市建设技术研究、技术指导、技术评审和人员培训等工作", .require⟩
theorem cases_bf81089d071e_26 : Cases norm_bf81089d071e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市住房和城乡建设主管部门应当会同有关部门依托一体化智能化公共数据平台，建立海绵城市信息管理系统，综合采集、实时监测和系统分析城市降雨、防洪、排涝、蓄水、用水等信息，对海绵城市建设规划、审批、项目库、设施监测、建设进度和成效、运行维护等实行全过程数字化监管。 -/
def norm_bf81089d071e_28 : Norm := ⟨"市住房和城乡建设主管部门", "会同有关部门依托一体化智能化公共数据平台，建立海绵城市信息管理系统，综合采集、实时监测和系统分析城市降雨、防洪、排涝、蓄水、用水等信息，对海绵城市建设规划、审批、项目库、设施监测、建设进度和成效、运行维护等实行全过程数字化监管", .require⟩
theorem cases_bf81089d071e_28 : Cases norm_bf81089d071e_28 .aligned .opposed := obligation _ _

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
-/
/- 原文节选　第八条　各级人民政府和有关部门应当做好依法经营、燃放烟花爆竹的宣传教育工作。 -/
def norm_b17fc38c2c0d_8 : Norm := ⟨"各级人民政府和有关部门", "做好依法经营、燃放烟花爆竹的宣传教育工作", .require⟩
theorem cases_b17fc38c2c0d_8 : Cases norm_b17fc38c2c0d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　烟花爆竹的批发经营企业应当建立经营档案，如实记载烟花爆竹产品名称、规格、数量、保质期和销售时间、购买单位等内容，保存相关凭证，并留存二年备查。 -/
def norm_b17fc38c2c0d_9 : Norm := ⟨"烟花爆竹的批发经营企业", "建立经营档案，如实记载烟花爆竹产品名称、规格、数量、保质期和销售时间、购买单位等内容，保存相关凭证，并留存二年备查", .require⟩
theorem cases_b17fc38c2c0d_9 : Cases norm_b17fc38c2c0d_9 .aligned .opposed := obligation _ _

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
-/
/- 原文节选　第八条　物业管理相关行业协会应当加强行业自律，规范服务行为，调解行业内部争议，促进物业服务人诚信经营，推动行业健康有序发展。 -/
def norm_40bd46e35bce_8 : Norm := ⟨"物业管理相关行业协会", "加强行业自律，规范服务行为，调解行业内部争议，促进物业服务人诚信经营，推动行业健康有序发展", .require⟩
theorem cases_40bd46e35bce_8 : Cases norm_40bd46e35bce_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当在取得商品房预售许可证前，依法通过招投标方式选聘前期物业服务人。 -/
def norm_40bd46e35bce_25 : Norm := ⟨"建设单位", "在取得商品房预售许可证前，依法通过招投标方式选聘前期物业服务人", .require⟩
theorem cases_40bd46e35bce_25 : Cases norm_40bd46e35bce_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设单位应当与物业服务人就前期物业服务的启动经费进行约定，用于物业服务用房装修、办公设施以及相关设备购置等。 -/
def norm_40bd46e35bce_28 : Norm := ⟨"建设单位", "与物业服务人就前期物业服务的启动经费进行约定，用于物业服务用房装修、办公设施以及相关设备购置等", .require⟩
theorem cases_40bd46e35bce_28 : Cases norm_40bd46e35bce_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　业主应当根据物业服务合同约定按时足额交纳物业服务费。 -/
def norm_40bd46e35bce_36 : Norm := ⟨"业主", "根据物业服务合同约定按时足额交纳物业服务费", .require⟩
theorem cases_40bd46e35bce_36 : Cases norm_40bd46e35bce_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当根据本条例和省有关规定制定物业专项维修资金管理的具体实施细则。 -/
def norm_40bd46e35bce_58 : Norm := ⟨"市人民政府", "根据本条例和省有关规定制定物业专项维修资金管理的具体实施细则", .require⟩
theorem cases_40bd46e35bce_58 : Cases norm_40bd46e35bce_58 .aligned .opposed := obligation _ _

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
-/
/- 原文节选　第五条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，促进市场公平、有序竞争，提供电梯安全宣传咨询、教育培训等服务，收集、发布电梯维护保养参考价格等行业信息，协助有关部门做好电梯安全管理工作。 -/
def norm_3bfcc3faa787_5 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，促进市场公平、有序竞争，提供电梯安全宣传咨询、教育培训等服务，收集、发布电梯维护保养参考价格等行业信息，协助有关部门做好电梯安全管理工作", .require⟩
theorem cases_3bfcc3faa787_5 : Cases norm_3bfcc3faa787_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　特种设备安全监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。 -/
def norm_3bfcc3faa787_6 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .require⟩
theorem cases_3bfcc3faa787_6 : Cases norm_3bfcc3faa787_6 .aligned .opposed := obligation _ _

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
-/
/- 原文节选　第六条　司法行政部门应当依法指导非诉讼矛盾纠纷化解方式中的调解工作，促进各类调解之间的衔接联动，履行行政复议相关职责，监督行政机关规范行政行为，推动法律服务机构和法律服务人员参与矛盾纠纷预防和多元化解工作。 -/
def norm_f84fb5fab109_6 : Norm := ⟨"司法行政部门", "依法指导非诉讼矛盾纠纷化解方式中的调解工作，促进各类调解之间的衔接联动，履行行政复议相关职责，监督行政机关规范行政行为，推动法律服务机构和法律服务人员参与矛盾纠纷预防和多元化解工作", .require⟩
theorem cases_f84fb5fab109_6 : Cases norm_f84fb5fab109_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　国家工作人员应当按照规定的职责权限和工作程序履行职责、执行公务，做到文明有礼、公正执法，预防和减少矛盾纠纷的产生。 -/
def norm_f84fb5fab109_14 : Norm := ⟨"国家工作人员", "按照规定的职责权限和工作程序履行职责、执行公务，做到文明有礼、公正执法，预防和减少矛盾纠纷的产生", .require⟩
theorem cases_f84fb5fab109_14 : Cases norm_f84fb5fab109_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　卫生健康主管部门应当会同公安、司法行政、教育、民政等部门建立健全社会心理服务体系和危机干预机制，推动社会心理健康教育和服务普及，加强社会心理疏导和危机干预，预防和减少因心理问题引发的矛盾纠纷。 -/
def norm_f84fb5fab109_15 : Norm := ⟨"卫生健康主管部门", "会同公安、司法行政、教育、民政等部门建立健全社会心理服务体系和危机干预机制，推动社会心理健康教育和服务普及，加强社会心理疏导和危机干预，预防和减少因心理问题引发的矛盾纠纷", .require⟩
theorem cases_f84fb5fab109_15 : Cases norm_f84fb5fab109_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当为矛盾纠纷预防和多元化解工作提供经费保障，将所需经费列入本级财政预算。 -/
def norm_f84fb5fab109_31 : Norm := ⟨"各级人民政府", "为矛盾纠纷预防和多元化解工作提供经费保障，将所需经费列入本级财政预算", .require⟩
theorem cases_f84fb5fab109_31 : Cases norm_f84fb5fab109_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　司法行政部门应当完善公共法律服务体系，发挥法律援助机构、律师事务所、基层法律服务所、公证机构、司法鉴定机构、仲裁机构等法律服务机构，以及律师、基层法律服务工作者、公证员、司法鉴定人、仲裁员等法律服务人员在矛盾纠纷预防和多元化解工作中的作用。 -/
def norm_f84fb5fab109_33 : Norm := ⟨"司法行政部门", "完善公共法律服务体系，发挥法律援助机构、律师事务所、基层法律服务所、公证机构、司法鉴定机构、仲裁机构等法律服务机构，以及律师、基层法律服务工作者、公证员、司法鉴定人、仲裁员等法律服务人员在矛盾纠纷预防和多元化解工作中的作用", .require⟩
theorem cases_f84fb5fab109_33 : Cases norm_f84fb5fab109_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　平安建设组织协调机构应当统筹指导平安建设成员单位、乡（镇）人民政府、街道办事处、村（居）民委员会加强矛盾纠纷预防和多元化解能力建设，对调解员开展法律知识、调解技能等专业培训。 -/
def norm_f84fb5fab109_35 : Norm := ⟨"平安建设组织协调机构", "统筹指导平安建设成员单位、乡（镇）人民政府、街道办事处、村（居）民委员会加强矛盾纠纷预防和多元化解能力建设，对调解员开展法律知识、调解技能等专业培训", .require⟩
theorem cases_f84fb5fab109_35 : Cases norm_f84fb5fab109_35 .aligned .opposed := obligation _ _

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
-/
/- 原文节选　第十二条　市人民政府应当组织发展改革等部门运用区域碳账户建立区域碳排放预算管理机制，按照国家有关规定分配市本级和各县（市）碳排放预算额，明确碳排放总量和强度控制责任。 -/
def norm_4d16a80d1738_12 : Norm := ⟨"市人民政府", "组织发展改革等部门运用区域碳账户建立区域碳排放预算管理机制，按照国家有关规定分配市本级和各县（市）碳排放预算额，明确碳排放总量和强度控制责任", .require⟩
theorem cases_4d16a80d1738_12 : Cases norm_4d16a80d1738_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当依托单位碳账户执行碳排放和能源消耗预算化管理。 -/
def norm_4d16a80d1738_18 : Norm := ⟨"企业", "依托单位碳账户执行碳排放和能源消耗预算化管理", .require⟩
theorem cases_4d16a80d1738_18 : Cases norm_4d16a80d1738_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市生态环境部门应当会同经济和信息化、农业农村等部门依托单位碳账户，开展产品碳足迹因子研究，建立供应链数据协同机制。 -/
def norm_4d16a80d1738_20 : Norm := ⟨"市生态环境部门", "会同经济和信息化、农业农村等部门依托单位碳账户，开展产品碳足迹因子研究，建立供应链数据协同机制", .require⟩
theorem cases_4d16a80d1738_20 : Cases norm_4d16a80d1738_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市林业部门应当依托单位碳账户加强林业碳汇资源监测计量，推进林业碳汇项目开发，规范开发流程，鼓励个人、单位购买林业碳汇，推动林业碳汇价值转化。 -/
def norm_4d16a80d1738_21 : Norm := ⟨"市林业部门", "依托单位碳账户加强林业碳汇资源监测计量，推进林业碳汇项目开发，规范开发流程，鼓励个人、单位购买林业碳汇，推动林业碳汇价值转化", .require⟩
theorem cases_4d16a80d1738_21 : Cases norm_4d16a80d1738_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　金融机构应当为碳账户金融业务提供金融资源保障，开展绿色金融、转型金融等服务。 -/
def norm_4d16a80d1738_29 : Norm := ⟨"金融机构", "为碳账户金融业务提供金融资源保障，开展绿色金融、转型金融等服务", .require⟩
theorem cases_4d16a80d1738_29 : Cases norm_4d16a80d1738_29 .aligned .opposed := obligation _ _

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
-/
/- 原文节选　第七条　市科学技术主管部门应当会同有关部门依托一体化智能化公共数据平台，完善信息收集、需求对接、直达快享等服务功能，提升科创平台项目管理、成果转化、绩效评价的数字化水平。 -/
def norm_0cd8da420cc0_7 : Norm := ⟨"市科学技术主管部门", "会同有关部门依托一体化智能化公共数据平台，完善信息收集、需求对接、直达快享等服务功能，提升科创平台项目管理、成果转化、绩效评价的数字化水平", .require⟩
theorem cases_0cd8da420cc0_7 : Cases norm_0cd8da420cc0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当围绕新材料、新能源、集成电路、高端装备、生命健康、特种纸、现代农业等本地特色优势产业和低空经济、人工智能、元宇宙、人形机器人等新兴产业、未来产业创新发展需求，科学统筹本行政区域内科创平台布局，推动科创平台有序建设、优势互补、开放共享、协同发展。 -/
def norm_0cd8da420cc0_8 : Norm := ⟨"市人民政府", "围绕新材料、新能源、集成电路、高端装备、生命健康、特种纸、现代农业等本地特色优势产业和低空经济、人工智能、元宇宙、人形机器人等新兴产业、未来产业创新发展需求，科学统筹本行政区域内科创平台布局，推动科创平台有序建设、优势互补、开放共享、协同发展", .require⟩
theorem cases_0cd8da420cc0_8 : Cases norm_0cd8da420cc0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　科学技术主管部门应当会同有关部门围绕全市重大科技战略目标和产业创新需求，发布技术攻关任务或者定期向企业征集技术难题、技术需求，形成技术攻关项目清单。 -/
def norm_0cd8da420cc0_12 : Norm := ⟨"科学技术主管部门", "会同有关部门围绕全市重大科技战略目标和产业创新需求，发布技术攻关任务或者定期向企业征集技术难题、技术需求，形成技术攻关项目清单", .require⟩
theorem cases_0cd8da420cc0_12 : Cases norm_0cd8da420cc0_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　人力资源社会保障主管部门应当会同有关部门科学制定职称评价标准，畅通科创平台科学技术人员职称评审渠道。 -/
def norm_0cd8da420cc0_31 : Norm := ⟨"人力资源社会保障主管部门", "会同有关部门科学制定职称评价标准，畅通科创平台科学技术人员职称评审渠道", .require⟩
theorem cases_0cd8da420cc0_31 : Cases norm_0cd8da420cc0_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　科学技术主管部门应当会同有关部门定期对利用财政性资金设立的科创平台进行绩效评价。 -/
def norm_0cd8da420cc0_33 : Norm := ⟨"科学技术主管部门", "会同有关部门定期对利用财政性资金设立的科创平台进行绩效评价", .require⟩
theorem cases_0cd8da420cc0_33 : Cases norm_0cd8da420cc0_33 .aligned .opposed := obligation _ _

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
-/
/- 原文节选　第七条　职业学校应当根据经济社会发展、市场需求和专业设置，制定并公布校企合作计划，明确负责校企合作工作的机构和人员，主动对接企业，结合企业需求，为企业提供精准服务。 -/
def norm_0bf9c85e0836_7 : Norm := ⟨"职业学校", "根据经济社会发展、市场需求和专业设置，制定并公布校企合作计划，明确负责校企合作工作的机构和人员，主动对接企业，结合企业需求，为企业提供精准服务", .require⟩
theorem cases_0bf9c85e0836_7 : Cases norm_0bf9c85e0836_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　职业学校应当落实学生实习管理规定，按照要求遴选实习单位，与企业、学生签订三方协议，明确各方基本信息、实习时间、地点、岗位、休息休假安排、劳动安全和保护、实习报酬、责任保险等保障学生合法权益的内容。 -/
def norm_0bf9c85e0836_10 : Norm := ⟨"职业学校", "落实学生实习管理规定，按照要求遴选实习单位，与企业、学生签订三方协议，明确各方基本信息、实习时间、地点、岗位、休息休假安排、劳动安全和保护、实习报酬、责任保险等保障学生合法权益的内容", .require⟩
theorem cases_0bf9c85e0836_10 : Cases norm_0bf9c85e0836_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　职业学校应当建立健全教师企业实践制度。 -/
def norm_0bf9c85e0836_11 : Norm := ⟨"职业学校", "建立健全教师企业实践制度", .require⟩
theorem cases_0bf9c85e0836_11 : Cases norm_0bf9c85e0836_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　企业应当按照有关规定足额提取和使用职工教育经费。 -/
def norm_0bf9c85e0836_12 : Norm := ⟨"企业", "按照有关规定足额提取和使用职工教育经费", .require⟩
theorem cases_0bf9c85e0836_12 : Cases norm_0bf9c85e0836_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市教育行政部门应当会同人力资源社会保障、经济和信息化、大数据管理等部门和总工会、相关行业组织，统筹推进全市校企合作数字化建设，运用大数据、物联网、人工智能等现代信息技术，提升校企合作有关信息分析研判能力。 -/
def norm_0bf9c85e0836_14 : Norm := ⟨"市教育行政部门", "会同人力资源社会保障、经济和信息化、大数据管理等部门和总工会、相关行业组织，统筹推进全市校企合作数字化建设，运用大数据、物联网、人工智能等现代信息技术，提升校企合作有关信息分析研判能力", .require⟩
theorem cases_0bf9c85e0836_14 : Cases norm_0bf9c85e0836_14 .aligned .opposed := obligation _ _

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
-/
/- 原文节选　第六条　餐饮服务行业协会应当加强行业自律，规范行业行为，推广减少餐厨垃圾产生的技术和方法。 -/
def norm_63cf93276334_6 : Norm := ⟨"餐饮服务行业协会", "加强行业自律，规范行业行为，推广减少餐厨垃圾产生的技术和方法", .require⟩
theorem cases_63cf93276334_6 : Cases norm_63cf93276334_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　环境卫生主管部门应当每季度将餐厨垃圾收运、处置情况向社会公布。 -/
def norm_63cf93276334_7 : Norm := ⟨"环境卫生主管部门", "每季度将餐厨垃圾收运、处置情况向社会公布", .require⟩
theorem cases_63cf93276334_7 : Cases norm_63cf93276334_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　环境卫生主管部门应当建立餐厨垃圾的日常监督管理制度，负责餐厨垃圾收运、处置许可、备案和业务指导。 -/
def norm_63cf93276334_8 : Norm := ⟨"环境卫生主管部门", "建立餐厨垃圾的日常监督管理制度，负责餐厨垃圾收运、处置许可、备案和业务指导", .require⟩
theorem cases_63cf93276334_8 : Cases norm_63cf93276334_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　环境卫生主管部门应当会同当地街道办事处、乡（镇）人民政府确定小餐饮集中区域的餐厨垃圾收集容器投放地点。 -/
def norm_63cf93276334_9 : Norm := ⟨"环境卫生主管部门", "会同当地街道办事处、乡（镇）人民政府确定小餐饮集中区域的餐厨垃圾收集容器投放地点", .require⟩
theorem cases_63cf93276334_9 : Cases norm_63cf93276334_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
