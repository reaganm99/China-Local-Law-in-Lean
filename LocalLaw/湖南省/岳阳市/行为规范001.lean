import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
-/
/- 原文节选　第三条　自然资源和规划部门应当提高国土空间规划的科学性与严肃性，防止因频繁调整造成重复投资、重复建设、随意拆建。 -/
def norm_6c7936260416_3 : Norm := ⟨"自然资源和规划部门", "提高国土空间规划的科学性与严肃性，防止因频繁调整造成重复投资、重复建设、随意拆建", .require⟩
theorem cases_6c7936260416_3 : Cases norm_6c7936260416_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　土地房屋征收与拆迁部门及建设单位应当深入勘察现场、精准测量征收面积、及时核定补偿安置总额，鼓励采用限额包干等合理方式核定征收与拆迁概算。 -/
def norm_6c7936260416_6 : Norm := ⟨"土地房屋征收与拆迁部门及建设单位", "深入勘察现场、精准测量征收面积、及时核定补偿安置总额，鼓励采用限额包干等合理方式核定征收与拆迁概算", .require⟩
theorem cases_6c7936260416_6 : Cases norm_6c7936260416_6 .aligned .opposed := obligation _ _

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
-/
/- 原文节选　第十九条　保护区管理机构应当根据国务院批准的保护区的范围、界线和功能区划，设置区界标志，并根据管护工作的需要，设立护栏、护网、标识牌、保护标志等管护设施。 -/
def norm_6c24c17b7428_19 : Norm := ⟨"保护区管理机构", "根据国务院批准的保护区的范围、界线和功能区划，设置区界标志，并根据管护工作的需要，设立护栏、护网、标识牌、保护标志等管护设施", .require⟩
theorem cases_6c24c17b7428_19 : Cases norm_6c24c17b7428_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当加强实验区垸内天然湖泊的管理，维持湖泊湿地生态功能。 -/
def norm_6c24c17b7428_33 : Norm := ⟨"各级人民政府", "加强实验区垸内天然湖泊的管理，维持湖泊湿地生态功能", .require⟩
theorem cases_6c24c17b7428_33 : Cases norm_6c24c17b7428_33 .aligned .opposed := obligation _ _

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，提高立法质量。 -/
def norm_0cdb35d78054_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，提高立法质量", .require⟩
theorem cases_0cdb35d78054_7 : Cases norm_0cdb35d78054_7 .aligned .opposed := obligation _ _

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
-/
/- 原文节选　第九条　住房和城乡建设部门应当组建物业服务人应急储备库。 -/
def norm_a526aa6d5d14_9 : Norm := ⟨"住房和城乡建设部门", "组建物业服务人应急储备库", .require⟩
theorem cases_a526aa6d5d14_9 : Cases norm_a526aa6d5d14_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建设全市统一的物业管理信息平台，为业主投票表决、物业专项维修资金管理、物业服务信用评价、物业服务监督管理等活动提供服务。 -/
def norm_a526aa6d5d14_11 : Norm := ⟨"市人民政府", "建设全市统一的物业管理信息平台，为业主投票表决、物业专项维修资金管理、物业服务信用评价、物业服务监督管理等活动提供服务", .require⟩
theorem cases_a526aa6d5d14_11 : Cases norm_a526aa6d5d14_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　住房和城乡建设部门应当建立物业服务信用评价机制，并定期公示物业服务信用评价信息。 -/
def norm_a526aa6d5d14_12 : Norm := ⟨"住房和城乡建设部门", "建立物业服务信用评价机制，并定期公示物业服务信用评价信息", .require⟩
theorem cases_a526aa6d5d14_12 : Cases norm_a526aa6d5d14_12 .aligned .opposed := obligation _ _

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
-/
/- 原文节选　第七条　乡镇人民政府应当根据国土空间规划组织编制和修订本辖区内村庄规划，编制经费由县（市、区）人民政府统筹安排。 -/
def norm_381442d90b91_7 : Norm := ⟨"乡镇人民政府", "根据国土空间规划组织编制和修订本辖区内村庄规划，编制经费由县（市、区）人民政府统筹安排", .require⟩
theorem cases_381442d90b91_7 : Cases norm_381442d90b91_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　乡镇人民政府应当注重传承传统文化，保护历史建筑和特色民居，引导村民建房体现湖湘民居特色，保持邻近房屋建筑风格协调。 -/
def norm_381442d90b91_10 : Norm := ⟨"乡镇人民政府", "注重传承传统文化，保护历史建筑和特色民居，引导村民建房体现湖湘民居特色，保持邻近房屋建筑风格协调", .require⟩
theorem cases_381442d90b91_10 : Cases norm_381442d90b91_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　乡镇人民政府应当建立村民住房建设管理档案，实行一户一档。 -/
def norm_381442d90b91_19 : Norm := ⟨"乡镇人民政府", "建立村民住房建设管理档案，实行一户一档", .require⟩
theorem cases_381442d90b91_19 : Cases norm_381442d90b91_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　乡镇人民政府应当建立动态巡查制度，及时发现、制止和查处辖区内村民违法建房行为。 -/
def norm_381442d90b91_25 : Norm := ⟨"乡镇人民政府", "建立动态巡查制度，及时发现、制止和查处辖区内村民违法建房行为", .require⟩
theorem cases_381442d90b91_25 : Cases norm_381442d90b91_25 .aligned .opposed := obligation _ _

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
-/
/- 原文节选　第八条　城市管理和综合执法部门应当会同自然资源和规划部门、其他管线行业主管部门根据国土空间总体规划编制地下管线综合规划，统筹各类地下管线专项规划，报本级人民政府批准后实施。 -/
def norm_3e4fb5724ef6_8 : Norm := ⟨"城市管理和综合执法部门", "会同自然资源和规划部门、其他管线行业主管部门根据国土空间总体规划编制地下管线综合规划，统筹各类地下管线专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_3e4fb5724ef6_8 : Cases norm_3e4fb5724ef6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　地下管线行业主管部门应当根据国土空间总体规划编制本行业地下管线的专项规划。 -/
def norm_3e4fb5724ef6_9 : Norm := ⟨"地下管线行业主管部门", "根据国土空间总体规划编制本行业地下管线的专项规划", .require⟩
theorem cases_3e4fb5724ef6_9 : Cases norm_3e4fb5724ef6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当按照有关标准、规范在地下管线本体上附注或者在规定位置设置相关标识。 -/
def norm_3e4fb5724ef6_17 : Norm := ⟨"建设单位", "按照有关标准、规范在地下管线本体上附注或者在规定位置设置相关标识", .require⟩
theorem cases_3e4fb5724ef6_17 : Cases norm_3e4fb5724ef6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　住房和城乡建设部门应当会同城市管理和综合执法部门、地下管线行业主管部门建立地下管线普查工作机制，按照统一标准开展地下管线普查，对权属不明、信息缺漏的地下管线进行补测补绘，补充或者修正问题数据。 -/
def norm_3e4fb5724ef6_27 : Norm := ⟨"住房和城乡建设部门", "会同城市管理和综合执法部门、地下管线行业主管部门建立地下管线普查工作机制，按照统一标准开展地下管线普查，对权属不明、信息缺漏的地下管线进行补测补绘，补充或者修正问题数据", .require⟩
theorem cases_3e4fb5724ef6_27 : Cases norm_3e4fb5724ef6_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住房和城乡建设部门应当建立地下管线信息查询和保密管理制度。 -/
def norm_3e4fb5724ef6_28 : Norm := ⟨"住房和城乡建设部门", "建立地下管线信息查询和保密管理制度", .require⟩
theorem cases_3e4fb5724ef6_28 : Cases norm_3e4fb5724ef6_28 .aligned .opposed := obligation _ _

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
-/
/- 原文节选　第九条　市自然资源和规划部门应当会同林业、水利、生态环境、城市管理和综合执法等相关行政主管部门编制城市规划区山体水体保护规划（以下简称山体水体保护规划）。 -/
def norm_0a46cba3cfdc_9 : Norm := ⟨"市自然资源和规划部门", "会同林业、水利、生态环境、城市管理和综合执法等相关行政主管部门编制城市规划区山体水体保护规划（以下简称山体水体保护规划）", .require⟩
theorem cases_0a46cba3cfdc_9 : Cases norm_0a46cba3cfdc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当在山体水体保护区域的适当位置设立保护标识和界址标识，公示保护依据和主要规划内容，标明保护范围、责任人和举报电话。 -/
def norm_0a46cba3cfdc_13 : Norm := ⟨"市人民政府", "在山体水体保护区域的适当位置设立保护标识和界址标识，公示保护依据和主要规划内容，标明保护范围、责任人和举报电话", .require⟩
theorem cases_0a46cba3cfdc_13 : Cases norm_0a46cba3cfdc_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当对区人民政府山体水体的保护工作进行监督检查。 -/
def norm_0a46cba3cfdc_24 : Norm := ⟨"市人民政府", "对区人民政府山体水体的保护工作进行监督检查", .require⟩
theorem cases_0a46cba3cfdc_24 : Cases norm_0a46cba3cfdc_24 .aligned .opposed := obligation _ _

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
-/
/- 原文节选　第十六条　医疗保障部门应当会同卫生健康、民政、财政等部门按照国家相关规定建立长期护理保险制度。 -/
def norm_aa3aadd37932_16 : Norm := ⟨"医疗保障部门", "会同卫生健康、民政、财政等部门按照国家相关规定建立长期护理保险制度", .require⟩
theorem cases_aa3aadd37932_16 : Cases norm_aa3aadd37932_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务清单、居家养老服务机构名录和服务项目，包括养老政策咨询、养老服务供需对接、服务质量评价等内容。 -/
def norm_aa3aadd37932_18 : Norm := ⟨"市人民政府", "建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务清单、居家养老服务机构名录和服务项目，包括养老政策咨询、养老服务供需对接、服务质量评价等内容", .require⟩
theorem cases_aa3aadd37932_18 : Cases norm_aa3aadd37932_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民政部门应当建立居家养老服务质量评估制度，定期组织或委托第三方专业机构对居家养老服务机构进行质量评估，评估结果向社会公布。 -/
def norm_aa3aadd37932_22 : Norm := ⟨"民政部门", "建立居家养老服务质量评估制度，定期组织或委托第三方专业机构对居家养老服务机构进行质量评估，评估结果向社会公布", .require⟩
theorem cases_aa3aadd37932_22 : Cases norm_aa3aadd37932_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　民政部门应当会同自然资源和规划、住房和城乡建设等部门定期对居家养老服务设施的配置及建设情况进行专项督查，督查结果向社会公布。 -/
def norm_aa3aadd37932_23 : Norm := ⟨"民政部门", "会同自然资源和规划、住房和城乡建设等部门定期对居家养老服务设施的配置及建设情况进行专项督查，督查结果向社会公布", .require⟩
theorem cases_aa3aadd37932_23 : Cases norm_aa3aadd37932_23 .aligned .opposed := obligation _ _

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
-/
/- 原文节选　第十二条　生态环境主管部门应当会同城市管理、住房和城乡建设、交通运输等相关主管部门建立施工工地管理清单，确定并定期向社会公布本行政区域内重点监管工地名录。 -/
def norm_0aa6eda68f80_12 : Norm := ⟨"生态环境主管部门", "会同城市管理、住房和城乡建设、交通运输等相关主管部门建立施工工地管理清单，确定并定期向社会公布本行政区域内重点监管工地名录", .require⟩
theorem cases_0aa6eda68f80_12 : Cases norm_0aa6eda68f80_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工单位和土石方运输单位应当制定具体扬尘污染防治实施方案、落实扬尘污染防治措施。 -/
def norm_0aa6eda68f80_15 : Norm := ⟨"施工单位和土石方运输单位", "制定具体扬尘污染防治实施方案、落实扬尘污染防治措施", .require⟩
theorem cases_0aa6eda68f80_15 : Cases norm_0aa6eda68f80_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　监理单位应当将施工工地扬尘污染防治纳入监理范围，对施工单位扬尘污染防治设施设置和防治措施落实情况进行监理。 -/
def norm_0aa6eda68f80_16 : Norm := ⟨"监理单位", "将施工工地扬尘污染防治纳入监理范围，对施工单位扬尘污染防治设施设置和防治措施落实情况进行监理", .require⟩
theorem cases_0aa6eda68f80_16 : Cases norm_0aa6eda68f80_16 .aligned .opposed := obligation _ _

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
-/
/- 原文节选　第六条　国家机关应当在文明行为促进工作中发挥示范作用。 -/
def norm_b11a3c6d4e53_6 : Norm := ⟨"国家机关", "在文明行为促进工作中发挥示范作用", .require⟩
theorem cases_b11a3c6d4e53_6 : Cases norm_b11a3c6d4e53_6 .aligned .opposed := obligation _ _

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
-/
/- 原文节选　第十四条　建设单位应当按照国家、省、市有关规定和规划要求，配套建设机动车停车设施。 -/
def norm_32942594e3c1_14 : Norm := ⟨"建设单位", "按照国家、省、市有关规定和规划要求，配套建设机动车停车设施", .require⟩
theorem cases_32942594e3c1_14 : Cases norm_32942594e3c1_14 .aligned .opposed := obligation _ _

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
-/
/- 原文节选　第三条　市人民政府应当加强对樟树港辣椒品牌保护工作的领导，建立健全工作协调机制，研究解决品牌保护和产业发展中的重大问题。 -/
def norm_fffe3d2c5382_3 : Norm := ⟨"市人民政府", "加强对樟树港辣椒品牌保护工作的领导，建立健全工作协调机制，研究解决品牌保护和产业发展中的重大问题", .require⟩
theorem cases_fffe3d2c5382_3 : Cases norm_fffe3d2c5382_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　樟树港辣椒产业协会应当加强自律管理，建立健全行业规范和奖惩机制，引导会员依法生产经营，开展品质评价、技术成果评价、知识产权保护、品牌推介、技能培训等活动。 -/
def norm_fffe3d2c5382_4 : Norm := ⟨"樟树港辣椒产业协会", "加强自律管理，建立健全行业规范和奖惩机制，引导会员依法生产经营，开展品质评价、技术成果评价、知识产权保护、品牌推介、技能培训等活动", .require⟩
theorem cases_fffe3d2c5382_4 : Cases norm_fffe3d2c5382_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市农业农村部门应当会同市标准化主管部门依法建立健全樟树港辣椒种植、采收、加工、包装、运输、贮存等标准体系，指导和监督樟树港辣椒生产经营者按照标准开展生产经营。 -/
def norm_fffe3d2c5382_5 : Norm := ⟨"市农业农村部门", "会同市标准化主管部门依法建立健全樟树港辣椒种植、采收、加工、包装、运输、贮存等标准体系，指导和监督樟树港辣椒生产经营者按照标准开展生产经营", .require⟩
theorem cases_fffe3d2c5382_5 : Cases norm_fffe3d2c5382_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　湘阴县人民政府应当加强樟树港辣椒品牌的宣传、推介。 -/
def norm_fffe3d2c5382_8 : Norm := ⟨"湘阴县人民政府", "加强樟树港辣椒品牌的宣传、推介", .require⟩
theorem cases_fffe3d2c5382_8 : Cases norm_fffe3d2c5382_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　湘阴县人民政府应当支持樟树港辣椒深加工、电商物流、康养旅游等业态，促进产业链提质升级。 -/
def norm_fffe3d2c5382_10 : Norm := ⟨"湘阴县人民政府", "支持樟树港辣椒深加工、电商物流、康养旅游等业态，促进产业链提质升级", .require⟩
theorem cases_fffe3d2c5382_10 : Cases norm_fffe3d2c5382_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　湘阴县人民政府应当制定樟树港辣椒专用标识管理制度，实行统一标识、分类编码、数量监管、溯源管理。 -/
def norm_fffe3d2c5382_13 : Norm := ⟨"湘阴县人民政府", "制定樟树港辣椒专用标识管理制度，实行统一标识、分类编码、数量监管、溯源管理", .require⟩
theorem cases_fffe3d2c5382_13 : Cases norm_fffe3d2c5382_13 .aligned .opposed := obligation _ _

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
-/
/- 原文节选　第十五条　市人民政府应当设立铁山水库饮用水水源保护生态补偿资金并纳入年度财政预算，专项用于补偿因铁山水库饮用水水源保护造成生产生活等受到影响的组织和个人，以及用于保护生态环境、污染防治。 -/
def norm_827314f744c9_15 : Norm := ⟨"市人民政府", "设立铁山水库饮用水水源保护生态补偿资金并纳入年度财政预算，专项用于补偿因铁山水库饮用水水源保护造成生产生活等受到影响的组织和个人，以及用于保护生态环境、污染防治", .require⟩
theorem cases_827314f744c9_15 : Cases norm_827314f744c9_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
