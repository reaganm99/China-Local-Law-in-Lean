import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
-/
/- 原文节选　第十二条　专门委员会组成人员不得担任国家行政机关、审判机关和检察机关的职务。 -/
def norm_0637f9d1bc83_12 : Norm := ⟨"专门委员会组成人员", "担任国家行政机关、审判机关和检察机关的职务", .forbid⟩
theorem cases_0637f9d1bc83_12 : Cases norm_0637f9d1bc83_12 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　专门委员会组成人员应当出席专门委员会会议，参加常务委员会或者专门委员会组织的立法调研、执法检查、代表视察和专题调研等活动，并充分发表意见。 -/
def norm_0637f9d1bc83_26 : Norm := ⟨"专门委员会组成人员", "出席专门委员会会议，参加常务委员会或者专门委员会组织的立法调研、执法检查、代表视察和专题调研等活动，并充分发表意见", .require⟩
theorem cases_0637f9d1bc83_26 : Cases norm_0637f9d1bc83_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　专门委员会组成人员应当努力学习党的理论和路线方针政策，熟悉宪法、法律、法规和人大业务，掌握履行职务所必备的知识和工作规则。 -/
def norm_0637f9d1bc83_27 : Norm := ⟨"专门委员会组成人员", "努力学习党的理论和路线方针政策，熟悉宪法、法律、法规和人大业务，掌握履行职务所必备的知识和工作规则", .require⟩
theorem cases_0637f9d1bc83_27 : Cases norm_0637f9d1bc83_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　专门委员会应当于每年年初将年度立法、监督以及其他工作计划通知专门委员会组成人员。 -/
def norm_0637f9d1bc83_36 : Norm := ⟨"专门委员会", "于每年年初将年度立法、监督以及其他工作计划通知专门委员会组成人员", .require⟩
theorem cases_0637f9d1bc83_36 : Cases norm_0637f9d1bc83_36 .aligned .opposed := obligation _ _

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
-/
/- 原文节选　第七条　地区人大工委组成人员应当忠于宪法，模范遵守宪法、法律和法规，维护宪法权威，维护社会主义法治的统一、尊严和权威。 -/
def norm_4327833460a0_7 : Norm := ⟨"地区人大工委组成人员", "忠于宪法，模范遵守宪法、法律和法规，维护宪法权威，维护社会主义法治的统一、尊严和权威", .require⟩
theorem cases_4327833460a0_7 : Cases norm_4327833460a0_7 .aligned .opposed := obligation _ _

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
-/
/- 原文节选　第三条　常务委员会组成人员应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定履行职责、开展工作。 -/
def norm_f951edc41cab_3 : Norm := ⟨"常务委员会组成人员", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定履行职责、开展工作", .require⟩
theorem cases_f951edc41cab_3 : Cases norm_f951edc41cab_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常务委员会组成人员应当以坚持和完善人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作。 -/
def norm_f951edc41cab_4 : Norm := ⟨"常务委员会组成人员", "以坚持和完善人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作", .require⟩
theorem cases_f951edc41cab_4 : Cases norm_f951edc41cab_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常务委员会组成人员应当坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督。 -/
def norm_f951edc41cab_5 : Norm := ⟨"常务委员会组成人员", "坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督", .require⟩
theorem cases_f951edc41cab_5 : Cases norm_f951edc41cab_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常务委员会组成人员应当忠于宪法，模范遵守宪法、法律和法规，维护宪法权威，维护社会主义法治的统一、尊严和权威，坚持推进全面依法治省，建设更高水平的法治黑龙江。 -/
def norm_f951edc41cab_6 : Norm := ⟨"常务委员会组成人员", "忠于宪法，模范遵守宪法、法律和法规，维护宪法权威，维护社会主义法治的统一、尊严和权威，坚持推进全面依法治省，建设更高水平的法治黑龙江", .require⟩
theorem cases_f951edc41cab_6 : Cases norm_f951edc41cab_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常务委员会组成人员应当坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题。 -/
def norm_f951edc41cab_7 : Norm := ⟨"常务委员会组成人员", "坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题", .require⟩
theorem cases_f951edc41cab_7 : Cases norm_f951edc41cab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会组成人员应当认真履职，恪尽职守，担当作为，践行初心使命。 -/
def norm_f951edc41cab_8 : Norm := ⟨"常务委员会组成人员", "认真履职，恪尽职守，担当作为，践行初心使命", .require⟩
theorem cases_f951edc41cab_8 : Cases norm_f951edc41cab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会组成人员应当严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神和省委若干规定要求，加强作风建设，坚持实事求是，反对形式主义、官僚主义。 -/
def norm_f951edc41cab_9 : Norm := ⟨"常务委员会组成人员", "严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神和省委若干规定要求，加强作风建设，坚持实事求是，反对形式主义、官僚主义", .require⟩
theorem cases_f951edc41cab_9 : Cases norm_f951edc41cab_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会组成人员应当持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领。 -/
def norm_f951edc41cab_10 : Norm := ⟨"常务委员会组成人员", "持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领", .require⟩
theorem cases_f951edc41cab_10 : Cases norm_f951edc41cab_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会组成人员应当依法履职，遵守法定程序，遵守会风会纪，提高工作质量和效率。 -/
def norm_f951edc41cab_11 : Norm := ⟨"常务委员会组成人员", "依法履职，遵守法定程序，遵守会风会纪，提高工作质量和效率", .require⟩
theorem cases_f951edc41cab_11 : Cases norm_f951edc41cab_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　出席会议的常务委员会组成人员应当履行参加表决的法定职责，及时审慎按键表决，杜绝不按表决器行为，服从依法表决的结果。 -/
def norm_f951edc41cab_16 : Norm := ⟨"出席会议的常务委员会组成人员", "履行参加表决的法定职责，及时审慎按键表决，杜绝不按表决器行为，服从依法表决的结果", .require⟩
theorem cases_f951edc41cab_16 : Cases norm_f951edc41cab_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会组成人员应当密切联系群众，通过各种形式听取群众意见和要求，向常务委员会反映情况，做到民有所呼、我有所应。 -/
def norm_f951edc41cab_17 : Norm := ⟨"常务委员会组成人员", "密切联系群众，通过各种形式听取群众意见和要求，向常务委员会反映情况，做到民有所呼、我有所应", .require⟩
theorem cases_f951edc41cab_17 : Cases norm_f951edc41cab_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会组成人员应当加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生。 -/
def norm_f951edc41cab_18 : Norm := ⟨"常务委员会组成人员", "加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生", .require⟩
theorem cases_f951edc41cab_18 : Cases norm_f951edc41cab_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常务委员会组成人员应当保守国家秘密和工作秘密。 -/
def norm_f951edc41cab_20 : Norm := ⟨"常务委员会组成人员", "保守国家秘密和工作秘密", .require⟩
theorem cases_f951edc41cab_20 : Cases norm_f951edc41cab_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　常务委员会组成人员应当带头践行社会主义核心价值观，树立良好的社会形象。 -/
def norm_f951edc41cab_21 : Norm := ⟨"常务委员会组成人员", "带头践行社会主义核心价值观，树立良好的社会形象", .require⟩
theorem cases_f951edc41cab_21 : Cases norm_f951edc41cab_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　常务委员会组成人员应当积极宣传人民代表大会制度，讲好黑龙江故事。 -/
def norm_f951edc41cab_22 : Norm := ⟨"常务委员会组成人员", "积极宣传人民代表大会制度，讲好黑龙江故事", .require⟩
theorem cases_f951edc41cab_22 : Cases norm_f951edc41cab_22 .aligned .opposed := obligation _ _

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
-/
/- 原文节选　第三条　省人民代表大会代表应当模范遵守宪法和法律，出席省人民代表大会会议，依法行使代表职权，履行代表义务。 -/
def norm_812790524f39_3 : Norm := ⟨"省人民代表大会代表", "模范遵守宪法和法律，出席省人民代表大会会议，依法行使代表职权，履行代表义务", .require⟩
theorem cases_812790524f39_3 : Cases norm_812790524f39_3 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　调查委员会应当向省人民代表大会提交调查报告。 -/
def norm_812790524f39_61 : Norm := ⟨"调查委员会", "向省人民代表大会提交调查报告", .require⟩
theorem cases_812790524f39_61 : Cases norm_812790524f39_61 .aligned .opposed := obligation _ _

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
-/
/- 原文节选　第四条　各级人民政府应当加强对体育场所建设和管理工作的领导，按照国家有关规定，将公共体育场所建设纳入城市、村镇建设规划，合理布局，统一安排。 -/
def norm_c19d20ccd193_4 : Norm := ⟨"各级人民政府", "加强对体育场所建设和管理工作的领导，按照国家有关规定，将公共体育场所建设纳入城市、村镇建设规划，合理布局，统一安排", .require⟩
theorem cases_c19d20ccd193_4 : Cases norm_c19d20ccd193_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当把体育场所建设项目列入基本建设投资计划，并在资金上给予保证。 -/
def norm_c19d20ccd193_7 : Norm := ⟨"各级人民政府", "把体育场所建设项目列入基本建设投资计划，并在资金上给予保证", .require⟩
theorem cases_c19d20ccd193_7 : Cases norm_c19d20ccd193_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当爱护体育场所，遵守体育场所管理规定。 -/
def norm_c19d20ccd193_15 : Norm := ⟨"公民", "爱护体育场所，遵守体育场所管理规定", .require⟩
theorem cases_c19d20ccd193_15 : Cases norm_c19d20ccd193_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上体育行政部门应当建立本地区的体育场所管理档案，逐级登记造册。 -/
def norm_c19d20ccd193_19 : Norm := ⟨"县级以上体育行政部门", "建立本地区的体育场所管理档案，逐级登记造册", .require⟩
theorem cases_c19d20ccd193_19 : Cases norm_c19d20ccd193_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级体育行政部门应当依法定期对体育场所的使用、管理情况进行检查。 -/
def norm_c19d20ccd193_21 : Norm := ⟨"各级体育行政部门", "依法定期对体育场所的使用、管理情况进行检查", .require⟩
theorem cases_c19d20ccd193_21 : Cases norm_c19d20ccd193_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上体育行政部门应当对在建设和保护体育场所工作中，取得显著成绩的单位和个人，予以表彰。 -/
def norm_c19d20ccd193_22 : Norm := ⟨"县级以上体育行政部门", "对在建设和保护体育场所工作中，取得显著成绩的单位和个人，予以表彰", .require⟩
theorem cases_c19d20ccd193_22 : Cases norm_c19d20ccd193_22 .aligned .opposed := obligation _ _

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
-/
/- 原文节选　第十五条　体育主管部门应当定期对社会体育指导员和场地工的职业资格进行审核。 -/
def norm_cb96892ab8e8_15 : Norm := ⟨"体育主管部门", "定期对社会体育指导员和场地工的职业资格进行审核", .require⟩
theorem cases_cb96892ab8e8_15 : Cases norm_cb96892ab8e8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　体育活动经营者不得聘用未取得体育行业特有工种职业资格证书的人员从事社会体育指导员和场地工工作。 -/
def norm_cb96892ab8e8_16 : Norm := ⟨"体育活动经营者", "聘用未取得体育行业特有工种职业资格证书的人员从事社会体育指导员和场地工工作", .forbid⟩
theorem cases_cb96892ab8e8_16 : Cases norm_cb96892ab8e8_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　体育活动经营者应当保证场地、设施及体育器材完好，确保安全和正常使用。 -/
def norm_cb96892ab8e8_19 : Norm := ⟨"体育活动经营者", "保证场地、设施及体育器材完好，确保安全和正常使用", .require⟩
theorem cases_cb96892ab8e8_19 : Cases norm_cb96892ab8e8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　体育主管部门应当依法对体育经营活动进行监督检查。 -/
def norm_cb96892ab8e8_21 : Norm := ⟨"体育主管部门", "依法对体育经营活动进行监督检查", .require⟩
theorem cases_cb96892ab8e8_21 : Cases norm_cb96892ab8e8_21 .aligned .opposed := obligation _ _

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
-/
/- 原文节选　第四条　省人民政府应当统筹促进本省中小企业发展工作。 -/
def norm_579466a734db_4 : Norm := ⟨"省人民政府", "统筹促进本省中小企业发展工作", .require⟩
theorem cases_579466a734db_4 : Cases norm_579466a734db_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府中小企业促进工作管理部门应当组织落实促进中小企业发展政策，对促进中小企业发展工作进行综合协调、服务指导和监督检查。 -/
def norm_579466a734db_5 : Norm := ⟨"县级以上人民政府中小企业促进工作管理部门", "组织落实促进中小企业发展政策，对促进中小企业发展工作进行综合协调、服务指导和监督检查", .require⟩
theorem cases_579466a734db_5 : Cases norm_579466a734db_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立中小企业统计监测制度，加强对中小企业的统计调查和监测分析，定期发布有关信息，反映中小企业发展运行状况，为经济发展决策提供依据。 -/
def norm_579466a734db_6 : Norm := ⟨"县级以上人民政府", "建立中小企业统计监测制度，加强对中小企业的统计调查和监测分析，定期发布有关信息，反映中小企业发展运行状况，为经济发展决策提供依据", .require⟩
theorem cases_579466a734db_6 : Cases norm_579466a734db_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　中小企业应当加强基层党组织建设，发挥政治引领作用。 -/
def norm_579466a734db_8 : Norm := ⟨"中小企业", "加强基层党组织建设，发挥政治引领作用", .require⟩
theorem cases_579466a734db_8 : Cases norm_579466a734db_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　中小企业的有关行业组织应当加强行业自律，维护中小企业合法权益，促进公平竞争，及时反映中小企业的合理诉求和建议，为中小企业提供扶持政策咨询、信息咨询、宣传培训和合作交流等服务。 -/
def norm_579466a734db_9 : Norm := ⟨"中小企业的有关行业组织", "加强行业自律，维护中小企业合法权益，促进公平竞争，及时反映中小企业的合理诉求和建议，为中小企业提供扶持政策咨询、信息咨询、宣传培训和合作交流等服务", .require⟩
theorem cases_579466a734db_9 : Cases norm_579466a734db_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当转变政府职能，持续深化简政放权、放管结合、优化服务改革，破除体制、机制障碍，促进政务服务标准化、规范化、便利化，降低制度性交易成本，为中小企业创造政策更优、成本更低、服务更好、办事更快的市场化、法治化、国际化发展环境。 -/
def norm_579466a734db_10 : Norm := ⟨"县级以上人民政府", "转变政府职能，持续深化简政放权、放管结合、优化服务改革，破除体制、机制障碍，促进政务服务标准化、规范化、便利化，降低制度性交易成本，为中小企业创造政策更优、成本更低、服务更好、办事更快的市场化、法治化、国际化发展环境", .require⟩
theorem cases_579466a734db_10 : Cases norm_579466a734db_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府及其有关部门应当坚持便捷高效、公开透明、控制风险的原则，实施简易注销登记，推行注销“一网”服务，提高中小企业退出服务规范化、标准化、智能化水平。 -/
def norm_579466a734db_13 : Norm := ⟨"县级以上人民政府及其有关部门", "坚持便捷高效、公开透明、控制风险的原则，实施简易注销登记，推行注销“一网”服务，提高中小企业退出服务规范化、标准化、智能化水平", .require⟩
theorem cases_579466a734db_13 : Cases norm_579466a734db_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务。 -/
def norm_579466a734db_14 : Norm := ⟨"县级以上人民政府", "根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务", .require⟩
theorem cases_579466a734db_14 : Cases norm_579466a734db_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当开展个转企、小升规、规改股、股上市等壮大企业规模和优化企业运营模式的工作，支持中小企业建立完善现代企业制度。 -/
def norm_579466a734db_15 : Norm := ⟨"县级以上人民政府及其有关部门", "开展个转企、小升规、规改股、股上市等壮大企业规模和优化企业运营模式的工作，支持中小企业建立完善现代企业制度", .require⟩
theorem cases_579466a734db_15 : Cases norm_579466a734db_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当帮助中小企业降低用工、用能、用地、物流、网络等成本，按照国家有关规定落实支持中小企业发展的减税降费政策。 -/
def norm_579466a734db_17 : Norm := ⟨"县级以上人民政府及其有关部门", "帮助中小企业降低用工、用能、用地、物流、网络等成本，按照国家有关规定落实支持中小企业发展的减税降费政策", .require⟩
theorem cases_579466a734db_17 : Cases norm_579466a734db_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当完善物流基础设施，加强物流节点、物流园区、物流配送中心建设，发展陆海联运、公铁联运、生鲜农产品物流和冷链运输物流，培育和扶持物流企业，提高城乡流通效率。 -/
def norm_579466a734db_18 : Norm := ⟨"县级以上人民政府及其有关部门", "完善物流基础设施，加强物流节点、物流园区、物流配送中心建设，发展陆海联运、公铁联运、生鲜农产品物流和冷链运输物流，培育和扶持物流企业，提高城乡流通效率", .require⟩
theorem cases_579466a734db_18 : Cases norm_579466a734db_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府有关部门应当规范对中小企业的行政执法行为，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域外，采取“双随机、一公开”方式实施日常监督检查，并对信用良好、合法经营的企业减少执法频次。 -/
def norm_579466a734db_20 : Norm := ⟨"县级以上人民政府有关部门", "规范对中小企业的行政执法行为，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域外，采取“双随机、一公开”方式实施日常监督检查，并对信用良好、合法经营的企业减少执法频次", .require⟩
theorem cases_579466a734db_20 : Cases norm_579466a734db_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当制定政策措施，引导中小企业向专业化、精细化、特色化、新颖化发展，培育“专精特新”中小企业群体。 -/
def norm_579466a734db_25 : Norm := ⟨"县级以上人民政府", "制定政策措施，引导中小企业向专业化、精细化、特色化、新颖化发展，培育“专精特新”中小企业群体", .require⟩
theorem cases_579466a734db_25 : Cases norm_579466a734db_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当采取措施吸引海内外高层次人才、在外经商和外出务工人员创办中小企业，并在资金、场所用地等方面给予扶持。 -/
def norm_579466a734db_31 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施吸引海内外高层次人才、在外经商和外出务工人员创办中小企业，并在资金、场所用地等方面给予扶持", .require⟩
theorem cases_579466a734db_31 : Cases norm_579466a734db_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当在符合国土空间规划的前提下，根据中小企业创新创业和生产经营需要，依法合理安排中小企业发展用地，按照有关规定适当提高厂房的容积率。 -/
def norm_579466a734db_33 : Norm := ⟨"县级以上人民政府及其有关部门", "在符合国土空间规划的前提下，根据中小企业创新创业和生产经营需要，依法合理安排中小企业发展用地，按照有关规定适当提高厂房的容积率", .require⟩
theorem cases_579466a734db_33 : Cases norm_579466a734db_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当支持小型、微型企业创新创业基地、众创空间、孵化器等载体建设，在场所用地、基础设施、公共管理服务方面按照国家有关规定减免税费，降低小型、微型企业初创期成本，提高入驻企业孵化成功率。 -/
def norm_579466a734db_34 : Norm := ⟨"县级以上人民政府", "支持小型、微型企业创新创业基地、众创空间、孵化器等载体建设，在场所用地、基础设施、公共管理服务方面按照国家有关规定减免税费，降低小型、微型企业初创期成本，提高入驻企业孵化成功率", .require⟩
theorem cases_579466a734db_34 : Cases norm_579466a734db_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当鼓励中小企业申报各类人才计划，引进经营管理人才和专业技术人才。 -/
def norm_579466a734db_36 : Norm := ⟨"县级以上人民政府", "鼓励中小企业申报各类人才计划，引进经营管理人才和专业技术人才", .require⟩
theorem cases_579466a734db_36 : Cases norm_579466a734db_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当组织高等院校、职业院校（含技工学校）等与中小企业建立校企信息服务平台，提供岗位信息发布和供求对接服务，并采取补贴、培训、举办校企招聘活动等措施，引导毕业生到中小企业就业，帮助中小企业引进创新人才。 -/
def norm_579466a734db_37 : Norm := ⟨"县级以上人民政府", "组织高等院校、职业院校（含技工学校）等与中小企业建立校企信息服务平台，提供岗位信息发布和供求对接服务，并采取补贴、培训、举办校企招聘活动等措施，引导毕业生到中小企业就业，帮助中小企业引进创新人才", .require⟩
theorem cases_579466a734db_37 : Cases norm_579466a734db_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及其有关部门应当加强产业工人培育体系建设，弘扬劳模精神、劳动精神、工匠精神。 -/
def norm_579466a734db_39 : Norm := ⟨"县级以上人民政府及其有关部门", "加强产业工人培育体系建设，弘扬劳模精神、劳动精神、工匠精神", .require⟩
theorem cases_579466a734db_39 : Cases norm_579466a734db_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府及其有关部门应当制定面向中小企业的人才培训规划，建立完善培训网络，为中小企业培养各类适用人才。 -/
def norm_579466a734db_40 : Norm := ⟨"县级以上人民政府及其有关部门", "制定面向中小企业的人才培训规划，建立完善培训网络，为中小企业培养各类适用人才", .require⟩
theorem cases_579466a734db_40 : Cases norm_579466a734db_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　有条件的县级以上人民政府及其有关部门应当建立中小企业信贷激励机制，鼓励和引导金融机构调整优化信贷结构，创新信贷产品，减少贷款附加费用，加大对中小企业的信贷支持。 -/
def norm_579466a734db_42 : Norm := ⟨"有条件的县级以上人民政府及其有关部门", "建立中小企业信贷激励机制，鼓励和引导金融机构调整优化信贷结构，创新信贷产品，减少贷款附加费用，加大对中小企业的信贷支持", .require⟩
theorem cases_579466a734db_42 : Cases norm_579466a734db_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当建立健全中小企业政府性融资担保体系，对政府性融资担保机构在资本金补充和风险补偿方面做出制度性安排，加大对政府性融资担保、再担保机构的扶持力度，为中小企业提供低成本、高效率担保服务。 -/
def norm_579466a734db_46 : Norm := ⟨"县级以上人民政府", "建立健全中小企业政府性融资担保体系，对政府性融资担保机构在资本金补充和风险补偿方面做出制度性安排，加大对政府性融资担保、再担保机构的扶持力度，为中小企业提供低成本、高效率担保服务", .require⟩
theorem cases_579466a734db_46 : Cases norm_579466a734db_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其有关部门应当采取措施，支持具备条件的中小企业按照国家有关规定通过发行股票、债券等方式面向资本市场直接融资，并按照国家和省的有关规定予以奖励。 -/
def norm_579466a734db_48 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施，支持具备条件的中小企业按照国家有关规定通过发行股票、债券等方式面向资本市场直接融资，并按照国家和省的有关规定予以奖励", .require⟩
theorem cases_579466a734db_48 : Cases norm_579466a734db_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及其有关部门应当支持中小企业参与龙粤对口合作等省外经贸活动，通过举办或者组织企业参加产品推介、展览展销、协作配套等方式，帮助中小企业建立供需对接渠道，提高市场开拓能力，参与跨区域产业供应链分工。 -/
def norm_579466a734db_50 : Norm := ⟨"县级以上人民政府及其有关部门", "支持中小企业参与龙粤对口合作等省外经贸活动，通过举办或者组织企业参加产品推介、展览展销、协作配套等方式，帮助中小企业建立供需对接渠道，提高市场开拓能力，参与跨区域产业供应链分工", .require⟩
theorem cases_579466a734db_50 : Cases norm_579466a734db_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府及其有关部门应当加强信息、物流等服务平台建设，为中小企业开拓市场提供指导和服务。 -/
def norm_579466a734db_51 : Norm := ⟨"县级以上人民政府及其有关部门", "加强信息、物流等服务平台建设，为中小企业开拓市场提供指导和服务", .require⟩
theorem cases_579466a734db_51 : Cases norm_579466a734db_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府及其有关部门应当鼓励中小企业参与开放合作，对从事进出口经营的中小企业，提供用汇、人员出入境方面的便利。 -/
def norm_579466a734db_53 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励中小企业参与开放合作，对从事进出口经营的中小企业，提供用汇、人员出入境方面的便利", .require⟩
theorem cases_579466a734db_53 : Cases norm_579466a734db_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府及其有关部门应当在技术性贸易措施、产品认证等方面为中小企业产品和服务出口提供指导和帮助，推动对外经济技术合作与交流，指导中小企业有效运用贸易救济措施维护合法权益，提高国际市场竞争力。 -/
def norm_579466a734db_54 : Norm := ⟨"县级以上人民政府及其有关部门", "在技术性贸易措施、产品认证等方面为中小企业产品和服务出口提供指导和帮助，推动对外经济技术合作与交流，指导中小企业有效运用贸易救济措施维护合法权益，提高国际市场竞争力", .require⟩
theorem cases_579466a734db_54 : Cases norm_579466a734db_54 .aligned .opposed := obligation _ _

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
-/
/- 原文节选　第四条　县级以上人民政府应当加强统筹协调，组织有关部门通过产业政策、财政支持、税收优惠和金融、科技、人才扶持等措施，引导和促进农民专业合作社的发展。 -/
def norm_6d6745983cbc_4 : Norm := ⟨"县级以上人民政府", "加强统筹协调，组织有关部门通过产业政策、财政支持、税收优惠和金融、科技、人才扶持等措施，引导和促进农民专业合作社的发展", .require⟩
theorem cases_6d6745983cbc_4 : Cases norm_6d6745983cbc_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当支持和引导具备条件的农民专业协会、农民股份合作企业等其他形式的农民专业合作经济组织，依法登记注册为农民专业合作社。 -/
def norm_6d6745983cbc_7 : Norm := ⟨"各级人民政府及有关部门", "支持和引导具备条件的农民专业协会、农民股份合作企业等其他形式的农民专业合作经济组织，依法登记注册为农民专业合作社", .require⟩
theorem cases_6d6745983cbc_7 : Cases norm_6d6745983cbc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级农村经济管理机构应当按照农民专业合作社财务会计制度的规定，对农民专业合作社财务会计人员进行专业培训和辅导，并指导农民专业合作社的财务会计管理和审计工作。 -/
def norm_6d6745983cbc_12 : Norm := ⟨"各级农村经济管理机构", "按照农民专业合作社财务会计制度的规定，对农民专业合作社财务会计人员进行专业培训和辅导，并指导农民专业合作社的财务会计管理和审计工作", .require⟩
theorem cases_6d6745983cbc_12 : Cases norm_6d6745983cbc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级农村经济管理机构应当及时收集、汇总、更新、发布生产经营信息，免费为农民专业合作社及其成员提供信息服务，建立健全农民专业合作社生产经营信息档案。 -/
def norm_6d6745983cbc_14 : Norm := ⟨"各级农村经济管理机构", "及时收集、汇总、更新、发布生产经营信息，免费为农民专业合作社及其成员提供信息服务，建立健全农民专业合作社生产经营信息档案", .require⟩
theorem cases_6d6745983cbc_14 : Cases norm_6d6745983cbc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　金融机构应当会同农村经济管理机构建立健全农民专业合作社信用档案，为农民专业合作社提供信贷服务。 -/
def norm_6d6745983cbc_15 : Norm := ⟨"金融机构", "会同农村经济管理机构建立健全农民专业合作社信用档案，为农民专业合作社提供信贷服务", .require⟩
theorem cases_6d6745983cbc_15 : Cases norm_6d6745983cbc_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当鼓励和扶持农民专业合作社按照国家标准生产无公害农产品、绿色食品、有机食品，并引导其申请认证有关标识和农产品地理标志，注册名优农产品商标，创建具有地方特色的农产品品牌。 -/
def norm_6d6745983cbc_18 : Norm := ⟨"各级人民政府", "鼓励和扶持农民专业合作社按照国家标准生产无公害农产品、绿色食品、有机食品，并引导其申请认证有关标识和农产品地理标志，注册名优农产品商标，创建具有地方特色的农产品品牌", .require⟩
theorem cases_6d6745983cbc_18 : Cases norm_6d6745983cbc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农业行政主管部门和商务部门应当鼓励具备条件的农民专业合作社与连锁超市建立新型农产品流通渠道。 -/
def norm_6d6745983cbc_25 : Norm := ⟨"农业行政主管部门和商务部门", "鼓励具备条件的农民专业合作社与连锁超市建立新型农产品流通渠道", .require⟩
theorem cases_6d6745983cbc_25 : Cases norm_6d6745983cbc_25 .aligned .opposed := obligation _ _

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
-/
/- 原文节选　第五条　县级以上人民政府应当建立健全反家庭暴力工作体系，将反家庭暴力工作纳入精神文明建设、法治宣传教育、基层社会治理等工作内容。 -/
def norm_b1f945b5241f_5 : Norm := ⟨"县级以上人民政府", "建立健全反家庭暴力工作体系，将反家庭暴力工作纳入精神文明建设、法治宣传教育、基层社会治理等工作内容", .require⟩
theorem cases_b1f945b5241f_5 : Cases norm_b1f945b5241f_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当将反家庭暴力法律法规宣传纳入年度普法工作计划，并组织实施。 -/
def norm_b1f945b5241f_8 : Norm := ⟨"各级人民政府", "将反家庭暴力法律法规宣传纳入年度普法工作计划，并组织实施", .require⟩
theorem cases_b1f945b5241f_8 : Cases norm_b1f945b5241f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府民政部门应当指导、督促婚姻登记机关提供婚姻家庭辅导和矛盾纠纷调解服务。 -/
def norm_b1f945b5241f_11 : Norm := ⟨"县级以上人民政府民政部门", "指导、督促婚姻登记机关提供婚姻家庭辅导和矛盾纠纷调解服务", .require⟩
theorem cases_b1f945b5241f_11 : Cases norm_b1f945b5241f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府教育部门应当指导、督促学校、幼儿园履行反家庭暴力职责，会同有关部门加强法治副校长制度建设，开展反家庭暴力宣传教育。 -/
def norm_b1f945b5241f_12 : Norm := ⟨"县级以上人民政府教育部门", "指导、督促学校、幼儿园履行反家庭暴力职责，会同有关部门加强法治副校长制度建设，开展反家庭暴力宣传教育", .require⟩
theorem cases_b1f945b5241f_12 : Cases norm_b1f945b5241f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府卫生健康部门应当指导、督促医疗机构履行反家庭暴力职责，开展反家庭暴力知识普及和业务培训。 -/
def norm_b1f945b5241f_13 : Norm := ⟨"县级以上人民政府卫生健康部门", "指导、督促医疗机构履行反家庭暴力职责，开展反家庭暴力知识普及和业务培训", .require⟩
theorem cases_b1f945b5241f_13 : Cases norm_b1f945b5241f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公职人员应当发挥反家庭暴力示范表率作用，模范遵守社会公德、家庭美德，树立良好家风，建设和谐家庭。 -/
def norm_b1f945b5241f_17 : Norm := ⟨"公职人员", "发挥反家庭暴力示范表率作用，模范遵守社会公德、家庭美德，树立良好家风，建设和谐家庭", .require⟩
theorem cases_b1f945b5241f_17 : Cases norm_b1f945b5241f_17 .aligned .opposed := obligation _ _

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
-/
/- 原文节选　第三条　各级人民政府应当把发展乡镇企业纳入国民经济和社会发展计划，对乡镇企业积极扶持、合理规划、分类指导、依法管理。 -/
def norm_be3312706a53_3 : Norm := ⟨"各级人民政府", "把发展乡镇企业纳入国民经济和社会发展计划，对乡镇企业积极扶持、合理规划、分类指导、依法管理", .require⟩
theorem cases_be3312706a53_3 : Cases norm_be3312706a53_3 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　乡镇企业应当依法进行生产和经营，依法纳税，加强产品质量管理，努力提高产品质量和服务水平，遵守市场秩序，维护企业信誉。 -/
def norm_be3312706a53_11 : Norm := ⟨"乡镇企业", "依法进行生产和经营，依法纳税，加强产品质量管理，努力提高产品质量和服务水平，遵守市场秩序，维护企业信誉", .require⟩
theorem cases_be3312706a53_11 : Cases norm_be3312706a53_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府乡镇企业行政管理部门应当会同有关部门公示国家和省鼓励、扶持乡镇企业发展的法律、法规、产业政策，为乡镇企业提供信息服务。 -/
def norm_be3312706a53_13 : Norm := ⟨"县级以上人民政府乡镇企业行政管理部门", "会同有关部门公示国家和省鼓励、扶持乡镇企业发展的法律、法规、产业政策，为乡镇企业提供信息服务", .require⟩
theorem cases_be3312706a53_13 : Cases norm_be3312706a53_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　乡镇企业应当享受的税收优惠政策，按照国家有关规定执行。 -/
def norm_be3312706a53_22 : Norm := ⟨"乡镇企业", "享受的税收优惠政策，按照国家有关规定执行", .require⟩
theorem cases_be3312706a53_22 : Cases norm_be3312706a53_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　乡镇企业行政管理部门应当会同有关部门做好乡镇企业资源开发利用、环境保护、质量管理、安全生产、劳动保护和劳动卫生及职业病防治等方面的指导、检查和监督工作。 -/
def norm_be3312706a53_26 : Norm := ⟨"乡镇企业行政管理部门", "会同有关部门做好乡镇企业资源开发利用、环境保护、质量管理、安全生产、劳动保护和劳动卫生及职业病防治等方面的指导、检查和监督工作", .require⟩
theorem cases_be3312706a53_26 : Cases norm_be3312706a53_26 .aligned .opposed := obligation _ _

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
-/
/- 原文节选　第八条　人大常委会办事机构应当建立讨论决定重大事项议题协调机制，根据党委工作部署，充分听取人民政府、监察委员会、人民法院、人民检察院和人大代表、社会各方面意见建议，制定人大常委会讨论决定重大事项年度工作意见。 -/
def norm_bfd7338bf585_8 : Norm := ⟨"人大常委会办事机构", "建立讨论决定重大事项议题协调机制，根据党委工作部署，充分听取人民政府、监察委员会、人民法院、人民检察院和人大代表、社会各方面意见建议，制定人大常委会讨论决定重大事项年度工作意见", .require⟩
theorem cases_bfd7338bf585_8 : Cases norm_bfd7338bf585_8 .aligned .opposed := obligation _ _

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
-/
/- 原文节选　第五条　省人民政府应当加强对渤海上京遗址的保护工作，并实行统一领导。 -/
def norm_65200513a5f1_5 : Norm := ⟨"省人民政府", "加强对渤海上京遗址的保护工作，并实行统一领导", .require⟩
theorem cases_65200513a5f1_5 : Cases norm_65200513a5f1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省文化（文物）行政部门应当组织编制渤海上京遗址保护规划，经国务院文物行政部门同意后，由省人民政府批准。 -/
def norm_65200513a5f1_8 : Norm := ⟨"省文化（文物）行政部门", "组织编制渤海上京遗址保护规划，经国务院文物行政部门同意后，由省人民政府批准", .require⟩
theorem cases_65200513a5f1_8 : Cases norm_65200513a5f1_8 .aligned .opposed := obligation _ _

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
-/
/- 原文节选　第五条　各级人民政府应当对本行政区域固体废物污染防治负责，加强对固体废物污染防治工作的领导，组织、协调、督促有关部门依法履行固体废物污染防治监督管理职责。 -/
def norm_9e85cf7fb87a_5 : Norm := ⟨"各级人民政府", "对本行政区域固体废物污染防治负责，加强对固体废物污染防治工作的领导，组织、协调、督促有关部门依法履行固体废物污染防治监督管理职责", .require⟩
theorem cases_9e85cf7fb87a_5 : Cases norm_9e85cf7fb87a_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当制定推进绿色低碳循环发展的政策措施，合理调整产业结构、能源结构，依法推行清洁生产，促进循环经济发展，降低固体废物产生强度。 -/
def norm_9e85cf7fb87a_7 : Norm := ⟨"县级以上人民政府", "制定推进绿色低碳循环发展的政策措施，合理调整产业结构、能源结构，依法推行清洁生产，促进循环经济发展，降低固体废物产生强度", .require⟩
theorem cases_9e85cf7fb87a_7 : Cases norm_9e85cf7fb87a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生态环境主管部门应当会同其他负有固体废物污染防治监督管理职责的部门在各自职责范围内推进固体废物污染防治信息互联互通，推进固体废物产生、收集、贮存、转移、利用、处置等全过程监控和信息化追溯。 -/
def norm_9e85cf7fb87a_10 : Norm := ⟨"生态环境主管部门", "会同其他负有固体废物污染防治监督管理职责的部门在各自职责范围内推进固体废物污染防治信息互联互通，推进固体废物产生、收集、贮存、转移、利用、处置等全过程监控和信息化追溯", .require⟩
theorem cases_9e85cf7fb87a_10 : Cases norm_9e85cf7fb87a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府农业农村主管部门应当会同有关部门采取措施，推进农作物秸秆、食用菌菌糠菌渣、食用菌菌包膜、畜禽粪污等农业固体废物的回收利用处置工作。 -/
def norm_9e85cf7fb87a_12 : Norm := ⟨"县级以上人民政府农业农村主管部门", "会同有关部门采取措施，推进农作物秸秆、食用菌菌糠菌渣、食用菌菌包膜、畜禽粪污等农业固体废物的回收利用处置工作", .require⟩
theorem cases_9e85cf7fb87a_12 : Cases norm_9e85cf7fb87a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府农业农村主管部门应当合理布设农药包装废弃物回收站点，明确管理责任。 -/
def norm_9e85cf7fb87a_13 : Norm := ⟨"县级以上人民政府农业农村主管部门", "合理布设农药包装废弃物回收站点，明确管理责任", .require⟩
theorem cases_9e85cf7fb87a_13 : Cases norm_9e85cf7fb87a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗废物集中处置单位应当按照规定配备收集、转运设施和车辆，至少每四十八小时到医疗卫生机构收运一次医疗废物。 -/
def norm_9e85cf7fb87a_29 : Norm := ⟨"医疗废物集中处置单位", "按照规定配备收集、转运设施和车辆，至少每四十八小时到医疗卫生机构收运一次医疗废物", .require⟩
theorem cases_9e85cf7fb87a_29 : Cases norm_9e85cf7fb87a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当建立健全报废机动车、废钢铁、废铜铝、废塑料、废纸、废旧轮胎等再生资源回收和循环利用体系，支持生产者、销售者建立逆向物流回收体系。 -/
def norm_9e85cf7fb87a_31 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全报废机动车、废钢铁、废铜铝、废塑料、废纸、废旧轮胎等再生资源回收和循环利用体系，支持生产者、销售者建立逆向物流回收体系", .require⟩
theorem cases_9e85cf7fb87a_31 : Cases norm_9e85cf7fb87a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强建筑垃圾污染的防治，建立健全建筑垃圾分类处理制度。 -/
def norm_9e85cf7fb87a_32 : Norm := ⟨"县级以上人民政府", "加强建筑垃圾污染的防治，建立健全建筑垃圾分类处理制度", .require⟩
theorem cases_9e85cf7fb87a_32 : Cases norm_9e85cf7fb87a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府及其有关部门应当组织开展生活垃圾分类宣传，教育引导公众养成生活垃圾分类习惯，督促和指导生活垃圾分类工作。 -/
def norm_9e85cf7fb87a_34 : Norm := ⟨"各级人民政府及其有关部门", "组织开展生活垃圾分类宣传，教育引导公众养成生活垃圾分类习惯，督促和指导生活垃圾分类工作", .require⟩
theorem cases_9e85cf7fb87a_34 : Cases norm_9e85cf7fb87a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当按照产生者付费原则，建立健全生活垃圾处理收费制度。 -/
def norm_9e85cf7fb87a_36 : Norm := ⟨"县级以上人民政府", "按照产生者付费原则，建立健全生活垃圾处理收费制度", .require⟩
theorem cases_9e85cf7fb87a_36 : Cases norm_9e85cf7fb87a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当根据本行政区域城镇生活污水处理设施污泥产量和泥质，按照国家有关规定综合考虑环境承载能力和经济发展水平等实际情况，因地制宜推进城镇生活污泥资源化利用。 -/
def norm_9e85cf7fb87a_39 : Norm := ⟨"县级以上人民政府", "根据本行政区域城镇生活污水处理设施污泥产量和泥质，按照国家有关规定综合考虑环境承载能力和经济发展水平等实际情况，因地制宜推进城镇生活污泥资源化利用", .require⟩
theorem cases_9e85cf7fb87a_39 : Cases norm_9e85cf7fb87a_39 .aligned .opposed := obligation _ _

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
-/
/- 原文节选　第十条　各级人民政府应当加强土地利用年度计划管理，实行建设用地总量控制，统筹安排建设项目用地。 -/
def norm_c35184502caf_10 : Norm := ⟨"各级人民政府", "加强土地利用年度计划管理，实行建设用地总量控制，统筹安排建设项目用地", .require⟩
theorem cases_c35184502caf_10 : Cases norm_c35184502caf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当执行国家土地调查和土地统计制度。 -/
def norm_c35184502caf_11 : Norm := ⟨"县级以上人民政府", "执行国家土地调查和土地统计制度", .require⟩
theorem cases_c35184502caf_11 : Cases norm_c35184502caf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强耕地特殊保护，促进耕地资源可持续利用，保障国家粮食安全，保护和改善生态环境。 -/
def norm_c35184502caf_12 : Norm := ⟨"各级人民政府", "加强耕地特殊保护，促进耕地资源可持续利用，保障国家粮食安全，保护和改善生态环境", .require⟩
theorem cases_c35184502caf_12 : Cases norm_c35184502caf_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当统筹新增和存量建设用地使用，保障中小企业用地，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设中小企业园区，促进中小企业集聚发展和转型提升。 -/
def norm_c35184502caf_25 : Norm := ⟨"县级以上人民政府", "统筹新增和存量建设用地使用，保障中小企业用地，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设中小企业园区，促进中小企业集聚发展和转型提升", .require⟩
theorem cases_c35184502caf_25 : Cases norm_c35184502caf_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当将被征地农民纳入相应的养老等社会保障体系。 -/
def norm_c35184502caf_38 : Norm := ⟨"县级以上人民政府", "将被征地农民纳入相应的养老等社会保障体系", .require⟩
theorem cases_c35184502caf_38 : Cases norm_c35184502caf_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当在土地利用年度计划中对集体经营性建设用地作出合理安排。 -/
def norm_c35184502caf_46 : Norm := ⟨"各级人民政府", "在土地利用年度计划中对集体经营性建设用地作出合理安排", .require⟩
theorem cases_c35184502caf_46 : Cases norm_c35184502caf_46 .aligned .opposed := obligation _ _

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
-/
/- 原文节选　第四条　单位和个人必须参加失业保险，并按时、足额缴纳失业保险费。 -/
def norm_fe251720b6fc_4 : Norm := ⟨"单位和个人", "参加失业保险，并按时、足额缴纳失业保险费", .require⟩
theorem cases_fe251720b6fc_4 : Cases norm_fe251720b6fc_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强对失业保险工作的领导，做好组织协调工作。 -/
def norm_fe251720b6fc_6 : Norm := ⟨"各级人民政府", "加强对失业保险工作的领导，做好组织协调工作", .require⟩
theorem cases_fe251720b6fc_6 : Cases norm_fe251720b6fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　单位和个人应当以货币形式全额缴纳失业保险费。 -/
def norm_fe251720b6fc_12 : Norm := ⟨"单位和个人", "以货币形式全额缴纳失业保险费", .require⟩
theorem cases_fe251720b6fc_12 : Cases norm_fe251720b6fc_12 .aligned .opposed := obligation _ _

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
-/
/- 原文节选　第五条　县级以上人民政府应当根据本地实际情况和市场需要制定奶业发展规划，并纳入国民经济发展计划，加强宏观调控，合理配置资源。 -/
def norm_0256bb63654b_5 : Norm := ⟨"县级以上人民政府", "根据本地实际情况和市场需要制定奶业发展规划，并纳入国民经济发展计划，加强宏观调控，合理配置资源", .require⟩
theorem cases_0256bb63654b_5 : Cases norm_0256bb63654b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当对规模化、标准化奶牛养殖、从国外引进良种奶牛、优质胚胎、冻精和实行机械榨奶的企业和个人在政策、资金等方面给予支持。 -/
def norm_0256bb63654b_6 : Norm := ⟨"各级人民政府", "对规模化、标准化奶牛养殖、从国外引进良种奶牛、优质胚胎、冻精和实行机械榨奶的企业和个人在政策、资金等方面给予支持", .require⟩
theorem cases_0256bb63654b_6 : Cases norm_0256bb63654b_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上畜牧行政管理部门应当加强奶牛繁育体系建设，制定并实施科学的奶牛群体改良计划，指导奶户、场采用优良品种，通过人工授精、胚胎移植等措施，增加高产、优质奶牛数量，提高奶牛遗传质量。 -/
def norm_0256bb63654b_9 : Norm := ⟨"县级以上畜牧行政管理部门", "加强奶牛繁育体系建设，制定并实施科学的奶牛群体改良计划，指导奶户、场采用优良品种，通过人工授精、胚胎移植等措施，增加高产、优质奶牛数量，提高奶牛遗传质量", .require⟩
theorem cases_0256bb63654b_9 : Cases norm_0256bb63654b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当按照谁投资、谁管理、谁受益的原则，发挥宏观调控作用，加强对奶源基地的管理。 -/
def norm_0256bb63654b_14 : Norm := ⟨"各级人民政府", "按照谁投资、谁管理、谁受益的原则，发挥宏观调控作用，加强对奶源基地的管理", .require⟩
theorem cases_0256bb63654b_14 : Cases norm_0256bb63654b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级畜牧行政管理部门及有关科研服务单位应当加强奶源基地的奶牛良种繁育、疫病防治、标准化饲养、机械化榨奶、草原改良、人工种草、青贮生产、饲料加工以及先进实用技术的研究和推广。 -/
def norm_0256bb63654b_18 : Norm := ⟨"各级畜牧行政管理部门及有关科研服务单位", "加强奶源基地的奶牛良种繁育、疫病防治、标准化饲养、机械化榨奶、草原改良、人工种草、青贮生产、饲料加工以及先进实用技术的研究和推广", .require⟩
theorem cases_0256bb63654b_18 : Cases norm_0256bb63654b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当根据本行政区域内奶业发展实际，对奶站的设置进行科学规划和合理布局。 -/
def norm_0256bb63654b_23 : Norm := ⟨"各级人民政府", "根据本行政区域内奶业发展实际，对奶站的设置进行科学规划和合理布局", .require⟩
theorem cases_0256bb63654b_23 : Cases norm_0256bb63654b_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强本行政区域内生牛奶质量检验机构建设。 -/
def norm_0256bb63654b_32 : Norm := ⟨"县级以上人民政府", "加强本行政区域内生牛奶质量检验机构建设", .require⟩
theorem cases_0256bb63654b_32 : Cases norm_0256bb63654b_32 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
-/
/- 原文节选　第四条　学校应当推广和使用普通话。 -/
def norm_32b7abce4e02_4 : Norm := ⟨"学校", "推广和使用普通话", .require⟩
theorem cases_32b7abce4e02_4 : Cases norm_32b7abce4e02_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当合理设置小学、初级中等学校，方便儿童、少年就近入学，并为盲、聋哑、弱智和其他残疾儿童、少年举办特殊教育学校或班。 -/
def norm_32b7abce4e02_24 : Norm := ⟨"各级人民政府", "合理设置小学、初级中等学校，方便儿童、少年就近入学，并为盲、聋哑、弱智和其他残疾儿童、少年举办特殊教育学校或班", .require⟩
theorem cases_32b7abce4e02_24 : Cases norm_32b7abce4e02_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得侵占、克扣、挪用义务教育经费。 -/
def norm_32b7abce4e02_36 : Norm := ⟨"任何单位和个人", "侵占、克扣、挪用义务教育经费", .forbid⟩
theorem cases_32b7abce4e02_36 : Cases norm_32b7abce4e02_36 .opposed .aligned := prohibition _ _

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
-/
/- 原文节选　第六条　各级人民政府和同级军事机关应当根据国家规定的城市防护类别和标准，实行分类防护，在本行政区域内确定防护重点和重要经济目标，制定战时防护隐蔽措施和应急抢修方案。 -/
def norm_93bd5f27463b_6 : Norm := ⟨"各级人民政府和同级军事机关", "根据国家规定的城市防护类别和标准，实行分类防护，在本行政区域内确定防护重点和重要经济目标，制定战时防护隐蔽措施和应急抢修方案", .require⟩
theorem cases_93bd5f27463b_6 : Cases norm_93bd5f27463b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当将人民防空建设纳入国民经济和社会发展计划。 -/
def norm_93bd5f27463b_8 : Norm := ⟨"县级以上人民政府", "将人民防空建设纳入国民经济和社会发展计划", .require⟩
theorem cases_93bd5f27463b_8 : Cases norm_93bd5f27463b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当依法保障人民防空通信、警报的畅通。 -/
def norm_93bd5f27463b_18 : Norm := ⟨"各级人民政府", "依法保障人民防空通信、警报的畅通", .require⟩
theorem cases_93bd5f27463b_18 : Cases norm_93bd5f27463b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当组织人民防空通信、警报建设规划的实施。 -/
def norm_93bd5f27463b_20 : Norm := ⟨"各级人民政府", "组织人民防空通信、警报建设规划的实施", .require⟩
theorem cases_93bd5f27463b_20 : Cases norm_93bd5f27463b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当根据城市人民防空疏散计划，组织有关部门、单位和预定疏散地区，加强疏散地域建设，为战时城市疏散人口的安置和物资储运、供应做必要的准备。 -/
def norm_93bd5f27463b_22 : Norm := ⟨"县级以上人民政府", "根据城市人民防空疏散计划，组织有关部门、单位和预定疏散地区，加强疏散地域建设，为战时城市疏散人口的安置和物资储运、供应做必要的准备", .require⟩
theorem cases_93bd5f27463b_22 : Cases norm_93bd5f27463b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当组织建设后方基地和战备仓库，战时为城市防空袭服务。 -/
def norm_93bd5f27463b_23 : Norm := ⟨"县级以上人民政府", "组织建设后方基地和战备仓库，战时为城市防空袭服务", .require⟩
theorem cases_93bd5f27463b_23 : Cases norm_93bd5f27463b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级教育行政主管部门和各类学校应当安排人民防空教育内容，制定教育计划，并负责组织实施;国家机关、社会团体、企事业单位人员和其他人员，由所在单位和城乡基层人民政府按照国家人民防空教育计划和规定教育内容组织实施;各级人民防空主管部门依法进行监督检查。 -/
def norm_93bd5f27463b_25 : Norm := ⟨"各级教育行政主管部门和各类学校", "安排人民防空教育内容，制定教育计划，并负责组织实施;国家机关、社会团体、企事业单位人员和其他人员，由所在单位和城乡基层人民政府按照国家人民防空教育计划和规定教育内容组织实施;各级人民防空主管部门依法进行监督检查", .require⟩
theorem cases_93bd5f27463b_25 : Cases norm_93bd5f27463b_25 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
-/
/- 原文节选　第三条　各级人民政府应当支持和保护捐赠活动，指导和扶持受赠人发展公益事业。 -/
def norm_7cfc5bd2fa3b_3 : Norm := ⟨"各级人民政府", "支持和保护捐赠活动，指导和扶持受赠人发展公益事业", .require⟩
theorem cases_7cfc5bd2fa3b_3 : Cases norm_7cfc5bd2fa3b_3 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
-/
/- 原文节选　第六条　各级人民政府应当采取措施，提高教师的社会地位，改善教师的生活待遇。 -/
def norm_34ed1c097421_6 : Norm := ⟨"各级人民政府", "采取措施，提高教师的社会地位，改善教师的生活待遇", .require⟩
theorem cases_34ed1c097421_6 : Cases norm_34ed1c097421_6 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
-/
/- 原文节选　第二十一条　任何组织和个人不得侵占和挪用红十字会的经费和财产以及募捐、捐赠的财物。 -/
def norm_bc1c7fcb64f3_21 : Norm := ⟨"任何组织和个人", "侵占和挪用红十字会的经费和财产以及募捐、捐赠的财物", .forbid⟩
theorem cases_bc1c7fcb64f3_21 : Cases norm_bc1c7fcb64f3_21 .opposed .aligned := prohibition _ _

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
-/
/- 原文节选　第七条　审计机关和审计人员应当接受社会监督。 -/
def norm_b8b5bce993c6_7 : Norm := ⟨"审计机关和审计人员", "接受社会监督", .require⟩
theorem cases_b8b5bce993c6_7 : Cases norm_b8b5bce993c6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府应当每年向本级人民代表大会常务员委会提出审计机关对预算执行和其他财政收支的审计工作报告。 -/
def norm_b8b5bce993c6_8 : Norm := ⟨"县级以上地方人民政府", "每年向本级人民代表大会常务员委会提出审计机关对预算执行和其他财政收支的审计工作报告", .require⟩
theorem cases_b8b5bce993c6_8 : Cases norm_b8b5bce993c6_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　审计机关应当在实施审计3日前，向被审计单位送达审计通知书。 -/
def norm_b8b5bce993c6_38 : Norm := ⟨"审计机关", "在实施审计3日前，向被审计单位送达审计通知书", .require⟩
theorem cases_b8b5bce993c6_38 : Cases norm_b8b5bce993c6_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　审计机关应当自收到审计报告之日起30日内，将审计意见书、审计决定书、审计建议书、协助执行审计决定通知书审计文书送达被审计单位和有关部门、单位，并取得送达回执。 -/
def norm_b8b5bce993c6_44 : Norm := ⟨"审计机关", "自收到审计报告之日起30日内，将审计意见书、审计决定书、审计建议书、协助执行审计决定通知书审计文书送达被审计单位和有关部门、单位，并取得送达回执", .require⟩
theorem cases_b8b5bce993c6_44 : Cases norm_b8b5bce993c6_44 .aligned .opposed := obligation _ _

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
-/
/- 原文节选　第六条　各级人民政府应当将未成年人保护工作纳入国民经济和社会发展规划以及年度计划，相关经费纳入本级政府预算。 -/
def norm_8e306630cda0_6 : Norm := ⟨"各级人民政府", "将未成年人保护工作纳入国民经济和社会发展规划以及年度计划，相关经费纳入本级政府预算", .require⟩
theorem cases_8e306630cda0_6 : Cases norm_8e306630cda0_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当配备专职或者兼职的法制副校长或者法制辅导员开展法制教育，并保证课时。 -/
def norm_8e306630cda0_20 : Norm := ⟨"学校", "配备专职或者兼职的法制副校长或者法制辅导员开展法制教育，并保证课时", .require⟩
theorem cases_8e306630cda0_20 : Cases norm_8e306630cda0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当定期组织未成年学生进行体检，及时了解其身体健康状况。 -/
def norm_8e306630cda0_21 : Norm := ⟨"学校", "定期组织未成年学生进行体检，及时了解其身体健康状况", .require⟩
theorem cases_8e306630cda0_21 : Cases norm_8e306630cda0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当举办各种有益于未成年学生的文体娱乐和公益活动，培养未成年学生的良好道德品质。 -/
def norm_8e306630cda0_25 : Norm := ⟨"学校", "举办各种有益于未成年学生的文体娱乐和公益活动，培养未成年学生的良好道德品质", .require⟩
theorem cases_8e306630cda0_25 : Cases norm_8e306630cda0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校不得出租、出借校园内的场地、房屋。 -/
def norm_8e306630cda0_29 : Norm := ⟨"学校", "出租、出借校园内的场地、房屋", .forbid⟩
theorem cases_8e306630cda0_29 : Cases norm_8e306630cda0_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　各级人民政府应当对用于未成年人的食品、药品、玩具、用具和游乐设施等的生产、销售及游乐设施的使用加强监管，保证未成年人安全和健康。 -/
def norm_8e306630cda0_35 : Norm := ⟨"各级人民政府", "对用于未成年人的食品、药品、玩具、用具和游乐设施等的生产、销售及游乐设施的使用加强监管，保证未成年人安全和健康", .require⟩
theorem cases_8e306630cda0_35 : Cases norm_8e306630cda0_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当鼓励和支持文学、艺术、科技工作者及公民，创作或者提供有益于未成年人健康成长的作品。 -/
def norm_8e306630cda0_36 : Norm := ⟨"各级人民政府", "鼓励和支持文学、艺术、科技工作者及公民，创作或者提供有益于未成年人健康成长的作品", .require⟩
theorem cases_8e306630cda0_36 : Cases norm_8e306630cda0_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　任何单位和个人不得在学校、幼儿园、托儿所周边排放影响未成年人学习、休息的噪声。 -/
def norm_8e306630cda0_42 : Norm := ⟨"任何单位和个人", "在学校、幼儿园、托儿所周边排放影响未成年人学习、休息的噪声", .forbid⟩
theorem cases_8e306630cda0_42 : Cases norm_8e306630cda0_42 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　任何单位和个人不得在学校周边五十米范围内向未成年学生流动销售商品。 -/
def norm_8e306630cda0_43 : Norm := ⟨"任何单位和个人", "在学校周边五十米范围内向未成年学生流动销售商品", .forbid⟩
theorem cases_8e306630cda0_43 : Cases norm_8e306630cda0_43 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　各级人民政府应当把建立和完善未成年人活动场所和设施纳入经济和社会发展规划，并每年拨出适当经费用于重点场所的新建、改建和扩建。 -/
def norm_8e306630cda0_47 : Norm := ⟨"各级人民政府", "把建立和完善未成年人活动场所和设施纳入经济和社会发展规划，并每年拨出适当经费用于重点场所的新建、改建和扩建", .require⟩
theorem cases_8e306630cda0_47 : Cases norm_8e306630cda0_47 .aligned .opposed := obligation _ _

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
-/
/- 原文节选　第六条　县级以上人民政府应当统筹规划、合理确定和调整各级各类民族教育的学校布局、发展规模、教育结构和办学形式，提高教育质量和办学效益。 -/
def norm_a82d1d841bfd_6 : Norm := ⟨"县级以上人民政府", "统筹规划、合理确定和调整各级各类民族教育的学校布局、发展规模、教育结构和办学形式，提高教育质量和办学效益", .require⟩
theorem cases_a82d1d841bfd_6 : Cases norm_a82d1d841bfd_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当组织本地经济、教育较发达的地方，对少数民族教育开展多种形式的支援。 -/
def norm_a82d1d841bfd_7 : Norm := ⟨"各级人民政府", "组织本地经济、教育较发达的地方，对少数民族教育开展多种形式的支援", .require⟩
theorem cases_a82d1d841bfd_7 : Cases norm_a82d1d841bfd_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府教育行政部门应当加强对民族教育工作的领导，健全民族教育工作机构或者安排专兼职人员，负责民族教育工作。 -/
def norm_a82d1d841bfd_8 : Norm := ⟨"县级以上人民政府教育行政部门", "加强对民族教育工作的领导，健全民族教育工作机构或者安排专兼职人员，负责民族教育工作", .require⟩
theorem cases_a82d1d841bfd_8 : Cases norm_a82d1d841bfd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　民族学校应当推广使用普通话和规范汉字。 -/
def norm_a82d1d841bfd_13 : Norm := ⟨"民族学校", "推广使用普通话和规范汉字", .require⟩
theorem cases_a82d1d841bfd_13 : Cases norm_a82d1d841bfd_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府和有关部门应当采取具体措施，改善民族学校教师的工作条件和生活条件，稳定教师队伍。 -/
def norm_a82d1d841bfd_22 : Norm := ⟨"各级人民政府和有关部门", "采取具体措施，改善民族学校教师的工作条件和生活条件，稳定教师队伍", .require⟩
theorem cases_a82d1d841bfd_22 : Cases norm_a82d1d841bfd_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当按照规定，对少数民族学生给予助学金照顾，其标准由各地根据各民族学生实际情况自行制定，纳入当地财政预算。 -/
def norm_a82d1d841bfd_27 : Norm := ⟨"县级以上人民政府及其有关部门", "按照规定，对少数民族学生给予助学金照顾，其标准由各地根据各民族学生实际情况自行制定，纳入当地财政预算", .require⟩
theorem cases_a82d1d841bfd_27 : Cases norm_a82d1d841bfd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当发展少数民族职业教育，加强民族职业院校建设，依托职业学校举办民族班或者划定名额招生。 -/
def norm_a82d1d841bfd_28 : Norm := ⟨"县级以上人民政府", "发展少数民族职业教育，加强民族职业院校建设，依托职业学校举办民族班或者划定名额招生", .require⟩
theorem cases_a82d1d841bfd_28 : Cases norm_a82d1d841bfd_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当依托当地职业教育和成人教育资源开展少数民族成人教育。 -/
def norm_a82d1d841bfd_29 : Norm := ⟨"县级以上人民政府", "依托当地职业教育和成人教育资源开展少数民族成人教育", .require⟩
theorem cases_a82d1d841bfd_29 : Cases norm_a82d1d841bfd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府教育行政部门应当依照有关法律、法规，鼓励并支持社会力量举办各种形式的民族学校。 -/
def norm_a82d1d841bfd_30 : Norm := ⟨"县级以上人民政府教育行政部门", "依照有关法律、法规，鼓励并支持社会力量举办各种形式的民族学校", .require⟩
theorem cases_a82d1d841bfd_30 : Cases norm_a82d1d841bfd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强民族学校的民族文化教育基地建设。 -/
def norm_a82d1d841bfd_31 : Norm := ⟨"县级以上人民政府", "加强民族学校的民族文化教育基地建设", .require⟩
theorem cases_a82d1d841bfd_31 : Cases norm_a82d1d841bfd_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府及其有关部门应当重视和加强民族教育科学研究工作，推广教育科学研究成果和教育改革实验成果，为全省民族教育改革与发展服务。 -/
def norm_a82d1d841bfd_32 : Norm := ⟨"各级人民政府及其有关部门", "重视和加强民族教育科学研究工作，推广教育科学研究成果和教育改革实验成果，为全省民族教育改革与发展服务", .require⟩
theorem cases_a82d1d841bfd_32 : Cases norm_a82d1d841bfd_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府教育督导机构应当加强对民族教育的督导工作。 -/
def norm_a82d1d841bfd_33 : Norm := ⟨"县级以上人民政府教育督导机构", "加强对民族教育的督导工作", .require⟩
theorem cases_a82d1d841bfd_33 : Cases norm_a82d1d841bfd_33 .aligned .opposed := obligation _ _

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
-/
/- 原文节选　第六条　县级以上人民政府应当将气象灾害防御工作纳入本级人民政府的国民经济和社会发展计划，并建立健全气象灾害防御工作的组织、指挥、协调机制和应急预案。 -/
def norm_4d08e0b01843_6 : Norm := ⟨"县级以上人民政府", "将气象灾害防御工作纳入本级人民政府的国民经济和社会发展计划，并建立健全气象灾害防御工作的组织、指挥、协调机制和应急预案", .require⟩
theorem cases_4d08e0b01843_6 : Cases norm_4d08e0b01843_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当鼓励和支持气象灾害防御科学技术研究，推广先进的气象灾害防御技术。 -/
def norm_4d08e0b01843_7 : Norm := ⟨"县级以上人民政府", "鼓励和支持气象灾害防御科学技术研究，推广先进的气象灾害防御技术", .require⟩
theorem cases_4d08e0b01843_7 : Cases norm_4d08e0b01843_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织同级气象主管机构和其他有关部门编制本行政区域气象灾害防御规划。 -/
def norm_4d08e0b01843_8 : Norm := ⟨"县级以上人民政府", "组织同级气象主管机构和其他有关部门编制本行政区域气象灾害防御规划", .require⟩
theorem cases_4d08e0b01843_8 : Cases norm_4d08e0b01843_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上气象主管机构应当根据气象灾害防御规划，编制气象灾害防御系统实施方案，报同级人民政府批准后实施。 -/
def norm_4d08e0b01843_9 : Norm := ⟨"县级以上气象主管机构", "根据气象灾害防御规划，编制气象灾害防御系统实施方案，报同级人民政府批准后实施", .require⟩
theorem cases_4d08e0b01843_9 : Cases norm_4d08e0b01843_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据本地区气象灾害防御工作的需要，在人口密集区、经济开发区、学校、旅游名胜区、交通枢纽和灾害易发地区，建设或者利用现有的电子显示屏、语音传播等气象灾害预警信号播发设施。 -/
def norm_4d08e0b01843_10 : Norm := ⟨"县级以上人民政府", "根据本地区气象灾害防御工作的需要，在人口密集区、经济开发区、学校、旅游名胜区、交通枢纽和灾害易发地区，建设或者利用现有的电子显示屏、语音传播等气象灾害预警信号播发设施", .require⟩
theorem cases_4d08e0b01843_10 : Cases norm_4d08e0b01843_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上气象主管机构应当做好灾害性天气预报、警报以及旱涝趋势、农作物病虫鼠害发生趋势的气候预测，及时向当地人民政府报告，并通报相关防灾减灾机构和有关部门。 -/
def norm_4d08e0b01843_13 : Norm := ⟨"县级以上气象主管机构", "做好灾害性天气预报、警报以及旱涝趋势、农作物病虫鼠害发生趋势的气候预测，及时向当地人民政府报告，并通报相关防灾减灾机构和有关部门", .require⟩
theorem cases_4d08e0b01843_13 : Cases norm_4d08e0b01843_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上气象主管机构应当对城市规划、重大基础设施建设、公共工程建设、重点领域或者区域发展建设规划进行气候可行性论证，对气象灾害风险和对局部地区气候可能造成的影响作出评估。 -/
def norm_4d08e0b01843_19 : Norm := ⟨"县级以上气象主管机构", "对城市规划、重大基础设施建设、公共工程建设、重点领域或者区域发展建设规划进行气候可行性论证，对气象灾害风险和对局部地区气候可能造成的影响作出评估", .require⟩
theorem cases_4d08e0b01843_19 : Cases norm_4d08e0b01843_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上气象主管机构应当加强与周边地区及相邻省份对重大灾害性天气的联合监测、预警工作，及时提出气象灾害防御措施，为本级人民政府组织防御气象灾害提供决策依据。 -/
def norm_4d08e0b01843_20 : Norm := ⟨"县级以上气象主管机构", "加强与周边地区及相邻省份对重大灾害性天气的联合监测、预警工作，及时提出气象灾害防御措施，为本级人民政府组织防御气象灾害提供决策依据", .require⟩
theorem cases_4d08e0b01843_20 : Cases norm_4d08e0b01843_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当充分发挥人工影响天气在气象灾害防御中的作用，建立健全人工影响天气应急作业机制，并提供相应条件。 -/
def norm_4d08e0b01843_21 : Norm := ⟨"县级以上人民政府", "充分发挥人工影响天气在气象灾害防御中的作用，建立健全人工影响天气应急作业机制，并提供相应条件", .require⟩
theorem cases_4d08e0b01843_21 : Cases norm_4d08e0b01843_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当根据气象灾害防御规划，组织气象主管机构和其他有关部门制定气象灾害防御应急预案，建立由政府组织协调、各部门分工负责的气象灾害应急机制和预警应急系统。 -/
def norm_4d08e0b01843_23 : Norm := ⟨"县级以上人民政府", "根据气象灾害防御规划，组织气象主管机构和其他有关部门制定气象灾害防御应急预案，建立由政府组织协调、各部门分工负责的气象灾害应急机制和预警应急系统", .require⟩
theorem cases_4d08e0b01843_23 : Cases norm_4d08e0b01843_23 .aligned .opposed := obligation _ _

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当加强河道保护、治理和利用的宣传教育，普及河道管理法律、法规以及河道保护、治理和利用相关知识，弘扬水文化，增强全社会河湖保护意识，营造保护河湖的良好氛围。 -/
def norm_e30c4a30459d_8 : Norm := ⟨"各级人民政府及其有关部门", "加强河道保护、治理和利用的宣传教育，普及河道管理法律、法规以及河道保护、治理和利用相关知识，弘扬水文化，增强全社会河湖保护意识，营造保护河湖的良好氛围", .require⟩
theorem cases_e30c4a30459d_8 : Cases norm_e30c4a30459d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府水行政主管部门应当因地制宜采取措施加强河道滩地、堤防和河岸的水土保持工作，防止水土流失、河道淤积。 -/
def norm_e30c4a30459d_13 : Norm := ⟨"县级以上人民政府水行政主管部门", "因地制宜采取措施加强河道滩地、堤防和河岸的水土保持工作，防止水土流失、河道淤积", .require⟩
theorem cases_e30c4a30459d_13 : Cases norm_e30c4a30459d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府水行政主管部门应当在重要河湖和重要河段设立固定观测断面点位，对河道水深、水位、流量、流向、流速等情况进行定期观测分析和记载。 -/
def norm_e30c4a30459d_14 : Norm := ⟨"省人民政府水行政主管部门", "在重要河湖和重要河段设立固定观测断面点位，对河道水深、水位、流量、流向、流速等情况进行定期观测分析和记载", .require⟩
theorem cases_e30c4a30459d_14 : Cases norm_e30c4a30459d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当根据本行政区域河湖流域特点，系统推进河湖保护和治理，持续改善水环境、水生态，维护河湖生态系统完整性，加强河湖生态安全屏障建设。 -/
def norm_e30c4a30459d_17 : Norm := ⟨"各级人民政府", "根据本行政区域河湖流域特点，系统推进河湖保护和治理，持续改善水环境、水生态，维护河湖生态系统完整性，加强河湖生态安全屏障建设", .require⟩
theorem cases_e30c4a30459d_17 : Cases norm_e30c4a30459d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当科学制定河道治理计划，统筹水资源、水环境、水生态治理，明确各方责任分工，合理安排河道整治投入。 -/
def norm_e30c4a30459d_20 : Norm := ⟨"县级以上人民政府", "科学制定河道治理计划，统筹水资源、水环境、水生态治理，明确各方责任分工，合理安排河道整治投入", .require⟩
theorem cases_e30c4a30459d_20 : Cases norm_e30c4a30459d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府水行政主管部门应当按照国家和省有关规定编制河道采砂规划、划定河道禁采区和规定禁采期。 -/
def norm_e30c4a30459d_29 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照国家和省有关规定编制河道采砂规划、划定河道禁采区和规定禁采期", .require⟩
theorem cases_e30c4a30459d_29 : Cases norm_e30c4a30459d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　采砂权人应当按照许可的开采范围、数量、期限、深度、方式、弃料处理等要求进行作业，服从防洪调度，保证行洪安全和通航安全。 -/
def norm_e30c4a30459d_30 : Norm := ⟨"采砂权人", "按照许可的开采范围、数量、期限、深度、方式、弃料处理等要求进行作业，服从防洪调度，保证行洪安全和通航安全", .require⟩
theorem cases_e30c4a30459d_30 : Cases norm_e30c4a30459d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府水行政主管部门应当按照职责权限加强河道管理执法和常态化执法巡查，受理举报、投诉，依法查处各类河道违法行为。 -/
def norm_e30c4a30459d_32 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照职责权限加强河道管理执法和常态化执法巡查，受理举报、投诉，依法查处各类河道违法行为", .require⟩
theorem cases_e30c4a30459d_32 : Cases norm_e30c4a30459d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府水行政主管部门应当按照公布的河道管理范围，设置标识河道管理范围的界桩和公告牌，并负责日常管理。 -/
def norm_e30c4a30459d_34 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照公布的河道管理范围，设置标识河道管理范围的界桩和公告牌，并负责日常管理", .require⟩
theorem cases_e30c4a30459d_34 : Cases norm_e30c4a30459d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立水行政主管部门和公安、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、应急管理、林业和草原等部门参与的联合执法机制，建立健全部门会商、信息共享、联合调查以及行政执法与刑事司法衔接等工作机制，加大河道保护监管力度。 -/
def norm_e30c4a30459d_35 : Norm := ⟨"县级以上人民政府", "建立水行政主管部门和公安、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、应急管理、林业和草原等部门参与的联合执法机制，建立健全部门会商、信息共享、联合调查以及行政执法与刑事司法衔接等工作机制，加大河道保护监管力度", .require⟩
theorem cases_e30c4a30459d_35 : Cases norm_e30c4a30459d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府水行政主管部门应当按照国家有关规定建立全省河道管理数据信息系统。 -/
def norm_e30c4a30459d_38 : Norm := ⟨"省人民政府水行政主管部门", "按照国家有关规定建立全省河道管理数据信息系统", .require⟩
theorem cases_e30c4a30459d_38 : Cases norm_e30c4a30459d_38 .aligned .opposed := obligation _ _

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
-/
/- 原文节选　第三条　各级人民政府应当加强对测绘地理信息工作的领导，维护地理信息安全，推进测绘成果应用，促进地理信息资源共建共享和社会化服务，推动地理信息产业发展。 -/
def norm_e6885318f8d5_3 : Norm := ⟨"各级人民政府", "加强对测绘地理信息工作的领导，维护地理信息安全，推进测绘成果应用，促进地理信息资源共建共享和社会化服务，推动地理信息产业发展", .require⟩
theorem cases_e6885318f8d5_3 : Cases norm_e6885318f8d5_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当鼓励和支持测绘地理信息科学技术的创新和进步。 -/
def norm_e6885318f8d5_5 : Norm := ⟨"县级以上人民政府", "鼓励和支持测绘地理信息科学技术的创新和进步", .require⟩
theorem cases_e6885318f8d5_5 : Cases norm_e6885318f8d5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府和有关部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识。 -/
def norm_e6885318f8d5_6 : Norm := ⟨"各级人民政府和有关部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识", .require⟩
theorem cases_e6885318f8d5_6 : Cases norm_e6885318f8d5_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务，按照有关规定推进卫星导航系统规模应用。 -/
def norm_e6885318f8d5_8 : Norm := ⟨"省人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务，按照有关规定推进卫星导航系统规模应用", .require⟩
theorem cases_e6885318f8d5_8 : Cases norm_e6885318f8d5_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府测绘地理信息主管部门应当按照规定检查、维护永久性测量标志。 -/
def norm_e6885318f8d5_9 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "按照规定检查、维护永久性测量标志", .require⟩
theorem cases_e6885318f8d5_9 : Cases norm_e6885318f8d5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府测绘地理信息主管部门应当加强地理空间大数据建设，推动地理空间数据库与其他基础数据库的联动，持续更新和优化基础地理信息数据，构建全省统一的时空基底和地理信息服务体系。 -/
def norm_e6885318f8d5_10 : Norm := ⟨"省人民政府测绘地理信息主管部门", "加强地理空间大数据建设，推动地理空间数据库与其他基础数据库的联动，持续更新和优化基础地理信息数据，构建全省统一的时空基底和地理信息服务体系", .require⟩
theorem cases_e6885318f8d5_10 : Cases norm_e6885318f8d5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府测绘地理信息主管部门应当及时获取、处理、更新基础地理信息数据，通过地理信息公共服务平台向社会提供地理信息公共服务，实现地理信息数据开放共享。 -/
def norm_e6885318f8d5_11 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "及时获取、处理、更新基础地理信息数据，通过地理信息公共服务平台向社会提供地理信息公共服务，实现地理信息数据开放共享", .require⟩
theorem cases_e6885318f8d5_11 : Cases norm_e6885318f8d5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府测绘地理信息主管部门应当及时收集行政区域界线、地名、水系、交通、居民点、植被等地理信息的变化情况，定期更新基础测绘成果。 -/
def norm_e6885318f8d5_17 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "及时收集行政区域界线、地名、水系、交通、居民点、植被等地理信息的变化情况，定期更新基础测绘成果", .require⟩
theorem cases_e6885318f8d5_17 : Cases norm_e6885318f8d5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府测绘地理信息主管部门应当建立健全应急测绘保障机制，根据突发事件应对工作需要，及时提供地图、基础地理信息数据等测绘成果，做好遥感监测、导航定位等应急测绘保障工作。 -/
def norm_e6885318f8d5_19 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立健全应急测绘保障机制，根据突发事件应对工作需要，及时提供地图、基础地理信息数据等测绘成果，做好遥感监测、导航定位等应急测绘保障工作", .require⟩
theorem cases_e6885318f8d5_19 : Cases norm_e6885318f8d5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府测绘地理信息主管部门应当加强对测绘成果质量的监督管理，具体管理办法由省人民政府测绘地理信息主管部门制定。 -/
def norm_e6885318f8d5_22 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加强对测绘成果质量的监督管理，具体管理办法由省人民政府测绘地理信息主管部门制定", .require⟩
theorem cases_e6885318f8d5_22 : Cases norm_e6885318f8d5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强自然资源、住房城乡建设、交通运输、能源、水利、农业农村、民政等行业地理信息数据的共享与利用，加强航空航天遥感数据统筹共享，丰富测绘地理信息数据资源。 -/
def norm_e6885318f8d5_23 : Norm := ⟨"县级以上人民政府", "加强自然资源、住房城乡建设、交通运输、能源、水利、农业农村、民政等行业地理信息数据的共享与利用，加强航空航天遥感数据统筹共享，丰富测绘地理信息数据资源", .require⟩
theorem cases_e6885318f8d5_23 : Cases norm_e6885318f8d5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府测绘地理信息主管部门应当依法落实测绘地理信息数据产权归属认定、市场交易、权益分配、利益保护制度，提升数据安全治理能力，规范测绘地理信息数据管理、流通和使用，推进测绘地理信息数据要素市场化配置。 -/
def norm_e6885318f8d5_25 : Norm := ⟨"省人民政府测绘地理信息主管部门", "依法落实测绘地理信息数据产权归属认定、市场交易、权益分配、利益保护制度，提升数据安全治理能力，规范测绘地理信息数据管理、流通和使用，推进测绘地理信息数据要素市场化配置", .require⟩
theorem cases_e6885318f8d5_25 : Cases norm_e6885318f8d5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府测绘地理信息主管部门应当推动地理信息服务转型，提升地理信息公共服务能力。 -/
def norm_e6885318f8d5_26 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "推动地理信息服务转型，提升地理信息公共服务能力", .require⟩
theorem cases_e6885318f8d5_26 : Cases norm_e6885318f8d5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当推动地理信息产业结构调整和优化升级，支持开发各类地理信息产品，提高产品质量，推广使用安全可信的地理信息技术和设备，促进测绘地理信息产业发展。 -/
def norm_e6885318f8d5_27 : Norm := ⟨"县级以上人民政府", "推动地理信息产业结构调整和优化升级，支持开发各类地理信息产品，提高产品质量，推广使用安全可信的地理信息技术和设备，促进测绘地理信息产业发展", .require⟩
theorem cases_e6885318f8d5_27 : Cases norm_e6885318f8d5_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府测绘地理信息主管部门应当加强对测绘地理信息活动的监督管理，依法履行监督检查职责，并向社会公布监督检查结果。 -/
def norm_e6885318f8d5_33 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加强对测绘地理信息活动的监督管理，依法履行监督检查职责，并向社会公布监督检查结果", .require⟩
theorem cases_e6885318f8d5_33 : Cases norm_e6885318f8d5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　测绘单位应当在测绘地理信息项目实施前，通过测绘地理信息项目管理系统向测绘地理信息主管部门报送项目合同或者委托书。 -/
def norm_e6885318f8d5_36 : Norm := ⟨"测绘单位", "在测绘地理信息项目实施前，通过测绘地理信息项目管理系统向测绘地理信息主管部门报送项目合同或者委托书", .require⟩
theorem cases_e6885318f8d5_36 : Cases norm_e6885318f8d5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府测绘地理信息主管部门应当对测绘单位实行信用管理，依法公示测绘单位信用信息，促进测绘单位诚信自律。 -/
def norm_e6885318f8d5_39 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "对测绘单位实行信用管理，依法公示测绘单位信用信息，促进测绘单位诚信自律", .require⟩
theorem cases_e6885318f8d5_39 : Cases norm_e6885318f8d5_39 .aligned .opposed := obligation _ _

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
-/
/- 原文节选　第四条　政府各有关行政主管部门应当依照国家法律法规，加强爱国卫生工作的行政管理和行政执法活动。 -/
def norm_7ef417de5629_4 : Norm := ⟨"政府各有关行政主管部门", "依照国家法律法规，加强爱国卫生工作的行政管理和行政执法活动", .require⟩
theorem cases_7ef417de5629_4 : Cases norm_7ef417de5629_4 .aligned .opposed := obligation _ _

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
-/
/- 原文节选　第五条　各级人民政府应当将献血工作作为精神文明建设的重要内容之一，纳入领导工作日程，采取措施广泛宣传无偿献血意义，普及血液和献血的科学知识，开展预防和控制经血液途径传播疾病的教育。 -/
def norm_0bad8bc0616e_5 : Norm := ⟨"各级人民政府", "将献血工作作为精神文明建设的重要内容之一，纳入领导工作日程，采取措施广泛宣传无偿献血意义，普及血液和献血的科学知识，开展预防和控制经血液途径传播疾病的教育", .require⟩
theorem cases_0bad8bc0616e_5 : Cases norm_0bad8bc0616e_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采供血机构应当对献血的公民发给《无偿献血证》。 -/
def norm_0bad8bc0616e_17 : Norm := ⟨"采供血机构", "对献血的公民发给《无偿献血证》", .require⟩
theorem cases_0bad8bc0616e_17 : Cases norm_0bad8bc0616e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　采供血机构应当在采血前对献血公民进行必要的免费健康检查。 -/
def norm_0bad8bc0616e_18 : Norm := ⟨"采供血机构", "在采血前对献血公民进行必要的免费健康检查", .require⟩
theorem cases_0bad8bc0616e_18 : Cases norm_0bad8bc0616e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　采供血机构应当在交通便利、人流集中的街区设立与用血量相适应的流动采血车或固定采血点，为献血者服务。 -/
def norm_0bad8bc0616e_27 : Norm := ⟨"采供血机构", "在交通便利、人流集中的街区设立与用血量相适应的流动采血车或固定采血点，为献血者服务", .require⟩
theorem cases_0bad8bc0616e_27 : Cases norm_0bad8bc0616e_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　医疗机构应当制定患者自身输血规范，确保采血、储血、输血过程中的安全。 -/
def norm_0bad8bc0616e_36 : Norm := ⟨"医疗机构", "制定患者自身输血规范，确保采血、储血、输血过程中的安全", .require⟩
theorem cases_0bad8bc0616e_36 : Cases norm_0bad8bc0616e_36 .aligned .opposed := obligation _ _

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
-/
/- 原文节选　第三条　各级人民政府应当动员和组织社会各方面力量，齐抓共管，运用政治、法律、行政、经济、文化、教育等多种手段，打击、预防和减少违法犯罪，维护社会治安秩序，保障社会和谐稳定。 -/
def norm_ee201675896d_3 : Norm := ⟨"各级人民政府", "动员和组织社会各方面力量，齐抓共管，运用政治、法律、行政、经济、文化、教育等多种手段，打击、预防和减少违法犯罪，维护社会治安秩序，保障社会和谐稳定", .require⟩
theorem cases_ee201675896d_3 : Cases norm_ee201675896d_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当把社会治安综合治理工作纳入经济社会发展总体规划和年度工作计划，提供人力、物力、财力保障，落实社会治安综合治理责任制。 -/
def norm_ee201675896d_5 : Norm := ⟨"各级人民政府", "把社会治安综合治理工作纳入经济社会发展总体规划和年度工作计划，提供人力、物力、财力保障，落实社会治安综合治理责任制", .require⟩
theorem cases_ee201675896d_5 : Cases norm_ee201675896d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强社会治安防控体系的法治化、社会化、信息化建设，完善必要的硬件设施，构建立体化社会治安防控网。 -/
def norm_ee201675896d_6 : Norm := ⟨"各级人民政府", "加强社会治安防控体系的法治化、社会化、信息化建设，完善必要的硬件设施，构建立体化社会治安防控网", .require⟩
theorem cases_ee201675896d_6 : Cases norm_ee201675896d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　检察机关应当加强法律监督，依法打击各种刑事犯罪活动，注意发现和化解社会矛盾，结合案件办理提出加强治安防范工作的检察建议。 -/
def norm_ee201675896d_14 : Norm := ⟨"检察机关", "加强法律监督，依法打击各种刑事犯罪活动，注意发现和化解社会矛盾，结合案件办理提出加强治安防范工作的检察建议", .require⟩
theorem cases_ee201675896d_14 : Cases norm_ee201675896d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当在依法查处、严厉打击各种违法犯罪活动，会同有关部门整治突出治安问题，治理治安薄弱环节，创新社会治安防控体系建设，加强对常住人口、流动人口的服务和治安管理工作，加强群防群治队伍建设，落实防控措施，组织指导治安防范和平安建设工作。 -/
def norm_ee201675896d_15 : Norm := ⟨"公安机关", "在依法查处、严厉打击各种违法犯罪活动，会同有关部门整治突出治安问题，治理治安薄弱环节，创新社会治安防控体系建设，加强对常住人口、流动人口的服务和治安管理工作，加强群防群治队伍建设，落实防控措施，组织指导治安防范和平安建设工作", .require⟩
theorem cases_ee201675896d_15 : Cases norm_ee201675896d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　国家安全机关应当严密防范和严厉打击危害国家安全的违法犯罪活动，依法开展反间防谍工作，加强国家安全宣传教育，动员和组织人民群众参与维护国家安全。 -/
def norm_ee201675896d_17 : Norm := ⟨"国家安全机关", "严密防范和严厉打击危害国家安全的违法犯罪活动，依法开展反间防谍工作，加强国家安全宣传教育，动员和组织人民群众参与维护国家安全", .require⟩
theorem cases_ee201675896d_17 : Cases norm_ee201675896d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育行政部门应当把思想品德教育和法制教育列入各类学校教学内容，推动建立学校管理规范，建立健全家庭、社会、学校教育相互配合的工作机制，共同做好青少年学生的管理教育工作。 -/
def norm_ee201675896d_22 : Norm := ⟨"教育行政部门", "把思想品德教育和法制教育列入各类学校教学内容，推动建立学校管理规范，建立健全家庭、社会、学校教育相互配合的工作机制，共同做好青少年学生的管理教育工作", .require⟩
theorem cases_ee201675896d_22 : Cases norm_ee201675896d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　食品药品监督管理部门应当加强食品安全、药品、医疗器械、化妆品监督管理工作，依法治理危害食品、药品、化妆品、保健食品和医疗器械安全等问题。 -/
def norm_ee201675896d_26 : Norm := ⟨"食品药品监督管理部门", "加强食品安全、药品、医疗器械、化妆品监督管理工作，依法治理危害食品、药品、化妆品、保健食品和医疗器械安全等问题", .require⟩
theorem cases_ee201675896d_26 : Cases norm_ee201675896d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　安全生产监督管理部门应当依法行使安全生产监督管理职责，定期分析安全生产形势，依法治理影响安全生产问题，预防和减少生产安全事故的发生。 -/
def norm_ee201675896d_31 : Norm := ⟨"安全生产监督管理部门", "依法行使安全生产监督管理职责，定期分析安全生产形势，依法治理影响安全生产问题，预防和减少生产安全事故的发生", .require⟩
theorem cases_ee201675896d_31 : Cases norm_ee201675896d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　环境保护部门应当加强环境保护执法监管力度，依法治理损害生态环境问题，及时协调、处理涉及环境污染的信访事项。 -/
def norm_ee201675896d_32 : Norm := ⟨"环境保护部门", "加强环境保护执法监管力度，依法治理损害生态环境问题，及时协调、处理涉及环境污染的信访事项", .require⟩
theorem cases_ee201675896d_32 : Cases norm_ee201675896d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　工会组织应当做好职工内部矛盾的疏导和劳动争议的调解工作，配合落实安全保卫责任制，依法维护职工的合法权益，保障职工队伍的安全稳定。 -/
def norm_ee201675896d_34 : Norm := ⟨"工会组织", "做好职工内部矛盾的疏导和劳动争议的调解工作，配合落实安全保卫责任制，依法维护职工的合法权益，保障职工队伍的安全稳定", .require⟩
theorem cases_ee201675896d_34 : Cases norm_ee201675896d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　共青团组织应当做好违法青少年的教育、感化、挽救工作，维护未成年人的合法权益，预防和减少青少年违法犯罪。 -/
def norm_ee201675896d_35 : Norm := ⟨"共青团组织", "做好违法青少年的教育、感化、挽救工作，维护未成年人的合法权益，预防和减少青少年违法犯罪", .require⟩
theorem cases_ee201675896d_35 : Cases norm_ee201675896d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　妇联组织应当依法维护妇女儿童合法权益，主动参与调解、疏导婚姻家庭纠纷，推进平安家庭创建工作，配合有关部门做好对拐卖和性侵妇女儿童、卖淫等违法犯罪行为的预防和治理工作。 -/
def norm_ee201675896d_36 : Norm := ⟨"妇联组织", "依法维护妇女儿童合法权益，主动参与调解、疏导婚姻家庭纠纷，推进平安家庭创建工作，配合有关部门做好对拐卖和性侵妇女儿童、卖淫等违法犯罪行为的预防和治理工作", .require⟩
theorem cases_ee201675896d_36 : Cases norm_ee201675896d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　老龄工作机构应当依法维护老年人的合法权益，对虐待、遗弃老人的违法犯罪行为配合有关部门做好预防和处理工作。 -/
def norm_ee201675896d_37 : Norm := ⟨"老龄工作机构", "依法维护老年人的合法权益，对虐待、遗弃老人的违法犯罪行为配合有关部门做好预防和处理工作", .require⟩
theorem cases_ee201675896d_37 : Cases norm_ee201675896d_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　残疾人工作机构应当依法维护残疾人的合法权益，教育残疾人自尊、自信、自强和自立，对侵害残疾人的违法犯罪行为做好预防和配合有关部门进行处理工作。 -/
def norm_ee201675896d_38 : Norm := ⟨"残疾人工作机构", "依法维护残疾人的合法权益，教育残疾人自尊、自信、自强和自立，对侵害残疾人的违法犯罪行为做好预防和配合有关部门进行处理工作", .require⟩
theorem cases_ee201675896d_38 : Cases norm_ee201675896d_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　企业事业单位及其他组织应当按照所在地社会治安综合治理委员会的指导，参加本地区社会治安综合治理工作，落实本单位社会治安综合治理目标管理责任制。 -/
def norm_ee201675896d_39 : Norm := ⟨"企业事业单位及其他组织", "按照所在地社会治安综合治理委员会的指导，参加本地区社会治安综合治理工作，落实本单位社会治安综合治理目标管理责任制", .require⟩
theorem cases_ee201675896d_39 : Cases norm_ee201675896d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　物业服务企业应当协助公安机关等有关部门维护其服务区域的治安秩序，并依照物业服务合同履行维护公共秩序的职责。 -/
def norm_ee201675896d_41 : Norm := ⟨"物业服务企业", "协助公安机关等有关部门维护其服务区域的治安秩序，并依照物业服务合同履行维护公共秩序的职责", .require⟩
theorem cases_ee201675896d_41 : Cases norm_ee201675896d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　警务辅助人员应当在本单位的组织指导下，参与对各种违法犯罪活动的预防和治理工作。 -/
def norm_ee201675896d_43 : Norm := ⟨"警务辅助人员", "在本单位的组织指导下，参与对各种违法犯罪活动的预防和治理工作", .require⟩
theorem cases_ee201675896d_43 : Cases norm_ee201675896d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各类保安组织应当接受公安机关的指导和管理，完善岗位职责要求，加强技能培训，协助维护社会治安秩序。 -/
def norm_ee201675896d_44 : Norm := ⟨"各类保安组织", "接受公安机关的指导和管理，完善岗位职责要求，加强技能培训，协助维护社会治安秩序", .require⟩
theorem cases_ee201675896d_44 : Cases norm_ee201675896d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府或社会治安综合治理委员会应当对社会治安综合治理和平安建设工作做出突出贡献的单位、组织和个人，进行表彰和奖励。 -/
def norm_ee201675896d_48 : Norm := ⟨"县级以上人民政府或社会治安综合治理委员会", "对社会治安综合治理和平安建设工作做出突出贡献的单位、组织和个人，进行表彰和奖励", .require⟩
theorem cases_ee201675896d_48 : Cases norm_ee201675896d_48 .aligned .opposed := obligation _ _

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
-/
/- 原文节选　第十四条　科协所属学会办事机构所在单位应当为学会开展工作提供活动经费、工作人员、办公场所及设备等必要条件，并保持办事机构的独立建制和专兼职工作人员的相对稳定;支持学会的经营活动，并对学会的经营活动和财务管理进行监督、检查和审计。 -/
def norm_c65493e8105c_14 : Norm := ⟨"科协所属学会办事机构所在单位", "为学会开展工作提供活动经费、工作人员、办公场所及设备等必要条件，并保持办事机构的独立建制和专兼职工作人员的相对稳定;支持学会的经营活动，并对学会的经营活动和财务管理进行监督、检查和审计", .require⟩
theorem cases_c65493e8105c_14 : Cases norm_c65493e8105c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当将科协的行政费、事业费列入财政预算。 -/
def norm_c65493e8105c_19 : Norm := ⟨"各级人民政府", "将科协的行政费、事业费列入财政预算", .require⟩
theorem cases_c65493e8105c_19 : Cases norm_c65493e8105c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当鼓励和支持科协发挥自身优势，兴办与其宗旨相符的企业事业，开展合法的有偿服务活动;鼓励和支持科协建立学术交流、科学技术普及和奖励基金。 -/
def norm_c65493e8105c_21 : Norm := ⟨"各级人民政府", "鼓励和支持科协发挥自身优势，兴办与其宗旨相符的企业事业，开展合法的有偿服务活动;鼓励和支持科协建立学术交流、科学技术普及和奖励基金", .require⟩
theorem cases_c65493e8105c_21 : Cases norm_c65493e8105c_21 .aligned .opposed := obligation _ _

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
-/
/- 原文节选　第六条　县级以上人民政府应当加强对科普工作的领导，将科普工作作为社会主义物质文明、政治文明和精神文明的重要组成部分，将科普事业纳入本地区国民经济、社会发展计划和科学技术发展规划，作为创建文明单位的考核内容。 -/
def norm_5fb3084b58f7_6 : Norm := ⟨"县级以上人民政府", "加强对科普工作的领导，将科普工作作为社会主义物质文明、政治文明和精神文明的重要组成部分，将科普事业纳入本地区国民经济、社会发展计划和科学技术发展规划，作为创建文明单位的考核内容", .require⟩
theorem cases_5fb3084b58f7_6 : Cases norm_5fb3084b58f7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立由政府主管领导负责，科学技术行政部门和其他有关部门以及社会团体参加的科普工作联席会议制度。 -/
def norm_5fb3084b58f7_7 : Norm := ⟨"县级以上人民政府", "建立由政府主管领导负责，科学技术行政部门和其他有关部门以及社会团体参加的科普工作联席会议制度", .require⟩
theorem cases_5fb3084b58f7_7 : Cases norm_5fb3084b58f7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　科学技术协会应当发挥科普工作的主要社会力量的作用，参与制定本地区科普工作的总体规划和实施计划，为政府科普工作决策提供建议。 -/
def norm_5fb3084b58f7_10 : Norm := ⟨"科学技术协会", "发挥科普工作的主要社会力量的作用，参与制定本地区科普工作的总体规划和实施计划，为政府科普工作决策提供建议", .require⟩
theorem cases_5fb3084b58f7_10 : Cases norm_5fb3084b58f7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上教育行政部门应当发挥中小学校开展青少年科普教育的主渠道作用，将科普教育纳入素质教育内容，并安排一定的教学时数，在校本教材和乡土教材中适当增加科普内容。 -/
def norm_5fb3084b58f7_11 : Norm := ⟨"县级以上教育行政部门", "发挥中小学校开展青少年科普教育的主渠道作用，将科普教育纳入素质教育内容，并安排一定的教学时数，在校本教材和乡土教材中适当增加科普内容", .require⟩
theorem cases_5fb3084b58f7_11 : Cases norm_5fb3084b58f7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各类学校及其他教育机构应当制定科普教育活动方案，组织学生参加科普兴趣小组、科技创新大赛、具有科普内容的夏令营、冬令营和小发明、小创造等活动。 -/
def norm_5fb3084b58f7_12 : Norm := ⟨"各类学校及其他教育机构", "制定科普教育活动方案，组织学生参加科普兴趣小组、科技创新大赛、具有科普内容的夏令营、冬令营和小发明、小创造等活动", .require⟩
theorem cases_5fb3084b58f7_12 : Cases norm_5fb3084b58f7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　中小学校应当设立专职或者兼职科普辅导教师，提供科普读物，保证必要的讲座时间，并定期组织培训。 -/
def norm_5fb3084b58f7_14 : Norm := ⟨"中小学校", "设立专职或者兼职科普辅导教师，提供科普读物，保证必要的讲座时间，并定期组织培训", .require⟩
theorem cases_5fb3084b58f7_14 : Cases norm_5fb3084b58f7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上农业行政部门应当会同有关单位，根据农村实际情况，制定并组织实施农村科普工作计划。 -/
def norm_5fb3084b58f7_16 : Norm := ⟨"县级以上农业行政部门", "会同有关单位，根据农村实际情况，制定并组织实施农村科普工作计划", .require⟩
theorem cases_5fb3084b58f7_16 : Cases norm_5fb3084b58f7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上农业行政部门及科学技术协会应当组织农业院校、农业科研院所、农业技术推广机构及其他涉农单位，开展面向农民的农业科技培训，为农民提供科技信息服务，并会同有关部门适时开展进城务工农民的技能培训。 -/
def norm_5fb3084b58f7_19 : Norm := ⟨"县级以上农业行政部门及科学技术协会", "组织农业院校、农业科研院所、农业技术推广机构及其他涉农单位，开展面向农民的农业科技培训，为农民提供科技信息服务，并会同有关部门适时开展进城务工农民的技能培训", .require⟩
theorem cases_5fb3084b58f7_19 : Cases norm_5fb3084b58f7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上农业行政部门及科学技术协会应当定期组织乡（镇）农业技术干部培训，扶持并发挥重点科技示范户、种养殖大户等的引导和带动作用。 -/
def norm_5fb3084b58f7_20 : Norm := ⟨"县级以上农业行政部门及科学技术协会", "定期组织乡（镇）农业技术干部培训，扶持并发挥重点科技示范户、种养殖大户等的引导和带动作用", .require⟩
theorem cases_5fb3084b58f7_20 : Cases norm_5fb3084b58f7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　科学技术协会应当协助政府组织科技人员开展科普之冬活动，并组织有关单位开展科普大集和科普村镇建设等活动。 -/
def norm_5fb3084b58f7_22 : Norm := ⟨"科学技术协会", "协助政府组织科技人员开展科普之冬活动，并组织有关单位开展科普大集和科普村镇建设等活动", .require⟩
theorem cases_5fb3084b58f7_22 : Cases norm_5fb3084b58f7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上工会和产业工会组织应当组织职工开展以提高技术水平和创新能力为重点的科普宣传教育活动。 -/
def norm_5fb3084b58f7_23 : Norm := ⟨"县级以上工会和产业工会组织", "组织职工开展以提高技术水平和创新能力为重点的科普宣传教育活动", .require⟩
theorem cases_5fb3084b58f7_23 : Cases norm_5fb3084b58f7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级工会组织应当利用现有的文化宫（馆）、职工干部培训学院（校）、技术交流馆等场所开展职工技术创新、技能培训、技术推广等科普活动。 -/
def norm_5fb3084b58f7_24 : Norm := ⟨"各级工会组织", "利用现有的文化宫（馆）、职工干部培训学院（校）、技术交流馆等场所开展职工技术创新、技能培训、技术推广等科普活动", .require⟩
theorem cases_5fb3084b58f7_24 : Cases norm_5fb3084b58f7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　企业应当结合技术改造、新产品开发、新技术和新工艺推广应用，组织职工技能培训，普及与生产经营、职业卫生、安全防护等有关的科学技术知识，提高生产技能。 -/
def norm_5fb3084b58f7_25 : Norm := ⟨"企业", "结合技术改造、新产品开发、新技术和新工艺推广应用，组织职工技能培训，普及与生产经营、职业卫生、安全防护等有关的科学技术知识，提高生产技能", .require⟩
theorem cases_5fb3084b58f7_25 : Cases norm_5fb3084b58f7_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人事行政部门应当将科普教育纳入国家工作人员、专业技术人员继续教育培训内容。 -/
def norm_5fb3084b58f7_28 : Norm := ⟨"县级以上人事行政部门", "将科普教育纳入国家工作人员、专业技术人员继续教育培训内容", .require⟩
theorem cases_5fb3084b58f7_28 : Cases norm_5fb3084b58f7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　居民委员会应当利用所在地的科技、教育、文化、卫生等资源，定期向居民开办环境保护、医疗卫生、婚育知识、公共安全、节约等贴近百姓生活的科普讲座，并设置固定科普画廊、科普宣传板，开展创建科普文明社区活动。 -/
def norm_5fb3084b58f7_36 : Norm := ⟨"居民委员会", "利用所在地的科技、教育、文化、卫生等资源，定期向居民开办环境保护、医疗卫生、婚育知识、公共安全、节约等贴近百姓生活的科普讲座，并设置固定科普画廊、科普宣传板，开展创建科普文明社区活动", .require⟩
theorem cases_5fb3084b58f7_36 : Cases norm_5fb3084b58f7_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当将科普经费列入同级财政预算，并随着国民经济和社会事业的发展逐步增加对科普经费的投入。 -/
def norm_5fb3084b58f7_39 : Norm := ⟨"各级人民政府", "将科普经费列入同级财政预算，并随着国民经济和社会事业的发展逐步增加对科普经费的投入", .require⟩
theorem cases_5fb3084b58f7_39 : Cases norm_5fb3084b58f7_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当加强科普组织和科普队伍建设，建立、健全科普组织，提高科普工作者待遇，改善科普工作者条件，依法维护科普组织和科普工作者的合法权益，鼓励科普组织和科普工作者自主开展科普活动，依法兴办科普事业。 -/
def norm_5fb3084b58f7_44 : Norm := ⟨"县级以上人民政府", "加强科普组织和科普队伍建设，建立、健全科普组织，提高科普工作者待遇，改善科普工作者条件，依法维护科普组织和科普工作者的合法权益，鼓励科普组织和科普工作者自主开展科普活动，依法兴办科普事业", .require⟩
theorem cases_5fb3084b58f7_44 : Cases norm_5fb3084b58f7_44 .aligned .opposed := obligation _ _

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
-/
/- 原文节选　第四条　各级人民政府应当按照因地制宜，合理布局，尊重群众意愿，自主经营的原则，加强对发展绿色食品产业的规划、组织、协调、指导和服务。 -/
def norm_b37d833d52df_4 : Norm := ⟨"各级人民政府", "按照因地制宜，合理布局，尊重群众意愿，自主经营的原则，加强对发展绿色食品产业的规划、组织、协调、指导和服务", .require⟩
theorem cases_b37d833d52df_4 : Cases norm_b37d833d52df_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营绿色食品的单位和个人应当履行食品安全主体责任，建立并落实食品安全责任制。 -/
def norm_b37d833d52df_15 : Norm := ⟨"生产经营绿色食品的单位和个人", "履行食品安全主体责任，建立并落实食品安全责任制", .require⟩
theorem cases_b37d833d52df_15 : Cases norm_b37d833d52df_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　绿色食品生产企业应当符合国家环境保护有关规定，污染物排放达到规定标准，实行清洁生产。 -/
def norm_b37d833d52df_17 : Norm := ⟨"绿色食品生产企业", "符合国家环境保护有关规定，污染物排放达到规定标准，实行清洁生产", .require⟩
theorem cases_b37d833d52df_17 : Cases norm_b37d833d52df_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当制定绿色食品产业发展规划及实施方案，做好科技服务的组织工作。 -/
def norm_b37d833d52df_27 : Norm := ⟨"各级人民政府", "制定绿色食品产业发展规划及实施方案，做好科技服务的组织工作", .require⟩
theorem cases_b37d833d52df_27 : Cases norm_b37d833d52df_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当采取措施，切实减轻绿色食品生产经营企业的不合理负担，保护和促进绿色食品产业的发展。 -/
def norm_b37d833d52df_29 : Norm := ⟨"各级人民政府", "采取措施，切实减轻绿色食品生产经营企业的不合理负担，保护和促进绿色食品产业的发展", .require⟩
theorem cases_b37d833d52df_29 : Cases norm_b37d833d52df_29 .aligned .opposed := obligation _ _

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
-/
/- 原文节选　第五条　县级以上人民政府应当加强对老龄工作的领导，将老龄事业纳入国民经济和社会发展规划，老龄事业经费列入本级财政预算，建立与人口老龄化相适应的、稳定的经费保障机制，推动老龄工作机构和队伍建设。 -/
def norm_73a0691bbe17_5 : Norm := ⟨"县级以上人民政府", "加强对老龄工作的领导，将老龄事业纳入国民经济和社会发展规划，老龄事业经费列入本级财政预算，建立与人口老龄化相适应的、稳定的经费保障机制，推动老龄工作机构和队伍建设", .require⟩
theorem cases_73a0691bbe17_5 : Cases norm_73a0691bbe17_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当进行人口老龄化省情教育，宣传老年人权益保障的法律、法规和相关政策，引导老年人及其家属依法维护自身权益，推动全社会开展敬老、养老、助老宣传教育活动，树立尊重、关心、帮助老年人的社会风尚。 -/
def norm_73a0691bbe17_7 : Norm := ⟨"县级以上人民政府及其有关部门", "进行人口老龄化省情教育，宣传老年人权益保障的法律、法规和相关政策，引导老年人及其家属依法维护自身权益，推动全社会开展敬老、养老、助老宣传教育活动，树立尊重、关心、帮助老年人的社会风尚", .require⟩
theorem cases_73a0691bbe17_7 : Cases norm_73a0691bbe17_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府及其有关部门应当根据国家有关规定，制定和完善老年人随配偶、赡养人和扶养人迁徙、异地生存认证与养老金领取、医疗保险结算、享受养老服务等具体办法，为家庭成员与老年人共同生活或者就近居住、照料老年人提供条件。 -/
def norm_73a0691bbe17_21 : Norm := ⟨"省人民政府及其有关部门", "根据国家有关规定，制定和完善老年人随配偶、赡养人和扶养人迁徙、异地生存认证与养老金领取、医疗保险结算、享受养老服务等具体办法，为家庭成员与老年人共同生活或者就近居住、照料老年人提供条件", .require⟩
theorem cases_73a0691bbe17_21 : Cases norm_73a0691bbe17_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当通过基本养老保险制度，保障老年人的基本生活。 -/
def norm_73a0691bbe17_22 : Norm := ⟨"县级以上人民政府", "通过基本养老保险制度，保障老年人的基本生活", .require⟩
theorem cases_73a0691bbe17_22 : Cases norm_73a0691bbe17_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当通过基本医疗保险制度，保障老年人的基本医疗需求。 -/
def norm_73a0691bbe17_23 : Norm := ⟨"县级以上人民政府", "通过基本医疗保险制度，保障老年人的基本医疗需求", .require⟩
theorem cases_73a0691bbe17_23 : Cases norm_73a0691bbe17_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当推动老年人长期护理保障工作，保障老年人的护理需求。 -/
def norm_73a0691bbe17_24 : Norm := ⟨"县级以上人民政府", "推动老年人长期护理保障工作，保障老年人的护理需求", .require⟩
theorem cases_73a0691bbe17_24 : Cases norm_73a0691bbe17_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上民政部门应当按照有关规定，对特困供养老年人，流浪乞讨、遭受遗弃等生活无着老年人和失独老年人，给予供养或者救助。 -/
def norm_73a0691bbe17_25 : Norm := ⟨"县级以上民政部门", "按照有关规定，对特困供养老年人，流浪乞讨、遭受遗弃等生活无着老年人和失独老年人，给予供养或者救助", .require⟩
theorem cases_73a0691bbe17_25 : Cases norm_73a0691bbe17_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当通过特别扶助制度为失独老年人提供扶助。 -/
def norm_73a0691bbe17_28 : Norm := ⟨"县级以上人民政府", "通过特别扶助制度为失独老年人提供扶助", .require⟩
theorem cases_73a0691bbe17_28 : Cases norm_73a0691bbe17_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当将发展养老服务业纳入政府重要议事日程，在设施建设、土地供应、资金投入等方面制定扶持政策，推进养老服务业发展，完善养老服务评估机制，加强对城乡社区养老服务机构的监督、管理和服务。 -/
def norm_73a0691bbe17_29 : Norm := ⟨"县级以上人民政府", "将发展养老服务业纳入政府重要议事日程，在设施建设、土地供应、资金投入等方面制定扶持政策，推进养老服务业发展，完善养老服务评估机制，加强对城乡社区养老服务机构的监督、管理和服务", .require⟩
theorem cases_73a0691bbe17_29 : Cases norm_73a0691bbe17_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级人民政府及其有关部门应当支持农村地区依托行政村、较大自然村建设日间照料中心、托老所等互助型养老服务设施，支持村民委员会、医疗机构、学校、老年人组织等开展农村老年人家庭入户服务。 -/
def norm_73a0691bbe17_31 : Norm := ⟨"县级人民政府及其有关部门", "支持农村地区依托行政村、较大自然村建设日间照料中心、托老所等互助型养老服务设施，支持村民委员会、医疗机构、学校、老年人组织等开展农村老年人家庭入户服务", .require⟩
theorem cases_73a0691bbe17_31 : Cases norm_73a0691bbe17_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强政府投资兴办的养老机构建设，逐步推动政府投资兴办的养老机构通过公建民营等方式管理运营，鼓励社会资本通过委托管理等方式运营公有产权的养老服务设施。 -/
def norm_73a0691bbe17_33 : Norm := ⟨"县级以上人民政府", "加强政府投资兴办的养老机构建设，逐步推动政府投资兴办的养老机构通过公建民营等方式管理运营，鼓励社会资本通过委托管理等方式运营公有产权的养老服务设施", .require⟩
theorem cases_73a0691bbe17_33 : Cases norm_73a0691bbe17_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　养老机构应当建立健全安全、消防、卫生、财务、应急、值班、服务协议、档案管理等制度，定期开展安全检查，及时消除安全隐患，保障老年人的生命财产安全。 -/
def norm_73a0691bbe17_35 : Norm := ⟨"养老机构", "建立健全安全、消防、卫生、财务、应急、值班、服务协议、档案管理等制度，定期开展安全检查，及时消除安全隐患，保障老年人的生命财产安全", .require⟩
theorem cases_73a0691bbe17_35 : Cases norm_73a0691bbe17_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其有关部门应当促进医疗卫生资源进入养老机构、社区和居民家庭，逐步利用闲置医疗资源转型创办医疗养老机构。 -/
def norm_73a0691bbe17_36 : Norm := ⟨"县级以上人民政府及其有关部门", "促进医疗卫生资源进入养老机构、社区和居民家庭，逐步利用闲置医疗资源转型创办医疗养老机构", .require⟩
theorem cases_73a0691bbe17_36 : Cases norm_73a0691bbe17_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立健全养老服务人才培养、使用、评价和激励制度，发展专职、兼职的养老服务人员和志愿者、社会工作者相结合的养老服务队伍。 -/
def norm_73a0691bbe17_42 : Norm := ⟨"县级以上人民政府", "建立健全养老服务人才培养、使用、评价和激励制度，发展专职、兼职的养老服务人员和志愿者、社会工作者相结合的养老服务队伍", .require⟩
theorem cases_73a0691bbe17_42 : Cases norm_73a0691bbe17_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当将老年服务和产品纳入省级扶持行业目录。 -/
def norm_73a0691bbe17_43 : Norm := ⟨"省人民政府", "将老年服务和产品纳入省级扶持行业目录", .require⟩
theorem cases_73a0691bbe17_43 : Cases norm_73a0691bbe17_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　任何单位和个人不得欺骗、误导老年人购买商品和服务。 -/
def norm_73a0691bbe17_47 : Norm := ⟨"任何单位和个人", "欺骗、误导老年人购买商品和服务", .forbid⟩
theorem cases_73a0691bbe17_47 : Cases norm_73a0691bbe17_47 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　医疗机构应当通过完善挂号、诊疗系统管理以及开设专用窗口或者绿色通道、提供导医服务等方式，为老年人特别是高龄、重病、失能、残疾老年人挂号（退换号）、就诊、转诊、综合诊疗提供优先服务。 -/
def norm_73a0691bbe17_48 : Norm := ⟨"医疗机构", "通过完善挂号、诊疗系统管理以及开设专用窗口或者绿色通道、提供导医服务等方式，为老年人特别是高龄、重病、失能、残疾老年人挂号（退换号）、就诊、转诊、综合诊疗提供优先服务", .require⟩
theorem cases_73a0691bbe17_48 : Cases norm_73a0691bbe17_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当建立失踪老年人寻找机制。 -/
def norm_73a0691bbe17_50 : Norm := ⟨"各级人民政府", "建立失踪老年人寻找机制", .require⟩
theorem cases_73a0691bbe17_50 : Cases norm_73a0691bbe17_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府和有关部门应当推进老年人宜居环境建设，统筹规划适宜老年人的生活、卫生、文化、体育、娱乐设施建设，完善老年服务设施建设标准，为老年人提供安全、便利和舒适的生活环境。 -/
def norm_73a0691bbe17_51 : Norm := ⟨"各级人民政府和有关部门", "推进老年人宜居环境建设，统筹规划适宜老年人的生活、卫生、文化、体育、娱乐设施建设，完善老年服务设施建设标准，为老年人提供安全、便利和舒适的生活环境", .require⟩
theorem cases_73a0691bbe17_51 : Cases norm_73a0691bbe17_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上住房和城乡建设主管部门应当会同民政、财政等部门和老龄工作机构，制定年度老年人家庭和居住区公共设施无障碍改造计划，推进宜居环境建设。 -/
def norm_73a0691bbe17_52 : Norm := ⟨"县级以上住房和城乡建设主管部门", "会同民政、财政等部门和老龄工作机构，制定年度老年人家庭和居住区公共设施无障碍改造计划，推进宜居环境建设", .require⟩
theorem cases_73a0691bbe17_52 : Cases norm_73a0691bbe17_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府及其有关部门应当完善社区老年教育服务体系，整合利用现有社区教育资源，以及群众艺术馆、文化馆、社区文化活动中心等，开展适应老年人需求的教育活动。 -/
def norm_73a0691bbe17_56 : Norm := ⟨"县级以上人民政府及其有关部门", "完善社区老年教育服务体系，整合利用现有社区教育资源，以及群众艺术馆、文化馆、社区文化活动中心等，开展适应老年人需求的教育活动", .require⟩
theorem cases_73a0691bbe17_56 : Cases norm_73a0691bbe17_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府及其有关部门应当将适合老年人体育健身的场地、设施纳入体育健身圈建设内容，在公园、广场、绿地及现有空置场所建设适合老年人体育健身的设施，做好夜间照明、休息座椅和公共卫生间等基础配套设施建设和日常维护。 -/
def norm_73a0691bbe17_57 : Norm := ⟨"县级以上人民政府及其有关部门", "将适合老年人体育健身的场地、设施纳入体育健身圈建设内容，在公园、广场、绿地及现有空置场所建设适合老年人体育健身的设施，做好夜间照明、休息座椅和公共卫生间等基础配套设施建设和日常维护", .require⟩
theorem cases_73a0691bbe17_57 : Cases norm_73a0691bbe17_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府及其有关部门应当加强对老年人组织建设的指导和支持，推动老年人自我管理、自我教育、自我服务。 -/
def norm_73a0691bbe17_59 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对老年人组织建设的指导和支持，推动老年人自我管理、自我教育、自我服务", .require⟩
theorem cases_73a0691bbe17_59 : Cases norm_73a0691bbe17_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府及其有关部门应当对有关单位及其工作人员履行老年人权益保障职责和义务的情况进行监督检查。 -/
def norm_73a0691bbe17_60 : Norm := ⟨"县级以上人民政府及其有关部门", "对有关单位及其工作人员履行老年人权益保障职责和义务的情况进行监督检查", .require⟩
theorem cases_73a0691bbe17_60 : Cases norm_73a0691bbe17_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府老龄工作机构应当建立、健全监督检查制度，对侵害老年人合法权益的行为，有权向有关部门提出查处的意见或者建议。 -/
def norm_73a0691bbe17_61 : Norm := ⟨"县级以上人民政府老龄工作机构", "建立、健全监督检查制度，对侵害老年人合法权益的行为，有权向有关部门提出查处的意见或者建议", .require⟩
theorem cases_73a0691bbe17_61 : Cases norm_73a0691bbe17_61 .aligned .opposed := obligation _ _

end LocalLaw.Duty
