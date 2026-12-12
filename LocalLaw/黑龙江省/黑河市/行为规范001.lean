import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，完善党委领导、人大主导、政府依托、各方参与的立法工作格局，发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_d1e809aaf680_4 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，完善党委领导、人大主导、政府依托、各方参与的立法工作格局，发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_d1e809aaf680_4 : Cases norm_d1e809aaf680_4 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过新闻发布会等多种形式发布立法信息、介绍情况、回应关切、解读条文，推动立法与普法相结合。 -/
def norm_d1e809aaf680_60 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过新闻发布会等多种形式发布立法信息、介绍情况、回应关切、解读条文，推动立法与普法相结合", .require⟩
theorem cases_d1e809aaf680_60 : Cases norm_d1e809aaf680_60 .aligned .opposed := obligation _ _

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
-/
/- 原文节选　第十三条　设有食堂的单位应当建立健全食堂用餐管理制度，制定和实施反餐饮浪费措施，加强单位食堂反餐饮浪费管理。 -/
def norm_4bab1cb1801d_13 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，制定和实施反餐饮浪费措施，加强单位食堂反餐饮浪费管理", .require⟩
theorem cases_4bab1cb1801d_13 : Cases norm_4bab1cb1801d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　家庭及成员应当养成勤俭节约、健康饮食的生活习惯，按照日常生活需求采购食材食品，采用合理方式加工、储藏，减少餐饮浪费。 -/
def norm_4bab1cb1801d_17 : Norm := ⟨"家庭及成员", "养成勤俭节约、健康饮食的生活习惯，按照日常生活需求采购食材食品，采用合理方式加工、储藏，减少餐饮浪费", .require⟩
theorem cases_4bab1cb1801d_17 : Cases norm_4bab1cb1801d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　餐饮行业协会应当加强行业自律，制定和实施反餐饮浪费行业公约，开展反餐饮浪费的行业培训和指导，引导餐饮服务经营者转变经营理念和创新经营方式，发展节约型餐饮。 -/
def norm_4bab1cb1801d_20 : Norm := ⟨"餐饮行业协会", "加强行业自律，制定和实施反餐饮浪费行业公约，开展反餐饮浪费的行业培训和指导，引导餐饮服务经营者转变经营理念和创新经营方式，发展节约型餐饮", .require⟩
theorem cases_4bab1cb1801d_20 : Cases norm_4bab1cb1801d_20 .aligned .opposed := obligation _ _

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
-/
/- 原文节选　第十八条　供热单位应当健全用户服务机制，采取多种交费方式，公开服务电话、电子邮箱等，受理并及时处理供热有关问题。 -/
def norm_1ea02266a5bf_18 : Norm := ⟨"供热单位", "健全用户服务机制，采取多种交费方式，公开服务电话、电子邮箱等，受理并及时处理供热有关问题", .require⟩
theorem cases_1ea02266a5bf_18 : Cases norm_1ea02266a5bf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供热主管部门应当设立公开投诉电话，及时查处投诉问题。 -/
def norm_1ea02266a5bf_20 : Norm := ⟨"供热主管部门", "设立公开投诉电话，及时查处投诉问题", .require⟩
theorem cases_1ea02266a5bf_20 : Cases norm_1ea02266a5bf_20 .aligned .opposed := obligation _ _

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
-/
/- 原文节选　第八条　市人民政府应当制定本市寒区试车产业发展规划，科学合理规划建设寒区试车场地（以下称试车场地）和相关配套设施，实现资源共用与优势互补，避免同质化无序竞争和低水平重复建设。 -/
def norm_886aef6abb1e_8 : Norm := ⟨"市人民政府", "制定本市寒区试车产业发展规划，科学合理规划建设寒区试车场地（以下称试车场地）和相关配套设施，实现资源共用与优势互补，避免同质化无序竞争和低水平重复建设", .require⟩
theorem cases_886aef6abb1e_8 : Cases norm_886aef6abb1e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当依托政务服务网建立全市统一的寒区试车产业服务综合平台，统一受理政务咨询、投诉举报，发布试车产业有关政策措施、政务服务流程和供水、供电、通信、气象、交通以及试车服务机构、餐饮、住宿、汽车维修等相关服务信息，并及时进行更新。 -/
def norm_886aef6abb1e_14 : Norm := ⟨"市人民政府", "依托政务服务网建立全市统一的寒区试车产业服务综合平台，统一受理政务咨询、投诉举报，发布试车产业有关政策措施、政务服务流程和供水、供电、通信、气象、交通以及试车服务机构、餐饮、住宿、汽车维修等相关服务信息，并及时进行更新", .require⟩
theorem cases_886aef6abb1e_14 : Cases norm_886aef6abb1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　试车服务机构应当增强诚信意识，制定服务标准，明确服务质量，规范服务行为，并建立服务评价机制。 -/
def norm_886aef6abb1e_19 : Norm := ⟨"试车服务机构", "增强诚信意识，制定服务标准，明确服务质量，规范服务行为，并建立服务评价机制", .require⟩
theorem cases_886aef6abb1e_19 : Cases norm_886aef6abb1e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　有关部门应当依托“互联网+监管”系统，创新监管方式，推动监管系统互联互通，加强监管信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管，提升监管的精准化、智能化水平。 -/
def norm_886aef6abb1e_22 : Norm := ⟨"有关部门", "依托“互联网+监管”系统，创新监管方式，推动监管系统互联互通，加强监管信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管，提升监管的精准化、智能化水平", .require⟩
theorem cases_886aef6abb1e_22 : Cases norm_886aef6abb1e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自设置卡点，影响试车单位正常试车活动。 -/
def norm_886aef6abb1e_24 : Norm := ⟨"任何单位和个人", "擅自设置卡点，影响试车单位正常试车活动", .forbid⟩
theorem cases_886aef6abb1e_24 : Cases norm_886aef6abb1e_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　有关部门应当加强对供水、供电、通信以及试车服务机构、餐饮、住宿、汽车维修等相关服务单位的监督管理。 -/
def norm_886aef6abb1e_25 : Norm := ⟨"有关部门", "加强对供水、供电、通信以及试车服务机构、餐饮、住宿、汽车维修等相关服务单位的监督管理", .require⟩
theorem cases_886aef6abb1e_25 : Cases norm_886aef6abb1e_25 .aligned .opposed := obligation _ _

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
-/
/- 原文节选　第十一条　市容环境卫生主管部门应当依照城市容貌标准和城市环境卫生标准，对市容环境卫生责任人进行指导、监督和检查。 -/
def norm_0667f4dd3dec_11 : Norm := ⟨"市容环境卫生主管部门", "依照城市容貌标准和城市环境卫生标准，对市容环境卫生责任人进行指导、监督和检查", .require⟩
theorem cases_0667f4dd3dec_11 : Cases norm_0667f4dd3dec_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　单位和个人不得擅自新建架空管线设施。 -/
def norm_0667f4dd3dec_14 : Norm := ⟨"单位和个人", "擅自新建架空管线设施", .forbid⟩
theorem cases_0667f4dd3dec_14 : Cases norm_0667f4dd3dec_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　单位和个人不得在城市道路和公共场地擅自堆放物料、放置物品，搭建建（构）筑物或者其他设施。 -/
def norm_0667f4dd3dec_19 : Norm := ⟨"单位和个人", "在城市道路和公共场地擅自堆放物料、放置物品，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_0667f4dd3dec_19 : Cases norm_0667f4dd3dec_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　单位和个人不得擅自占用城市道路和公共场地从事摆摊设点、兜售、揽工等经营活动。 -/
def norm_0667f4dd3dec_20 : Norm := ⟨"单位和个人", "擅自占用城市道路和公共场地从事摆摊设点、兜售、揽工等经营活动", .forbid⟩
theorem cases_0667f4dd3dec_20 : Cases norm_0667f4dd3dec_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　单位和个人不得擅自挖掘城市道路和公共场地。 -/
def norm_0667f4dd3dec_21 : Norm := ⟨"单位和个人", "擅自挖掘城市道路和公共场地", .forbid⟩
theorem cases_0667f4dd3dec_21 : Cases norm_0667f4dd3dec_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　市容环境卫生主管部门应当按照便民原则，在不影响市容和环境卫生的情况下，统一规划设置公共信息栏。 -/
def norm_0667f4dd3dec_32 : Norm := ⟨"市容环境卫生主管部门", "按照便民原则，在不影响市容和环境卫生的情况下，统一规划设置公共信息栏", .require⟩
theorem cases_0667f4dd3dec_32 : Cases norm_0667f4dd3dec_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市容环境卫生主管部门和其他有关部门应当依法履行职责，实行行政执法责任制和行政执法过错责任追究制，实行行政处罚自由裁量权基准制度，公正、规范、文明执法。 -/
def norm_0667f4dd3dec_57 : Norm := ⟨"市容环境卫生主管部门和其他有关部门", "依法履行职责，实行行政执法责任制和行政执法过错责任追究制，实行行政处罚自由裁量权基准制度，公正、规范、文明执法", .require⟩
theorem cases_0667f4dd3dec_57 : Cases norm_0667f4dd3dec_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　市容环境卫生主管部门应当将拒不改正违法行为、拒不履行行政处罚决定和屡次实施违法行为的单位和个人列入黑名单，并向社会曝光。 -/
def norm_0667f4dd3dec_64 : Norm := ⟨"市容环境卫生主管部门", "将拒不改正违法行为、拒不履行行政处罚决定和屡次实施违法行为的单位和个人列入黑名单，并向社会曝光", .require⟩
theorem cases_0667f4dd3dec_64 : Cases norm_0667f4dd3dec_64 .aligned .opposed := obligation _ _

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
-/
/- 原文节选　第八条　公民应当热爱祖国，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气。 -/
def norm_b6d9d8eb846f_8 : Norm := ⟨"公民", "热爱祖国，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气", .require⟩
theorem cases_b6d9d8eb846f_8 : Cases norm_b6d9d8eb846f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当增强国防观念，遵守相关法律、法规和外事纪律，维护边境地区的社会秩序。 -/
def norm_b6d9d8eb846f_9 : Norm := ⟨"公民", "增强国防观念，遵守相关法律、法规和外事纪律，维护边境地区的社会秩序", .require⟩
theorem cases_b6d9d8eb846f_9 : Cases norm_b6d9d8eb846f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当热爱家乡，知晓家乡历史地域文化，热情礼貌待客，主动介绍民情风俗，展示文明城市形象。 -/
def norm_b6d9d8eb846f_10 : Norm := ⟨"公民", "热爱家乡，知晓家乡历史地域文化，热情礼貌待客，主动介绍民情风俗，展示文明城市形象", .require⟩
theorem cases_b6d9d8eb846f_10 : Cases norm_b6d9d8eb846f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当尊重少数民族风俗习惯、宗教信仰，维护平等、团结、互助、和谐的社会主义民族关系。 -/
def norm_b6d9d8eb846f_11 : Norm := ⟨"公民", "尊重少数民族风俗习惯、宗教信仰，维护平等、团结、互助、和谐的社会主义民族关系", .require⟩
theorem cases_b6d9d8eb846f_11 : Cases norm_b6d9d8eb846f_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公民应当维护网络安全和秩序，文明上网，不浏览、编造或者传播虚假、暴力、低俗淫秽信息以及损害他人合法权益的信息。 -/
def norm_b6d9d8eb846f_20 : Norm := ⟨"公民", "维护网络安全和秩序，文明上网，不浏览、编造或者传播虚假、暴力、低俗淫秽信息以及损害他人合法权益的信息", .require⟩
theorem cases_b6d9d8eb846f_20 : Cases norm_b6d9d8eb846f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰，维护景区景点环境，爱护文物古迹和旅游设施。 -/
def norm_b6d9d8eb846f_21 : Norm := ⟨"公民", "遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰，维护景区景点环境，爱护文物古迹和旅游设施", .require⟩
theorem cases_b6d9d8eb846f_21 : Cases norm_b6d9d8eb846f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公民应当遵守医疗机构管理规定，文明就医，配合医护人员工作，通过合法途径解决医疗纠纷。 -/
def norm_b6d9d8eb846f_22 : Norm := ⟨"公民", "遵守医疗机构管理规定，文明就医，配合医护人员工作，通过合法途径解决医疗纠纷", .require⟩
theorem cases_b6d9d8eb846f_22 : Cases norm_b6d9d8eb846f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公民应当尊师重教，不在校园聚众滋事，干扰教育教学秩序。 -/
def norm_b6d9d8eb846f_23 : Norm := ⟨"公民", "尊师重教，不在校园聚众滋事，干扰教育教学秩序", .require⟩
theorem cases_b6d9d8eb846f_23 : Cases norm_b6d9d8eb846f_23 .aligned .opposed := obligation _ _

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
-/
/- 原文节选　第十二条　街道（乡镇）网格化管理服务机构应当通过设立公示牌、发放联系卡等方式公布网格名称、区域范围、网格员姓名以及联系方式、监督举报电话等信息，并畅通群众反映问题、表达诉求渠道。 -/
def norm_0b076f2f1946_12 : Norm := ⟨"街道（乡镇）网格化管理服务机构", "通过设立公示牌、发放联系卡等方式公布网格名称、区域范围、网格员姓名以及联系方式、监督举报电话等信息，并畅通群众反映问题、表达诉求渠道", .require⟩
theorem cases_0b076f2f1946_12 : Cases norm_0b076f2f1946_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当制定统一的网格管理服务事项运行流程、管理规范，推进网格化管理服务工作规范化运行。 -/
def norm_0b076f2f1946_19 : Norm := ⟨"市人民政府", "制定统一的网格管理服务事项运行流程、管理规范，推进网格化管理服务工作规范化运行", .require⟩
theorem cases_0b076f2f1946_19 : Cases norm_0b076f2f1946_19 .aligned .opposed := obligation _ _

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
-/
/- 原文节选　第七条　各级人民政府以及有关部门应当组织开展饮用水水源保护的宣传教育，普及饮用水水源保护的法律知识和科学知识，引导公众积极参与饮用水水源保护。 -/
def norm_a86f8e2c5bfa_7 : Norm := ⟨"各级人民政府以及有关部门", "组织开展饮用水水源保护的宣传教育，普及饮用水水源保护的法律知识和科学知识，引导公众积极参与饮用水水源保护", .require⟩
theorem cases_a86f8e2c5bfa_7 : Cases norm_a86f8e2c5bfa_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
