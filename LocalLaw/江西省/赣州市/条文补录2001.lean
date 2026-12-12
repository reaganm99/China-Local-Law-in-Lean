import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十八条（节选）　村民申请建设住房，应当提交下列申请资料：（一）农村宅基地和建房（规划许可）申请表；（二）申请人身份证和户口簿；（三）建房承诺书，包含宅基地使用、质量安全、建筑风貌、建新拆旧等内容；（四）依法应当提供的其他材料。
清单义务适用
-/
def check_714b3f54f059_18 : Rule := ⟨.duty, "村民申请建设住房，应当提交下列申请资料：", ["农村宅基地和建房（规划许可）申请表", "申请人身份证和户口簿", "建房承诺书，包含宅基地使用、质量安全、建筑风貌、建新拆旧等内容", "依法应当提供的其他材料"]⟩
theorem rule_714b3f54f059_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_714b3f54f059_18.items[k]? = some s) (a : eligible e s) :
    review check_714b3f54f059_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_714b3f54f059_18 e k s h a
example : tests check_714b3f54f059_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十条（节选）　建设单位应当采取下列扬尘污染防治措施：（一）开展建设项目扬尘污染评估，将扬尘污染防治措施纳入建设项目环境影响评价文件；（二）将扬尘污染防治费用作为不可竞争费用列入工程造价，并及时足额支付；（三）在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位制定扬尘污染防治实施方案并落实各项扬尘污染防治措施；（四）将扬尘污染防治内容纳入工程监理合同，监督监理单位按照合同履行扬尘污染防治监理义务；（五）建立健全项目扬尘污染防治检查机制，定期组织检查；（六）暂时不能开工的建设用地，对裸露地面进行覆盖，超过三个月的，进行临时绿化、透水铺装或者遮盖。
清单义务适用
-/
def check_7c48223a669e_10 : Rule := ⟨.duty, "建设单位应当采取下列扬尘污染防治措施：", ["开展建设项目扬尘污染评估，将扬尘污染防治措施纳入建设项目环境影响评价文件", "将扬尘污染防治费用作为不可竞争费用列入工程造价，并及时足额支付", "在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位制定扬尘污染防治实施方案并落实各项扬尘污染防治措施", "将扬尘污染防治内容纳入工程监理合同，监督监理单位按照合同履行扬尘污染防治监理义务", "建立健全项目扬尘污染防治检查机制，定期组织检查", "暂时不能开工的建设用地，对裸露地面进行覆盖，超过三个月的，进行临时绿化、透水铺装或者遮盖"]⟩
theorem rule_7c48223a669e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c48223a669e_10.items[k]? = some s) (a : eligible e s) :
    review check_7c48223a669e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c48223a669e_10 e k s h a
example : tests check_7c48223a669e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十一条（节选）　施工单位应当采取下列扬尘污染防治措施：（一）制定施工现场扬尘污染防治实施方案，经监理单位审查、建设单位同意后组织实施；（二）按照规定使用扬尘污染防治费用；（三）施工工地出入口附近应当设置扬尘污染防治公示牌，公示施工现场负责人、环保监督员、扬尘污染主要控制措施、监督管理部门、举报电话等信息，接受社会监督。
清单义务适用
-/
def check_7c48223a669e_11 : Rule := ⟨.duty, "施工单位应当采取下列扬尘污染防治措施：", ["制定施工现场扬尘污染防治实施方案，经监理单位审查、建设单位同意后组织实施", "按照规定使用扬尘污染防治费用", "施工工地出入口附近应当设置扬尘污染防治公示牌，公示施工现场负责人、环保监督员、扬尘污染主要控制措施、监督管理部门、举报电话等信息，接受社会监督"]⟩
theorem rule_7c48223a669e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c48223a669e_11.items[k]? = some s) (a : eligible e s) :
    review check_7c48223a669e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c48223a669e_11 e k s h a
example : tests check_7c48223a669e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十五条（节选）　园林绿化施工应当采取下列扬尘污染防治措施：（一）绿化作业土壤不得直接堆放在道路路面，栽种土、弃土应当及时清运，不能及时清运的，应当采取覆盖、洒水等降尘措施；（二）挖掘树穴不能及时栽植的，对种植土和树穴采取洒水、覆盖等防尘措施；（三）绿地、绿化带内的裸土应当覆盖，树池、花坛、绿化带等覆土不得高于边沿；（四）三千平方米以上成片绿化建设作业，应当按照规定在绿化用地周围设置围挡，在施工工地出口内侧设置车辆清洗设施以及配套的排水、泥浆沉淀设施。
清单义务适用
-/
def check_7c48223a669e_15 : Rule := ⟨.duty, "园林绿化施工应当采取下列扬尘污染防治措施：", ["绿化作业土壤不得直接堆放在道路路面，栽种土、弃土应当及时清运，不能及时清运的，应当采取覆盖、洒水等降尘措施", "挖掘树穴不能及时栽植的，对种植土和树穴采取洒水、覆盖等防尘措施", "绿地、绿化带内的裸土应当覆盖，树池、花坛、绿化带等覆土不得高于边沿", "三千平方米以上成片绿化建设作业，应当按照规定在绿化用地周围设置围挡，在施工工地出口内侧设置车辆清洗设施以及配套的排水、泥浆沉淀设施"]⟩
theorem rule_7c48223a669e_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c48223a669e_15.items[k]? = some s) (a : eligible e s) :
    review check_7c48223a669e_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c48223a669e_15 e k s h a
example : tests check_7c48223a669e_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十七条（节选）　预拌混凝土和预拌砂浆生产企业应当采取下列扬尘污染防治措施：（一）搅拌楼整体封闭，上料、配料、输送廊道、搅拌等生产过程实行封闭运行，定期对粉料仓收尘装置维护保养；（二）硬化出入口及场区地面，并加强清扫、洒水，设置罐车专用清洗设施；（三）预拌混凝土罐车安装防止水泥浆撒漏接料装置，干混砂浆运输车和砂浆储罐安装除尘装置。
清单义务适用
-/
def check_7c48223a669e_17 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产企业应当采取下列扬尘污染防治措施：", ["搅拌楼整体封闭，上料、配料、输送廊道、搅拌等生产过程实行封闭运行，定期对粉料仓收尘装置维护保养", "硬化出入口及场区地面，并加强清扫、洒水，设置罐车专用清洗设施", "预拌混凝土罐车安装防止水泥浆撒漏接料装置，干混砂浆运输车和砂浆储罐安装除尘装置"]⟩
theorem rule_7c48223a669e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c48223a669e_17.items[k]? = some s) (a : eligible e s) :
    review check_7c48223a669e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c48223a669e_17 e k s h a
example : tests check_7c48223a669e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
