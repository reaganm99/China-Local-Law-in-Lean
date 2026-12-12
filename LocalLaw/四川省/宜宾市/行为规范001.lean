import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
-/
/- 原文节选　第八条　市人民政府应当建立白酒历史文化专家委员会。 -/
def norm_bfd71880517c_8 : Norm := ⟨"市人民政府", "建立白酒历史文化专家委员会", .require⟩
theorem cases_bfd71880517c_8 : Cases norm_bfd71880517c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立健全白酒历史文化保护工作目标责任制，并将保护工作情况纳入考核评价内容。 -/
def norm_bfd71880517c_9 : Norm := ⟨"市人民政府", "建立健全白酒历史文化保护工作目标责任制，并将保护工作情况纳入考核评价内容", .require⟩
theorem cases_bfd71880517c_9 : Cases norm_bfd71880517c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立完善宜宾市白酒历史文化资源保护名录（以下简称“名录”），实行动态管理。 -/
def norm_bfd71880517c_11 : Norm := ⟨"市人民政府", "建立完善宜宾市白酒历史文化资源保护名录（以下简称“名录”），实行动态管理", .require⟩
theorem cases_bfd71880517c_11 : Cases norm_bfd71880517c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府文化旅游主管部门应当会同相关部门制定名录的管理制度和具体保护措施，公示二十日，报市人民政府批准，并公告施行。 -/
def norm_bfd71880517c_19 : Norm := ⟨"市人民政府文化旅游主管部门", "会同相关部门制定名录的管理制度和具体保护措施，公示二十日，报市人民政府批准，并公告施行", .require⟩
theorem cases_bfd71880517c_19 : Cases norm_bfd71880517c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当确定宜宾白酒历史文化保护标志。 -/
def norm_bfd71880517c_20 : Norm := ⟨"市人民政府", "确定宜宾白酒历史文化保护标志", .require⟩
theorem cases_bfd71880517c_20 : Cases norm_bfd71880517c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府文化旅游主管部门应当会同酒类产业主管部门建立健全名录内资源定期检查和安全责任等制度，并定期向市人民政府报告保护工作情况。 -/
def norm_bfd71880517c_21 : Norm := ⟨"市人民政府文化旅游主管部门", "会同酒类产业主管部门建立健全名录内资源定期检查和安全责任等制度，并定期向市人民政府报告保护工作情况", .require⟩
theorem cases_bfd71880517c_21 : Cases norm_bfd71880517c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当将白酒历史文化保护良好、资源集中、白酒传统酿造技艺规模化运用有广泛社会认同的区域划定为白酒历史文化保护区，制定具体保护措施，实行区域性整体保护。 -/
def norm_bfd71880517c_29 : Norm := ⟨"市人民政府", "将白酒历史文化保护良好、资源集中、白酒传统酿造技艺规模化运用有广泛社会认同的区域划定为白酒历史文化保护区，制定具体保护措施，实行区域性整体保护", .require⟩
theorem cases_bfd71880517c_29 : Cases norm_bfd71880517c_29 .aligned .opposed := obligation _ _

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_6debdb6cee23_9 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_6debdb6cee23_9 : Cases norm_6debdb6cee23_9 .aligned .opposed := obligation _ _

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
-/
/- 原文节选　第六条　村民委员会应当加强宣传引导，通过村规民约等方式，组织村民积极参加农村生活环境保护管理工作。 -/
def norm_b4f1c5c264b9_6 : Norm := ⟨"村民委员会", "加强宣传引导，通过村规民约等方式，组织村民积极参加农村生活环境保护管理工作", .require⟩
theorem cases_b4f1c5c264b9_6 : Cases norm_b4f1c5c264b9_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当遵守农村生活环境保护管理有关规定，保护农村生活环境。 -/
def norm_b4f1c5c264b9_9 : Norm := ⟨"单位和个人", "遵守农村生活环境保护管理有关规定，保护农村生活环境", .require⟩
theorem cases_b4f1c5c264b9_9 : Cases norm_b4f1c5c264b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级人民政府应当建立农村生活垃圾分类管理制度，推行户分类投放、村分类收集、乡（镇、街道）分类运输、县（区）分类处置的方式，将农村生活垃圾处理纳入城镇垃圾分类收运处理系统。 -/
def norm_b4f1c5c264b9_18 : Norm := ⟨"县级人民政府", "建立农村生活垃圾分类管理制度，推行户分类投放、村分类收集、乡（镇、街道）分类运输、县（区）分类处置的方式，将农村生活垃圾处理纳入城镇垃圾分类收运处理系统", .require⟩
theorem cases_b4f1c5c264b9_18 : Cases norm_b4f1c5c264b9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　单位和个人应当按照分类要求将垃圾投放到指定的收集设施内。 -/
def norm_b4f1c5c264b9_20 : Norm := ⟨"单位和个人", "按照分类要求将垃圾投放到指定的收集设施内", .require⟩
theorem cases_b4f1c5c264b9_20 : Cases norm_b4f1c5c264b9_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当组织编制饮用水安全突发事件应急预案。 -/
def norm_b4f1c5c264b9_30 : Norm := ⟨"县级人民政府", "组织编制饮用水安全突发事件应急预案", .require⟩
theorem cases_b4f1c5c264b9_30 : Cases norm_b4f1c5c264b9_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府发展改革部门应当会同农业农村、财政主管部门制定秸秆综合利用中长期发展规划。 -/
def norm_b4f1c5c264b9_43 : Norm := ⟨"市人民政府发展改革部门", "会同农业农村、财政主管部门制定秸秆综合利用中长期发展规划", .require⟩
theorem cases_b4f1c5c264b9_43 : Cases norm_b4f1c5c264b9_43 .aligned .opposed := obligation _ _

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
-/
/- 原文节选　第六条　市人民政府应当建立联席会议制度，统筹协调南广河流域生态环境保护的重大事项，督促检查相关工作的落实情况。 -/
def norm_3e0cae0666fa_6 : Norm := ⟨"市人民政府", "建立联席会议制度，统筹协调南广河流域生态环境保护的重大事项，督促检查相关工作的落实情况", .require⟩
theorem cases_3e0cae0666fa_6 : Cases norm_3e0cae0666fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　南广河流域矿山企业应当履行矿山生态修复义务。 -/
def norm_3e0cae0666fa_28 : Norm := ⟨"南广河流域矿山企业", "履行矿山生态修复义务", .require⟩
theorem cases_3e0cae0666fa_28 : Cases norm_3e0cae0666fa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府生态环境主管部门应当会同有关部门和南广河流域县级人民政府对实行排污许可重点管理的企业事业单位和其他生产经营者实施名录管理。 -/
def norm_3e0cae0666fa_32 : Norm := ⟨"市人民政府生态环境主管部门", "会同有关部门和南广河流域县级人民政府对实行排污许可重点管理的企业事业单位和其他生产经营者实施名录管理", .require⟩
theorem cases_3e0cae0666fa_32 : Cases norm_3e0cae0666fa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府生态环境主管部门应当会同有关部门和南广河流域县级人民政府开展入河排污口排查、监测、溯源、整治工作，加强对受纳水体、排污口、排污通道和实行排污许可管理的企业事业单位和其他生产经营者的全过程动态监管，并将相关信息纳入全省排污口信息平台，提升信息化管理水平。 -/
def norm_3e0cae0666fa_33 : Norm := ⟨"市人民政府生态环境主管部门", "会同有关部门和南广河流域县级人民政府开展入河排污口排查、监测、溯源、整治工作，加强对受纳水体、排污口、排污通道和实行排污许可管理的企业事业单位和其他生产经营者的全过程动态监管，并将相关信息纳入全省排污口信息平台，提升信息化管理水平", .require⟩
theorem cases_3e0cae0666fa_33 : Cases norm_3e0cae0666fa_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　南广河流域县级人民政府应当加强对固体废物非法转移和倾倒的联防联控联治。 -/
def norm_3e0cae0666fa_39 : Norm := ⟨"南广河流域县级人民政府", "加强对固体废物非法转移和倾倒的联防联控联治", .require⟩
theorem cases_3e0cae0666fa_39 : Cases norm_3e0cae0666fa_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府生态环境主管部门应当会同自然资源、水行政、应急管理等主管部门和南广河流域县级人民政府开展对沿河垃圾填埋场、加油站、矿山、尾矿库、危险废物处置场、化工园区和化工项目等地下水重点污染源及周边地下水环境风险隐患的调查评估，并采取相应的风险防范和整治措施。 -/
def norm_3e0cae0666fa_40 : Norm := ⟨"市人民政府生态环境主管部门", "会同自然资源、水行政、应急管理等主管部门和南广河流域县级人民政府开展对沿河垃圾填埋场、加油站、矿山、尾矿库、危险废物处置场、化工园区和化工项目等地下水重点污染源及周边地下水环境风险隐患的调查评估，并采取相应的风险防范和整治措施", .require⟩
theorem cases_3e0cae0666fa_40 : Cases norm_3e0cae0666fa_40 .aligned .opposed := obligation _ _

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
-/
/- 原文节选　第十一条　县级以上人民政府城乡规划主管部门应当根据国土空间规划、地下管线综合规划及相关规划，组织编制控制性详细规划。 -/
def norm_5791222809b9_11 : Norm := ⟨"县级以上人民政府城乡规划主管部门", "根据国土空间规划、地下管线综合规划及相关规划，组织编制控制性详细规划", .require⟩
theorem cases_5791222809b9_11 : Cases norm_5791222809b9_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城乡规划主管部门应当组织开展地下管线普查和补测补绘工作。 -/
def norm_5791222809b9_34 : Norm := ⟨"城乡规划主管部门", "组织开展地下管线普查和补测补绘工作", .require⟩
theorem cases_5791222809b9_34 : Cases norm_5791222809b9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城建档案管理机构应当将地下管线普查、补测补绘成果、工程竣工档案资料以及地下管线变化信息及时录入地下管线综合管理信息系统。 -/
def norm_5791222809b9_36 : Norm := ⟨"城建档案管理机构", "将地下管线普查、补测补绘成果、工程竣工档案资料以及地下管线变化信息及时录入地下管线综合管理信息系统", .require⟩
theorem cases_5791222809b9_36 : Cases norm_5791222809b9_36 .aligned .opposed := obligation _ _

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
-/
/- 原文节选　第十四条　建设单位应当按照经批准的设计方案进行施工图设计。 -/
def norm_861b96fa9ff0_14 : Norm := ⟨"建设单位", "按照经批准的设计方案进行施工图设计", .require⟩
theorem cases_861b96fa9ff0_14 : Cases norm_861b96fa9ff0_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府城镇绿化建设管理主管部门应当依法组织制定绿化养护技术规范，并向社会公布后施行。 -/
def norm_861b96fa9ff0_25 : Norm := ⟨"市人民政府城镇绿化建设管理主管部门", "依法组织制定绿化养护技术规范，并向社会公布后施行", .require⟩
theorem cases_861b96fa9ff0_25 : Cases norm_861b96fa9ff0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自砍伐城镇树木。 -/
def norm_861b96fa9ff0_29 : Norm := ⟨"任何单位和个人", "擅自砍伐城镇树木", .forbid⟩
theorem cases_861b96fa9ff0_29 : Cases norm_861b96fa9ff0_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得擅自占用城镇绿化用地。 -/
def norm_861b96fa9ff0_30 : Norm := ⟨"任何单位和个人", "擅自占用城镇绿化用地", .forbid⟩
theorem cases_861b96fa9ff0_30 : Cases norm_861b96fa9ff0_30 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　任何单位和个人不得擅自更换重点绿地范围内园林景观路上的行道树种。 -/
def norm_861b96fa9ff0_40 : Norm := ⟨"任何单位和个人", "擅自更换重点绿地范围内园林景观路上的行道树种", .forbid⟩
theorem cases_861b96fa9ff0_40 : Cases norm_861b96fa9ff0_40 .opposed .aligned := prohibition _ _

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
-/
/- 原文节选　第八条　公民应当热爱祖国，践行社会主义核心价值观，弘扬中华民族传统美德。 -/
def norm_614c6c0a2801_8 : Norm := ⟨"公民", "热爱祖国，践行社会主义核心价值观，弘扬中华民族传统美德", .require⟩
theorem cases_614c6c0a2801_8 : Cases norm_614c6c0a2801_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当践行文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德。 -/
def norm_614c6c0a2801_9 : Norm := ⟨"公民", "践行文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德", .require⟩
theorem cases_614c6c0a2801_9 : Cases norm_614c6c0a2801_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当践行爱岗敬业、诚实守信、办事公道、热情服务、奉献社会的职业道德。 -/
def norm_614c6c0a2801_10 : Norm := ⟨"公民", "践行爱岗敬业、诚实守信、办事公道、热情服务、奉献社会的职业道德", .require⟩
theorem cases_614c6c0a2801_10 : Cases norm_614c6c0a2801_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当践行尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德，注重家教、家训，培育和传承良好家风。 -/
def norm_614c6c0a2801_11 : Norm := ⟨"公民", "践行尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德，注重家教、家训，培育和传承良好家风", .require⟩
theorem cases_614c6c0a2801_11 : Cases norm_614c6c0a2801_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当践行爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律的个人品德。 -/
def norm_614c6c0a2801_12 : Norm := ⟨"公民", "践行爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律的个人品德", .require⟩
theorem cases_614c6c0a2801_12 : Cases norm_614c6c0a2801_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当遵守宪法、法律法规、公序良俗及其他文明行为规范，自觉抵制不文明行为。 -/
def norm_614c6c0a2801_16 : Norm := ⟨"公民", "遵守宪法、法律法规、公序良俗及其他文明行为规范，自觉抵制不文明行为", .require⟩
theorem cases_614c6c0a2801_16 : Cases norm_614c6c0a2801_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　执法机关应当文明执法，规范执法行为，提高执法效能。 -/
def norm_614c6c0a2801_29 : Norm := ⟨"执法机关", "文明执法，规范执法行为，提高执法效能", .require⟩
theorem cases_614c6c0a2801_29 : Cases norm_614c6c0a2801_29 .aligned .opposed := obligation _ _

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
-/
/- 原文节选　第九条　任何单位和个人应当做好其管理范围停车秩序维护工作，协助做好门前停车秩序维护工作。 -/
def norm_2cebf5a3fb07_9 : Norm := ⟨"任何单位和个人", "做好其管理范围停车秩序维护工作，协助做好门前停车秩序维护工作", .require⟩
theorem cases_2cebf5a3fb07_9 : Cases norm_2cebf5a3fb07_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关交通管理部门应当会同城市管理行政主管部门、交通运输部门，根据周边城镇公共停车场设置情况、停车需求以及道路通行条件，经征求社会公众意见，在不影响行人、车辆通行的情况下，合理设置和调整道路临时停车泊位，并及时向社会公布。 -/
def norm_2cebf5a3fb07_17 : Norm := ⟨"公安机关交通管理部门", "会同城市管理行政主管部门、交通运输部门，根据周边城镇公共停车场设置情况、停车需求以及道路通行条件，经征求社会公众意见，在不影响行人、车辆通行的情况下，合理设置和调整道路临时停车泊位，并及时向社会公布", .require⟩
theorem cases_2cebf5a3fb07_17 : Cases norm_2cebf5a3fb07_17 .aligned .opposed := obligation _ _

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
-/
/- 原文节选　第六条　翠屏区人民政府应当建立李庄古镇保护联席会议制度，研究解决李庄古镇保护工作中的重大事项，统筹协调李庄古镇保护利用。 -/
def norm_d25f127fa427_6 : Norm := ⟨"翠屏区人民政府", "建立李庄古镇保护联席会议制度，研究解决李庄古镇保护工作中的重大事项，统筹协调李庄古镇保护利用", .require⟩
theorem cases_d25f127fa427_6 : Cases norm_d25f127fa427_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　翠屏区人民政府应当依法组织编制李庄古镇保护规划，并按照程序报请批准、备案。 -/
def norm_d25f127fa427_10 : Norm := ⟨"翠屏区人民政府", "依法组织编制李庄古镇保护规划，并按照程序报请批准、备案", .require⟩
theorem cases_d25f127fa427_10 : Cases norm_d25f127fa427_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　翠屏区人民政府应当会同李庄古镇景区管理机构制定李庄古镇建设控制区建设项目负面清单，报市人民政府批准实施。 -/
def norm_d25f127fa427_14 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构制定李庄古镇建设控制区建设项目负面清单，报市人民政府批准实施", .require⟩
theorem cases_d25f127fa427_14 : Cases norm_d25f127fa427_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　翠屏区人民政府应当会同李庄古镇景区管理机构制定李庄古镇修缮规范，对李庄古镇保护范围内建（构）筑物的形态、色彩、体量、高度、结构、材质、施工工艺等作出规定。 -/
def norm_d25f127fa427_16 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构制定李庄古镇修缮规范，对李庄古镇保护范围内建（构）筑物的形态、色彩、体量、高度、结构、材质、施工工艺等作出规定", .require⟩
theorem cases_d25f127fa427_16 : Cases norm_d25f127fa427_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　翠屏区人民政府应当建立李庄古镇保护名录（以下简称“保护名录”），对李庄古镇保护范围内的保护对象实行分类保护、动态管理。 -/
def norm_d25f127fa427_19 : Norm := ⟨"翠屏区人民政府", "建立李庄古镇保护名录（以下简称“保护名录”），对李庄古镇保护范围内的保护对象实行分类保护、动态管理", .require⟩
theorem cases_d25f127fa427_19 : Cases norm_d25f127fa427_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　翠屏区人民政府应当会同李庄古镇景区管理机构组织相关部门定期普查李庄古镇历史文化资源。 -/
def norm_d25f127fa427_20 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构组织相关部门定期普查李庄古镇历史文化资源", .require⟩
theorem cases_d25f127fa427_20 : Cases norm_d25f127fa427_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　翠屏区人民政府和李庄古镇景区管理机构应当会同市级相关部门，依照法律、法规规定以及保护规划要求，结合实际需求，制定保护名录的管理制度和保护对象的具体保护措施，公告施行。 -/
def norm_d25f127fa427_21 : Norm := ⟨"翠屏区人民政府和李庄古镇景区管理机构", "会同市级相关部门，依照法律、法规规定以及保护规划要求，结合实际需求，制定保护名录的管理制度和保护对象的具体保护措施，公告施行", .require⟩
theorem cases_d25f127fa427_21 : Cases norm_d25f127fa427_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　翠屏区人民政府应当根据经济社会发展水平，按照保护规划，控制李庄古镇核心保护区居民和游客数量。 -/
def norm_d25f127fa427_22 : Norm := ⟨"翠屏区人民政府", "根据经济社会发展水平，按照保护规划，控制李庄古镇核心保护区居民和游客数量", .require⟩
theorem cases_d25f127fa427_22 : Cases norm_d25f127fa427_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　翠屏区人民政府应当会同李庄古镇景区管理机构制定风貌整治计划、采取措施进行整治。 -/
def norm_d25f127fa427_23 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构制定风貌整治计划、采取措施进行整治", .require⟩
theorem cases_d25f127fa427_23 : Cases norm_d25f127fa427_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　翠屏区人民政府应当科学规划李庄古镇道路交通设施，优化路网结构，鼓励公共交通。 -/
def norm_d25f127fa427_25 : Norm := ⟨"翠屏区人民政府", "科学规划李庄古镇道路交通设施，优化路网结构，鼓励公共交通", .require⟩
theorem cases_d25f127fa427_25 : Cases norm_d25f127fa427_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　翠屏区人民政府应当建立李庄古镇消防救援专职队伍，按照规定配备消防救援装备器材，完善公共消防救援设施。 -/
def norm_d25f127fa427_26 : Norm := ⟨"翠屏区人民政府", "建立李庄古镇消防救援专职队伍，按照规定配备消防救援装备器材，完善公共消防救援设施", .require⟩
theorem cases_d25f127fa427_26 : Cases norm_d25f127fa427_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　李庄古镇景区管理机构和李庄镇人民政府应当加强防汛减灾工作，保证其设施安全和正常运行，组织参与防汛抗洪防灾减灾工作。 -/
def norm_d25f127fa427_27 : Norm := ⟨"李庄古镇景区管理机构和李庄镇人民政府", "加强防汛减灾工作，保证其设施安全和正常运行，组织参与防汛抗洪防灾减灾工作", .require⟩
theorem cases_d25f127fa427_27 : Cases norm_d25f127fa427_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　翠屏区人民政府应当会同李庄古镇景区管理机构完善李庄古镇保护范围内的污水收集管网建设，加强污水处理设施运行监管。 -/
def norm_d25f127fa427_29 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构完善李庄古镇保护范围内的污水收集管网建设，加强污水处理设施运行监管", .require⟩
theorem cases_d25f127fa427_29 : Cases norm_d25f127fa427_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　翠屏区人民政府应当会同李庄古镇景区管理机构，在优先保护的前提下，遵循合理、适度、可持续的原则，统筹规划李庄古镇的合理利用，发挥古镇的文化旅游、公共服务和社会教育作用，促进文化事业、文化产业和旅游业融合发展。 -/
def norm_d25f127fa427_32 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构，在优先保护的前提下，遵循合理、适度、可持续的原则，统筹规划李庄古镇的合理利用，发挥古镇的文化旅游、公共服务和社会教育作用，促进文化事业、文化产业和旅游业融合发展", .require⟩
theorem cases_d25f127fa427_32 : Cases norm_d25f127fa427_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　翠屏区人民政府应当会同李庄古镇景区管理机构加强与有关教育、科研机构的交流合作，挖掘、展示李庄抗战文化的历史价值和思想内涵，发挥李庄古镇在爱国主义教育、革命传统教育和民族精神教育等方面的作用。 -/
def norm_d25f127fa427_33 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构加强与有关教育、科研机构的交流合作，挖掘、展示李庄抗战文化的历史价值和思想内涵，发挥李庄古镇在爱国主义教育、革命传统教育和民族精神教育等方面的作用", .require⟩
theorem cases_d25f127fa427_33 : Cases norm_d25f127fa427_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　翠屏区人民政府应当会同李庄古镇景区管理机构加强李庄古镇滨江文化带的打造和不可移动文物、历史建筑等综合利用，宣传展示李庄长江文化、移民文化、民俗文化等内涵，发展李庄古镇特色文化旅游。 -/
def norm_d25f127fa427_34 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构加强李庄古镇滨江文化带的打造和不可移动文物、历史建筑等综合利用，宣传展示李庄长江文化、移民文化、民俗文化等内涵，发展李庄古镇特色文化旅游", .require⟩
theorem cases_d25f127fa427_34 : Cases norm_d25f127fa427_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　翠屏区人民政府应当会同李庄古镇景区管理机构通过提供必要的场所、资金等方式，鼓励、支持开展李庄草龙舞等非物质文化遗产传承活动。 -/
def norm_d25f127fa427_35 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构通过提供必要的场所、资金等方式，鼓励、支持开展李庄草龙舞等非物质文化遗产传承活动", .require⟩
theorem cases_d25f127fa427_35 : Cases norm_d25f127fa427_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　翠屏区人民政府应当会同李庄古镇景区管理机构统筹规划李庄古镇保护范围内的经营业态。 -/
def norm_d25f127fa427_37 : Norm := ⟨"翠屏区人民政府", "会同李庄古镇景区管理机构统筹规划李庄古镇保护范围内的经营业态", .require⟩
theorem cases_d25f127fa427_37 : Cases norm_d25f127fa427_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　李庄古镇景区管理机构和李庄镇人民政府应当优化李庄古镇传统饮食文化环境，发掘李庄特色饮食文化的典故、传说、轶事，鼓励支持创新产业运作模式。 -/
def norm_d25f127fa427_38 : Norm := ⟨"李庄古镇景区管理机构和李庄镇人民政府", "优化李庄古镇传统饮食文化环境，发掘李庄特色饮食文化的典故、传说、轶事，鼓励支持创新产业运作模式", .require⟩
theorem cases_d25f127fa427_38 : Cases norm_d25f127fa427_38 .aligned .opposed := obligation _ _

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
-/
/- 原文节选　第十一条　市人民政府住房城乡建设主管部门应当会同同级自然资源、水行政等主管部门按照海绵城市建设要求，建立和完善海绵城市建设技术标准体系，编制海绵城市建设技术导则，明确设计要点、竣工验收标准、运行维护标准等。 -/
def norm_bc812ecb41d5_11 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同同级自然资源、水行政等主管部门按照海绵城市建设要求，建立和完善海绵城市建设技术标准体系，编制海绵城市建设技术导则，明确设计要点、竣工验收标准、运行维护标准等", .require⟩
theorem cases_bc812ecb41d5_11 : Cases norm_bc812ecb41d5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当在项目建议书、可行性研究报告、项目申请报告中明确海绵城市建设要求和内容。 -/
def norm_bc812ecb41d5_14 : Norm := ⟨"建设单位", "在项目建议书、可行性研究报告、项目申请报告中明确海绵城市建设要求和内容", .require⟩
theorem cases_bc812ecb41d5_14 : Cases norm_bc812ecb41d5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当制定海绵城市建设豁免清单管理办法。 -/
def norm_bc812ecb41d5_19 : Norm := ⟨"市人民政府", "制定海绵城市建设豁免清单管理办法", .require⟩
theorem cases_bc812ecb41d5_19 : Cases norm_bc812ecb41d5_19 .aligned .opposed := obligation _ _

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
-/
/- 原文节选　第二十六条　电动自行车充电场所管理者应当建立用电安全管理制度，配备专用插座、灭火器材，采取漏电保护、防火分隔等安全措施，做好日常维护、巡查检查和应急处置工作。 -/
def norm_9c7c73fd3ca0_26 : Norm := ⟨"电动自行车充电场所管理者", "建立用电安全管理制度，配备专用插座、灭火器材，采取漏电保护、防火分隔等安全措施，做好日常维护、巡查检查和应急处置工作", .require⟩
theorem cases_9c7c73fd3ca0_26 : Cases norm_9c7c73fd3ca0_26 .aligned .opposed := obligation _ _

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
-/
/- 原文节选　第十三条　翠屏区人民政府应当按照规划要求依法对翠屏山内的居民、有关单位等实施搬迁。 -/
def norm_17c773133541_13 : Norm := ⟨"翠屏区人民政府", "按照规划要求依法对翠屏山内的居民、有关单位等实施搬迁", .require⟩
theorem cases_17c773133541_13 : Cases norm_17c773133541_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　翠屏山保护管理机构应当根据翠屏山总体规划和详细规划，完善休闲娱乐、游览观赏和防灾避险等基础设施，合理设置各类标志。 -/
def norm_17c773133541_15 : Norm := ⟨"翠屏山保护管理机构", "根据翠屏山总体规划和详细规划，完善休闲娱乐、游览观赏和防灾避险等基础设施，合理设置各类标志", .require⟩
theorem cases_17c773133541_15 : Cases norm_17c773133541_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　翠屏区人民政府应当建立健全翠屏山保护管理工作制度，制定保护措施，落实保护责任制。 -/
def norm_17c773133541_19 : Norm := ⟨"翠屏区人民政府", "建立健全翠屏山保护管理工作制度，制定保护措施，落实保护责任制", .require⟩
theorem cases_17c773133541_19 : Cases norm_17c773133541_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得破坏翠屏山的植被及采伐林木。 -/
def norm_17c773133541_21 : Norm := ⟨"任何单位和个人", "破坏翠屏山的植被及采伐林木", .forbid⟩
theorem cases_17c773133541_21 : Cases norm_17c773133541_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　林业行政主管部门应当督促指导翠屏山保护管理机构建立健全护林防火和植保制度，设置防火和植保设施及消防通道，做好封山育林、护林防火、防治有害生物等工作。 -/
def norm_17c773133541_22 : Norm := ⟨"林业行政主管部门", "督促指导翠屏山保护管理机构建立健全护林防火和植保制度，设置防火和植保设施及消防通道，做好封山育林、护林防火、防治有害生物等工作", .require⟩
theorem cases_17c773133541_22 : Cases norm_17c773133541_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　翠屏山保护管理机构应当加强安全管理，制定突发事件应急预案。 -/
def norm_17c773133541_26 : Norm := ⟨"翠屏山保护管理机构", "加强安全管理，制定突发事件应急预案", .require⟩
theorem cases_17c773133541_26 : Cases norm_17c773133541_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　翠屏山保护管理机构应当以现有道路和设施为基础，合理设置游览线路。 -/
def norm_17c773133541_27 : Norm := ⟨"翠屏山保护管理机构", "以现有道路和设施为基础，合理设置游览线路", .require⟩
theorem cases_17c773133541_27 : Cases norm_17c773133541_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　翠屏山保护管理机构应当根据翠屏山规划和功能需要，拟定经营服务网点规划方案，报翠屏区人民政府审核批准。 -/
def norm_17c773133541_29 : Norm := ⟨"翠屏山保护管理机构", "根据翠屏山规划和功能需要，拟定经营服务网点规划方案，报翠屏区人民政府审核批准", .require⟩
theorem cases_17c773133541_29 : Cases norm_17c773133541_29 .aligned .opposed := obligation _ _

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
-/
/- 原文节选　第八条　县级人民政府农业农村主管部门应当会同文化旅游、林业等相关部门定期普查本行政区域内茶文化资源，开展茶文化资源的收集、整理、评估、建档等工作。 -/
def norm_e092c89d0bea_8 : Norm := ⟨"县级人民政府农业农村主管部门", "会同文化旅游、林业等相关部门定期普查本行政区域内茶文化资源，开展茶文化资源的收集、整理、评估、建档等工作", .require⟩
theorem cases_e092c89d0bea_8 : Cases norm_e092c89d0bea_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府农业农村主管部门应当会同文化旅游、林业等相关部门根据普查情况，编制茶文化资源保护名录（以下简称名录），由市人民政府批准并向社会公布。 -/
def norm_e092c89d0bea_9 : Norm := ⟨"市人民政府农业农村主管部门", "会同文化旅游、林业等相关部门根据普查情况，编制茶文化资源保护名录（以下简称名录），由市人民政府批准并向社会公布", .require⟩
theorem cases_e092c89d0bea_9 : Cases norm_e092c89d0bea_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　茶类重要农业文化遗产所在地县级人民政府应当建立保护管理制度，加强对优质茶树种质资源、茶种植管理技术、茶制作加工工艺、生态循环农业技术和特色民俗文化等的保护。 -/
def norm_e092c89d0bea_14 : Norm := ⟨"茶类重要农业文化遗产所在地县级人民政府", "建立保护管理制度，加强对优质茶树种质资源、茶种植管理技术、茶制作加工工艺、生态循环农业技术和特色民俗文化等的保护", .require⟩
theorem cases_e092c89d0bea_14 : Cases norm_e092c89d0bea_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府农业农村主管部门应当建立茶树种质资源库和资源圃，开展茶树种质资源收集、鉴定、评价、保存以及茶树良种选育和繁育工作，加强四川中小叶群体种、天府红系列品种等本地野生或者选育的优质茶树种质资源的分类保护，推动茶树品种良种化。 -/
def norm_e092c89d0bea_15 : Norm := ⟨"市人民政府农业农村主管部门", "建立茶树种质资源库和资源圃，开展茶树种质资源收集、鉴定、评价、保存以及茶树良种选育和繁育工作，加强四川中小叶群体种、天府红系列品种等本地野生或者选育的优质茶树种质资源的分类保护，推动茶树品种良种化", .require⟩
theorem cases_e092c89d0bea_15 : Cases norm_e092c89d0bea_15 .aligned .opposed := obligation _ _

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
-/
/- 原文节选　第四条　市人民政府应当加强对蜀南竹海风景名胜区保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决保护管理中的重大事项、重大问题。 -/
def norm_f07a1a038f03_4 : Norm := ⟨"市人民政府", "加强对蜀南竹海风景名胜区保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决保护管理中的重大事项、重大问题", .require⟩
theorem cases_f07a1a038f03_4 : Cases norm_f07a1a038f03_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将蜀南竹海风景名胜区保护管理工作纳入国民经济和社会发展规划，相关经费列入同级预算。 -/
def norm_f07a1a038f03_6 : Norm := ⟨"市人民政府", "将蜀南竹海风景名胜区保护管理工作纳入国民经济和社会发展规划，相关经费列入同级预算", .require⟩
theorem cases_f07a1a038f03_6 : Cases norm_f07a1a038f03_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当定期向市人民代表大会常务委员会报告蜀南竹海风景名胜区保护管理工作的情况。 -/
def norm_f07a1a038f03_8 : Norm := ⟨"市人民政府", "定期向市人民代表大会常务委员会报告蜀南竹海风景名胜区保护管理工作的情况", .require⟩
theorem cases_f07a1a038f03_8 : Cases norm_f07a1a038f03_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府根据风景名胜区规划和生态环境的承载能力，制定生态环境保护、林业、交通、通信、消防、市政民生等基础设施和旅游项目建设方案，经市人民政府同意后依法组织实施。 -/
def norm_f07a1a038f03_15 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同长宁县、江安县人民政府根据风景名胜区规划和生态环境的承载能力，制定生态环境保护、林业、交通、通信、消防、市政民生等基础设施和旅游项目建设方案，经市人民政府同意后依法组织实施", .require⟩
theorem cases_f07a1a038f03_15 : Cases norm_f07a1a038f03_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　蜀南竹海风景名胜区管理机构应当依法加强风景名胜区内建设单位和施工单位的监督管理。 -/
def norm_f07a1a038f03_16 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "依法加强风景名胜区内建设单位和施工单位的监督管理", .require⟩
theorem cases_f07a1a038f03_16 : Cases norm_f07a1a038f03_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府及其有关部门，对风景名胜资源进行调查登记、资源鉴定，并采取建立档案、设置标志、限制游客流量等措施进行严格保护。 -/
def norm_f07a1a038f03_19 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同长宁县、江安县人民政府及其有关部门，对风景名胜资源进行调查登记、资源鉴定，并采取建立档案、设置标志、限制游客流量等措施进行严格保护", .require⟩
theorem cases_f07a1a038f03_19 : Cases norm_f07a1a038f03_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　蜀南竹海风景名胜区管理机构应当与长宁县、江安县人民政府有关部门，建立健全绿化造林、护林防火和有害生物防治等规章制度，加强竹类原生态森林植被群落和桫椤、红豆树、楠木等重点保护野生植物的保护。 -/
def norm_f07a1a038f03_20 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "与长宁县、江安县人民政府有关部门，建立健全绿化造林、护林防火和有害生物防治等规章制度，加强竹类原生态森林植被群落和桫椤、红豆树、楠木等重点保护野生植物的保护", .require⟩
theorem cases_f07a1a038f03_20 : Cases norm_f07a1a038f03_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　蜀南竹海风景名胜区管理机构应当会同林业等有关部门开展竹林资源培育、更新等工作，制定年度采伐计划，加强竹林生态保护、治理和修复。 -/
def norm_f07a1a038f03_21 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同林业等有关部门开展竹林资源培育、更新等工作，制定年度采伐计划，加强竹林生态保护、治理和修复", .require⟩
theorem cases_f07a1a038f03_21 : Cases norm_f07a1a038f03_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　蜀南竹海风景名胜区管理机构应当加强对风景名胜区内瀑布、河溪等地表水体以及地下水资源的保护。 -/
def norm_f07a1a038f03_22 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "加强对风景名胜区内瀑布、河溪等地表水体以及地下水资源的保护", .require⟩
theorem cases_f07a1a038f03_22 : Cases norm_f07a1a038f03_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　蜀南竹海风景名胜区管理机构应当建立丹霞地貌长效保护机制，开展山体生态修复，保护丹霞地貌完整性。 -/
def norm_f07a1a038f03_23 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "建立丹霞地貌长效保护机制，开展山体生态修复，保护丹霞地貌完整性", .require⟩
theorem cases_f07a1a038f03_23 : Cases norm_f07a1a038f03_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府有关部门做好崩塌、滑坡、泥石流等地质灾害隐患排查、监测预警、综合防治和应急处置工作。 -/
def norm_f07a1a038f03_25 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同长宁县、江安县人民政府有关部门做好崩塌、滑坡、泥石流等地质灾害隐患排查、监测预警、综合防治和应急处置工作", .require⟩
theorem cases_f07a1a038f03_25 : Cases norm_f07a1a038f03_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　蜀南竹海风景名胜区管理机构应当会同有关部门，依法分类编制突发事件应急预案，建立应急机制，进行应急演练，储备应急物资，完善应急防护措施，加强突发事件应急管控。 -/
def norm_f07a1a038f03_26 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同有关部门，依法分类编制突发事件应急预案，建立应急机制，进行应急演练，储备应急物资，完善应急防护措施，加强突发事件应急管控", .require⟩
theorem cases_f07a1a038f03_26 : Cases norm_f07a1a038f03_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　蜀南竹海风景名胜区管理机构应当建立健全风景名胜区游览的各项服务管理制度并予以公告。 -/
def norm_f07a1a038f03_29 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "建立健全风景名胜区游览的各项服务管理制度并予以公告", .require⟩
theorem cases_f07a1a038f03_29 : Cases norm_f07a1a038f03_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　蜀南竹海风景名胜区管理机构应当会同有关部门依法建立健全安全保障制度，对风景名胜区旅游安全风险进行监测评估，及时发布旅游安全警示信息。 -/
def norm_f07a1a038f03_30 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同有关部门依法建立健全安全保障制度，对风景名胜区旅游安全风险进行监测评估，及时发布旅游安全警示信息", .require⟩
theorem cases_f07a1a038f03_30 : Cases norm_f07a1a038f03_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　蜀南竹海风景名胜区管理机构应当会同有关部门研究、挖掘风景名胜区特色动植物、地质地貌、遗址遗迹等风景名胜资源的自然生态和历史人文价值，通过设置科普标识、展示科普资料、开展科普活动等方式进行科普宣传教育。 -/
def norm_f07a1a038f03_31 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同有关部门研究、挖掘风景名胜区特色动植物、地质地貌、遗址遗迹等风景名胜资源的自然生态和历史人文价值，通过设置科普标识、展示科普资料、开展科普活动等方式进行科普宣传教育", .require⟩
theorem cases_f07a1a038f03_31 : Cases norm_f07a1a038f03_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　蜀南竹海风景名胜区管理机构应当依法制定经营方案，统筹规划风景名胜区内产业以及经营业态。 -/
def norm_f07a1a038f03_33 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "依法制定经营方案，统筹规划风景名胜区内产业以及经营业态", .require⟩
theorem cases_f07a1a038f03_33 : Cases norm_f07a1a038f03_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　蜀南竹海风景名胜区管理机构应当合理设置环境卫生设施，统一清运和处置生活垃圾。 -/
def norm_f07a1a038f03_35 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "合理设置环境卫生设施，统一清运和处置生活垃圾", .require⟩
theorem cases_f07a1a038f03_35 : Cases norm_f07a1a038f03_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　蜀南竹海风景名胜区管理机构应当按照通达、有序、安全、便捷、绿色等要求，加强风景名胜区交通组织管理。 -/
def norm_f07a1a038f03_37 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "按照通达、有序、安全、便捷、绿色等要求，加强风景名胜区交通组织管理", .require⟩
theorem cases_f07a1a038f03_37 : Cases norm_f07a1a038f03_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　蜀南竹海风景名胜区管理机构应当充分发挥自然景观、民俗文化、全竹美食等文化旅游资源优势，鼓励支持开发形式多样、特色鲜明的文化、旅游产品，实现区域资源有机整合、相关产业深度融合、经济社会全面发展的文旅发展模式。 -/
def norm_f07a1a038f03_39 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "充分发挥自然景观、民俗文化、全竹美食等文化旅游资源优势，鼓励支持开发形式多样、特色鲜明的文化、旅游产品，实现区域资源有机整合、相关产业深度融合、经济社会全面发展的文旅发展模式", .require⟩
theorem cases_f07a1a038f03_39 : Cases norm_f07a1a038f03_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府制定民生发展计划，支持农村集体经济组织、家庭林场等规模经营主体通过生态种植等方式，发展竹食品和竹材加工、竹家居、竹装饰、竹工艺品等竹生态产业，合理利用风景名胜区优势特色资源。 -/
def norm_f07a1a038f03_40 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同长宁县、江安县人民政府制定民生发展计划，支持农村集体经济组织、家庭林场等规模经营主体通过生态种植等方式，发展竹食品和竹材加工、竹家居、竹装饰、竹工艺品等竹生态产业，合理利用风景名胜区优势特色资源", .require⟩
theorem cases_f07a1a038f03_40 : Cases norm_f07a1a038f03_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　蜀南竹海风景名胜区管理机构应当弘扬发展竹文化，传承推广竹刻、竹编、竹扎等传统技艺，鼓励支持创作竹文化艺术作品、创意竹文化产品，促进竹文化产业发展。 -/
def norm_f07a1a038f03_41 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "弘扬发展竹文化，传承推广竹刻、竹编、竹扎等传统技艺，鼓励支持创作竹文化艺术作品、创意竹文化产品，促进竹文化产业发展", .require⟩
theorem cases_f07a1a038f03_41 : Cases norm_f07a1a038f03_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　蜀南竹海风景名胜区管理机构应当建立健全与风景名胜区所在地村（居）民委员会的协调机制，提供必要条件，加强培训指导，促进村（居）民依法有序参与风景名胜区保护和区域发展。 -/
def norm_f07a1a038f03_43 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "建立健全与风景名胜区所在地村（居）民委员会的协调机制，提供必要条件，加强培训指导，促进村（居）民依法有序参与风景名胜区保护和区域发展", .require⟩
theorem cases_f07a1a038f03_43 : Cases norm_f07a1a038f03_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府建立风景名胜区毗邻区域协作机制。 -/
def norm_f07a1a038f03_44 : Norm := ⟨"蜀南竹海风景名胜区管理机构", "会同长宁县、江安县人民政府建立风景名胜区毗邻区域协作机制", .require⟩
theorem cases_f07a1a038f03_44 : Cases norm_f07a1a038f03_44 .aligned .opposed := obligation _ _

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
-/
/- 原文节选　第六条　查处机关应当充分利用卫星遥感监测、航拍、电子监控等技术手段，依法开展违法建设防控和查处等相关工作。 -/
def norm_dbf9364c4ded_6 : Norm := ⟨"查处机关", "充分利用卫星遥感监测、航拍、电子监控等技术手段，依法开展违法建设防控和查处等相关工作", .require⟩
theorem cases_dbf9364c4ded_6 : Cases norm_dbf9364c4ded_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府自然资源主管部门应当会同有关部门制定违法建设查处工作规程，明确违法建设认定标准和处置规范，区分不同类型实施分类处置。 -/
def norm_dbf9364c4ded_17 : Norm := ⟨"市人民政府自然资源主管部门", "会同有关部门制定违法建设查处工作规程，明确违法建设认定标准和处置规范，区分不同类型实施分类处置", .require⟩
theorem cases_dbf9364c4ded_17 : Cases norm_dbf9364c4ded_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当依托电子政务平台，组织有关部门推进违法建设治理信息系统建设，实现市、县、乡三级信息数据共享互通。 -/
def norm_dbf9364c4ded_24 : Norm := ⟨"市人民政府", "依托电子政务平台，组织有关部门推进违法建设治理信息系统建设，实现市、县、乡三级信息数据共享互通", .require⟩
theorem cases_dbf9364c4ded_24 : Cases norm_dbf9364c4ded_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　查处机关应当将违法建设认定以及相关处理信息，依法录入违法建设治理信息系统，并书面告知有关职能部门和公共服务单位。 -/
def norm_dbf9364c4ded_25 : Norm := ⟨"查处机关", "将违法建设认定以及相关处理信息，依法录入违法建设治理信息系统，并书面告知有关职能部门和公共服务单位", .require⟩
theorem cases_dbf9364c4ded_25 : Cases norm_dbf9364c4ded_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　查处机关应当依法将当事人拒不自行拆除违法建设等行政处罚、行政强制信息纳入信用管理，定期推送数据至公共信用信息系统。 -/
def norm_dbf9364c4ded_26 : Norm := ⟨"查处机关", "依法将当事人拒不自行拆除违法建设等行政处罚、行政强制信息纳入信用管理，定期推送数据至公共信用信息系统", .require⟩
theorem cases_dbf9364c4ded_26 : Cases norm_dbf9364c4ded_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
