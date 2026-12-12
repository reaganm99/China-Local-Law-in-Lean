import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
-/
/- 原文节选　第八条　公共资源交易行政主管部门应当建立市、县（市、区）一体化公共资源交易信用体系，完善诚信评价系统、多部门联合惩戒机制，强化信用评价结果在公共资源交易活动中的应用。 -/
def norm_fa8180bf238a_8 : Norm := ⟨"公共资源交易行政主管部门", "建立市、县（市、区）一体化公共资源交易信用体系，完善诚信评价系统、多部门联合惩戒机制，强化信用评价结果在公共资源交易活动中的应用", .require⟩
theorem cases_fa8180bf238a_8 : Cases norm_fa8180bf238a_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　不动产登记机构应当按照国家有关规定，加强部门协作，实行不动产登记、交易和缴税一窗受理、并行办理，压缩办理时间，降低办理成本。 -/
def norm_fa8180bf238a_25 : Norm := ⟨"不动产登记机构", "按照国家有关规定，加强部门协作，实行不动产登记、交易和缴税一窗受理、并行办理，压缩办理时间，降低办理成本", .require⟩
theorem cases_fa8180bf238a_25 : Cases norm_fa8180bf238a_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　民营经济发展服务机构应当整合各类企业服务资源，建立惠企通一站式企业服务平台，为企业提供互动交流、政策咨询、人才培训、投资融资、技术支持、知识产权、法律咨询等服务。 -/
def norm_fa8180bf238a_30 : Norm := ⟨"民营经济发展服务机构", "整合各类企业服务资源，建立惠企通一站式企业服务平台，为企业提供互动交流、政策咨询、人才培训、投资融资、技术支持、知识产权、法律咨询等服务", .require⟩
theorem cases_fa8180bf238a_30 : Cases norm_fa8180bf238a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地方金融监管部门应当支持企业通过发行债券、上市、挂牌等方式进行融资，做好上市企业后备资源的筛选、培育、辅导等工作。 -/
def norm_fa8180bf238a_33 : Norm := ⟨"地方金融监管部门", "支持企业通过发行债券、上市、挂牌等方式进行融资，做好上市企业后备资源的筛选、培育、辅导等工作", .require⟩
theorem cases_fa8180bf238a_33 : Cases norm_fa8180bf238a_33 .aligned .opposed := obligation _ _

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
-/
/- 原文节选　第十四条　中小学校应当将食品安全作为学校安全工作的重要内容，实行校长负责制，建立健全并落实有关食品安全管理制度和工作要求，定期组织开展食品安全隐患排查。 -/
def norm_04e56690c44c_14 : Norm := ⟨"中小学校", "将食品安全作为学校安全工作的重要内容，实行校长负责制，建立健全并落实有关食品安全管理制度和工作要求，定期组织开展食品安全隐患排查", .require⟩
theorem cases_04e56690c44c_14 : Cases norm_04e56690c44c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　中小学校应当建立学校负责人集中就餐陪餐制度，做好陪餐记录，及时发现和解决集中就餐过程中存在的问题，主动邀请学生家长参与陪餐，听取对学校食品安全与营养健康等方面的意见建议。 -/
def norm_04e56690c44c_15 : Norm := ⟨"中小学校", "建立学校负责人集中就餐陪餐制度，做好陪餐记录，及时发现和解决集中就餐过程中存在的问题，主动邀请学生家长参与陪餐，听取对学校食品安全与营养健康等方面的意见建议", .require⟩
theorem cases_04e56690c44c_15 : Cases norm_04e56690c44c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　中小学校应当加强营养健康宣传教育，在全民营养周、中国学生营养日、全国碘缺乏病防治日等重要时间节点，开展相关科学知识普及和宣传教育活动。 -/
def norm_04e56690c44c_22 : Norm := ⟨"中小学校", "加强营养健康宣传教育，在全民营养周、中国学生营养日、全国碘缺乏病防治日等重要时间节点，开展相关科学知识普及和宣传教育活动", .require⟩
theorem cases_04e56690c44c_22 : Cases norm_04e56690c44c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　中小学校应当培养学生健康的饮食习惯，加强对学生营养不良与超重、肥胖的监测、评价和干预，利用家长学校等方式对学生家长进行食品安全与营养健康相关知识的宣传教育。 -/
def norm_04e56690c44c_27 : Norm := ⟨"中小学校", "培养学生健康的饮食习惯，加强对学生营养不良与超重、肥胖的监测、评价和干预，利用家长学校等方式对学生家长进行食品安全与营养健康相关知识的宣传教育", .require⟩
theorem cases_04e56690c44c_27 : Cases norm_04e56690c44c_27 .aligned .opposed := obligation _ _

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
-/
/- 原文节选　第十七条　供热企业应当按照供用热合同约定，连续、稳定供热。 -/
def norm_5d7cb166ef77_17 : Norm := ⟨"供热企业", "按照供用热合同约定，连续、稳定供热", .require⟩
theorem cases_5d7cb166ef77_17 : Cases norm_5d7cb166ef77_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供热企业应当向最终热用户收取热费。 -/
def norm_5d7cb166ef77_22 : Norm := ⟨"供热企业", "向最终热用户收取热费", .require⟩
theorem cases_5d7cb166ef77_22 : Cases norm_5d7cb166ef77_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热期间供热企业应当按照规定设置热用户室温监测点,使用符合规定并检定合格的计量器具测温，并做好测温记录。 -/
def norm_5d7cb166ef77_26 : Norm := ⟨"供热期间供热企业", "按照规定设置热用户室温监测点,使用符合规定并检定合格的计量器具测温，并做好测温记录", .require⟩
theorem cases_5d7cb166ef77_26 : Cases norm_5d7cb166ef77_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热主管部门应当建立并实施供热系统能耗统计、监测和考核评价等制度。 -/
def norm_5d7cb166ef77_33 : Norm := ⟨"供热主管部门", "建立并实施供热系统能耗统计、监测和考核评价等制度", .require⟩
theorem cases_5d7cb166ef77_33 : Cases norm_5d7cb166ef77_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热企业应当制定供热事故抢险抢修应急预案，报供热主管部门备案。 -/
def norm_5d7cb166ef77_35 : Norm := ⟨"供热企业", "制定供热事故抢险抢修应急预案，报供热主管部门备案", .require⟩
theorem cases_5d7cb166ef77_35 : Cases norm_5d7cb166ef77_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　供热主管部门应当建立健全投诉与争议处理机制，公开投诉电话，受理有关供热质量、收费标准和服务质量等方面的投诉，并及时予以处理。 -/
def norm_5d7cb166ef77_38 : Norm := ⟨"供热主管部门", "建立健全投诉与争议处理机制，公开投诉电话，受理有关供热质量、收费标准和服务质量等方面的投诉，并及时予以处理", .require⟩
theorem cases_5d7cb166ef77_38 : Cases norm_5d7cb166ef77_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供热企业应当设立投诉受理机构，公开投诉电话。 -/
def norm_5d7cb166ef77_39 : Norm := ⟨"供热企业", "设立投诉受理机构，公开投诉电话", .require⟩
theorem cases_5d7cb166ef77_39 : Cases norm_5d7cb166ef77_39 .aligned .opposed := obligation _ _

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
-/
/- 原文节选　第七条　城市管理部门应当会同大数据、公安机关交通管理等部门建立健全城市公共停车信息系统，整合停车数据信息，有序推进停车服务和管理的智能化、信息化建设，促进智慧城市建设。 -/
def norm_7656ce213235_7 : Norm := ⟨"城市管理部门", "会同大数据、公安机关交通管理等部门建立健全城市公共停车信息系统，整合停车数据信息，有序推进停车服务和管理的智能化、信息化建设，促进智慧城市建设", .require⟩
theorem cases_7656ce213235_7 : Cases norm_7656ce213235_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房城乡建设部门应当根据停车场专项规划，会同城市管理、公安机关交通管理部门编制公共停车场年度建设计划，报同级人民政府批准后实施。 -/
def norm_7656ce213235_10 : Norm := ⟨"住房城乡建设部门", "根据停车场专项规划，会同城市管理、公安机关交通管理部门编制公共停车场年度建设计划，报同级人民政府批准后实施", .require⟩
theorem cases_7656ce213235_10 : Cases norm_7656ce213235_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理部门应当根据国家有关规范和标准，指导相关单位在城区道路路沿石至两侧合法建筑物之间的区域科学设置停车泊位。 -/
def norm_7656ce213235_20 : Norm := ⟨"城市管理部门", "根据国家有关规范和标准，指导相关单位在城区道路路沿石至两侧合法建筑物之间的区域科学设置停车泊位", .require⟩
theorem cases_7656ce213235_20 : Cases norm_7656ce213235_20 .aligned .opposed := obligation _ _

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
-/
/- 原文节选　第四条　市人民政府应当加强对冬枣产业发展促进工作的领导，将冬枣产业发展纳入国民经济和社会发展规划，依据国土空间总体规划制定和实施产业发展规划，完善产业发展措施，研究解决冬枣产业发展中的重大问题。 -/
def norm_e613b7ffa3e3_4 : Norm := ⟨"市人民政府", "加强对冬枣产业发展促进工作的领导，将冬枣产业发展纳入国民经济和社会发展规划，依据国土空间总体规划制定和实施产业发展规划，完善产业发展措施，研究解决冬枣产业发展中的重大问题", .require⟩
theorem cases_e613b7ffa3e3_4 : Cases norm_e613b7ffa3e3_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据全市冬枣资源状况，制定冬枣品种、苗木繁育、标准种植、产品研发、精深加工、物流交易、文化旅游等全产业链规划，以沾化区冬枣集中种植区域为核心，形成覆盖全市、辐射全国的冬枣产业集群。 -/
def norm_e613b7ffa3e3_7 : Norm := ⟨"市人民政府", "根据全市冬枣资源状况，制定冬枣品种、苗木繁育、标准种植、产品研发、精深加工、物流交易、文化旅游等全产业链规划，以沾化区冬枣集中种植区域为核心，形成覆盖全市、辐射全国的冬枣产业集群", .require⟩
theorem cases_e613b7ffa3e3_7 : Cases norm_e613b7ffa3e3_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府市场监管部门应当会同有关部门、单位建立健全冬枣种质资源保护利用、种植管理、贮藏保鲜、分级、包装、加工、运输、销售等全产业链标准，推进标准体系建设。 -/
def norm_e613b7ffa3e3_8 : Norm := ⟨"市人民政府市场监管部门", "会同有关部门、单位建立健全冬枣种质资源保护利用、种植管理、贮藏保鲜、分级、包装、加工、运输、销售等全产业链标准，推进标准体系建设", .require⟩
theorem cases_e613b7ffa3e3_8 : Cases norm_e613b7ffa3e3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当推动冬枣品牌建设，明确品牌定位、品牌形象、推广策略、保障措施，支持冬枣集体商标、证明商标、地理标志专用标志的申请、使用和保护。 -/
def norm_e613b7ffa3e3_14 : Norm := ⟨"市人民政府", "推动冬枣品牌建设，明确品牌定位、品牌形象、推广策略、保障措施，支持冬枣集体商标、证明商标、地理标志专用标志的申请、使用和保护", .require⟩
theorem cases_e613b7ffa3e3_14 : Cases norm_e613b7ffa3e3_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府农业农村主管部门应当根据冬枣生长和气候变化等情况，确定并向社会发布当年冬枣主要品种开摘上市指导日期。 -/
def norm_e613b7ffa3e3_21 : Norm := ⟨"市人民政府农业农村主管部门", "根据冬枣生长和气候变化等情况，确定并向社会发布当年冬枣主要品种开摘上市指导日期", .require⟩
theorem cases_e613b7ffa3e3_21 : Cases norm_e613b7ffa3e3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府农业农村主管部门应当加强冬枣种质资源普查、保护、创新与利用工作，支持建立冬枣种质资源圃（库）、种质资源保护区，保障种质资源安全。 -/
def norm_e613b7ffa3e3_23 : Norm := ⟨"市人民政府农业农村主管部门", "加强冬枣种质资源普查、保护、创新与利用工作，支持建立冬枣种质资源圃（库）、种质资源保护区，保障种质资源安全", .require⟩
theorem cases_e613b7ffa3e3_23 : Cases norm_e613b7ffa3e3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　气象主管机构应当为冬枣产业发展提供专项气象预报和服务，及时做好灾害性天气监测、预报、预警，并会同农业农村等部门指导冬枣生产经营者做好气象灾害防御工作。 -/
def norm_e613b7ffa3e3_28 : Norm := ⟨"气象主管机构", "为冬枣产业发展提供专项气象预报和服务，及时做好灾害性天气监测、预报、预警，并会同农业农村等部门指导冬枣生产经营者做好气象灾害防御工作", .require⟩
theorem cases_e613b7ffa3e3_28 : Cases norm_e613b7ffa3e3_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府人力资源社会保障部门应当将冬枣专业技术人才纳入“渤海英才”评定范围，明确评定标准、程序等。 -/
def norm_e613b7ffa3e3_40 : Norm := ⟨"市人民政府人力资源社会保障部门", "将冬枣专业技术人才纳入“渤海英才”评定范围，明确评定标准、程序等", .require⟩
theorem cases_e613b7ffa3e3_40 : Cases norm_e613b7ffa3e3_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府大数据部门应当会同农业农村等有关部门运用冬枣产业大数据平台，归集冬枣生产、加工、销售等全产业链数据，发布冬枣供求信息、价格信息、产业政策等。 -/
def norm_e613b7ffa3e3_42 : Norm := ⟨"市人民政府大数据部门", "会同农业农村等有关部门运用冬枣产业大数据平台，归集冬枣生产、加工、销售等全产业链数据，发布冬枣供求信息、价格信息、产业政策等", .require⟩
theorem cases_e613b7ffa3e3_42 : Cases norm_e613b7ffa3e3_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　冬枣行业社会组织应当建立健全行业规范，加强行业自律和诚信建设，组织开展标准制定、技术成果评价、知识产权保护、品牌推介等，为冬枣生产经营者提供服务。 -/
def norm_e613b7ffa3e3_44 : Norm := ⟨"冬枣行业社会组织", "建立健全行业规范，加强行业自律和诚信建设，组织开展标准制定、技术成果评价、知识产权保护、品牌推介等，为冬枣生产经营者提供服务", .require⟩
theorem cases_e613b7ffa3e3_44 : Cases norm_e613b7ffa3e3_44 .aligned .opposed := obligation _ _

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
-/
/- 原文节选　第七十四条　市人民代表大会及其常务委员会应当完善立法工作机制，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率。 -/
def norm_de3dc0281809_74 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法工作机制，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率", .require⟩
theorem cases_de3dc0281809_74 : Cases norm_de3dc0281809_74 .aligned .opposed := obligation _ _

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
-/
/- 原文节选　第七条　各级人民政府应当将城乡规划编制和管理经费纳入本级财政预算。 -/
def norm_0c9ba6bfcf7f_7 : Norm := ⟨"各级人民政府", "将城乡规划编制和管理经费纳入本级财政预算", .require⟩
theorem cases_0c9ba6bfcf7f_7 : Cases norm_0c9ba6bfcf7f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城乡规划主管部门应当在城乡规划确定的建设用地范围内，依法对建设项目作出规划许可。 -/
def norm_0c9ba6bfcf7f_18 : Norm := ⟨"城乡规划主管部门", "在城乡规划确定的建设用地范围内，依法对建设项目作出规划许可", .require⟩
theorem cases_0c9ba6bfcf7f_18 : Cases norm_0c9ba6bfcf7f_18 .aligned .opposed := obligation _ _

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
-/
/- 原文节选　第二十一条　任何单位和个人不得擅自在城区道路上开设出入通道口。 -/
def norm_ab4a4b09ee0a_21 : Norm := ⟨"任何单位和个人", "擅自在城区道路上开设出入通道口", .forbid⟩
theorem cases_ab4a4b09ee0a_21 : Cases norm_ab4a4b09ee0a_21 .opposed .aligned := prohibition _ _

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
-/
/- 原文节选　第九条　市人民政府自然资源规划部门应当会同住房城乡建设等部门，组织编制中心城区城市景观风貌保护规划，确定城市景观风貌分区控制体系和控制措施。 -/
def norm_6b1adc7dcc75_9 : Norm := ⟨"市人民政府自然资源规划部门", "会同住房城乡建设等部门，组织编制中心城区城市景观风貌保护规划，确定城市景观风貌分区控制体系和控制措施", .require⟩
theorem cases_6b1adc7dcc75_9 : Cases norm_6b1adc7dcc75_9 .aligned .opposed := obligation _ _

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
-/
/- 原文节选　第十三条　城市主干道路两侧具备条件的单位应当拆墙透绿，实现绿地共享，建设林荫式停车场。 -/
def norm_2047fc9d98bc_13 : Norm := ⟨"城市主干道路两侧具备条件的单位", "拆墙透绿，实现绿地共享，建设林荫式停车场", .require⟩
theorem cases_2047fc9d98bc_13 : Cases norm_2047fc9d98bc_13 .aligned .opposed := obligation _ _

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
-/
/- 原文节选　第十八条　城镇容貌和环境卫生行政主管部门应当会同自然资源规划等部门和镇人民政府、街道办事处，按照合理布局、疏堵结合、规范管理的原则，科学设置各类市场，方便居民生活。 -/
def norm_2db1b8a357d7_18 : Norm := ⟨"城镇容貌和环境卫生行政主管部门", "会同自然资源规划等部门和镇人民政府、街道办事处，按照合理布局、疏堵结合、规范管理的原则，科学设置各类市场，方便居民生活", .require⟩
theorem cases_2db1b8a357d7_18 : Cases norm_2db1b8a357d7_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城镇容貌和环境卫生行政主管部门应当按照城镇环境卫生专项规划和建设标准，组织建设生活垃圾处置场（厂）、建筑垃圾消纳场、粪便处理场、垃圾转运站、公共厕所、洒水（冲洗）车供水站、环境卫生车辆停车场、环境卫生作业人员工作休息场所等环境卫生设施。 -/
def norm_2db1b8a357d7_31 : Norm := ⟨"城镇容貌和环境卫生行政主管部门", "按照城镇环境卫生专项规划和建设标准，组织建设生活垃圾处置场（厂）、建筑垃圾消纳场、粪便处理场、垃圾转运站、公共厕所、洒水（冲洗）车供水站、环境卫生车辆停车场、环境卫生作业人员工作休息场所等环境卫生设施", .require⟩
theorem cases_2db1b8a357d7_31 : Cases norm_2db1b8a357d7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得占用、损坏环境卫生设施。 -/
def norm_2db1b8a357d7_34 : Norm := ⟨"任何单位和个人", "占用、损坏环境卫生设施", .forbid⟩
theorem cases_2db1b8a357d7_34 : Cases norm_2db1b8a357d7_34 .opposed .aligned := prohibition _ _

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
-/
/- 原文节选　第七条　市人民政府应当建设全市统一的工程建设项目审批管理系统，工程建设项目并联审批全部纳入审批管理系统上线运行。 -/
def norm_69cd73b828e4_7 : Norm := ⟨"市人民政府", "建设全市统一的工程建设项目审批管理系统，工程建设项目并联审批全部纳入审批管理系统上线运行", .require⟩
theorem cases_69cd73b828e4_7 : Cases norm_69cd73b828e4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　并联审批牵头部门应当在法定办结时限内向申请人承诺办结时限，并提供审批进度查询服务。 -/
def norm_69cd73b828e4_19 : Norm := ⟨"并联审批牵头部门", "在法定办结时限内向申请人承诺办结时限，并提供审批进度查询服务", .require⟩
theorem cases_69cd73b828e4_19 : Cases norm_69cd73b828e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　并联审批相关部门应当在承诺时限内依法作出审批决定，将电子证照和批准文件加盖经认证的电子印章或者电子签名推送至审批管理系统，纸质证照和批准文件送交阶段牵头部门受理窗口统一颁发。 -/
def norm_69cd73b828e4_20 : Norm := ⟨"并联审批相关部门", "在承诺时限内依法作出审批决定，将电子证照和批准文件加盖经认证的电子印章或者电子签名推送至审批管理系统，纸质证照和批准文件送交阶段牵头部门受理窗口统一颁发", .require⟩
theorem cases_69cd73b828e4_20 : Cases norm_69cd73b828e4_20 .aligned .opposed := obligation _ _

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
-/
/- 原文节选　第五条　市人民政府应当建立统筹协调、长效管理和信息共享工作机制，制定总体工作方案，组织开展重污染天气应对工作，协调跨区域扬尘污染防治工作。 -/
def norm_1135f33da792_5 : Norm := ⟨"市人民政府", "建立统筹协调、长效管理和信息共享工作机制，制定总体工作方案，组织开展重污染天气应对工作，协调跨区域扬尘污染防治工作", .require⟩
theorem cases_1135f33da792_5 : Cases norm_1135f33da792_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　相关单位和个人应当根据市、县（市、区）人民政府启动的重污染天气应对预案，执行停止工地土石方作业和建筑物拆除施工等应对措施。 -/
def norm_1135f33da792_8 : Norm := ⟨"相关单位和个人", "根据市、县（市、区）人民政府启动的重污染天气应对预案，执行停止工地土石方作业和建筑物拆除施工等应对措施", .require⟩
theorem cases_1135f33da792_8 : Cases norm_1135f33da792_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当建立防治扬尘施工责任制度，在施工合同中明确施工单位扬尘污染防治责任，将扬尘污染防治费用列入工程造价。 -/
def norm_1135f33da792_9 : Norm := ⟨"建设单位", "建立防治扬尘施工责任制度，在施工合同中明确施工单位扬尘污染防治责任，将扬尘污染防治费用列入工程造价", .require⟩
theorem cases_1135f33da792_9 : Cases norm_1135f33da792_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　施工单位应当将施工工地扬尘污染防治纳入建筑施工安全生产文明施工标准化管理，按照扬尘污染防治要求，制定实施方案、应对预案，落实防治措施。 -/
def norm_1135f33da792_10 : Norm := ⟨"施工单位", "将施工工地扬尘污染防治纳入建筑施工安全生产文明施工标准化管理，按照扬尘污染防治要求，制定实施方案、应对预案，落实防治措施", .require⟩
theorem cases_1135f33da792_10 : Cases norm_1135f33da792_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设项目监理单位应当将扬尘污染防治纳入监理范围，监督施工单位扬尘污染防治措施的落实。 -/
def norm_1135f33da792_11 : Norm := ⟨"建设项目监理单位", "将扬尘污染防治纳入监理范围，监督施工单位扬尘污染防治措施的落实", .require⟩
theorem cases_1135f33da792_11 : Cases norm_1135f33da792_11 .aligned .opposed := obligation _ _

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
-/
/- 原文节选　第三十七条　执法部门应当健全完善岗位工作规范，提高行政效能，提升服务质量。 -/
def norm_381d90849260_37 : Norm := ⟨"执法部门", "健全完善岗位工作规范，提高行政效能，提升服务质量", .require⟩
theorem cases_381d90849260_37 : Cases norm_381d90849260_37 .aligned .opposed := obligation _ _

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
-/
/- 原文节选　第八条　各级人民政府及有关部门应当加强海岸带生态环境保护法律法规的宣传教育，提高全社会环境保护意识，支持先进海洋环境科学技术的研究开发和推广应用，鼓励单位和个人参与投资海洋生态环境的保护和建设。 -/
def norm_f21cdff5701b_8 : Norm := ⟨"各级人民政府及有关部门", "加强海岸带生态环境保护法律法规的宣传教育，提高全社会环境保护意识，支持先进海洋环境科学技术的研究开发和推广应用，鼓励单位和个人参与投资海洋生态环境的保护和建设", .require⟩
theorem cases_f21cdff5701b_8 : Cases norm_f21cdff5701b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市海洋发展渔业部门应当会同相关部门组织编制全市统一的海岸带生态保护与利用专项规划，由市人民政府按法定程序审查、报批后，向社会公开。 -/
def norm_f21cdff5701b_9 : Norm := ⟨"市海洋发展渔业部门", "会同相关部门组织编制全市统一的海岸带生态保护与利用专项规划，由市人民政府按法定程序审查、报批后，向社会公开", .require⟩
theorem cases_f21cdff5701b_9 : Cases norm_f21cdff5701b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当设立海岸带标识，明确海岸带及各类保护区域的边界，制定严格保护区域、限制开发区域内有关活动的正面和负面清单。 -/
def norm_f21cdff5701b_16 : Norm := ⟨"市人民政府", "设立海岸带标识，明确海岸带及各类保护区域的边界，制定严格保护区域、限制开发区域内有关活动的正面和负面清单", .require⟩
theorem cases_f21cdff5701b_16 : Cases norm_f21cdff5701b_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当建立由县（区）人民政府和市自然资源规划、生态环境、海洋发展渔业、行政审批服务等部门组成的海岸带生态保护与利用管理协调机制，负责审议和协调海岸带规划以及海岸带开发、保护、利用、监管、执法等工作。 -/
def norm_f21cdff5701b_34 : Norm := ⟨"市人民政府", "建立由县（区）人民政府和市自然资源规划、生态环境、海洋发展渔业、行政审批服务等部门组成的海岸带生态保护与利用管理协调机制，负责审议和协调海岸带规划以及海岸带开发、保护、利用、监管、执法等工作", .require⟩
theorem cases_f21cdff5701b_34 : Cases norm_f21cdff5701b_34 .aligned .opposed := obligation _ _

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
-/
/- 原文节选　第八条　市海洋发展和渔业主管部门应当会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施。 -/
def norm_32e6baa2528e_8 : Norm := ⟨"市海洋发展和渔业主管部门", "会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施", .require⟩
theorem cases_32e6baa2528e_8 : Cases norm_32e6baa2528e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　海洋牧场经营者应当承担安全主体责任，严格执行安全生产的法律法规，建立健全安全生产管理制度，制定安全生产应急预案，定期组织开展安全生产教育和应急演练。 -/
def norm_32e6baa2528e_15 : Norm := ⟨"海洋牧场经营者", "承担安全主体责任，严格执行安全生产的法律法规，建立健全安全生产管理制度，制定安全生产应急预案，定期组织开展安全生产教育和应急演练", .require⟩
theorem cases_32e6baa2528e_15 : Cases norm_32e6baa2528e_15 .aligned .opposed := obligation _ _

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
-/
/- 原文节选　第十四条　县（区）文物行政部门应当每年组织开展一次革命遗址遗迹保护单位排查，对革命遗址遗迹保护单位的保护利用情况，及时记入排查档案。 -/
def norm_c429629f25af_14 : Norm := ⟨"县（区）文物行政部门", "每年组织开展一次革命遗址遗迹保护单位排查，对革命遗址遗迹保护单位的保护利用情况，及时记入排查档案", .require⟩
theorem cases_c429629f25af_14 : Cases norm_c429629f25af_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　革命遗址遗迹保护单位应当确定保护管理责任人。 -/
def norm_c429629f25af_15 : Norm := ⟨"革命遗址遗迹保护单位", "确定保护管理责任人", .require⟩
theorem cases_c429629f25af_15 : Cases norm_c429629f25af_15 .aligned .opposed := obligation _ _

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
-/
/- 原文节选　第六条　特种设备安全监督管理部门应当建立投诉和举报制度，公布投诉和举报方式。 -/
def norm_292afea25931_6 : Norm := ⟨"特种设备安全监督管理部门", "建立投诉和举报制度，公布投诉和举报方式", .require⟩
theorem cases_292afea25931_6 : Cases norm_292afea25931_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　特种设备安全监督管理部门应当对本条例第十六条所列的电梯和近两年内发生过安全事故的电梯，按照有关规定实施重点安全监督检查。 -/
def norm_292afea25931_17 : Norm := ⟨"特种设备安全监督管理部门", "对本条例第十六条所列的电梯和近两年内发生过安全事故的电梯，按照有关规定实施重点安全监督检查", .require⟩
theorem cases_292afea25931_17 : Cases norm_292afea25931_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　使用管理单位应当按照相关法律法规和安全技术规范的规定提出电梯定期检验、检测要求。 -/
def norm_292afea25931_23 : Norm := ⟨"使用管理单位", "按照相关法律法规和安全技术规范的规定提出电梯定期检验、检测要求", .require⟩
theorem cases_292afea25931_23 : Cases norm_292afea25931_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　使用管理和维护保养单位应当制定应急救援专项预案，并按照相关技术规范要求组织演练。 -/
def norm_292afea25931_27 : Norm := ⟨"使用管理和维护保养单位", "制定应急救援专项预案，并按照相关技术规范要求组织演练", .require⟩
theorem cases_292afea25931_27 : Cases norm_292afea25931_27 .aligned .opposed := obligation _ _

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
-/
/- 原文节选　第九条　社会心理服务机构应当按照法律法规和行业规范提供相应的心理健康宣传、筛查、干预、治疗、随访等服务。 -/
def norm_c22166a9042d_9 : Norm := ⟨"社会心理服务机构", "按照法律法规和行业规范提供相应的心理健康宣传、筛查、干预、治疗、随访等服务", .require⟩
theorem cases_c22166a9042d_9 : Cases norm_c22166a9042d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当重视自身心理健康，学习心理健康知识，提高心理健康素养。 -/
def norm_c22166a9042d_17 : Norm := ⟨"公民", "重视自身心理健康，学习心理健康知识，提高心理健康素养", .require⟩
theorem cases_c22166a9042d_17 : Cases norm_c22166a9042d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　社会心理服务机构应当加强心理服务信息安全防护、个人信息保护，规范心理服务信息数据的收集、存储和使用，防止信息丢失或者泄露。 -/
def norm_c22166a9042d_22 : Norm := ⟨"社会心理服务机构", "加强心理服务信息安全防护、个人信息保护，规范心理服务信息数据的收集、存储和使用，防止信息丢失或者泄露", .require⟩
theorem cases_c22166a9042d_22 : Cases norm_c22166a9042d_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
