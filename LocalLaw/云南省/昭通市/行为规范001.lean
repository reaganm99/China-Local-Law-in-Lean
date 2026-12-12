import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
-/
/- 原文节选　第十四条　农业生产经营者应当及时对农药、化肥等的包装废弃物以及废弃农用薄膜、果袋等农业固体废物，采取回收利用和其他防止污染环境的措施。 -/
def norm_27e85ef42534_14 : Norm := ⟨"农业生产经营者", "及时对农药、化肥等的包装废弃物以及废弃农用薄膜、果袋等农业固体废物，采取回收利用和其他防止污染环境的措施", .require⟩
theorem cases_27e85ef42534_14 : Cases norm_27e85ef42534_14 .aligned .opposed := obligation _ _

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，健全地方立法工作机制，发挥在立法工作中的主导作用。 -/
def norm_c0867edde735_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，健全地方立法工作机制，发挥在立法工作中的主导作用", .require⟩
theorem cases_c0867edde735_6 : Cases norm_c0867edde735_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　有关委员会应当提前参与有关地方性法规草案的起草工作，了解情况、参与有关问题的调研和论证。 -/
def norm_c0867edde735_14 : Norm := ⟨"有关委员会", "提前参与有关地方性法规草案的起草工作，了解情况、参与有关问题的调研和论证", .require⟩
theorem cases_c0867edde735_14 : Cases norm_c0867edde735_14 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　常务委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。 -/
def norm_c0867edde735_53 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，完善立法专家结构和管理办法", .require⟩
theorem cases_c0867edde735_53 : Cases norm_c0867edde735_53 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_c0867edde735_61 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_c0867edde735_61 : Cases norm_c0867edde735_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_c0867edde735_62 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_c0867edde735_62 : Cases norm_c0867edde735_62 .aligned .opposed := obligation _ _

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
-/
/- 原文节选　第二十条　民政部门应当支持社区开设、运营老年幸福食堂或者老年助餐点，为有需求的老年人提供膳食加工配制、送餐和集中用餐等服务。 -/
def norm_0acd04453aeb_20 : Norm := ⟨"民政部门", "支持社区开设、运营老年幸福食堂或者老年助餐点，为有需求的老年人提供膳食加工配制、送餐和集中用餐等服务", .require⟩
theorem cases_0acd04453aeb_20 : Cases norm_0acd04453aeb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　政府投资兴办的公建公营和公建民营养老机构应当坚持公益属性，在满足特困老年人集中供养需求的前提下，优先收住经济困难的失能、高龄、独居、重度残疾以及计划生育特殊家庭等老年人。 -/
def norm_0acd04453aeb_25 : Norm := ⟨"政府投资兴办的公建公营和公建民营养老机构", "坚持公益属性，在满足特困老年人集中供养需求的前提下，优先收住经济困难的失能、高龄、独居、重度残疾以及计划生育特殊家庭等老年人", .require⟩
theorem cases_0acd04453aeb_25 : Cases norm_0acd04453aeb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　养老机构应当按照国家有关规定制定突发事件应急预案，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任人，定期开展安全检查和应急预案演练。 -/
def norm_0acd04453aeb_26 : Norm := ⟨"养老机构", "按照国家有关规定制定突发事件应急预案，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任人，定期开展安全检查和应急预案演练", .require⟩
theorem cases_0acd04453aeb_26 : Cases norm_0acd04453aeb_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当配备与服务、运营相适应的从业人员。 -/
def norm_0acd04453aeb_27 : Norm := ⟨"养老机构", "配备与服务、运营相适应的从业人员", .require⟩
theorem cases_0acd04453aeb_27 : Cases norm_0acd04453aeb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级。 -/
def norm_0acd04453aeb_28 : Norm := ⟨"养老机构", "根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级", .require⟩
theorem cases_0acd04453aeb_28 : Cases norm_0acd04453aeb_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当与收住的老年人或者其代理人订立养老服务协议，明确双方的权利和义务。 -/
def norm_0acd04453aeb_29 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人订立养老服务协议，明确双方的权利和义务", .require⟩
theorem cases_0acd04453aeb_29 : Cases norm_0acd04453aeb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生健康部门应当会同民政、医保部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老机构建立医养康养联合体。 -/
def norm_0acd04453aeb_33 : Norm := ⟨"卫生健康部门", "会同民政、医保部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老机构建立医养康养联合体", .require⟩
theorem cases_0acd04453aeb_33 : Cases norm_0acd04453aeb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　卫生健康部门应当推动建立以患者及其家属为中心、尊重生命尊严的安宁疗护护理体系。 -/
def norm_0acd04453aeb_35 : Norm := ⟨"卫生健康部门", "推动建立以患者及其家属为中心、尊重生命尊严的安宁疗护护理体系", .require⟩
theorem cases_0acd04453aeb_35 : Cases norm_0acd04453aeb_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当建立全市统一的老年人能力综合评估制度。 -/
def norm_0acd04453aeb_40 : Norm := ⟨"市人民政府", "建立全市统一的老年人能力综合评估制度", .require⟩
theorem cases_0acd04453aeb_40 : Cases norm_0acd04453aeb_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　民政部门应当建立养老服务举报投诉机制，公布举报投诉联系方式，受理相关举报和投诉。 -/
def norm_0acd04453aeb_53 : Norm := ⟨"民政部门", "建立养老服务举报投诉机制，公布举报投诉联系方式，受理相关举报和投诉", .require⟩
theorem cases_0acd04453aeb_53 : Cases norm_0acd04453aeb_53 .aligned .opposed := obligation _ _

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
-/
/- 原文节选　第五条　市人民政府应当加强对城市河道管理和保护工作的领导。 -/
def norm_92702e30a3cb_5 : Norm := ⟨"市人民政府", "加强对城市河道管理和保护工作的领导", .require⟩
theorem cases_92702e30a3cb_5 : Cases norm_92702e30a3cb_5 .aligned .opposed := obligation _ _

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
-/
/- 原文节选　第八条　县级人民政府应当按照合理布局、方便群众的原则，规划建设集贸市场。 -/
def norm_7e1e9b627027_8 : Norm := ⟨"县级人民政府", "按照合理布局、方便群众的原则，规划建设集贸市场", .require⟩
theorem cases_7e1e9b627027_8 : Cases norm_7e1e9b627027_8 .aligned .opposed := obligation _ _

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
-/
/- 原文节选　第五条　企业事业单位和其他生产经营者应当自觉履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对污染所造成的损害依法承担责任。 -/
def norm_fa9499f38c15_5 : Norm := ⟨"企业事业单位和其他生产经营者", "自觉履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对污染所造成的损害依法承担责任", .require⟩
theorem cases_fa9499f38c15_5 : Cases norm_fa9499f38c15_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其相关职能部门应当加强扬尘污染防治法律法规的宣传教育，增强全社会自觉防治扬尘污染的意识。 -/
def norm_fa9499f38c15_7 : Norm := ⟨"各级人民政府及其相关职能部门", "加强扬尘污染防治法律法规的宣传教育，增强全社会自觉防治扬尘污染的意识", .require⟩
theorem cases_fa9499f38c15_7 : Cases norm_fa9499f38c15_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有扬尘污染防治监督管理职责的部门应当依法对扬尘污染防治工作实施监督管理和现场检查。 -/
def norm_fa9499f38c15_24 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法对扬尘污染防治工作实施监督管理和现场检查", .require⟩
theorem cases_fa9499f38c15_24 : Cases norm_fa9499f38c15_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境主管部门应当会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管。 -/
def norm_fa9499f38c15_25 : Norm := ⟨"生态环境主管部门", "会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管", .require⟩
theorem cases_fa9499f38c15_25 : Cases norm_fa9499f38c15_25 .aligned .opposed := obligation _ _

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
-/
/- 原文节选　第八条　公民应当牢固树立国家观念，爱党、爱国、爱社会主义，遵守法律、法规，践行社会主义核心价值观，维护民族团结，尊重公序良俗，遵守市民公约、村规民约以及行业规范，维护昭通文明形象。 -/
def norm_dadf61f4a22f_8 : Norm := ⟨"公民", "牢固树立国家观念，爱党、爱国、爱社会主义，遵守法律、法规，践行社会主义核心价值观，维护民族团结，尊重公序良俗，遵守市民公约、村规民约以及行业规范，维护昭通文明形象", .require⟩
theorem cases_dadf61f4a22f_8 : Cases norm_dadf61f4a22f_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty
