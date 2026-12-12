import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
-/
/- 原文节选　第十一条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_b49fe23c210b_11 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_b49fe23c210b_11 : Cases norm_b49fe23c210b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　常务委员会法制工作机构应当召开立项会议，听取项目提出单位或者个人对立法建议项目的说明，对项目的必要性、合理性、可行性以及立法时机等进行论证，并根据论证情况，拟定立法规划草案和年度立法计划草案。 -/
def norm_b49fe23c210b_23 : Norm := ⟨"常务委员会法制工作机构", "召开立项会议，听取项目提出单位或者个人对立法建议项目的说明，对项目的必要性、合理性、可行性以及立法时机等进行论证，并根据论证情况，拟定立法规划草案和年度立法计划草案", .require⟩
theorem cases_b49fe23c210b_23 : Cases norm_b49fe23c210b_23 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　常务委员会法制工作机构应当将法规草案发送相关领域的市人民代表大会代表，县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。 -/
def norm_b49fe23c210b_51 : Norm := ⟨"常务委员会法制工作机构", "将法规草案发送相关领域的市人民代表大会代表，县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见", .require⟩
theorem cases_b49fe23c210b_51 : Cases norm_b49fe23c210b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民代表大会常务委员会法制工作机构应当在地方性法规草案第一次审议后，向省人民代表大会常务委员会法制工作机构报送地方性法规草案以及注释稿、立法参考资料，并及时报告情况，征求对地方性法规草案的意见。 -/
def norm_b49fe23c210b_58 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "在地方性法规草案第一次审议后，向省人民代表大会常务委员会法制工作机构报送地方性法规草案以及注释稿、立法参考资料，并及时报告情况，征求对地方性法规草案的意见", .require⟩
theorem cases_b49fe23c210b_58 : Cases norm_b49fe23c210b_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　常务委员会法制工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_b49fe23c210b_64 : Norm := ⟨"常务委员会法制工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_b49fe23c210b_64 : Cases norm_b49fe23c210b_64 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　市人民代表大会常务委员会应当建立立法咨询专家制度、立法协商制度和基层联系制度，健全立法工作与社会公众的沟通机制。 -/
def norm_b49fe23c210b_71 : Norm := ⟨"市人民代表大会常务委员会", "建立立法咨询专家制度、立法协商制度和基层联系制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_b49fe23c210b_71 : Cases norm_b49fe23c210b_71 .aligned .opposed := obligation _ _

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
-/
/- 原文节选　第七条　城乡规划主管部门应当建立完善城乡规划公众参与制度，依法在政府网站、报纸等媒体公开城乡规划信息，保障公民、法人和其他组织依法获取规划信息和依法监督城乡规划的制定、实施、修改。 -/
def norm_e661935c6fa3_7 : Norm := ⟨"城乡规划主管部门", "建立完善城乡规划公众参与制度，依法在政府网站、报纸等媒体公开城乡规划信息，保障公民、法人和其他组织依法获取规划信息和依法监督城乡规划的制定、实施、修改", .require⟩
theorem cases_e661935c6fa3_7 : Cases norm_e661935c6fa3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各有关行政主管部门应当组织编制基础设施、公共服务设施、环境保护、防灾减灾、旅游、城市交通、绿地系统、江河水系、低影响开发雨水系统、住房建设和商业网点等有关专项规划。 -/
def norm_e661935c6fa3_13 : Norm := ⟨"各有关行政主管部门", "组织编制基础设施、公共服务设施、环境保护、防灾减灾、旅游、城市交通、绿地系统、江河水系、低影响开发雨水系统、住房建设和商业网点等有关专项规划", .require⟩
theorem cases_e661935c6fa3_13 : Cases norm_e661935c6fa3_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城乡规划主管部门应当依法对建设项目实施规划许可。 -/
def norm_e661935c6fa3_27 : Norm := ⟨"城乡规划主管部门", "依法对建设项目实施规划许可", .require⟩
theorem cases_e661935c6fa3_27 : Cases norm_e661935c6fa3_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城乡规划主管部门不得对一个建设工程规划许可证所许可的内容分期进行规划条件核实。 -/
def norm_e661935c6fa3_44 : Norm := ⟨"城乡规划主管部门", "对一个建设工程规划许可证所许可的内容分期进行规划条件核实", .forbid⟩
theorem cases_e661935c6fa3_44 : Cases norm_e661935c6fa3_44 .opposed .aligned := prohibition _ _

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
-/
/- 原文节选　第十一条　城市绿化行政主管部门应当于每年年底前制定下一年度绿化计划，并报同级人民政府批准。 -/
def norm_e84057daca7b_11 : Norm := ⟨"城市绿化行政主管部门", "于每年年底前制定下一年度绿化计划，并报同级人民政府批准", .require⟩
theorem cases_e84057daca7b_11 : Cases norm_e84057daca7b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　绿化管理责任单位应当建立健全管理制度，定期进行巡查检查，按照绿化养护技术标准进行养护，及时浇灌、修剪、补植、防治病虫害等，保持树木花草繁茂及绿化设施完好。 -/
def norm_e84057daca7b_20 : Norm := ⟨"绿化管理责任单位", "建立健全管理制度，定期进行巡查检查，按照绿化养护技术标准进行养护，及时浇灌、修剪、补植、防治病虫害等，保持树木花草繁茂及绿化设施完好", .require⟩
theorem cases_e84057daca7b_20 : Cases norm_e84057daca7b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自改变城市绿化规划用地性质。 -/
def norm_e84057daca7b_21 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地性质", .forbid⟩
theorem cases_e84057daca7b_21 : Cases norm_e84057daca7b_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市绿化行政主管部门应当组织绿化管理责任单位定期对城市绿地、树木进行普查，建立绿化档案。 -/
def norm_e84057daca7b_28 : Norm := ⟨"城市绿化行政主管部门", "组织绿化管理责任单位定期对城市绿地、树木进行普查，建立绿化档案", .require⟩
theorem cases_e84057daca7b_28 : Cases norm_e84057daca7b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市绿化行政主管部门应当加强绿化管理责任单位的日常监督，纠正和查处损坏城市绿化和绿化设施的行为，处理对损坏绿化和绿化设施行为的投诉和举报。 -/
def norm_e84057daca7b_29 : Norm := ⟨"城市绿化行政主管部门", "加强绿化管理责任单位的日常监督，纠正和查处损坏城市绿化和绿化设施的行为，处理对损坏绿化和绿化设施行为的投诉和举报", .require⟩
theorem cases_e84057daca7b_29 : Cases norm_e84057daca7b_29 .aligned .opposed := obligation _ _

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
-/
/- 原文节选　第七条　公民应当遵守法律、法规，遵守社会公德，严守职业道德，恪守家庭美德，提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识。 -/
def norm_4fdea2e1b9e2_7 : Norm := ⟨"公民", "遵守法律、法规，遵守社会公德，严守职业道德，恪守家庭美德，提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识", .require⟩
theorem cases_4fdea2e1b9e2_7 : Cases norm_4fdea2e1b9e2_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当树立良好的生态价值观，保护野生动植物及其生长环境，维护小兴安岭生态平衡。 -/
def norm_4fdea2e1b9e2_9 : Norm := ⟨"公民", "树立良好的生态价值观，保护野生动植物及其生长环境，维护小兴安岭生态平衡", .require⟩
theorem cases_4fdea2e1b9e2_9 : Cases norm_4fdea2e1b9e2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当文明健康旅游，遵守景区秩序，保持环境卫生，爱护公共设施。 -/
def norm_4fdea2e1b9e2_10 : Norm := ⟨"公民", "文明健康旅游，遵守景区秩序，保持环境卫生，爱护公共设施", .require⟩
theorem cases_4fdea2e1b9e2_10 : Cases norm_4fdea2e1b9e2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当增强国家领土意识、国家安全意识，树立国防观念，遵守外事纪律，自觉维护边境地区社会秩序。 -/
def norm_4fdea2e1b9e2_11 : Norm := ⟨"公民", "增强国家领土意识、国家安全意识，树立国防观念，遵守外事纪律，自觉维护边境地区社会秩序", .require⟩
theorem cases_4fdea2e1b9e2_11 : Cases norm_4fdea2e1b9e2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化广电和旅游部门应当加强公共文化服务，弘扬地域民俗文化，规范旅游经营者及其从业人员的经营服务行为，加强文明旅游宣传和旅游市场监督检查。 -/
def norm_4fdea2e1b9e2_19 : Norm := ⟨"文化广电和旅游部门", "加强公共文化服务，弘扬地域民俗文化，规范旅游经营者及其从业人员的经营服务行为，加强文明旅游宣传和旅游市场监督检查", .require⟩
theorem cases_4fdea2e1b9e2_19 : Cases norm_4fdea2e1b9e2_19 .aligned .opposed := obligation _ _

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
-/
/- 原文节选　第十条　森林经营单位应当根据红松分布及地理环境特点，采取相应的保护措施。 -/
def norm_5c992a948841_10 : Norm := ⟨"森林经营单位", "根据红松分布及地理环境特点，采取相应的保护措施", .require⟩
theorem cases_5c992a948841_10 : Cases norm_5c992a948841_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　森林经营单位应当推广先进红松种植技术，采取天然更新和人工促进相结合的方式，恢复小兴安岭红松顶极群落。 -/
def norm_5c992a948841_11 : Norm := ⟨"森林经营单位", "推广先进红松种植技术，采取天然更新和人工促进相结合的方式，恢复小兴安岭红松顶极群落", .require⟩
theorem cases_5c992a948841_11 : Cases norm_5c992a948841_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　红松保护行政主管部门应当依法履行红松病虫害监测与防治职责，指导和支持森林经营单位进行红松病虫害的防治工作。 -/
def norm_5c992a948841_14 : Norm := ⟨"红松保护行政主管部门", "依法履行红松病虫害监测与防治职责，指导和支持森林经营单位进行红松病虫害的防治工作", .require⟩
theorem cases_5c992a948841_14 : Cases norm_5c992a948841_14 .aligned .opposed := obligation _ _

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
-/
/- 原文节选　第十六条　市容环境卫生主管部门应当会同有关部门制定餐厨废弃物收运、处置应急预案，并按照规定备案，确保紧急或者特殊情况下餐厨废弃物的正常收运和处置。 -/
def norm_7e07b7ef9d38_16 : Norm := ⟨"市容环境卫生主管部门", "会同有关部门制定餐厨废弃物收运、处置应急预案，并按照规定备案，确保紧急或者特殊情况下餐厨废弃物的正常收运和处置", .require⟩
theorem cases_7e07b7ef9d38_16 : Cases norm_7e07b7ef9d38_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市容环境卫生主管部门应当建立餐厨废弃物管理的投诉举报制度，公布举报电话、电子邮箱等高效便捷的举报渠道，及时受理、核查并反馈。 -/
def norm_7e07b7ef9d38_17 : Norm := ⟨"市容环境卫生主管部门", "建立餐厨废弃物管理的投诉举报制度，公布举报电话、电子邮箱等高效便捷的举报渠道，及时受理、核查并反馈", .require⟩
theorem cases_7e07b7ef9d38_17 : Cases norm_7e07b7ef9d38_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
