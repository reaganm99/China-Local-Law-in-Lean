import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_31c058ae6067_7 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_31c058ae6067_7 : Cases norm_31c058ae6067_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，统筹各方力量有序参与立法活动，发挥在地方立法工作中的主导作用。 -/
def norm_31c058ae6067_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，统筹各方力量有序参与立法活动，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_31c058ae6067_9 : Cases norm_31c058ae6067_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人大常委会法制工作机构应当向市人民代表大会代表和有关单位征集立法项目建议，并以适当方式向社会征集立法项目建议。 -/
def norm_31c058ae6067_13 : Norm := ⟨"市人大常委会法制工作机构", "向市人民代表大会代表和有关单位征集立法项目建议，并以适当方式向社会征集立法项目建议", .require⟩
theorem cases_31c058ae6067_13 : Cases norm_31c058ae6067_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　有地方性法规议案权的机关应当在市人民代表大会换届后及时提出立法规划项目建议，并在每年第四季度提出下一年度立法计划项目建议。 -/
def norm_31c058ae6067_14 : Norm := ⟨"有地方性法规议案权的机关", "在市人民代表大会换届后及时提出立法规划项目建议，并在每年第四季度提出下一年度立法计划项目建议", .require⟩
theorem cases_31c058ae6067_14 : Cases norm_31c058ae6067_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人大常委会法制工作机构应当根据各方面提出的立法建议和意见进行综合协调、研究论证，提出立法规划草案和立法计划草案。 -/
def norm_31c058ae6067_15 : Norm := ⟨"市人大常委会法制工作机构", "根据各方面提出的立法建议和意见进行综合协调、研究论证，提出立法规划草案和立法计划草案", .require⟩
theorem cases_31c058ae6067_15 : Cases norm_31c058ae6067_15 .aligned .opposed := obligation _ _

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
-/
/- 原文节选　第九条　市人民政府生态环境主管部门应当会同市人民政府规划、海洋等主管部门，根据全省海洋生态环境保护规划编制市海洋生态环境保护规划，报市人民政府批准实施。 -/
def norm_461eca087b79_9 : Norm := ⟨"市人民政府生态环境主管部门", "会同市人民政府规划、海洋等主管部门，根据全省海洋生态环境保护规划编制市海洋生态环境保护规划，报市人民政府批准实施", .require⟩
theorem cases_461eca087b79_9 : Cases norm_461eca087b79_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府生态环境主管部门应当组织对本市所辖海域的海洋环境质量监测，定期评价海洋环境质量。 -/
def norm_461eca087b79_10 : Norm := ⟨"市人民政府生态环境主管部门", "组织对本市所辖海域的海洋环境质量监测，定期评价海洋环境质量", .require⟩
theorem cases_461eca087b79_10 : Cases norm_461eca087b79_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府及其有关部门和机构应当加强对海洋自然灾害和海洋生态灾害的监测、预警、预报和信息管理。 -/
def norm_461eca087b79_12 : Norm := ⟨"市人民政府及其有关部门和机构", "加强对海洋自然灾害和海洋生态灾害的监测、预警、预报和信息管理", .require⟩
theorem cases_461eca087b79_12 : Cases norm_461eca087b79_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府及其有关部门应当以港口、码头为重点，建立船舶污染物、废弃物接收、转运、处理处置和污染监管制度。 -/
def norm_461eca087b79_24 : Norm := ⟨"市人民政府及其有关部门", "以港口、码头为重点，建立船舶污染物、废弃物接收、转运、处理处置和污染监管制度", .require⟩
theorem cases_461eca087b79_24 : Cases norm_461eca087b79_24 .aligned .opposed := obligation _ _

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
-/
/- 原文节选　第七条　市人民政府水行政主管部门应当会同发改、自然资源和规划建设等部门进行水资源综合科学考察和调查评价，编制西沙群岛水资源规划，报市人民政府批准后实施，并报省人民政府水行政主管部门备案。 -/
def norm_625b6affa2c4_7 : Norm := ⟨"市人民政府水行政主管部门", "会同发改、自然资源和规划建设等部门进行水资源综合科学考察和调查评价，编制西沙群岛水资源规划，报市人民政府批准后实施，并报省人民政府水行政主管部门备案", .require⟩
theorem cases_625b6affa2c4_7 : Cases norm_625b6affa2c4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据西沙群岛水资源的实际情况，采取有效措施，加大雨水集蓄、污水处理再利用等再生水资源开发力度，合理开发、利用水资源。 -/
def norm_625b6affa2c4_9 : Norm := ⟨"市人民政府", "根据西沙群岛水资源的实际情况，采取有效措施，加大雨水集蓄、污水处理再利用等再生水资源开发力度，合理开发、利用水资源", .require⟩
theorem cases_625b6affa2c4_9 : Cases norm_625b6affa2c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当在西沙群岛有居民岛礁建设海水淡化设施，保障居民用水需求。 -/
def norm_625b6affa2c4_10 : Norm := ⟨"市人民政府", "在西沙群岛有居民岛礁建设海水淡化设施，保障居民用水需求", .require⟩
theorem cases_625b6affa2c4_10 : Cases norm_625b6affa2c4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当定期向西沙群岛运送补给水，为岛上居民提供饮用水。 -/
def norm_625b6affa2c4_11 : Norm := ⟨"市人民政府", "定期向西沙群岛运送补给水，为岛上居民提供饮用水", .require⟩
theorem cases_625b6affa2c4_11 : Cases norm_625b6affa2c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当根据西沙群岛实际，制定淡水储备、调度及分配应急预案，加强应急预案的演练，保证紧急情况下的用水需求与安全。 -/
def norm_625b6affa2c4_13 : Norm := ⟨"市人民政府", "根据西沙群岛实际，制定淡水储备、调度及分配应急预案，加强应急预案的演练，保证紧急情况下的用水需求与安全", .require⟩
theorem cases_625b6affa2c4_13 : Cases norm_625b6affa2c4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当全面推广节水型生活用水器具，降低供水管网漏失量，加强污水收集和集中处理，采取一水多用、串联用水、循环用水等措施，提高污水再生利用率。 -/
def norm_625b6affa2c4_15 : Norm := ⟨"市人民政府", "全面推广节水型生活用水器具，降低供水管网漏失量，加强污水收集和集中处理，采取一水多用、串联用水、循环用水等措施，提高污水再生利用率", .require⟩
theorem cases_625b6affa2c4_15 : Cases norm_625b6affa2c4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当在西沙群岛有居民岛礁统筹安排建设污水集中处理设施及配套管网，并保证其正常运行。 -/
def norm_625b6affa2c4_17 : Norm := ⟨"市人民政府", "在西沙群岛有居民岛礁统筹安排建设污水集中处理设施及配套管网，并保证其正常运行", .require⟩
theorem cases_625b6affa2c4_17 : Cases norm_625b6affa2c4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府水行政主管部门应当定期开展地下水资源的调查评估，加强西沙群岛地下水水位、水质动态监测，逐步建立西沙群岛地下水水位、水质动态实时监测系统，保护地下水资源。 -/
def norm_625b6affa2c4_19 : Norm := ⟨"市人民政府水行政主管部门", "定期开展地下水资源的调查评估，加强西沙群岛地下水水位、水质动态监测，逐步建立西沙群岛地下水水位、水质动态实时监测系统，保护地下水资源", .require⟩
theorem cases_625b6affa2c4_19 : Cases norm_625b6affa2c4_19 .aligned .opposed := obligation _ _

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
-/
/- 原文节选　第四条　市人民政府应当将调查、救助、管理、宣传、科研、教育等海龟保护所需经费纳入市财政预算。 -/
def norm_3158c292a873_4 : Norm := ⟨"市人民政府", "将调查、救助、管理、宣传、科研、教育等海龟保护所需经费纳入市财政预算", .require⟩
theorem cases_3158c292a873_4 : Cases norm_3158c292a873_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当将海龟保护纳入国民经济和社会发展规划或者制定专项保护发展规划，将海龟保护工作纳入海洋环境保护的目标和任务。 -/
def norm_3158c292a873_5 : Norm := ⟨"市人民政府", "将海龟保护纳入国民经济和社会发展规划或者制定专项保护发展规划，将海龟保护工作纳入海洋环境保护的目标和任务", .require⟩
theorem cases_3158c292a873_5 : Cases norm_3158c292a873_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当根据保护优先原则和海龟洄游产卵的实际情况，在产卵场海岛及周围海域的一定范围内划定海龟产卵保护区域，并设置明显标识，及时向社会公布。 -/
def norm_3158c292a873_8 : Norm := ⟨"市人民政府", "根据保护优先原则和海龟洄游产卵的实际情况，在产卵场海岛及周围海域的一定范围内划定海龟产卵保护区域，并设置明显标识，及时向社会公布", .require⟩
theorem cases_3158c292a873_8 : Cases norm_3158c292a873_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　综合执法行政主管部门应当会同有关行政主管部门和永乐群岛、七连屿、永兴管理委员会建立海龟产卵保护区域内垃圾和其他固体废物的清运制度，完善清运设备设施配置。 -/
def norm_3158c292a873_15 : Norm := ⟨"综合执法行政主管部门", "会同有关行政主管部门和永乐群岛、七连屿、永兴管理委员会建立海龟产卵保护区域内垃圾和其他固体废物的清运制度，完善清运设备设施配置", .require⟩
theorem cases_3158c292a873_15 : Cases norm_3158c292a873_15 .aligned .opposed := obligation _ _

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
-/
/- 原文节选　第五条　市人民政府应当把爱国卫生工作纳入国民经济和社会发展规划及年度工作计划，将爱国卫生工作经费列入本级年度财政预算。 -/
def norm_42d0ff8b8187_5 : Norm := ⟨"市人民政府", "把爱国卫生工作纳入国民经济和社会发展规划及年度工作计划，将爱国卫生工作经费列入本级年度财政预算", .require⟩
theorem cases_42d0ff8b8187_5 : Cases norm_42d0ff8b8187_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立并完善健康促进与健康教育的工作体系，制定和实施健康教育与健康促进的政策、规划，加强健康教育与健康促进的人才队伍建设。 -/
def norm_42d0ff8b8187_10 : Norm := ⟨"市人民政府", "建立并完善健康促进与健康教育的工作体系，制定和实施健康教育与健康促进的政策、规划，加强健康教育与健康促进的人才队伍建设", .require⟩
theorem cases_42d0ff8b8187_10 : Cases norm_42d0ff8b8187_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府相关行政主管部门应当采取多种形式开展健康教育和宣传。 -/
def norm_42d0ff8b8187_11 : Norm := ⟨"市人民政府相关行政主管部门", "采取多种形式开展健康教育和宣传", .require⟩
theorem cases_42d0ff8b8187_11 : Cases norm_42d0ff8b8187_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当合理规划建设排水及污水处理设施，对污水、污染物进行无害化处置，防止污染岛礁环境，保障公共卫生安全。 -/
def norm_42d0ff8b8187_13 : Norm := ⟨"市人民政府", "合理规划建设排水及污水处理设施，对污水、污染物进行无害化处置，防止污染岛礁环境，保障公共卫生安全", .require⟩
theorem cases_42d0ff8b8187_13 : Cases norm_42d0ff8b8187_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当按照相关规定加强对生活垃圾的管理，实现生活垃圾减量化、资源化、无害化目标。 -/
def norm_42d0ff8b8187_14 : Norm := ⟨"市人民政府", "按照相关规定加强对生活垃圾的管理，实现生活垃圾减量化、资源化、无害化目标", .require⟩
theorem cases_42d0ff8b8187_14 : Cases norm_42d0ff8b8187_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立海洋垃圾监控管理制度，实行海洋垃圾管理部门责任制，安排专门人员定期清理海洋垃圾，防止污染海岛淡水和海水资源。 -/
def norm_42d0ff8b8187_15 : Norm := ⟨"市人民政府", "建立海洋垃圾监控管理制度，实行海洋垃圾管理部门责任制，安排专门人员定期清理海洋垃圾，防止污染海岛淡水和海水资源", .require⟩
theorem cases_42d0ff8b8187_15 : Cases norm_42d0ff8b8187_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当合理规划建设岛礁公厕，制定公厕管理使用制度。 -/
def norm_42d0ff8b8187_16 : Norm := ⟨"市人民政府", "合理规划建设岛礁公厕，制定公厕管理使用制度", .require⟩
theorem cases_42d0ff8b8187_16 : Cases norm_42d0ff8b8187_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人应当维护公共卫生和卫生设施，按照责任区域划分做好室内外环境卫生工作。 -/
def norm_42d0ff8b8187_17 : Norm := ⟨"任何单位和个人", "维护公共卫生和卫生设施，按照责任区域划分做好室内外环境卫生工作", .require⟩
theorem cases_42d0ff8b8187_17 : Cases norm_42d0ff8b8187_17 .aligned .opposed := obligation _ _

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
-/
/- 原文节选　第四条　市人民政府应当加强对全市生活垃圾分类管理工作的组织领导，将其纳入国民经济和社会发展规划，将生活垃圾分类管理经费纳入财政预算，完善生活垃圾分类管理工作机制。 -/
def norm_1ce80707bce2_4 : Norm := ⟨"市人民政府", "加强对全市生活垃圾分类管理工作的组织领导，将其纳入国民经济和社会发展规划，将生活垃圾分类管理经费纳入财政预算，完善生活垃圾分类管理工作机制", .require⟩
theorem cases_1ce80707bce2_4 : Cases norm_1ce80707bce2_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市自然资源和规划建设主管部门应当会同发展改革、生态环境等相关部门按照有关技术标准、规范，科学合理地规划、建设和配置相关设施设备。 -/
def norm_1ce80707bce2_6 : Norm := ⟨"市自然资源和规划建设主管部门", "会同发展改革、生态环境等相关部门按照有关技术标准、规范，科学合理地规划、建设和配置相关设施设备", .require⟩
theorem cases_1ce80707bce2_6 : Cases norm_1ce80707bce2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市自然资源和规划建设主管部门应当会同发展改革、生态环境、市场监督等部门编制生活垃圾分类目录、投放指南及收集容器设置标准等，并向社会公布。 -/
def norm_1ce80707bce2_10 : Norm := ⟨"市自然资源和规划建设主管部门", "会同发展改革、生态环境、市场监督等部门编制生活垃圾分类目录、投放指南及收集容器设置标准等，并向社会公布", .require⟩
theorem cases_1ce80707bce2_10 : Cases norm_1ce80707bce2_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市综合行政执法部门应当向社会公布有关生活垃圾分类管理事项的举报和投诉电话、信箱、电子邮件地址，依法处理有关生活垃圾分类管理事项的举报和投诉。 -/
def norm_1ce80707bce2_24 : Norm := ⟨"市综合行政执法部门", "向社会公布有关生活垃圾分类管理事项的举报和投诉电话、信箱、电子邮件地址，依法处理有关生活垃圾分类管理事项的举报和投诉", .require⟩
theorem cases_1ce80707bce2_24 : Cases norm_1ce80707bce2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立和完善生活垃圾分类管理工作的综合考核制度，并纳入对各相关主管部门的考核考评内容。 -/
def norm_1ce80707bce2_25 : Norm := ⟨"市人民政府", "建立和完善生活垃圾分类管理工作的综合考核制度，并纳入对各相关主管部门的考核考评内容", .require⟩
theorem cases_1ce80707bce2_25 : Cases norm_1ce80707bce2_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
