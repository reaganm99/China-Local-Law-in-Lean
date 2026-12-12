import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
-/
/- 原文节选　第五条　各级人民政府应当加强对义务植树工作的领导，将义务植树工作纳入国民经济和社会发展规划。 -/
def norm_2893ef6bba5b_5 : Norm := ⟨"各级人民政府", "加强对义务植树工作的领导，将义务植树工作纳入国民经济和社会发展规划", .require⟩
theorem cases_2893ef6bba5b_5 : Cases norm_2893ef6bba5b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当根据土地利用总体规划、林业发展长远规划、城乡建设规划和水土保持规划等制定义务植树规划，并组织实施。 -/
def norm_2893ef6bba5b_6 : Norm := ⟨"县级以上人民政府", "根据土地利用总体规划、林业发展长远规划、城乡建设规划和水土保持规划等制定义务植树规划，并组织实施", .require⟩
theorem cases_2893ef6bba5b_6 : Cases norm_2893ef6bba5b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当爱护花草树木，保护义务植树成果，有权制止、举报破坏花草、树木、林地、绿地和其他绿化设施的行为。 -/
def norm_2893ef6bba5b_10 : Norm := ⟨"公民", "爱护花草树木，保护义务植树成果，有权制止、举报破坏花草、树木、林地、绿地和其他绿化设施的行为", .require⟩
theorem cases_2893ef6bba5b_10 : Cases norm_2893ef6bba5b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当推进林业碳汇工作，普及碳排放知识，倡导低碳生产生活方式和实现碳中和的绿色环保理念，引导公众参与碳补偿活动。 -/
def norm_2893ef6bba5b_15 : Norm := ⟨"县级以上人民政府", "推进林业碳汇工作，普及碳排放知识，倡导低碳生产生活方式和实现碳中和的绿色环保理念，引导公众参与碳补偿活动", .require⟩
theorem cases_2893ef6bba5b_15 : Cases norm_2893ef6bba5b_15 .aligned .opposed := obligation _ _

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
-/
/- 原文节选　第五条　县级以上人民代表大会常务委员会应当加强对本行政区域内乡、民族乡、镇人民代表大会及其主席团工作和建设的指导。 -/
def norm_4e7888ee4e7a_5 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对本行政区域内乡、民族乡、镇人民代表大会及其主席团工作和建设的指导", .require⟩
theorem cases_4e7888ee4e7a_5 : Cases norm_4e7888ee4e7a_5 .aligned .opposed := obligation _ _

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
-/
/- 原文节选　第三条　常务委员会组成人员应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依法履行职责、开展工作。 -/
def norm_b80d1f16d747_3 : Norm := ⟨"常务委员会组成人员", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依法履行职责、开展工作", .require⟩
theorem cases_b80d1f16d747_3 : Cases norm_b80d1f16d747_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常务委员会组成人员应当以坚持和完善人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作。 -/
def norm_b80d1f16d747_4 : Norm := ⟨"常务委员会组成人员", "以坚持和完善人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作", .require⟩
theorem cases_b80d1f16d747_4 : Cases norm_b80d1f16d747_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常务委员会组成人员应当坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督。 -/
def norm_b80d1f16d747_5 : Norm := ⟨"常务委员会组成人员", "坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督", .require⟩
theorem cases_b80d1f16d747_5 : Cases norm_b80d1f16d747_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常务委员会组成人员应当忠于宪法，模范遵守宪法、法律、法规，维护宪法权威，维护社会主义法治的统一、尊严和权威，坚持推进全面依法治省，积极推进法治贵州建设。 -/
def norm_b80d1f16d747_6 : Norm := ⟨"常务委员会组成人员", "忠于宪法，模范遵守宪法、法律、法规，维护宪法权威，维护社会主义法治的统一、尊严和权威，坚持推进全面依法治省，积极推进法治贵州建设", .require⟩
theorem cases_b80d1f16d747_6 : Cases norm_b80d1f16d747_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常务委员会组成人员应当始终围绕中心、服务大局、突出重点，紧紧围绕省委贯彻落实党中央大政方针的决策部署，聚焦高质量发展，认真履行法定职责，为推进中国式现代化的贵州实践贡献力量。 -/
def norm_b80d1f16d747_7 : Norm := ⟨"常务委员会组成人员", "始终围绕中心、服务大局、突出重点，紧紧围绕省委贯彻落实党中央大政方针的决策部署，聚焦高质量发展，认真履行法定职责，为推进中国式现代化的贵州实践贡献力量", .require⟩
theorem cases_b80d1f16d747_7 : Cases norm_b80d1f16d747_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会组成人员应当坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题。 -/
def norm_b80d1f16d747_8 : Norm := ⟨"常务委员会组成人员", "坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题", .require⟩
theorem cases_b80d1f16d747_8 : Cases norm_b80d1f16d747_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会组成人员应当恪尽职守，担当作为，践行初心使命。 -/
def norm_b80d1f16d747_9 : Norm := ⟨"常务委员会组成人员", "恪尽职守，担当作为，践行初心使命", .require⟩
theorem cases_b80d1f16d747_9 : Cases norm_b80d1f16d747_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会组成人员应当严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神和省委有关规定要求，加强作风建设，坚持实事求是，反对形式主义、官僚主义。 -/
def norm_b80d1f16d747_10 : Norm := ⟨"常务委员会组成人员", "严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神和省委有关规定要求，加强作风建设，坚持实事求是，反对形式主义、官僚主义", .require⟩
theorem cases_b80d1f16d747_10 : Cases norm_b80d1f16d747_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会组成人员应当持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领。 -/
def norm_b80d1f16d747_11 : Norm := ⟨"常务委员会组成人员", "持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领", .require⟩
theorem cases_b80d1f16d747_11 : Cases norm_b80d1f16d747_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常务委员会组成人员应当依法履职，遵守法定程序，遵守会风会纪，提高工作质量和效率。 -/
def norm_b80d1f16d747_12 : Norm := ⟨"常务委员会组成人员", "依法履职，遵守法定程序，遵守会风会纪，提高工作质量和效率", .require⟩
theorem cases_b80d1f16d747_12 : Cases norm_b80d1f16d747_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　常务委员会组成人员应当按照常务委员会会议日程安排，出席常务委员会全体会议、分组会议、联组会议和专题讲座等。 -/
def norm_b80d1f16d747_13 : Norm := ⟨"常务委员会组成人员", "按照常务委员会会议日程安排，出席常务委员会全体会议、分组会议、联组会议和专题讲座等", .require⟩
theorem cases_b80d1f16d747_13 : Cases norm_b80d1f16d747_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会组成人员应当密切联系群众，通过各种形式听取群众意见和要求，向常务委员会反映情况，做到民有所呼、我有所应。 -/
def norm_b80d1f16d747_17 : Norm := ⟨"常务委员会组成人员", "密切联系群众，通过各种形式听取群众意见和要求，向常务委员会反映情况，做到民有所呼、我有所应", .require⟩
theorem cases_b80d1f16d747_17 : Cases norm_b80d1f16d747_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会组成人员应当加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生。 -/
def norm_b80d1f16d747_18 : Norm := ⟨"常务委员会组成人员", "加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生", .require⟩
theorem cases_b80d1f16d747_18 : Cases norm_b80d1f16d747_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常务委员会组成人员应当保守国家秘密和工作秘密。 -/
def norm_b80d1f16d747_20 : Norm := ⟨"常务委员会组成人员", "保守国家秘密和工作秘密", .require⟩
theorem cases_b80d1f16d747_20 : Cases norm_b80d1f16d747_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　常务委员会组成人员应当积极宣传人民代表大会制度，讲好贵州民主故事、贵州法治故事。 -/
def norm_b80d1f16d747_22 : Norm := ⟨"常务委员会组成人员", "积极宣传人民代表大会制度，讲好贵州民主故事、贵州法治故事", .require⟩
theorem cases_b80d1f16d747_22 : Cases norm_b80d1f16d747_22 .aligned .opposed := obligation _ _

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
-/
/- 原文节选　第三条　省人民代表大会代表应当增强代表人民行使权力的责任感，认真履行职责，自觉接受人民监督，按时出席省人民代表大会会议，参加对各项议案、报告的审议、表决和选举等，严格遵守会议纪律。 -/
def norm_98c09cfc92aa_3 : Norm := ⟨"省人民代表大会代表", "增强代表人民行使权力的责任感，认真履行职责，自觉接受人民监督，按时出席省人民代表大会会议，参加对各项议案、报告的审议、表决和选举等，严格遵守会议纪律", .require⟩
theorem cases_98c09cfc92aa_3 : Cases norm_98c09cfc92aa_3 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　调查委员会应当向省人民代表大会提出调查报告。 -/
def norm_98c09cfc92aa_68 : Norm := ⟨"调查委员会", "向省人民代表大会提出调查报告", .require⟩
theorem cases_98c09cfc92aa_68 : Cases norm_98c09cfc92aa_68 .aligned .opposed := obligation _ _

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
-/
/- 原文节选　第四条　企业应当依法建立民主管理制度，组织职工参与企业管理，保障职工依法享有知情权、参与权、表达权和监督权，并为职工参与民主管理提供必要的条件和经费保障，办理职工（代表）大会依照法律、法规规定审议、通过、决定的事项。 -/
def norm_4217b32fbe9f_4 : Norm := ⟨"企业", "依法建立民主管理制度，组织职工参与企业管理，保障职工依法享有知情权、参与权、表达权和监督权，并为职工参与民主管理提供必要的条件和经费保障，办理职工（代表）大会依照法律、法规规定审议、通过、决定的事项", .require⟩
theorem cases_4217b32fbe9f_4 : Cases norm_4217b32fbe9f_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　企业应当建立企业事务公开责任制，企业法定代表人或者主要负责人是企业事务公开的主要责任人。 -/
def norm_4217b32fbe9f_28 : Norm := ⟨"企业", "建立企业事务公开责任制，企业法定代表人或者主要负责人是企业事务公开的主要责任人", .require⟩
theorem cases_4217b32fbe9f_28 : Cases norm_4217b32fbe9f_28 .aligned .opposed := obligation _ _

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
-/
/- 原文节选　第二条　本省行政区域内的组织和个人应当遵守本条例。 -/
def norm_35fdb7b54d77_2 : Norm := ⟨"本省行政区域内的组织和个人", "遵守本条例", .require⟩
theorem cases_35fdb7b54d77_2 : Cases norm_35fdb7b54d77_2 .aligned .opposed := obligation _ _

/- 原文节选　第三条　县级以上人民政府应当加强对民族团结进步工作的领导，建立和完善促进民族团结进步的工作机制，将民族团结进步事业纳入国民经济和社会发展规划，经费列入本级财政预算。 -/
def norm_35fdb7b54d77_3 : Norm := ⟨"县级以上人民政府", "加强对民族团结进步工作的领导，建立和完善促进民族团结进步的工作机制，将民族团结进步事业纳入国民经济和社会发展规划，经费列入本级财政预算", .require⟩
theorem cases_35fdb7b54d77_3 : Cases norm_35fdb7b54d77_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府及有关部门应当建立健全集中连片特殊困难地区少数民族扶贫开发机制，优先落实对口帮扶资金和项目。 -/
def norm_35fdb7b54d77_14 : Norm := ⟨"省人民政府及有关部门", "建立健全集中连片特殊困难地区少数民族扶贫开发机制，优先落实对口帮扶资金和项目", .require⟩
theorem cases_35fdb7b54d77_14 : Cases norm_35fdb7b54d77_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当制定促进民族地区特色经济和优势产业发展的政策措施，加快民族地区特色工业、特色农业、文化旅游业和现代服务业发展。 -/
def norm_35fdb7b54d77_18 : Norm := ⟨"县级以上人民政府", "制定促进民族地区特色经济和优势产业发展的政策措施，加快民族地区特色工业、特色农业、文化旅游业和现代服务业发展", .require⟩
theorem cases_35fdb7b54d77_18 : Cases norm_35fdb7b54d77_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当根据城镇化建设的实际，鼓励和支持民族地区建设体现民族传统建筑风格的特色小城镇和特色村寨。 -/
def norm_35fdb7b54d77_19 : Norm := ⟨"县级以上人民政府", "根据城镇化建设的实际，鼓励和支持民族地区建设体现民族传统建筑风格的特色小城镇和特色村寨", .require⟩
theorem cases_35fdb7b54d77_19 : Cases norm_35fdb7b54d77_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府民族宗教事务部门应当建立民族地区经济社会发展和民族团结情况统计监测和评估制度。 -/
def norm_35fdb7b54d77_20 : Norm := ⟨"县级以上人民政府民族宗教事务部门", "建立民族地区经济社会发展和民族团结情况统计监测和评估制度", .require⟩
theorem cases_35fdb7b54d77_20 : Cases norm_35fdb7b54d77_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　国家机关应当加强少数民族干部和人才队伍建设，完善少数民族干部培养、选拔制度，推进少数民族干部、人才的交流。 -/
def norm_35fdb7b54d77_21 : Norm := ⟨"国家机关", "加强少数民族干部和人才队伍建设，完善少数民族干部培养、选拔制度，推进少数民族干部、人才的交流", .require⟩
theorem cases_35fdb7b54d77_21 : Cases norm_35fdb7b54d77_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当推进少数民族语言文字的抢救、保护和使用，开展教学、普查、搜集、整理、编纂、翻译、出版和研究工作。 -/
def norm_35fdb7b54d77_24 : Norm := ⟨"县级以上人民政府", "推进少数民族语言文字的抢救、保护和使用，开展教学、普查、搜集、整理、编纂、翻译、出版和研究工作", .require⟩
theorem cases_35fdb7b54d77_24 : Cases norm_35fdb7b54d77_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当优先发展民族地区教育事业，加大学前教育的投入，加快民族地区农村中小学寄宿制学校、普通高中和职业院校的建设，发展民族特色教育事业。 -/
def norm_35fdb7b54d77_25 : Norm := ⟨"县级以上人民政府", "优先发展民族地区教育事业，加大学前教育的投入，加快民族地区农村中小学寄宿制学校、普通高中和职业院校的建设，发展民族特色教育事业", .require⟩
theorem cases_35fdb7b54d77_25 : Cases norm_35fdb7b54d77_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府应当支持发展民族医药高等教育事业，统筹协调有关部门建立健全规模适度、专业设置和层次结构合理的高等、中等民族医药教育体系，加强民族中医药临床教学基地建设。 -/
def norm_35fdb7b54d77_26 : Norm := ⟨"省人民政府", "支持发展民族医药高等教育事业，统筹协调有关部门建立健全规模适度、专业设置和层次结构合理的高等、中等民族医药教育体系，加强民族中医药临床教学基地建设", .require⟩
theorem cases_35fdb7b54d77_26 : Cases norm_35fdb7b54d77_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级人民政府有关部门应当根据少数民族特殊饮食习惯需要，引导支持在机场、车站、港口、学校等建立必要的服务设施和网点，举行大型活动时，建立临时性服务设施。 -/
def norm_35fdb7b54d77_32 : Norm := ⟨"县级人民政府有关部门", "根据少数民族特殊饮食习惯需要，引导支持在机场、车站、港口、学校等建立必要的服务设施和网点，举行大型活动时，建立临时性服务设施", .require⟩
theorem cases_35fdb7b54d77_32 : Cases norm_35fdb7b54d77_32 .aligned .opposed := obligation _ _

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
-/
/- 原文节选　第四条　县级以上人民政府应当加强对科技成果转化工作的领导，将科技成果转化工作纳入国民经济和社会发展规划，组织制定促进科技成果转化的政策措施，引导建立健全以企业为主体、市场为导向、产学研深度融合的科技成果转化机制。 -/
def norm_cbe903034ad2_4 : Norm := ⟨"县级以上人民政府", "加强对科技成果转化工作的领导，将科技成果转化工作纳入国民经济和社会发展规划，组织制定促进科技成果转化的政策措施，引导建立健全以企业为主体、市场为导向、产学研深度融合的科技成果转化机制", .require⟩
theorem cases_cbe903034ad2_4 : Cases norm_cbe903034ad2_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当鼓励引进、扶持对经济社会发展、生态环境保护有重大价值的科技成果转化项目。 -/
def norm_cbe903034ad2_7 : Norm := ⟨"各级人民政府", "鼓励引进、扶持对经济社会发展、生态环境保护有重大价值的科技成果转化项目", .require⟩
theorem cases_cbe903034ad2_7 : Cases norm_cbe903034ad2_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府科学技术主管部门应当健全科技报告制度，推进科技成果完整保存、持续积累、开放共享和转化应用。 -/
def norm_cbe903034ad2_9 : Norm := ⟨"省人民政府科学技术主管部门", "健全科技报告制度，推进科技成果完整保存、持续积累、开放共享和转化应用", .require⟩
theorem cases_cbe903034ad2_9 : Cases norm_cbe903034ad2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府科学技术主管部门应当通过信息服务平台及时向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等服务。 -/
def norm_cbe903034ad2_10 : Norm := ⟨"省人民政府科学技术主管部门", "通过信息服务平台及时向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等服务", .require⟩
theorem cases_cbe903034ad2_10 : Cases norm_cbe903034ad2_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当制定相关扶持政策，通过无偿资助、贷款贴息、补助资金、保费补贴和创业风险投资等方式，支持企业加大自主创新科技成果转化与产业化投入，支持国内外高新技术成果在本省转化。 -/
def norm_cbe903034ad2_27 : Norm := ⟨"县级以上人民政府", "制定相关扶持政策，通过无偿资助、贷款贴息、补助资金、保费补贴和创业风险投资等方式，支持企业加大自主创新科技成果转化与产业化投入，支持国内外高新技术成果在本省转化", .require⟩
theorem cases_cbe903034ad2_27 : Cases norm_cbe903034ad2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　国有资产管理部门应当将国有及国有控股企业研究开发投入、科技成果转化绩效等指标纳入企业负责人经营业绩考核体系。 -/
def norm_cbe903034ad2_28 : Norm := ⟨"国有资产管理部门", "将国有及国有控股企业研究开发投入、科技成果转化绩效等指标纳入企业负责人经营业绩考核体系", .require⟩
theorem cases_cbe903034ad2_28 : Cases norm_cbe903034ad2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加大科技成果转化财政资金的投入，引导社会资金参与科技成果转化，形成多元化的科技成果转化资金投入机制。 -/
def norm_cbe903034ad2_30 : Norm := ⟨"县级以上人民政府", "加大科技成果转化财政资金的投入，引导社会资金参与科技成果转化，形成多元化的科技成果转化资金投入机制", .require⟩
theorem cases_cbe903034ad2_30 : Cases norm_cbe903034ad2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当将科技成果转化纳入地方扶贫开发规划，采取有效措施推动科技成果在贫困地区的转化应用。 -/
def norm_cbe903034ad2_33 : Norm := ⟨"县级以上人民政府", "将科技成果转化纳入地方扶贫开发规划，采取有效措施推动科技成果在贫困地区的转化应用", .require⟩
theorem cases_cbe903034ad2_33 : Cases norm_cbe903034ad2_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当培育和发展技术市场，鼓励和支持研究开发机构、高等院校、社会力量依法创办科技中介服务机构。 -/
def norm_cbe903034ad2_34 : Norm := ⟨"县级以上人民政府", "培育和发展技术市场，鼓励和支持研究开发机构、高等院校、社会力量依法创办科技中介服务机构", .require⟩
theorem cases_cbe903034ad2_34 : Cases norm_cbe903034ad2_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及有关部门应当加强科技创新服务平台、科技企业孵化器、大学科技园、众创空间等创业创新服务机构的建设和管理，为科技型中小微企业提供服务。 -/
def norm_cbe903034ad2_36 : Norm := ⟨"县级以上人民政府及有关部门", "加强科技创新服务平台、科技企业孵化器、大学科技园、众创空间等创业创新服务机构的建设和管理，为科技型中小微企业提供服务", .require⟩
theorem cases_cbe903034ad2_36 : Cases norm_cbe903034ad2_36 .aligned .opposed := obligation _ _

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
-/
/- 原文节选　第五条　各级人民政府应当加强对农业技术推广工作的领导，依靠科学技术进步和发展教育，加快农业技术的普及应用。 -/
def norm_84fb2e1917f4_5 : Norm := ⟨"各级人民政府", "加强对农业技术推广工作的领导，依靠科学技术进步和发展教育，加快农业技术的普及应用", .require⟩
theorem cases_84fb2e1917f4_5 : Cases norm_84fb2e1917f4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当采取有效措施，稳定和发展农业技术推广队伍，切实改善农业技术人员工作条件和生活条件，保证他们从事本职工作的时间，有计划地对他们进行技术培训，组织专业进修，使其不断更新知识，提高业务水平。 -/
def norm_84fb2e1917f4_14 : Norm := ⟨"各级人民政府", "采取有效措施，稳定和发展农业技术推广队伍，切实改善农业技术人员工作条件和生活条件，保证他们从事本职工作的时间，有计划地对他们进行技术培训，组织专业进修，使其不断更新知识，提高业务水平", .require⟩
theorem cases_84fb2e1917f4_14 : Cases norm_84fb2e1917f4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级农业技术推广机构应当配备相应的专业技术人员。 -/
def norm_84fb2e1917f4_15 : Norm := ⟨"各级农业技术推广机构", "配备相应的专业技术人员", .require⟩
theorem cases_84fb2e1917f4_15 : Cases norm_84fb2e1917f4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级农业行政部门应当组织各级农业技术推广机构、有关学校、科研单位对农民技术人员进行培训，不断提高他们的业务水平。 -/
def norm_84fb2e1917f4_16 : Norm := ⟨"各级农业行政部门", "组织各级农业技术推广机构、有关学校、科研单位对农民技术人员进行培训，不断提高他们的业务水平", .require⟩
theorem cases_84fb2e1917f4_16 : Cases norm_84fb2e1917f4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级农业技术推广机构应当建立健全岗位责任制，实行目标管理。 -/
def norm_84fb2e1917f4_17 : Norm := ⟨"各级农业技术推广机构", "建立健全岗位责任制，实行目标管理", .require⟩
theorem cases_84fb2e1917f4_17 : Cases norm_84fb2e1917f4_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级农业技术推广机构应当建立健全财务制度，加强财务管理，严格财经纪律。 -/
def norm_84fb2e1917f4_21 : Norm := ⟨"各级农业技术推广机构", "建立健全财务制度，加强财务管理，严格财经纪律", .require⟩
theorem cases_84fb2e1917f4_21 : Cases norm_84fb2e1917f4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业技术推广机构应当联系经济效益计算报酬，实行按劳分配，多劳多得。 -/
def norm_84fb2e1917f4_24 : Norm := ⟨"农业技术推广机构", "联系经济效益计算报酬，实行按劳分配，多劳多得", .require⟩
theorem cases_84fb2e1917f4_24 : Cases norm_84fb2e1917f4_24 .aligned .opposed := obligation _ _

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
-/
/- 原文节选　第六条　县级以上人民政府应当加强反家庭暴力工作的组织领导，建立由有关部门、司法机关参加的定期沟通协调工作机制，将反家庭暴力工作纳入精神文明建设和社会治理内容，所需经费纳入同级财政预算。 -/
def norm_3bca8d2c5830_6 : Norm := ⟨"县级以上人民政府", "加强反家庭暴力工作的组织领导，建立由有关部门、司法机关参加的定期沟通协调工作机制，将反家庭暴力工作纳入精神文明建设和社会治理内容，所需经费纳入同级财政预算", .require⟩
theorem cases_3bca8d2c5830_6 : Cases norm_3bca8d2c5830_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当将反家庭暴力相关法律、法规宣传纳入普法工作规划，建立健全反家庭暴力宣传教育体系。 -/
def norm_3bca8d2c5830_9 : Norm := ⟨"各级人民政府", "将反家庭暴力相关法律、法规宣传纳入普法工作规划，建立健全反家庭暴力宣传教育体系", .require⟩
theorem cases_3bca8d2c5830_9 : Cases norm_3bca8d2c5830_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　民政部门应当指导婚姻登记机关将家庭美德教育和反家庭暴力宣传纳入婚前教育内容，提供婚姻家庭辅导服务，在当事人结婚登记时向其发放反家庭暴力宣传教育资料。 -/
def norm_3bca8d2c5830_11 : Norm := ⟨"民政部门", "指导婚姻登记机关将家庭美德教育和反家庭暴力宣传纳入婚前教育内容，提供婚姻家庭辅导服务，在当事人结婚登记时向其发放反家庭暴力宣传教育资料", .require⟩
theorem cases_3bca8d2c5830_11 : Cases norm_3bca8d2c5830_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　司法行政部门应当指导人民调解组织依法调解婚姻家庭纠纷，预防和减少家庭暴力的发生。 -/
def norm_3bca8d2c5830_12 : Norm := ⟨"司法行政部门", "指导人民调解组织依法调解婚姻家庭纠纷，预防和减少家庭暴力的发生", .require⟩
theorem cases_3bca8d2c5830_12 : Cases norm_3bca8d2c5830_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　用人单位应当将预防和制止家庭暴力纳入员工行为规范，发现本单位人员有家庭暴力情况的，及时做好教育、调解、化解工作，预防和减少家庭暴力的发生。 -/
def norm_3bca8d2c5830_19 : Norm := ⟨"用人单位", "将预防和制止家庭暴力纳入员工行为规范，发现本单位人员有家庭暴力情况的，及时做好教育、调解、化解工作，预防和减少家庭暴力的发生", .require⟩
theorem cases_3bca8d2c5830_19 : Cases norm_3bca8d2c5830_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　医疗机构及其工作人员应当做好家庭暴力受害人的诊疗记录，配合有关机关调查取证，及时出具诊断、医疗证明。 -/
def norm_3bca8d2c5830_28 : Norm := ⟨"医疗机构及其工作人员", "做好家庭暴力受害人的诊疗记录，配合有关机关调查取证，及时出具诊断、医疗证明", .require⟩
theorem cases_3bca8d2c5830_28 : Cases norm_3bca8d2c5830_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当单独或者依托救助管理机构在本辖区内设立至少一所临时庇护场所，或者通过政府购买服务的方式，为家庭暴力受害人提供临时帮助。 -/
def norm_3bca8d2c5830_30 : Norm := ⟨"县级人民政府", "单独或者依托救助管理机构在本辖区内设立至少一所临时庇护场所，或者通过政府购买服务的方式，为家庭暴力受害人提供临时帮助", .require⟩
theorem cases_3bca8d2c5830_30 : Cases norm_3bca8d2c5830_30 .aligned .opposed := obligation _ _

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
-/
/- 原文节选　第五条　行政区域内有古茶树的各级人民政府应当加大对古茶树保护的宣传，加强古茶树保护工作。 -/
def norm_6ef9cc845d8f_5 : Norm := ⟨"行政区域内有古茶树的各级人民政府", "加大对古茶树保护的宣传，加强古茶树保护工作", .require⟩
theorem cases_6ef9cc845d8f_5 : Cases norm_6ef9cc845d8f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　行政区域内有古茶树的县级人民政府应当统筹安排古茶树保护经费，用于古茶树的普查、保护、管理、研究等工作。 -/
def norm_6ef9cc845d8f_6 : Norm := ⟨"行政区域内有古茶树的县级人民政府", "统筹安排古茶树保护经费，用于古茶树的普查、保护、管理、研究等工作", .require⟩
theorem cases_6ef9cc845d8f_6 : Cases norm_6ef9cc845d8f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当采取措施，保护和改善古茶树生长生态环境，加强古茶树保护管理基础设施建设。 -/
def norm_6ef9cc845d8f_10 : Norm := ⟨"县级以上人民政府", "采取措施，保护和改善古茶树生长生态环境，加强古茶树保护管理基础设施建设", .require⟩
theorem cases_6ef9cc845d8f_10 : Cases norm_6ef9cc845d8f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府古茶树主管部门应当组织实施古茶树资源调查、登记，建立名录，报同级人民政府向社会公布。 -/
def norm_6ef9cc845d8f_11 : Norm := ⟨"县级以上人民政府古茶树主管部门", "组织实施古茶树资源调查、登记，建立名录，报同级人民政府向社会公布", .require⟩
theorem cases_6ef9cc845d8f_11 : Cases norm_6ef9cc845d8f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府古茶树主管部门应当开展古茶树保护管理技术培训，引导管护人采取科学措施对古茶树进行管护。 -/
def norm_6ef9cc845d8f_13 : Norm := ⟨"县级以上人民政府古茶树主管部门", "开展古茶树保护管理技术培训，引导管护人采取科学措施对古茶树进行管护", .require⟩
theorem cases_6ef9cc845d8f_13 : Cases norm_6ef9cc845d8f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加大对地方优良古茶树种质资源的保护，支持科研机构、大专院校依法建立古茶树种植资源圃、基因库，开展种质资源研究。 -/
def norm_6ef9cc845d8f_19 : Norm := ⟨"县级以上人民政府", "加大对地方优良古茶树种质资源的保护，支持科研机构、大专院校依法建立古茶树种植资源圃、基因库，开展种质资源研究", .require⟩
theorem cases_6ef9cc845d8f_19 : Cases norm_6ef9cc845d8f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当制定古茶树开发利用扶持政策，推动古茶树茶产业和其他产业融合发展。 -/
def norm_6ef9cc845d8f_21 : Norm := ⟨"县级以上人民政府", "制定古茶树开发利用扶持政策，推动古茶树茶产业和其他产业融合发展", .require⟩
theorem cases_6ef9cc845d8f_21 : Cases norm_6ef9cc845d8f_21 .aligned .opposed := obligation _ _

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
-/
/- 原文节选　第四条　各级人民政府应当采取措施，推广普通话、推行规范汉字，并提供必要的工作条件和经费保障。 -/
def norm_16e2b46b2076_4 : Norm := ⟨"各级人民政府", "采取措施，推广普通话、推行规范汉字，并提供必要的工作条件和经费保障", .require⟩
theorem cases_16e2b46b2076_4 : Cases norm_16e2b46b2076_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府教育督导部门应当将推广普通话、推行规范汉字工作列入教育督导和学校评估的内容。 -/
def norm_16e2b46b2076_7 : Norm := ⟨"县级以上人民政府教育督导部门", "将推广普通话、推行规范汉字工作列入教育督导和学校评估的内容", .require⟩
theorem cases_16e2b46b2076_7 : Cases norm_16e2b46b2076_7 .aligned .opposed := obligation _ _

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
-/
/- 原文节选　第五条　教育行政部门应当把国防教育列入教育工作计划，加强对学校国防教育的组织、指导和监督，并进行检查、考核。 -/
def norm_1cba9b5b6430_5 : Norm := ⟨"教育行政部门", "把国防教育列入教育工作计划，加强对学校国防教育的组织、指导和监督，并进行检查、考核", .require⟩
theorem cases_1cba9b5b6430_5 : Cases norm_1cba9b5b6430_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县以上国防教育工作机构应当组织协调有关部门运用现代远程教育、移动通信、广播电视、农民文化家园和青年民兵之家等设施、场所，对城乡居民普及国防知识。 -/
def norm_1cba9b5b6430_7 : Norm := ⟨"县以上国防教育工作机构", "组织协调有关部门运用现代远程教育、移动通信、广播电视、农民文化家园和青年民兵之家等设施、场所，对城乡居民普及国防知识", .require⟩
theorem cases_1cba9b5b6430_7 : Cases norm_1cba9b5b6430_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府对在国防教育工作中做出显著成绩的单位和个人应当予以表彰和奖励。 -/
def norm_1cba9b5b6430_9 : Norm := ⟨"各级人民政府对在国防教育工作中做出显著成绩的单位和个人", "予以表彰和奖励", .require⟩
theorem cases_1cba9b5b6430_9 : Cases norm_1cba9b5b6430_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　高级中学和相当于高级中学的学校应当在有关课程中安排专门的国防教育内容，并通过开展军事训练等形式对学生进行国防教育。 -/
def norm_1cba9b5b6430_15 : Norm := ⟨"高级中学和相当于高级中学的学校", "在有关课程中安排专门的国防教育内容，并通过开展军事训练等形式对学生进行国防教育", .require⟩
theorem cases_1cba9b5b6430_15 : Cases norm_1cba9b5b6430_15 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
-/
/- 原文节选　第六条　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_e614d2d8eabb_6 : Norm := ⟨"代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_e614d2d8eabb_6 : Cases norm_e614d2d8eabb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_e614d2d8eabb_7 : Norm := ⟨"代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_e614d2d8eabb_7 : Cases norm_e614d2d8eabb_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上的地方各级人民代表大会常务委员会应当建立接待代表的制度，通过召开代表座谈会、寄发征询代表意见表、处理代表来信来访提出的问题、登门走访代表及代表所在单位等方式，加强与本级人民代表大会代表的联系，为代表执行代表职务提供必要的条件。 -/
def norm_e614d2d8eabb_41 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "建立接待代表的制度，通过召开代表座谈会、寄发征询代表意见表、处理代表来信来访提出的问题、登门走访代表及代表所在单位等方式，加强与本级人民代表大会代表的联系，为代表执行代表职务提供必要的条件", .require⟩
theorem cases_e614d2d8eabb_41 : Cases norm_e614d2d8eabb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上的地方各级人民代表大会常务委员会应当加强同本行政区域内的代表的联系，为代表依法履职提供必要的条件。 -/
def norm_e614d2d8eabb_42 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "加强同本行政区域内的代表的联系，为代表依法履职提供必要的条件", .require⟩
theorem cases_e614d2d8eabb_42 : Cases norm_e614d2d8eabb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上的地方各级人民代表大会常务委员会应当有计划地组织代表参加履职学习培训和交流，提高代表履职能力。 -/
def norm_e614d2d8eabb_44 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "有计划地组织代表参加履职学习培训和交流，提高代表履职能力", .require⟩
theorem cases_e614d2d8eabb_44 : Cases norm_e614d2d8eabb_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_e614d2d8eabb_46 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_e614d2d8eabb_46 : Cases norm_e614d2d8eabb_46 .aligned .opposed := obligation _ _

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
-/
/- 原文节选　第四条　县级以上人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，推动文明行为促进工作与经济社会协调发展。 -/
def norm_0b7bbd2bd614_4 : Norm := ⟨"县级以上人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，推动文明行为促进工作与经济社会协调发展", .require⟩
theorem cases_0b7bbd2bd614_4 : Cases norm_0b7bbd2bd614_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。 -/
def norm_0b7bbd2bd614_9 : Norm := ⟨"县级以上人民政府及有关部门", "建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为", .require⟩
theorem cases_0b7bbd2bd614_9 : Cases norm_0b7bbd2bd614_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当践行社会主义核心价值观，树立国家意识、法治意识、社会责任意识，弘扬中华民族传统美德，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范。 -/
def norm_0b7bbd2bd614_11 : Norm := ⟨"公民", "践行社会主义核心价值观，树立国家意识、法治意识、社会责任意识，弘扬中华民族传统美德，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范", .require⟩
theorem cases_0b7bbd2bd614_11 : Cases norm_0b7bbd2bd614_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　餐饮服务经营者应当在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐，根据消费者需要提供公筷公勺和打包服务。 -/
def norm_0b7bbd2bd614_22 : Norm := ⟨"餐饮服务经营者", "在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐，根据消费者需要提供公筷公勺和打包服务", .require⟩
theorem cases_0b7bbd2bd614_22 : Cases norm_0b7bbd2bd614_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　施工单位应当文明施工，加强施工现场管理，设置防护设施、安全标志、警示标志等，防止扬尘、渣土、污水、噪音和有毒有害物质、气体等影响市容环境卫生，减少对周边正常生产生活的影响。 -/
def norm_0b7bbd2bd614_29 : Norm := ⟨"施工单位", "文明施工，加强施工现场管理，设置防护设施、安全标志、警示标志等，防止扬尘、渣土、污水、噪音和有毒有害物质、气体等影响市容环境卫生，减少对周边正常生产生活的影响", .require⟩
theorem cases_0b7bbd2bd614_29 : Cases norm_0b7bbd2bd614_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府及有关部门应当支持依法建立志愿服务组织，支持单位和个人依法从事志愿服务。 -/
def norm_0b7bbd2bd614_32 : Norm := ⟨"县级以上人民政府及有关部门", "支持依法建立志愿服务组织，支持单位和个人依法从事志愿服务", .require⟩
theorem cases_0b7bbd2bd614_32 : Cases norm_0b7bbd2bd614_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当开展文明城市、卫生城市、环境保护模范城市等创建活动，加强城市规划建设管理，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活，提供便捷高效的公共服务，促进城市和谐宜居。 -/
def norm_0b7bbd2bd614_35 : Norm := ⟨"县级以上人民政府", "开展文明城市、卫生城市、环境保护模范城市等创建活动，加强城市规划建设管理，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活，提供便捷高效的公共服务，促进城市和谐宜居", .require⟩
theorem cases_0b7bbd2bd614_35 : Cases norm_0b7bbd2bd614_35 .aligned .opposed := obligation _ _

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
-/
/- 原文节选　第七条　县级以上人民政府应当将家庭教育事业发展纳入国民经济和社会发展规划，将家庭教育工作经费纳入同级财政预算。 -/
def norm_fa3cc8e38677_7 : Norm := ⟨"县级以上人民政府", "将家庭教育事业发展纳入国民经济和社会发展规划，将家庭教育工作经费纳入同级财政预算", .require⟩
theorem cases_fa3cc8e38677_7 : Cases norm_fa3cc8e38677_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当建立健全部门联动机制，发挥在家庭教育中的主导作用，督促有关部门按照各自职责，做好家庭教育相关工作。 -/
def norm_fa3cc8e38677_18 : Norm := ⟨"县级以上人民政府", "建立健全部门联动机制，发挥在家庭教育中的主导作用，督促有关部门按照各自职责，做好家庭教育相关工作", .require⟩
theorem cases_fa3cc8e38677_18 : Cases norm_fa3cc8e38677_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当通过购买公共服务等方式，支持社会力量开展公益性的家庭教育指导服务。 -/
def norm_fa3cc8e38677_19 : Norm := ⟨"县级以上人民政府", "通过购买公共服务等方式，支持社会力量开展公益性的家庭教育指导服务", .require⟩
theorem cases_fa3cc8e38677_19 : Cases norm_fa3cc8e38677_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当建立特殊困境未成年人关爱救助机制，建立家庭教育指导服务综合信息平台，掌握特殊困境未成年人家庭教育情况，开展常态化、专业化家庭教育支持服务。 -/
def norm_fa3cc8e38677_33 : Norm := ⟨"各级人民政府", "建立特殊困境未成年人关爱救助机制，建立家庭教育指导服务综合信息平台，掌握特殊困境未成年人家庭教育情况，开展常态化、专业化家庭教育支持服务", .require⟩
theorem cases_fa3cc8e38677_33 : Cases norm_fa3cc8e38677_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级人民政府应当制定农村留守儿童关爱保护措施，组织开展针对留守儿童的关爱教育、心理辅导等活动。 -/
def norm_fa3cc8e38677_34 : Norm := ⟨"县级人民政府", "制定农村留守儿童关爱保护措施，组织开展针对留守儿童的关爱教育、心理辅导等活动", .require⟩
theorem cases_fa3cc8e38677_34 : Cases norm_fa3cc8e38677_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　家庭教育议事协调机构应当针对特殊困境家庭开展未成年人家庭教育状况的调查研究，为其父母或者其他家庭成员提出家庭教育对策建议。 -/
def norm_fa3cc8e38677_35 : Norm := ⟨"家庭教育议事协调机构", "针对特殊困境家庭开展未成年人家庭教育状况的调查研究，为其父母或者其他家庭成员提出家庭教育对策建议", .require⟩
theorem cases_fa3cc8e38677_35 : Cases norm_fa3cc8e38677_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　家庭教育服务机构应当为流动人口家庭提供家庭教育指导服务。 -/
def norm_fa3cc8e38677_36 : Norm := ⟨"家庭教育服务机构", "为流动人口家庭提供家庭教育指导服务", .require⟩
theorem cases_fa3cc8e38677_36 : Cases norm_fa3cc8e38677_36 .aligned .opposed := obligation _ _

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
-/
/- 原文节选　第六条　各级人民政府应当认真组织实施植树造林规划，落实目标责任制。 -/
def norm_b2061f3dfb25_6 : Norm := ⟨"各级人民政府", "认真组织实施植树造林规划，落实目标责任制", .require⟩
theorem cases_b2061f3dfb25_6 : Cases norm_b2061f3dfb25_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府林业行政部门应当对单位和个人生产、经营和使用的林木种子进行质量监督检查。 -/
def norm_b2061f3dfb25_8 : Norm := ⟨"县级以上人民政府林业行政部门", "对单位和个人生产、经营和使用的林木种子进行质量监督检查", .require⟩
theorem cases_b2061f3dfb25_8 : Cases norm_b2061f3dfb25_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当采取措施对具有特殊价值的野生植物资源予以保护。 -/
def norm_b2061f3dfb25_14 : Norm := ⟨"县级以上人民政府", "采取措施对具有特殊价值的野生植物资源予以保护", .require⟩
theorem cases_b2061f3dfb25_14 : Cases norm_b2061f3dfb25_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当有计划地发展薪炭林，推行改燃、改灶节材技术，逐步实行以煤、电、气代柴。 -/
def norm_b2061f3dfb25_15 : Norm := ⟨"各级人民政府", "有计划地发展薪炭林，推行改燃、改灶节材技术，逐步实行以煤、电、气代柴", .require⟩
theorem cases_b2061f3dfb25_15 : Cases norm_b2061f3dfb25_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府林业行政部门应当定期组织森林资源清查，建立资源档案，为编制经营方案、确定采伐限额提供依据。 -/
def norm_b2061f3dfb25_18 : Norm := ⟨"省人民政府林业行政部门", "定期组织森林资源清查，建立资源档案，为编制经营方案、确定采伐限额提供依据", .require⟩
theorem cases_b2061f3dfb25_18 : Cases norm_b2061f3dfb25_18 .aligned .opposed := obligation _ _

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
-/
/- 原文节选　第三条　各级人民政府应当加强对殡葬工作的领导，制定殡葬工作规划，把殡葬服务设施建设列入城乡建设规划和基本建设计划。 -/
def norm_d2ece5196b79_3 : Norm := ⟨"各级人民政府", "加强对殡葬工作的领导，制定殡葬工作规划，把殡葬服务设施建设列入城乡建设规划和基本建设计划", .require⟩
theorem cases_d2ece5196b79_3 : Cases norm_d2ece5196b79_3 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　殡葬服务单位应当加强对殡葬服务设备、设施的管理、更新，保证服务场所、设备、设施的整洁完好。 -/
def norm_d2ece5196b79_19 : Norm := ⟨"殡葬服务单位", "加强对殡葬服务设备、设施的管理、更新，保证服务场所、设备、设施的整洁完好", .require⟩
theorem cases_d2ece5196b79_19 : Cases norm_d2ece5196b79_19 .aligned .opposed := obligation _ _

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
-/
/- 原文节选　第四条　民办学校应当坚持中国共产党的领导，坚持社会主义办学方向，坚持教育公益性，对受教育者加强社会主义核心价值观教育，落实立德树人根本任务。 -/
def norm_eaf112ff735c_4 : Norm := ⟨"民办学校", "坚持中国共产党的领导，坚持社会主义办学方向，坚持教育公益性，对受教育者加强社会主义核心价值观教育，落实立德树人根本任务", .require⟩
theorem cases_eaf112ff735c_4 : Cases norm_eaf112ff735c_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　审批机关应当发给经批准正式设立的民办学校办学许可证。 -/
def norm_eaf112ff735c_7 : Norm := ⟨"审批机关", "发给经批准正式设立的民办学校办学许可证", .require⟩
theorem cases_eaf112ff735c_7 : Cases norm_eaf112ff735c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　民办学校应当设立学校理事会、董事会或者其他形式的决策机构并建立相应的监督机制。 -/
def norm_eaf112ff735c_11 : Norm := ⟨"民办学校", "设立学校理事会、董事会或者其他形式的决策机构并建立相应的监督机制", .require⟩
theorem cases_eaf112ff735c_11 : Cases norm_eaf112ff735c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　民办学校应当依法建立财务、会计制度和资产管理制度，对举办者投入民办学校的各类资产、受赠的财产以及办学积累等分别登记建账，依法管理和使用，并接受审批机关和其他有关部门的监督。 -/
def norm_eaf112ff735c_12 : Norm := ⟨"民办学校", "依法建立财务、会计制度和资产管理制度，对举办者投入民办学校的各类资产、受赠的财产以及办学积累等分别登记建账，依法管理和使用，并接受审批机关和其他有关部门的监督", .require⟩
theorem cases_eaf112ff735c_12 : Cases norm_eaf112ff735c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　民办学校应当按照招生简章或者招生广告的承诺，开设相应课程，开展教育教学活动，保证教育教学质量。 -/
def norm_eaf112ff735c_13 : Norm := ⟨"民办学校", "按照招生简章或者招生广告的承诺，开设相应课程，开展教育教学活动，保证教育教学质量", .require⟩
theorem cases_eaf112ff735c_13 : Cases norm_eaf112ff735c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府教育行政部门应当加强对民办学校的指导、管理和监督。 -/
def norm_eaf112ff735c_23 : Norm := ⟨"县级以上人民政府教育行政部门", "加强对民办学校的指导、管理和监督", .require⟩
theorem cases_eaf112ff735c_23 : Cases norm_eaf112ff735c_23 .aligned .opposed := obligation _ _

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
-/
/- 原文节选　第十三条　县级以上人民政府应当加强民族乡特色村寨的规划、建设、保护和利用，保留民族乡特色民居建筑原貌，对民族特色村寨建设给予扶持。 -/
def norm_ed8ac5f24ffd_13 : Norm := ⟨"县级以上人民政府", "加强民族乡特色村寨的规划、建设、保护和利用，保留民族乡特色民居建筑原貌，对民族特色村寨建设给予扶持", .require⟩
theorem cases_ed8ac5f24ffd_13 : Cases norm_ed8ac5f24ffd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当加强民族乡民族传统文化的保护和传承。 -/
def norm_ed8ac5f24ffd_14 : Norm := ⟨"县级以上人民政府", "加强民族乡民族传统文化的保护和传承", .require⟩
theorem cases_ed8ac5f24ffd_14 : Cases norm_ed8ac5f24ffd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当优先扶持民族乡传统手工艺发展。 -/
def norm_ed8ac5f24ffd_15 : Norm := ⟨"县级以上人民政府", "优先扶持民族乡传统手工艺发展", .require⟩
theorem cases_ed8ac5f24ffd_15 : Cases norm_ed8ac5f24ffd_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当加强民族乡水、电、路等基础设施建设，优先安排民族乡行政村、自然村公路的建设、管理和养护，支持具有水运条件的民族乡建设符合规划的航运设施。 -/
def norm_ed8ac5f24ffd_18 : Norm := ⟨"县级以上人民政府", "加强民族乡水、电、路等基础设施建设，优先安排民族乡行政村、自然村公路的建设、管理和养护，支持具有水运条件的民族乡建设符合规划的航运设施", .require⟩
theorem cases_ed8ac5f24ffd_18 : Cases norm_ed8ac5f24ffd_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府应当优先建设民族乡的通信基础设施，推进宽带网络全覆盖，完善宽带服务补偿机制。 -/
def norm_ed8ac5f24ffd_19 : Norm := ⟨"县级人民政府", "优先建设民族乡的通信基础设施，推进宽带网络全覆盖，完善宽带服务补偿机制", .require⟩
theorem cases_ed8ac5f24ffd_19 : Cases norm_ed8ac5f24ffd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当帮助民族乡加大农业经济结构调整，依托互联网加快发展以生态、山地、精品为特色的现代高效农业和优势产业。 -/
def norm_ed8ac5f24ffd_21 : Norm := ⟨"县级以上人民政府", "帮助民族乡加大农业经济结构调整，依托互联网加快发展以生态、山地、精品为特色的现代高效农业和优势产业", .require⟩
theorem cases_ed8ac5f24ffd_21 : Cases norm_ed8ac5f24ffd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当支持有条件的民族乡发展旅游业，制定旅游产业发展规划，并给予优先立项和资金扶持。 -/
def norm_ed8ac5f24ffd_23 : Norm := ⟨"县级以上人民政府", "支持有条件的民族乡发展旅游业，制定旅游产业发展规划，并给予优先立项和资金扶持", .require⟩
theorem cases_ed8ac5f24ffd_23 : Cases norm_ed8ac5f24ffd_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级人民政府应当制定民族乡扶贫开发计划，将贫困民族乡整体纳入扶贫规划，从资金安排和政策支持等方面对民族乡给予倾斜。 -/
def norm_ed8ac5f24ffd_24 : Norm := ⟨"县级人民政府", "制定民族乡扶贫开发计划，将贫困民族乡整体纳入扶贫规划，从资金安排和政策支持等方面对民族乡给予倾斜", .require⟩
theorem cases_ed8ac5f24ffd_24 : Cases norm_ed8ac5f24ffd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级人民政府应当在符合条件的高级中学设立民族班，并安排一定比例的民族乡少数民族学生入学。 -/
def norm_ed8ac5f24ffd_29 : Norm := ⟨"县级人民政府", "在符合条件的高级中学设立民族班，并安排一定比例的民族乡少数民族学生入学", .require⟩
theorem cases_ed8ac5f24ffd_29 : Cases norm_ed8ac5f24ffd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加大对民族乡医疗卫生事业的投入，完善乡村医疗网点建设，优先保障乡卫生院、村卫生室标准化建设和乡、村两级医疗卫生人才综合培养。 -/
def norm_ed8ac5f24ffd_30 : Norm := ⟨"县级以上人民政府", "加大对民族乡医疗卫生事业的投入，完善乡村医疗网点建设，优先保障乡卫生院、村卫生室标准化建设和乡、村两级医疗卫生人才综合培养", .require⟩
theorem cases_ed8ac5f24ffd_30 : Cases norm_ed8ac5f24ffd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强民族乡基本公共文化服务建设，按照基本公共文化服务标准，在提供基本公共文化产品和开展基本公共文化服务所需资金方面向民族乡倾斜。 -/
def norm_ed8ac5f24ffd_31 : Norm := ⟨"县级以上人民政府", "加强民族乡基本公共文化服务建设，按照基本公共文化服务标准，在提供基本公共文化产品和开展基本公共文化服务所需资金方面向民族乡倾斜", .require⟩
theorem cases_ed8ac5f24ffd_31 : Cases norm_ed8ac5f24ffd_31 .aligned .opposed := obligation _ _

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
-/
/- 原文节选　第十二条　各级人民政府应当将爱国卫生工作列入国民经济和社会发展计划，实行目标管理，使卫生状况的改善与经济社会发展相适应。 -/
def norm_75633743746a_12 : Norm := ⟨"各级人民政府", "将爱国卫生工作列入国民经济和社会发展计划，实行目标管理，使卫生状况的改善与经济社会发展相适应", .require⟩
theorem cases_75633743746a_12 : Cases norm_75633743746a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当根据经济发展情况，逐步增加投入，加强城乡特别是城市、旅游区的卫生基础设施建设，并采取切实有效的措施，加强维护和管理。 -/
def norm_75633743746a_13 : Norm := ⟨"各级人民政府", "根据经济发展情况，逐步增加投入，加强城乡特别是城市、旅游区的卫生基础设施建设，并采取切实有效的措施，加强维护和管理", .require⟩
theorem cases_75633743746a_13 : Cases norm_75633743746a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当组织开展创建卫生城市、卫生乡镇、卫生村寨和卫生先进单位的活动，提高城乡总体卫生水平。 -/
def norm_75633743746a_14 : Norm := ⟨"各级人民政府", "组织开展创建卫生城市、卫生乡镇、卫生村寨和卫生先进单位的活动，提高城乡总体卫生水平", .require⟩
theorem cases_75633743746a_14 : Cases norm_75633743746a_14 .aligned .opposed := obligation _ _

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
-/
/- 原文节选　第六条　各级人民政府应当将科普作为社会主义精神文明建设的重要组成部分，纳入国民经济和社会发展计划，加强科普场所、设施的建设和干部队伍的培养，为科普工作创造良好的环境和条件。 -/
def norm_6256590e2fc5_6 : Norm := ⟨"各级人民政府", "将科普作为社会主义精神文明建设的重要组成部分，纳入国民经济和社会发展计划，加强科普场所、设施的建设和干部队伍的培养，为科普工作创造良好的环境和条件", .require⟩
theorem cases_6256590e2fc5_6 : Cases norm_6256590e2fc5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村基层组织应当根据当地与社会发展的需要，围绕科学生产、文明生活，开展科普工作。 -/
def norm_6256590e2fc5_18 : Norm := ⟨"农村基层组织", "根据当地与社会发展的需要，围绕科学生产、文明生活，开展科普工作", .require⟩
theorem cases_6256590e2fc5_18 : Cases norm_6256590e2fc5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级各类学校及其他教育机构应当把科普作为素质教育的重要内容，组织学生开展形式多样的科普活动，培养其爱科学、学科学、讲科学、用科学的兴趣，提高其科学思维能力、动手能力和创造能力。 -/
def norm_6256590e2fc5_22 : Norm := ⟨"各级各类学校及其他教育机构", "把科普作为素质教育的重要内容，组织学生开展形式多样的科普活动，培养其爱科学、学科学、讲科学、用科学的兴趣，提高其科学思维能力、动手能力和创造能力", .require⟩
theorem cases_6256590e2fc5_22 : Cases norm_6256590e2fc5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当保障科普经费的投入，将科普经费列入财政预算，并随财政收入的增长逐步提高。 -/
def norm_6256590e2fc5_26 : Norm := ⟨"各级人民政府", "保障科普经费的投入，将科普经费列入财政预算，并随财政收入的增长逐步提高", .require⟩
theorem cases_6256590e2fc5_26 : Cases norm_6256590e2fc5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当制定政策和措施，鼓励和支持社会力量按照市场机制兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动。 -/
def norm_6256590e2fc5_27 : Norm := ⟨"各级人民政府", "制定政策和措施，鼓励和支持社会力量按照市场机制兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动", .require⟩
theorem cases_6256590e2fc5_27 : Cases norm_6256590e2fc5_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府必须将科普基础设施建设纳入城市规划和基本建设计划，加快对科技馆、博物馆、青少年科技活动中心、青少年宫、文化馆（站）、图书馆、科普画廊、科普教育基地等科普场所的建设、改造和利用。 -/
def norm_6256590e2fc5_28 : Norm := ⟨"各级人民政府", "将科普基础设施建设纳入城市规划和基本建设计划，加快对科技馆、博物馆、青少年科技活动中心、青少年宫、文化馆（站）、图书馆、科普画廊、科普教育基地等科普场所的建设、改造和利用", .require⟩
theorem cases_6256590e2fc5_28 : Cases norm_6256590e2fc5_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府及其有关部门应当加强科普队伍的建设，改善科普工作者的工作和生活条件，逐步提高其待遇。 -/
def norm_6256590e2fc5_29 : Norm := ⟨"各级人民政府及其有关部门", "加强科普队伍的建设，改善科普工作者的工作和生活条件，逐步提高其待遇", .require⟩
theorem cases_6256590e2fc5_29 : Cases norm_6256590e2fc5_29 .aligned .opposed := obligation _ _

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
-/
/- 原文节选　第四条　各级人民政府应当把科技资金投入纳入同级财政预算，逐步建立和完善以财政投入为引导，企业投入为主体，银行贷款为支撑，引进国内外资金为补充的多层次、多渠道科技资金投入体系。 -/
def norm_4f9d5559754f_4 : Norm := ⟨"各级人民政府", "把科技资金投入纳入同级财政预算，逐步建立和完善以财政投入为引导，企业投入为主体，银行贷款为支撑，引进国内外资金为补充的多层次、多渠道科技资金投入体系", .require⟩
theorem cases_4f9d5559754f_4 : Cases norm_4f9d5559754f_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当将科技三项费、科学事业费、科研基建费等纳入同级财政预算或者基建预算。 -/
def norm_4f9d5559754f_8 : Norm := ⟨"县级以上人民政府", "将科技三项费、科学事业费、科研基建费等纳入同级财政预算或者基建预算", .require⟩
theorem cases_4f9d5559754f_8 : Cases norm_4f9d5559754f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当逐步增加对农业科技资金的投入。 -/
def norm_4f9d5559754f_9 : Norm := ⟨"各级人民政府", "逐步增加对农业科技资金的投入", .require⟩
theorem cases_4f9d5559754f_9 : Cases norm_4f9d5559754f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业应当增加研究、开发、成果转化、高新技术产业化和科技服务的资金投入。 -/
def norm_4f9d5559754f_10 : Norm := ⟨"企业", "增加研究、开发、成果转化、高新技术产业化和科技服务的资金投入", .require⟩
theorem cases_4f9d5559754f_10 : Cases norm_4f9d5559754f_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及有关部门应当建立、完善科技资金财务管理制度、统计制度和审计制度。 -/
def norm_4f9d5559754f_24 : Norm := ⟨"各级人民政府及有关部门", "建立、完善科技资金财务管理制度、统计制度和审计制度", .require⟩
theorem cases_4f9d5559754f_24 : Cases norm_4f9d5559754f_24 .aligned .opposed := obligation _ _

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
-/
/- 原文节选　第四条　县级以上人民政府应当对红十字会给予扶持和资助，保障红十字会依法履行职责，并对其活动进行监督。 -/
def norm_3f23b75b7416_4 : Norm := ⟨"县级以上人民政府", "对红十字会给予扶持和资助，保障红十字会依法履行职责，并对其活动进行监督", .require⟩
theorem cases_3f23b75b7416_4 : Cases norm_3f23b75b7416_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何组织和个人不得拒绝、阻碍红十字会工作人员依法履行职责。 -/
def norm_3f23b75b7416_20 : Norm := ⟨"任何组织和个人", "拒绝、阻碍红十字会工作人员依法履行职责", .forbid⟩
theorem cases_3f23b75b7416_20 : Cases norm_3f23b75b7416_20 .opposed .aligned := prohibition _ _

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
-/
/- 原文节选　第三条　各级人民政府应当加强对绿化工作的领导，把绿化建设纳入国民经济和社会发展计划，制定绿化目标，实行任期目标责任制。 -/
def norm_e9f8a6ff89a5_3 : Norm := ⟨"各级人民政府", "加强对绿化工作的领导，把绿化建设纳入国民经济和社会发展计划，制定绿化目标，实行任期目标责任制", .require⟩
theorem cases_e9f8a6ff89a5_3 : Cases norm_e9f8a6ff89a5_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当积极开展绿化宣传教育，鼓励单位和个人种植树竹花草，发展绿化事业。 -/
def norm_e9f8a6ff89a5_6 : Norm := ⟨"各级人民政府", "积极开展绿化宣传教育，鼓励单位和个人种植树竹花草，发展绿化事业", .require⟩
theorem cases_e9f8a6ff89a5_6 : Cases norm_e9f8a6ff89a5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　绿化责任单位必须按照绿化规划和技术规程组织实施绿化，保证绿化质量和成效，完成绿化任务。 -/
def norm_e9f8a6ff89a5_11 : Norm := ⟨"绿化责任单位", "按照绿化规划和技术规程组织实施绿化，保证绿化质量和成效，完成绿化任务", .require⟩
theorem cases_e9f8a6ff89a5_11 : Cases norm_e9f8a6ff89a5_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当鼓励单位和个人种植纪念树，营造纪念林或者以其他形式兴办绿化事业。 -/
def norm_e9f8a6ff89a5_21 : Norm := ⟨"各级人民政府", "鼓励单位和个人种植纪念树，营造纪念林或者以其他形式兴办绿化事业", .require⟩
theorem cases_e9f8a6ff89a5_21 : Cases norm_e9f8a6ff89a5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当加强绿化的管护工作，根据实际需要，划定绿化管护责任区，制定管护责任制，对本行政区域内的绿化工作组织检查验收。 -/
def norm_e9f8a6ff89a5_27 : Norm := ⟨"各级人民政府", "加强绿化的管护工作，根据实际需要，划定绿化管护责任区，制定管护责任制，对本行政区域内的绿化工作组织检查验收", .require⟩
theorem cases_e9f8a6ff89a5_27 : Cases norm_e9f8a6ff89a5_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　单位和个人不得擅自占用林地、人工草坪、草地、城市绿化用地和苗圃地。 -/
def norm_e9f8a6ff89a5_29 : Norm := ⟨"单位和个人", "擅自占用林地、人工草坪、草地、城市绿化用地和苗圃地", .forbid⟩
theorem cases_e9f8a6ff89a5_29 : Cases norm_e9f8a6ff89a5_29 .opposed .aligned := prohibition _ _

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
-/
/- 原文节选　第四条　各级人民政府应当将老龄事业纳入国民经济和社会发展规划，将老龄事业经费列入同级财政预算，建立健全以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系，大力发展养老事业，保障老龄事业与经济社会协调发展。 -/
def norm_cf0eaed83d48_4 : Norm := ⟨"各级人民政府", "将老龄事业纳入国民经济和社会发展规划，将老龄事业经费列入同级财政预算，建立健全以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系，大力发展养老事业，保障老龄事业与经济社会协调发展", .require⟩
theorem cases_cf0eaed83d48_4 : Cases norm_cf0eaed83d48_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当在老年人状况统计、老年人优待维权、养老服务业发展、养老信息化等领域开展大数据应用，支持老龄科学研究，优化公共资源配置，提升老年人公共服务水平。 -/
def norm_cf0eaed83d48_6 : Norm := ⟨"县级以上人民政府", "在老年人状况统计、老年人优待维权、养老服务业发展、养老信息化等领域开展大数据应用，支持老龄科学研究，优化公共资源配置，提升老年人公共服务水平", .require⟩
theorem cases_cf0eaed83d48_6 : Cases norm_cf0eaed83d48_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当开展人口老龄化国情教育和敬老、养老、助老宣传教育活动，引导全社会树立尊重、关心、帮助老年人的风尚。 -/
def norm_cf0eaed83d48_7 : Norm := ⟨"各级人民政府及有关部门", "开展人口老龄化国情教育和敬老、养老、助老宣传教育活动，引导全社会树立尊重、关心、帮助老年人的风尚", .require⟩
theorem cases_cf0eaed83d48_7 : Cases norm_cf0eaed83d48_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　家庭成员应当尊重、关心和照料老年人。 -/
def norm_cf0eaed83d48_11 : Norm := ⟨"家庭成员", "尊重、关心和照料老年人", .require⟩
theorem cases_cf0eaed83d48_11 : Cases norm_cf0eaed83d48_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级人民政府应当对符合条件的贫困老年人给予最低生活保障。 -/
def norm_cf0eaed83d48_15 : Norm := ⟨"县级人民政府", "对符合条件的贫困老年人给予最低生活保障", .require⟩
theorem cases_cf0eaed83d48_15 : Cases norm_cf0eaed83d48_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将老年人纳入基本医疗保险保障范围，在老年人医疗保险待遇方面给予倾斜，并为医疗保险异地就医结算提供便利。 -/
def norm_cf0eaed83d48_16 : Norm := ⟨"县级以上人民政府", "将老年人纳入基本医疗保险保障范围，在老年人医疗保险待遇方面给予倾斜，并为医疗保险异地就医结算提供便利", .require⟩
theorem cases_cf0eaed83d48_16 : Cases norm_cf0eaed83d48_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当逐步建立老年人长期护理保障制度，通过发放护理补贴或者采取政府购买服务等方式，为经济困难、生活长期不能自理的老年人提供必要的护理保障。 -/
def norm_cf0eaed83d48_18 : Norm := ⟨"县级以上人民政府", "逐步建立老年人长期护理保障制度，通过发放护理补贴或者采取政府购买服务等方式，为经济困难、生活长期不能自理的老年人提供必要的护理保障", .require⟩
theorem cases_cf0eaed83d48_18 : Cases norm_cf0eaed83d48_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立80周岁以上老年人高龄津贴制度，并根据经济社会发展状况适时调整津贴标准。 -/
def norm_cf0eaed83d48_19 : Norm := ⟨"县级以上人民政府", "建立80周岁以上老年人高龄津贴制度，并根据经济社会发展状况适时调整津贴标准", .require⟩
theorem cases_cf0eaed83d48_19 : Cases norm_cf0eaed83d48_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当统筹医疗卫生与养老服务资源布局，推进医疗卫生与养老服务融合发展，发展健康养老产业。 -/
def norm_cf0eaed83d48_20 : Norm := ⟨"县级以上人民政府", "统筹医疗卫生与养老服务资源布局，推进医疗卫生与养老服务融合发展，发展健康养老产业", .require⟩
theorem cases_cf0eaed83d48_20 : Cases norm_cf0eaed83d48_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当采取措施，鼓励、引导、支持企业开发、生产、经营适应老年人需要的文化、体育、生活等产品和服务。 -/
def norm_cf0eaed83d48_23 : Norm := ⟨"各级人民政府", "采取措施，鼓励、引导、支持企业开发、生产、经营适应老年人需要的文化、体育、生活等产品和服务", .require⟩
theorem cases_cf0eaed83d48_23 : Cases norm_cf0eaed83d48_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当在公益性岗位控制规模内，根据实际需要合理开发养老服务辅助性岗位，鼓励就业困难人员和高校毕业生到养老服务业就业、创业。 -/
def norm_cf0eaed83d48_24 : Norm := ⟨"县级以上人民政府", "在公益性岗位控制规模内，根据实际需要合理开发养老服务辅助性岗位，鼓励就业困难人员和高校毕业生到养老服务业就业、创业", .require⟩
theorem cases_cf0eaed83d48_24 : Cases norm_cf0eaed83d48_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当通过购买服务、委托运营、以奖代补等方式，鼓励和引导医疗机构、专业服务机构、企业和社会组织发展社区居家养老服务，为居家的老年人提供生活照料、紧急救援、医疗护理、精神慰藉、心理咨询等服务。 -/
def norm_cf0eaed83d48_25 : Norm := ⟨"各级人民政府", "通过购买服务、委托运营、以奖代补等方式，鼓励和引导医疗机构、专业服务机构、企业和社会组织发展社区居家养老服务，为居家的老年人提供生活照料、紧急救援、医疗护理、精神慰藉、心理咨询等服务", .require⟩
theorem cases_cf0eaed83d48_25 : Cases norm_cf0eaed83d48_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当按照国家、行业、地方标准和服务协议为收住的老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务。 -/
def norm_cf0eaed83d48_28 : Norm := ⟨"养老机构", "按照国家、行业、地方标准和服务协议为收住的老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务", .require⟩
theorem cases_cf0eaed83d48_28 : Cases norm_cf0eaed83d48_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　医疗机构应当为老年人就医提供方便和优先服务。 -/
def norm_cf0eaed83d48_30 : Norm := ⟨"医疗机构", "为老年人就医提供方便和优先服务", .require⟩
theorem cases_cf0eaed83d48_30 : Cases norm_cf0eaed83d48_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当为老年人参与社会发展创造条件。 -/
def norm_cf0eaed83d48_35 : Norm := ⟨"县级以上人民政府", "为老年人参与社会发展创造条件", .require⟩
theorem cases_cf0eaed83d48_35 : Cases norm_cf0eaed83d48_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当加大投入，发展老年教育事业，将老年教育列入教育发展规划和终身教育体系，均衡配置各类老年教育资源，优化老年教学课程设置，对经济困难的老年学员减免学费，为老年人接受终身教育创造条件。 -/
def norm_cf0eaed83d48_37 : Norm := ⟨"县级以上人民政府", "加大投入，发展老年教育事业，将老年教育列入教育发展规划和终身教育体系，均衡配置各类老年教育资源，优化老年教学课程设置，对经济困难的老年学员减免学费，为老年人接受终身教育创造条件", .require⟩
theorem cases_cf0eaed83d48_37 : Cases norm_cf0eaed83d48_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当将老年文化体育设施建设纳入城市总体规划，建设与辖区老年人口规模相适应的老年文体活动场所。 -/
def norm_cf0eaed83d48_38 : Norm := ⟨"县级以上人民政府", "将老年文化体育设施建设纳入城市总体规划，建设与辖区老年人口规模相适应的老年文体活动场所", .require⟩
theorem cases_cf0eaed83d48_38 : Cases norm_cf0eaed83d48_38 .aligned .opposed := obligation _ _

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
-/
/- 原文节选　第三条　县级以上人民政府应当将专利工作纳入国民经济和社会发展规划，健全专利工作体系，保障专利事业发展经费，促进专利事业发展。 -/
def norm_51601a62dbff_3 : Norm := ⟨"县级以上人民政府", "将专利工作纳入国民经济和社会发展规划，健全专利工作体系，保障专利事业发展经费，促进专利事业发展", .require⟩
theorem cases_51601a62dbff_3 : Cases norm_51601a62dbff_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当加强专利宣传教育，普及专利知识，增强全社会的专利意识。 -/
def norm_51601a62dbff_5 : Norm := ⟨"县级以上人民政府及其有关部门", "加强专利宣传教育，普及专利知识，增强全社会的专利意识", .require⟩
theorem cases_51601a62dbff_5 : Cases norm_51601a62dbff_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立健全专利创造和运用激励机制，支持专利申请，重点扶持符合国家和本省产业政策、具有较高技术水平的专利产业化项目，促进专利运用。 -/
def norm_51601a62dbff_7 : Norm := ⟨"县级以上人民政府", "建立健全专利创造和运用激励机制，支持专利申请，重点扶持符合国家和本省产业政策、具有较高技术水平的专利产业化项目，促进专利运用", .require⟩
theorem cases_51601a62dbff_7 : Cases norm_51601a62dbff_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当设立专项资金，用于促进专利运用、资助专利申请、专利奖励、专利宣传培训、专利人才培养、专利保护和服务等相关工作。 -/
def norm_51601a62dbff_8 : Norm := ⟨"县级以上人民政府", "设立专项资金，用于促进专利运用、资助专利申请、专利奖励、专利宣传培训、专利人才培养、专利保护和服务等相关工作", .require⟩
theorem cases_51601a62dbff_8 : Cases norm_51601a62dbff_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当制定和实施专利人才培养计划，加强对专利人才的培养，促进专利人才向职业化、专业化和市场化方向发展。 -/
def norm_51601a62dbff_9 : Norm := ⟨"县级以上人民政府及其有关部门", "制定和实施专利人才培养计划，加强对专利人才的培养，促进专利人才向职业化、专业化和市场化方向发展", .require⟩
theorem cases_51601a62dbff_9 : Cases norm_51601a62dbff_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　被授予专利权的单位应当给予职务发明创造的发明人、设计人奖励和报酬。 -/
def norm_51601a62dbff_11 : Norm := ⟨"被授予专利权的单位", "给予职务发明创造的发明人、设计人奖励和报酬", .require⟩
theorem cases_51601a62dbff_11 : Cases norm_51601a62dbff_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立专利违法行为举报奖励制度，对查证属实的举报给予奖励，并为举报人保密。 -/
def norm_51601a62dbff_30 : Norm := ⟨"县级以上人民政府", "建立专利违法行为举报奖励制度，对查证属实的举报给予奖励，并为举报人保密", .require⟩
theorem cases_51601a62dbff_30 : Cases norm_51601a62dbff_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　专利管理部门应当建立专利案件信息公开制度，依法公开案件信息，将专利案件信息纳入社会征信体系。 -/
def norm_51601a62dbff_31 : Norm := ⟨"专利管理部门", "建立专利案件信息公开制度，依法公开案件信息，将专利案件信息纳入社会征信体系", .require⟩
theorem cases_51601a62dbff_31 : Cases norm_51601a62dbff_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　学校应当加强知识产权普及教育，鼓励开展学生发明创造竞赛活动，培养学生创新观念和专利意识。 -/
def norm_51601a62dbff_36 : Norm := ⟨"学校", "加强知识产权普及教育，鼓励开展学生发明创造竞赛活动，培养学生创新观念和专利意识", .require⟩
theorem cases_51601a62dbff_36 : Cases norm_51601a62dbff_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府及其有关部门应当组织实施知识产权优势企业培育工程，重点培育具有市场竞争力的知识产权优势企业，并给予资金扶持。 -/
def norm_51601a62dbff_40 : Norm := ⟨"县级以上人民政府及其有关部门", "组织实施知识产权优势企业培育工程，重点培育具有市场竞争力的知识产权优势企业，并给予资金扶持", .require⟩
theorem cases_51601a62dbff_40 : Cases norm_51601a62dbff_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当将专利申请量、授权量、每万人口发明专利拥有量等指标纳入经济社会发展统计调查范围。 -/
def norm_51601a62dbff_43 : Norm := ⟨"县级以上人民政府", "将专利申请量、授权量、每万人口发明专利拥有量等指标纳入经济社会发展统计调查范围", .require⟩
theorem cases_51601a62dbff_43 : Cases norm_51601a62dbff_43 .aligned .opposed := obligation _ _

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
-/
/- 原文节选　第四条　县级以上人民政府应当将中医药事业纳入国民经济和社会发展规划，建立健全中医药管理体系、服务体系和保障体系，统筹推进中医药事业发展。 -/
def norm_4702428dd60a_4 : Norm := ⟨"县级以上人民政府", "将中医药事业纳入国民经济和社会发展规划，建立健全中医药管理体系、服务体系和保障体系，统筹推进中医药事业发展", .require⟩
theorem cases_4702428dd60a_4 : Cases norm_4702428dd60a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当建立完善中医药工作联席会议制度，协调解决中医药事业发展中的重大问题，督促有关部门履行中医药管理职责，采取措施为中医药事业的发展提供条件和保障。 -/
def norm_4702428dd60a_6 : Norm := ⟨"省人民政府", "建立完善中医药工作联席会议制度，协调解决中医药事业发展中的重大问题，督促有关部门履行中医药管理职责，采取措施为中医药事业的发展提供条件和保障", .require⟩
theorem cases_4702428dd60a_6 : Cases norm_4702428dd60a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当对中医药发展作出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。 -/
def norm_4702428dd60a_7 : Norm := ⟨"县级以上人民政府及其有关部门", "对中医药发展作出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励", .require⟩
theorem cases_4702428dd60a_7 : Cases norm_4702428dd60a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　举办中医医疗机构应当按照国家有关医疗机构管理的规定办理审批手续。 -/
def norm_4702428dd60a_10 : Norm := ⟨"举办中医医疗机构", "按照国家有关医疗机构管理的规定办理审批手续", .require⟩
theorem cases_4702428dd60a_10 : Cases norm_4702428dd60a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当推进中西医资源整合、优势互补、协同创新，支持建立综合医院、专科医院中西医联合会诊制度，制定完善中西医结合诊疗方案，开展重大疑难疾病中西医联合攻关，形成临床治疗、疾病防控、科学研究的中西医协同机制。 -/
def norm_4702428dd60a_12 : Norm := ⟨"县级以上人民政府", "推进中西医资源整合、优势互补、协同创新，支持建立综合医院、专科医院中西医联合会诊制度，制定完善中西医结合诊疗方案，开展重大疑难疾病中西医联合攻关，形成临床治疗、疾病防控、科学研究的中西医协同机制", .require⟩
theorem cases_4702428dd60a_12 : Cases norm_4702428dd60a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当支持医疗机构开展中医药预防、保健服务，按照国家有关规定将其纳入基本公共卫生服务项目统筹实施。 -/
def norm_4702428dd60a_13 : Norm := ⟨"县级以上人民政府", "支持医疗机构开展中医药预防、保健服务，按照国家有关规定将其纳入基本公共卫生服务项目统筹实施", .require⟩
theorem cases_4702428dd60a_13 : Cases norm_4702428dd60a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当将中医药服务纳入公共卫生服务体系，支持医疗卫生机构运用中医药理论和技术方法，提升中医药对重大疾病、慢性疾病及传染病的防治能力，建立中医药全程参与机制，强化中医药深度介入诊疗，形成覆盖预防、治疗和康复全过程的诊疗方案。 -/
def norm_4702428dd60a_14 : Norm := ⟨"县级以上人民政府", "将中医药服务纳入公共卫生服务体系，支持医疗卫生机构运用中医药理论和技术方法，提升中医药对重大疾病、慢性疾病及传染病的防治能力，建立中医药全程参与机制，强化中医药深度介入诊疗，形成覆盖预防、治疗和康复全过程的诊疗方案", .require⟩
theorem cases_4702428dd60a_14 : Cases norm_4702428dd60a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当发挥中医药在突发公共卫生事件应急处置中的作用，将中医药相关机构和人员纳入紧急医学救援体系，加强中医药应急物资、设备、设施、技术与人才资源储备，将中成药、中药饮片、中药制剂纳入应急药品储备清单，加强中医类紧急医学救援基地和应急救援队伍建设。 -/
def norm_4702428dd60a_15 : Norm := ⟨"县级以上人民政府", "发挥中医药在突发公共卫生事件应急处置中的作用，将中医药相关机构和人员纳入紧急医学救援体系，加强中医药应急物资、设备、设施、技术与人才资源储备，将中成药、中药饮片、中药制剂纳入应急药品储备清单，加强中医类紧急医学救援基地和应急救援队伍建设", .require⟩
theorem cases_4702428dd60a_15 : Cases norm_4702428dd60a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当加大对民族医药的支持保护力度，发挥以苗族医药、布依族医药、侗族医药等为代表的本省民族医药资源优势，鼓励举办民族医医疗机构，推动民族医药理论和实践的发展。 -/
def norm_4702428dd60a_16 : Norm := ⟨"省人民政府", "加大对民族医药的支持保护力度，发挥以苗族医药、布依族医药、侗族医药等为代表的本省民族医药资源优势，鼓励举办民族医医疗机构，推动民族医药理论和实践的发展", .require⟩
theorem cases_4702428dd60a_16 : Cases norm_4702428dd60a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府中医药主管部门应当加快推进中医药数据体系建设，建立跨医疗机构中西医协作的数据共享交换机制，推动区域全民健康信息平台健康医疗大数据的汇聚。 -/
def norm_4702428dd60a_18 : Norm := ⟨"省人民政府中医药主管部门", "加快推进中医药数据体系建设，建立跨医疗机构中西医协作的数据共享交换机制，推动区域全民健康信息平台健康医疗大数据的汇聚", .require⟩
theorem cases_4702428dd60a_18 : Cases norm_4702428dd60a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当组织有关部门对本省中药资源进行定期普查和动态监测，建立中药数据库和特有中药材种质资源库、基因库。 -/
def norm_4702428dd60a_19 : Norm := ⟨"省人民政府", "组织有关部门对本省中药资源进行定期普查和动态监测，建立中药数据库和特有中药材种质资源库、基因库", .require⟩
theorem cases_4702428dd60a_19 : Cases norm_4702428dd60a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府中医药主管部门应当会同药品监管、农业农村等有关部门制定黔产道地中药材目录和标准质量评价体系，加强对黔产道地中药材的原产地、种源、种质和品牌保护。 -/
def norm_4702428dd60a_20 : Norm := ⟨"省人民政府中医药主管部门", "会同药品监管、农业农村等有关部门制定黔产道地中药材目录和标准质量评价体系，加强对黔产道地中药材的原产地、种源、种质和品牌保护", .require⟩
theorem cases_4702428dd60a_20 : Cases norm_4702428dd60a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当完善中药材资源分级保护、野生中药材物种分级保护制度，依法加强药用野生动植物及其栖息地保护，建立野生中药材资源抚育基地和濒危稀缺中药材种植养殖基地，依法加强珍稀濒危药用野生动植物保护、繁育和替代研究。 -/
def norm_4702428dd60a_21 : Norm := ⟨"县级以上人民政府", "完善中药材资源分级保护、野生中药材物种分级保护制度，依法加强药用野生动植物及其栖息地保护，建立野生中药材资源抚育基地和濒危稀缺中药材种植养殖基地，依法加强珍稀濒危药用野生动植物保护、繁育和替代研究", .require⟩
theorem cases_4702428dd60a_21 : Cases norm_4702428dd60a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当鼓励发展中药材规范化、生态化种植养殖，严格农药、肥料、植物生长调节剂等农业投入品的使用管理，提升中药材质量。 -/
def norm_4702428dd60a_22 : Norm := ⟨"县级以上人民政府", "鼓励发展中药材规范化、生态化种植养殖，严格农药、肥料、植物生长调节剂等农业投入品的使用管理，提升中药材质量", .require⟩
theorem cases_4702428dd60a_22 : Cases norm_4702428dd60a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当建立健全中医药人才培养机制，形成院校教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。 -/
def norm_4702428dd60a_28 : Norm := ⟨"省人民政府", "建立健全中医药人才培养机制，形成院校教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系", .require⟩
theorem cases_4702428dd60a_28 : Cases norm_4702428dd60a_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府教育主管部门应当支持中医药重点学科建设，支持办好中医药类专业，鼓励有条件的高等院校和中等职业学校开办中医药类专业特别是民族医药类专业。 -/
def norm_4702428dd60a_29 : Norm := ⟨"省人民政府教育主管部门", "支持中医药重点学科建设，支持办好中医药类专业，鼓励有条件的高等院校和中等职业学校开办中医药类专业特别是民族医药类专业", .require⟩
theorem cases_4702428dd60a_29 : Cases norm_4702428dd60a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当将师承教育融入院校教育、继续教育，支持有丰富临床经验和技术专长的中医医师和中药专业人员带徒授业，带徒授业情况按照规定作为职称评审、评优评先的相关依据。 -/
def norm_4702428dd60a_30 : Norm := ⟨"县级以上人民政府", "将师承教育融入院校教育、继续教育，支持有丰富临床经验和技术专长的中医医师和中药专业人员带徒授业，带徒授业情况按照规定作为职称评审、评优评先的相关依据", .require⟩
theorem cases_4702428dd60a_30 : Cases norm_4702428dd60a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府中医药主管部门应当制定中医药人员在职培训计划，建设中医药继续教育基地，组织开展医务人员中医药基本知识和技能培训。 -/
def norm_4702428dd60a_31 : Norm := ⟨"县级以上人民政府中医药主管部门", "制定中医药人员在职培训计划，建设中医药继续教育基地，组织开展医务人员中医药基本知识和技能培训", .require⟩
theorem cases_4702428dd60a_31 : Cases norm_4702428dd60a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当组织有关部门发展中西医结合教育，培养高层次的中西医结合人才。 -/
def norm_4702428dd60a_32 : Norm := ⟨"省人民政府", "组织有关部门发展中西医结合教育，培养高层次的中西医结合人才", .require⟩
theorem cases_4702428dd60a_32 : Cases norm_4702428dd60a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当制定中医药人才政策，支持中医执业医师和中医药专业毕业生到基层医疗卫生机构从事中医药服务，并在职称评定、职级晋升、进修培养等方面给予优先考虑，落实向基层倾斜的工资政策。 -/
def norm_4702428dd60a_33 : Norm := ⟨"县级以上人民政府", "制定中医药人才政策，支持中医执业医师和中医药专业毕业生到基层医疗卫生机构从事中医药服务，并在职称评定、职级晋升、进修培养等方面给予优先考虑，落实向基层倾斜的工资政策", .require⟩
theorem cases_4702428dd60a_33 : Cases norm_4702428dd60a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府有关部门应当加强中医药循证医学能力建设，开展中医药有效性、安全性和经济性证据的循证医学系统评价研究，筛选并及时向社会发布中医优势病种、中医适宜技术和疗效显著的中药制剂目录，提升中医药研究与临床实践水平。 -/
def norm_4702428dd60a_35 : Norm := ⟨"省人民政府有关部门", "加强中医药循证医学能力建设，开展中医药有效性、安全性和经济性证据的循证医学系统评价研究，筛选并及时向社会发布中医优势病种、中医适宜技术和疗效显著的中药制剂目录，提升中医药研究与临床实践水平", .require⟩
theorem cases_4702428dd60a_35 : Cases norm_4702428dd60a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府科技主管部门应当会同有关部门建立符合中医药规律和特点的科研评价体系，建立第三方科研评价机制。 -/
def norm_4702428dd60a_36 : Norm := ⟨"省人民政府科技主管部门", "会同有关部门建立符合中医药规律和特点的科研评价体系，建立第三方科研评价机制", .require⟩
theorem cases_4702428dd60a_36 : Cases norm_4702428dd60a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府应当建立中医药科技创新激励制度。 -/
def norm_4702428dd60a_37 : Norm := ⟨"省人民政府", "建立中医药科技创新激励制度", .require⟩
theorem cases_4702428dd60a_37 : Cases norm_4702428dd60a_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府中医药主管部门应当组织搜集、整理、研究本省中医药经典名方、验方，制定目录予以保护，并鼓励推广、开发和应用。 -/
def norm_4702428dd60a_38 : Norm := ⟨"省人民政府中医药主管部门", "组织搜集、整理、研究本省中医药经典名方、验方，制定目录予以保护，并鼓励推广、开发和应用", .require⟩
theorem cases_4702428dd60a_38 : Cases norm_4702428dd60a_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府中医药主管部门应当组织遴选本行政区域的中医药学术传承项目和传承人，支持建设国医大师、名中医、民族医药专家工作室，开展历代名家学术思想研究，传承推广中医药学术和临床经验。 -/
def norm_4702428dd60a_39 : Norm := ⟨"县级以上人民政府中医药主管部门", "组织遴选本行政区域的中医药学术传承项目和传承人，支持建设国医大师、名中医、民族医药专家工作室，开展历代名家学术思想研究，传承推广中医药学术和临床经验", .require⟩
theorem cases_4702428dd60a_39 : Cases norm_4702428dd60a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府有关部门应当加强对中医药经典名方、秘方、验方、诊疗技术、炮制技术、科研成果等知识产权保护。 -/
def norm_4702428dd60a_40 : Norm := ⟨"县级以上人民政府有关部门", "加强对中医药经典名方、秘方、验方、诊疗技术、炮制技术、科研成果等知识产权保护", .require⟩
theorem cases_4702428dd60a_40 : Cases norm_4702428dd60a_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府应当推动以苗族医药、布依族医药、侗族医药等为代表的本省民族医药传承与发展，加大对民族医药传承创新、应用发展和人才培养的扶持力度，推进民族医药研究和资源保护开发。 -/
def norm_4702428dd60a_41 : Norm := ⟨"省人民政府", "推动以苗族医药、布依族医药、侗族医药等为代表的本省民族医药传承与发展，加大对民族医药传承创新、应用发展和人才培养的扶持力度，推进民族医药研究和资源保护开发", .require⟩
theorem cases_4702428dd60a_41 : Cases norm_4702428dd60a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当加强中医药文化宣传，普及中医药知识，建设中医药文化宣传教育基地，推动中小学结合课程内容开展中医药文化教育，提高公民中医药健康文化素养。 -/
def norm_4702428dd60a_42 : Norm := ⟨"县级以上人民政府", "加强中医药文化宣传，普及中医药知识，建设中医药文化宣传教育基地，推动中小学结合课程内容开展中医药文化教育，提高公民中医药健康文化素养", .require⟩
theorem cases_4702428dd60a_42 : Cases norm_4702428dd60a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当根据本行政区域的中医药资源和人才优势,开展中医药对外交流与合作，推动中医药文化国际传播。 -/
def norm_4702428dd60a_43 : Norm := ⟨"县级以上人民政府", "根据本行政区域的中医药资源和人才优势,开展中医药对外交流与合作，推动中医药文化国际传播", .require⟩
theorem cases_4702428dd60a_43 : Cases norm_4702428dd60a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府应当推动中医药产业高质量发展,统筹规划，加强中医药产业融合发展，建设中医药现代产业体系。 -/
def norm_4702428dd60a_44 : Norm := ⟨"省人民政府", "推动中医药产业高质量发展,统筹规划，加强中医药产业融合发展，建设中医药现代产业体系", .require⟩
theorem cases_4702428dd60a_44 : Cases norm_4702428dd60a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当组织有关部门编制中药材种植养殖规划,加强良种繁育基地和规范化种植养殖基地建设，推广中药材种植养殖技术，培育经营主体，推动农企联结，引导股份合作，提升中药材种植养殖产业化水平。 -/
def norm_4702428dd60a_45 : Norm := ⟨"县级以上人民政府", "组织有关部门编制中药材种植养殖规划,加强良种繁育基地和规范化种植养殖基地建设，推广中药材种植养殖技术，培育经营主体，推动农企联结，引导股份合作，提升中药材种植养殖产业化水平", .require⟩
theorem cases_4702428dd60a_45 : Cases norm_4702428dd60a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强中药材生产加工基地建设，支持中药材生产企业装备升级、技术集成和工艺创新，推动中药材采集、储藏、加工和中药饮片炮制等标准化、规模化、集约化发展。 -/
def norm_4702428dd60a_46 : Norm := ⟨"县级以上人民政府", "加强中药材生产加工基地建设，支持中药材生产企业装备升级、技术集成和工艺创新，推动中药材采集、储藏、加工和中药饮片炮制等标准化、规模化、集约化发展", .require⟩
theorem cases_4702428dd60a_46 : Cases norm_4702428dd60a_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当支持中药材专业市场建设，发展中药材现代商贸服务，完善仓储物流、电子商务等配套建设，运用大数据技术加强中药材生产信息搜集、质量监测、价格动态分析和预测预警。 -/
def norm_4702428dd60a_47 : Norm := ⟨"县级以上人民政府", "支持中药材专业市场建设，发展中药材现代商贸服务，完善仓储物流、电子商务等配套建设，运用大数据技术加强中药材生产信息搜集、质量监测、价格动态分析和预测预警", .require⟩
theorem cases_4702428dd60a_47 : Cases norm_4702428dd60a_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当支持企业开发中药保健用品、食疗药膳等具有本省特色的中医药健康产品，丰富中医药健康产品种类，推动中医药健康产业发展。 -/
def norm_4702428dd60a_48 : Norm := ⟨"县级以上人民政府", "支持企业开发中药保健用品、食疗药膳等具有本省特色的中医药健康产品，丰富中医药健康产品种类，推动中医药健康产业发展", .require⟩
theorem cases_4702428dd60a_48 : Cases norm_4702428dd60a_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当鼓励中医药养生保健服务发展，支持社会力量举办中医养生保健机构，开展中医健康辨识评估、咨询指导、养生调理等中医药养生保健服务。 -/
def norm_4702428dd60a_49 : Norm := ⟨"县级以上人民政府", "鼓励中医药养生保健服务发展，支持社会力量举办中医养生保健机构，开展中医健康辨识评估、咨询指导、养生调理等中医药养生保健服务", .require⟩
theorem cases_4702428dd60a_49 : Cases norm_4702428dd60a_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当发展中医药健康养老服务，建设融医疗、护理、康复等为一体的中医药特色医养结合基地，打造以休闲养生、健康养老、生态疗养、中医保健、健康食品等为特色的健康小镇或者园区。 -/
def norm_4702428dd60a_50 : Norm := ⟨"县级以上人民政府", "发展中医药健康养老服务，建设融医疗、护理、康复等为一体的中医药特色医养结合基地，打造以休闲养生、健康养老、生态疗养、中医保健、健康食品等为特色的健康小镇或者园区", .require⟩
theorem cases_4702428dd60a_50 : Cases norm_4702428dd60a_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当推动中医药与文化、旅游、体育等产业融合发展。 -/
def norm_4702428dd60a_52 : Norm := ⟨"县级以上人民政府", "推动中医药与文化、旅游、体育等产业融合发展", .require⟩
theorem cases_4702428dd60a_52 : Cases norm_4702428dd60a_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府应当推动中医药国际贸易发展，将中医药国际贸易纳入本省对外贸易发展总体规划，扩大中医药对外投资和贸易，为中医药国际服务贸易发展提供公共资源保障。 -/
def norm_4702428dd60a_53 : Norm := ⟨"省人民政府", "推动中医药国际贸易发展，将中医药国际贸易纳入本省对外贸易发展总体规划，扩大中医药对外投资和贸易，为中医药国际服务贸易发展提供公共资源保障", .require⟩
theorem cases_4702428dd60a_53 : Cases norm_4702428dd60a_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府中医药主管部门应当建立中医药产业统计监测体系，完善中医药产业统计制度，提升中医药产业发展水平监测指标，推动中医药产业健康发展。 -/
def norm_4702428dd60a_54 : Norm := ⟨"省人民政府中医药主管部门", "建立中医药产业统计监测体系，完善中医药产业统计制度，提升中医药产业发展水平监测指标，推动中医药产业健康发展", .require⟩
theorem cases_4702428dd60a_54 : Cases norm_4702428dd60a_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当将中医药事业发展经费纳入本级财政预算，对中医药公共卫生服务、产业、人才培养给予重点扶持。 -/
def norm_4702428dd60a_55 : Norm := ⟨"县级以上人民政府", "将中医药事业发展经费纳入本级财政预算，对中医药公共卫生服务、产业、人才培养给予重点扶持", .require⟩
theorem cases_4702428dd60a_55 : Cases norm_4702428dd60a_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当完善中医药管理体系，健全中医药管理机构，配备专门的中医药管理人员。 -/
def norm_4702428dd60a_56 : Norm := ⟨"县级以上人民政府", "完善中医药管理体系，健全中医药管理机构，配备专门的中医药管理人员", .require⟩
theorem cases_4702428dd60a_56 : Cases norm_4702428dd60a_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当拓宽融资渠道，发挥财政资金的引导作用，鼓励社会资金投向中医药事业、产业发展，扶持中医药重点项目。 -/
def norm_4702428dd60a_57 : Norm := ⟨"县级以上人民政府", "拓宽融资渠道，发挥财政资金的引导作用，鼓励社会资金投向中医药事业、产业发展，扶持中医药重点项目", .require⟩
theorem cases_4702428dd60a_57 : Cases norm_4702428dd60a_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　中医药行业组织应当建立健全行业规范，加强行业自律，维护行业合法权益，组织开展行业交流。 -/
def norm_4702428dd60a_59 : Norm := ⟨"中医药行业组织", "建立健全行业规范，加强行业自律，维护行业合法权益，组织开展行业交流", .require⟩
theorem cases_4702428dd60a_59 : Cases norm_4702428dd60a_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民代表大会常务委员会应当加强中医药事业发展的监督，定期听取和审议同级人民政府中医药事业发展情况的报告，检查督促中医药工作开展。 -/
def norm_4702428dd60a_62 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强中医药事业发展的监督，定期听取和审议同级人民政府中医药事业发展情况的报告，检查督促中医药工作开展", .require⟩
theorem cases_4702428dd60a_62 : Cases norm_4702428dd60a_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府中医药主管部门应当加强完善中医药执法监督工作，加强对中医药技术和服务内容的监督检查。 -/
def norm_4702428dd60a_64 : Norm := ⟨"县级以上人民政府中医药主管部门", "加强完善中医药执法监督工作，加强对中医药技术和服务内容的监督检查", .require⟩
theorem cases_4702428dd60a_64 : Cases norm_4702428dd60a_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　省人民政府中医药主管部门应当会同有关部门建立省中医药标准委员会，制定和推广中医药服务、技术、产品、管理等领域的地方标准和技术规范，完善本省中医药标准体系。 -/
def norm_4702428dd60a_65 : Norm := ⟨"省人民政府中医药主管部门", "会同有关部门建立省中医药标准委员会，制定和推广中医药服务、技术、产品、管理等领域的地方标准和技术规范，完善本省中医药标准体系", .require⟩
theorem cases_4702428dd60a_65 : Cases norm_4702428dd60a_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　省人民政府中医药主管部门应当会同有关部门加强中医药领域信用体系建设，建立信用记录制度，相关信用信息纳入信用信息共享平台，完善信用约束机制，按照规定实施守信联合激励和失信联合惩戒。 -/
def norm_4702428dd60a_66 : Norm := ⟨"省人民政府中医药主管部门", "会同有关部门加强中医药领域信用体系建设，建立信用记录制度，相关信用信息纳入信用信息共享平台，完善信用约束机制，按照规定实施守信联合激励和失信联合惩戒", .require⟩
theorem cases_4702428dd60a_66 : Cases norm_4702428dd60a_66 .aligned .opposed := obligation _ _

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
-/
/- 原文节选　第四条　县级以上人民政府应当加强中小企业诚信建设，引导中小企业诚信经营，帮助信用优质企业在经济和社会活动中更好地发展。 -/
def norm_65b7053ef4fc_4 : Norm := ⟨"县级以上人民政府", "加强中小企业诚信建设，引导中小企业诚信经营，帮助信用优质企业在经济和社会活动中更好地发展", .require⟩
theorem cases_65b7053ef4fc_4 : Cases norm_65b7053ef4fc_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当通过各种途径，鼓励中小企业参与公共管理政策的制定。 -/
def norm_65b7053ef4fc_5 : Norm := ⟨"县级以上人民政府", "通过各种途径，鼓励中小企业参与公共管理政策的制定", .require⟩
theorem cases_65b7053ef4fc_5 : Cases norm_65b7053ef4fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府统计机构应当落实国家中小企业统计监测制度，加强对中小企业的统计调查和监测分析，定期发布中小企业有关信息。 -/
def norm_65b7053ef4fc_6 : Norm := ⟨"县级以上人民政府统计机构", "落实国家中小企业统计监测制度，加强对中小企业的统计调查和监测分析，定期发布中小企业有关信息", .require⟩
theorem cases_65b7053ef4fc_6 : Cases norm_65b7053ef4fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当及时公布惠企政策清单，做好政策宣传和辅导，主动精准向中小企业推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及中小企业。 -/
def norm_65b7053ef4fc_8 : Norm := ⟨"县级以上人民政府及其有关部门", "及时公布惠企政策清单，做好政策宣传和辅导，主动精准向中小企业推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及中小企业", .require⟩
theorem cases_65b7053ef4fc_8 : Cases norm_65b7053ef4fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当在本级财政预算中安排中小企业发展专项资金，支持中小企业发展。 -/
def norm_65b7053ef4fc_9 : Norm := ⟨"省人民政府", "在本级财政预算中安排中小企业发展专项资金，支持中小企业发展", .require⟩
theorem cases_65b7053ef4fc_9 : Cases norm_65b7053ef4fc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　税务机关应当依法落实国家税收优惠政策，对符合条件的中小企业实行缓征、减征、免征企业所得税、增值税等措施，简化税收征管程序，减轻中小企业税收负担。 -/
def norm_65b7053ef4fc_12 : Norm := ⟨"税务机关", "依法落实国家税收优惠政策，对符合条件的中小企业实行缓征、减征、免征企业所得税、增值税等措施，简化税收征管程序，减轻中小企业税收负担", .require⟩
theorem cases_65b7053ef4fc_12 : Cases norm_65b7053ef4fc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当建立政府、金融机构、中小企业等多方会商机制，研究、协调中小企业融资问题。 -/
def norm_65b7053ef4fc_13 : Norm := ⟨"县级以上人民政府", "建立政府、金融机构、中小企业等多方会商机制，研究、协调中小企业融资问题", .require⟩
theorem cases_65b7053ef4fc_13 : Cases norm_65b7053ef4fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当建立健全中小企业政府性融资担保体系和尽职免责机制，降低或者取消盈利考核评价要求，支持政府性融资担保机构完善信用评价和风险防控体系，扩大风控内涵，创新风控方式，优化风控机制，简化审核手续，提供续保便利，切实增强中小企业融资担保业务规模。 -/
def norm_65b7053ef4fc_14 : Norm := ⟨"县级以上人民政府", "建立健全中小企业政府性融资担保体系和尽职免责机制，降低或者取消盈利考核评价要求，支持政府性融资担保机构完善信用评价和风险防控体系，扩大风控内涵，创新风控方式，优化风控机制，简化审核手续，提供续保便利，切实增强中小企业融资担保业务规模", .require⟩
theorem cases_65b7053ef4fc_14 : Cases norm_65b7053ef4fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　金融管理部门应当落实小型微型企业金融服务差异化监管政策，推动金融机构完善内部考核机制，增加普惠金融在考核中权重占比，降低小型微型企业金融利润考核要求，建立健全小型微型企业贷款尽职免责机制，落实合理提高小型微型企业不良贷款容忍度等措施，加大对小型微型企业的信贷支持。 -/
def norm_65b7053ef4fc_15 : Norm := ⟨"金融管理部门", "落实小型微型企业金融服务差异化监管政策，推动金融机构完善内部考核机制，增加普惠金融在考核中权重占比，降低小型微型企业金融利润考核要求，建立健全小型微型企业贷款尽职免责机制，落实合理提高小型微型企业不良贷款容忍度等措施，加大对小型微型企业的信贷支持", .require⟩
theorem cases_65b7053ef4fc_15 : Cases norm_65b7053ef4fc_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当推动本地区供应链核心企业加入依法设立的应收账款融资服务平台，支持金融机构扩大应收账款融资规模。 -/
def norm_65b7053ef4fc_21 : Norm := ⟨"县级以上人民政府及其有关部门", "推动本地区供应链核心企业加入依法设立的应收账款融资服务平台，支持金融机构扩大应收账款融资规模", .require⟩
theorem cases_65b7053ef4fc_21 : Cases norm_65b7053ef4fc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及有关部门应当采取措施吸引国内外各类人才来黔创办中小企业、在外黔商和外出务工人员返乡创办中小企业，对符合条件的，在资金、场所用地等方面给予扶持。 -/
def norm_65b7053ef4fc_22 : Norm := ⟨"县级以上人民政府及有关部门", "采取措施吸引国内外各类人才来黔创办中小企业、在外黔商和外出务工人员返乡创办中小企业，对符合条件的，在资金、场所用地等方面给予扶持", .require⟩
theorem cases_65b7053ef4fc_22 : Cases norm_65b7053ef4fc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当制定完善扶持创业的政策措施，加强创业指导，为中小企业创业人员提供政策咨询、创业培训等服务。 -/
def norm_65b7053ef4fc_23 : Norm := ⟨"县级以上人民政府及其有关部门", "制定完善扶持创业的政策措施，加强创业指导，为中小企业创业人员提供政策咨询、创业培训等服务", .require⟩
theorem cases_65b7053ef4fc_23 : Cases norm_65b7053ef4fc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当推进中小企业登记、退出的便利化，降低市场进入、退出成本。 -/
def norm_65b7053ef4fc_24 : Norm := ⟨"县级以上人民政府及其有关部门", "推进中小企业登记、退出的便利化，降低市场进入、退出成本", .require⟩
theorem cases_65b7053ef4fc_24 : Cases norm_65b7053ef4fc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当根据国土空间规划，依法安排符合国家产业政策的中小企业项目发展用地，通过弹性年期出让、先租后让、租让结合、长期租赁等方式向中小企业供应土地。 -/
def norm_65b7053ef4fc_25 : Norm := ⟨"县级以上人民政府及其有关部门", "根据国土空间规划，依法安排符合国家产业政策的中小企业项目发展用地，通过弹性年期出让、先租后让、租让结合、长期租赁等方式向中小企业供应土地", .require⟩
theorem cases_65b7053ef4fc_25 : Cases norm_65b7053ef4fc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当加强小型微型企业创业创新载体建设，推进小型微型企业创业创新基地的规划建设和改造升级，统筹安排建设用地以及公共配套设施建设。 -/
def norm_65b7053ef4fc_26 : Norm := ⟨"县级以上人民政府及其有关部门", "加强小型微型企业创业创新载体建设，推进小型微型企业创业创新基地的规划建设和改造升级，统筹安排建设用地以及公共配套设施建设", .require⟩
theorem cases_65b7053ef4fc_26 : Cases norm_65b7053ef4fc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当鼓励支持中小企业开展技术、产品、质量、管理模式、商业模式创新，培育具有成长性的科技型、生态型、资源节约型等中小企业。 -/
def norm_65b7053ef4fc_27 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励支持中小企业开展技术、产品、质量、管理模式、商业模式创新，培育具有成长性的科技型、生态型、资源节约型等中小企业", .require⟩
theorem cases_65b7053ef4fc_27 : Cases norm_65b7053ef4fc_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当通过服务指导、试点示范、政策支持等方式，积极培育数字经济中小企业，推动形成以数字经济企业为骨干的中小创新型企业集群。 -/
def norm_65b7053ef4fc_28 : Norm := ⟨"县级以上人民政府", "通过服务指导、试点示范、政策支持等方式，积极培育数字经济中小企业，推动形成以数字经济企业为骨干的中小创新型企业集群", .require⟩
theorem cases_65b7053ef4fc_28 : Cases norm_65b7053ef4fc_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　知识产权主管部门应当为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平。 -/
def norm_65b7053ef4fc_29 : Norm := ⟨"知识产权主管部门", "为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平", .require⟩
theorem cases_65b7053ef4fc_29 : Cases norm_65b7053ef4fc_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当落实国家和省中小企业政府采购和招标投标的相关优惠政策，降低中小企业参与采购门槛和投标成本，并按照国家确定的比例为中小企业预留采购份额。 -/
def norm_65b7053ef4fc_33 : Norm := ⟨"县级以上人民政府及其有关部门", "落实国家和省中小企业政府采购和招标投标的相关优惠政策，降低中小企业参与采购门槛和投标成本，并按照国家确定的比例为中小企业预留采购份额", .require⟩
theorem cases_65b7053ef4fc_33 : Cases norm_65b7053ef4fc_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及其有关部门应当为中小企业搭建展示、交易、交流、合作平台，组织中小企业参加展览展销活动，引导开展线上线下、全渠道、定制化、精准化营销创新，帮助中小企业建立供需对接渠道，提高市场开拓能力。 -/
def norm_65b7053ef4fc_35 : Norm := ⟨"县级以上人民政府及其有关部门", "为中小企业搭建展示、交易、交流、合作平台，组织中小企业参加展览展销活动，引导开展线上线下、全渠道、定制化、精准化营销创新，帮助中小企业建立供需对接渠道，提高市场开拓能力", .require⟩
theorem cases_65b7053ef4fc_35 : Cases norm_65b7053ef4fc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府及其有关部门应当完善政府公共服务、市场化服务、社会化公益服务相结合的中小企业公共服务体系，推动发展中小企业服务产业，建立、完善中小企业公共服务平台，为中小企业技术创新、经营管理、人才引进、投资融资、对外合作、智能制造等提供公共服务。 -/
def norm_65b7053ef4fc_37 : Norm := ⟨"县级以上人民政府及其有关部门", "完善政府公共服务、市场化服务、社会化公益服务相结合的中小企业公共服务体系，推动发展中小企业服务产业，建立、完善中小企业公共服务平台，为中小企业技术创新、经营管理、人才引进、投资融资、对外合作、智能制造等提供公共服务", .require⟩
theorem cases_65b7053ef4fc_37 : Cases norm_65b7053ef4fc_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府人力资源社会保障等部门应当拓宽中小企业的职称申报渠道，完善中小企业职称申报评审机制，支持符合条件的中小企业按照程序开展自主评审。 -/
def norm_65b7053ef4fc_38 : Norm := ⟨"省人民政府人力资源社会保障等部门", "拓宽中小企业的职称申报渠道，完善中小企业职称申报评审机制，支持符合条件的中小企业按照程序开展自主评审", .require⟩
theorem cases_65b7053ef4fc_38 : Cases norm_65b7053ef4fc_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府应当督促各级人民政府及有关部门严格落实国家和本省支持中小企业发展的政策和措施，保证各项政策和措施惠及企业。 -/
def norm_65b7053ef4fc_44 : Norm := ⟨"省人民政府", "督促各级人民政府及有关部门严格落实国家和本省支持中小企业发展的政策和措施，保证各项政策和措施惠及企业", .require⟩
theorem cases_65b7053ef4fc_44 : Cases norm_65b7053ef4fc_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当定期向同级人民代表大会常务委员会报告中小企业促进工作情况。 -/
def norm_65b7053ef4fc_46 : Norm := ⟨"县级以上人民政府", "定期向同级人民代表大会常务委员会报告中小企业促进工作情况", .require⟩
theorem cases_65b7053ef4fc_46 : Cases norm_65b7053ef4fc_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，对违法行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def norm_65b7053ef4fc_48 : Norm := ⟨"县级以上人民政府", "定期组织对中小企业促进工作情况的监督检查，对违法行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .require⟩
theorem cases_65b7053ef4fc_48 : Cases norm_65b7053ef4fc_48 .aligned .opposed := obligation _ _

end LocalLaw.Duty
