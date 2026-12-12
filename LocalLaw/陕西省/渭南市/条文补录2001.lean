import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十二条（节选）　传统村落保护规划应当包括以下内容：（一）传统村落价值和保护现状；（二）保护原则、保护框架体系；（三）保护名录、保护要求、保护措施；（四）保护范围、核心保护范围、建设控制地带；（五）基础设施、公共服务设施、人居环境改善要求和防灾减灾措施；（六）发展定位和发展途径；（七）分期建设计划和实施保障。
清单义务适用
-/
def check_6bd8705c5241_12 : Rule := ⟨.duty, "传统村落保护规划应当包括以下内容：", ["传统村落价值和保护现状", "保护原则、保护框架体系", "保护名录、保护要求、保护措施", "保护范围、核心保护范围、建设控制地带", "基础设施、公共服务设施、人居环境改善要求和防灾减灾措施", "发展定位和发展途径", "分期建设计划和实施保障"]⟩
theorem rule_6bd8705c5241_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_6bd8705c5241_12.items[k]? = some s) (a : eligible e s) :
    review check_6bd8705c5241_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6bd8705c5241_12 e k s h a
example : tests check_6bd8705c5241_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十三条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_c2820e8b8453_53 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_c2820e8b8453_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2820e8b8453_53.items[k]? = some s) (a : eligible e s) :
    review check_c2820e8b8453_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2820e8b8453_53 e k s h a
example : tests check_c2820e8b8453_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第九条（节选）　建设单位应当遵守下列规定：（一）依法进行生态环境影响评价的，建设项目生态环境影响评价报告书应当包括施工扬尘对生态环境污染的评价内容和防治措施；（二）在施工承包合同中明确施工单位的扬尘污染防治责任，将扬尘污染防治费用列入工程造价，按时足额支付；（三）建设项目中的污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用。
清单义务适用
-/
def check_f964e7431002_9 : Rule := ⟨.duty, "建设单位应当遵守下列规定：", ["依法进行生态环境影响评价的，建设项目生态环境影响评价报告书应当包括施工扬尘对生态环境污染的评价内容和防治措施", "在施工承包合同中明确施工单位的扬尘污染防治责任，将扬尘污染防治费用列入工程造价，按时足额支付", "建设项目中的污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用"]⟩
theorem rule_f964e7431002_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f964e7431002_9.items[k]? = some s) (a : eligible e s) :
    review check_f964e7431002_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f964e7431002_9 e k s h a
example : tests check_f964e7431002_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十一条（节选）　施工扬尘污染防治实施方案应当包含以下内容：（一）施工单位基本情况；（二）项目名称、建设地点、建设规模、建设内容；（三）扬尘污染防治责任人信息；（四）扬尘污染防治费用的计划使用情况；（五）扬尘污染防治设施设备配备情况、使用规定以及相关控制措施。
清单义务适用
-/
def check_f964e7431002_11 : Rule := ⟨.duty, "施工扬尘污染防治实施方案应当包含以下内容：", ["施工单位基本情况", "项目名称、建设地点、建设规模、建设内容", "扬尘污染防治责任人信息", "扬尘污染防治费用的计划使用情况", "扬尘污染防治设施设备配备情况、使用规定以及相关控制措施"]⟩
theorem rule_f964e7431002_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f964e7431002_11.items[k]? = some s) (a : eligible e s) :
    review check_f964e7431002_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f964e7431002_11 e k s h a
example : tests check_f964e7431002_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十二条（节选）　施工单位应当采取下列防尘措施：（一）建筑工地周围应当设置硬质封闭围挡，高度不低于2.5米；（二）施工现场出入口、场内施工道路、材料堆放加工区、办公区等区域应当硬化、绿化或者固化地面；（三）建筑工地出入口内侧应当设置车辆清洗设施及配套的排水、泥浆沉淀设施，防止泥水溢流。
清单义务适用
-/
def check_f964e7431002_12 : Rule := ⟨.duty, "施工单位应当采取下列防尘措施：", ["建筑工地周围应当设置硬质封闭围挡，高度不低于2.5米", "施工现场出入口、场内施工道路、材料堆放加工区、办公区等区域应当硬化、绿化或者固化地面", "建筑工地出入口内侧应当设置车辆清洗设施及配套的排水、泥浆沉淀设施，防止泥水溢流"]⟩
theorem rule_f964e7431002_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f964e7431002_12.items[k]? = some s) (a : eligible e s) :
    review check_f964e7431002_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f964e7431002_12 e k s h a
example : tests check_f964e7431002_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
