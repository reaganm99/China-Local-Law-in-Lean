import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十七条（节选）　城市生活垃圾处理单位应当遵守下列规定：（一）按照国家、省有关规定接收和处理生活垃圾；（二）配备相应的处理设施设备，并保证其正常运行和使用；（三）处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准；（四）按照规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据。
清单义务适用
-/
def check_7c1199979800_27 : Rule := ⟨.duty, "城市生活垃圾处理单位应当遵守下列规定：", ["按照国家、省有关规定接收和处理生活垃圾", "配备相应的处理设施设备，并保证其正常运行和使用", "处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准", "按照规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据"]⟩
theorem rule_7c1199979800_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c1199979800_27.items[k]? = some s) (a : eligible e s) :
    review check_7c1199979800_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c1199979800_27 e k s h a
example : tests check_7c1199979800_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第九条（节选）　建设单位应当承担下列责任：（一）开展建设项目扬尘污染评估，将扬尘污染防治措施列入建设项目的生态环境影响评价；（二）将扬尘污染防治费用作为不可竞争性费用列入工程造价，实行单列支付，并在建设工程承包合同中明确扬尘污染防治措施和扬尘污染防治费用支付计划，按时足额支付；（三）将施工单位的扬尘污染防治责任列入招标文件和建设工程承包合同，要求投标人和施工单位制定具体的施工现场扬尘污染防治实施方案；（四）将扬尘污染防治内容纳入工程监理合同；（五）监督施工单位按照合同落实扬尘污染防治措施，监督监理单位按照合同履行扬尘污染防治监理义务。
清单义务适用
-/
def check_da13e6aa35ea_9 : Rule := ⟨.duty, "建设单位应当承担下列责任：", ["开展建设项目扬尘污染评估，将扬尘污染防治措施列入建设项目的生态环境影响评价", "将扬尘污染防治费用作为不可竞争性费用列入工程造价，实行单列支付，并在建设工程承包合同中明确扬尘污染防治措施和扬尘污染防治费用支付计划，按时足额支付", "将施工单位的扬尘污染防治责任列入招标文件和建设工程承包合同，要求投标人和施工单位制定具体的施工现场扬尘污染防治实施方案", "将扬尘污染防治内容纳入工程监理合同", "监督施工单位按照合同落实扬尘污染防治措施，监督监理单位按照合同履行扬尘污染防治监理义务"]⟩
theorem rule_da13e6aa35ea_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_da13e6aa35ea_9.items[k]? = some s) (a : eligible e s) :
    review check_da13e6aa35ea_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_da13e6aa35ea_9 e k s h a
example : tests check_da13e6aa35ea_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十条（节选）　施工单位应当承担下列责任：（一）承担施工期间扬尘污染防治的主体责任，制定具体的施工扬尘污染防治实施方案，报有关监督管理部门备案，落实扬尘污染防治措施；（二）在项目工地设立公示牌，公示扬尘污染防治措施、施工现场负责人、环保监督员、扬尘污染防治监督管理部门及举报电话等信息，接受社会监督；（三）制定重污染天气应对响应实施方案，根据重污染天气预警等级和应对预案要求，落实相应的扬尘污染控制措施。
清单义务适用
-/
def check_da13e6aa35ea_10 : Rule := ⟨.duty, "施工单位应当承担下列责任：", ["承担施工期间扬尘污染防治的主体责任，制定具体的施工扬尘污染防治实施方案，报有关监督管理部门备案，落实扬尘污染防治措施", "在项目工地设立公示牌，公示扬尘污染防治措施、施工现场负责人、环保监督员、扬尘污染防治监督管理部门及举报电话等信息，接受社会监督", "制定重污染天气应对响应实施方案，根据重污染天气预警等级和应对预案要求，落实相应的扬尘污染控制措施"]⟩
theorem rule_da13e6aa35ea_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_da13e6aa35ea_10.items[k]? = some s) (a : eligible e s) :
    review check_da13e6aa35ea_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_da13e6aa35ea_10 e k s h a
example : tests check_da13e6aa35ea_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十四条（节选）　房屋建筑施工除执行本条例第十三条规定之外，还应当采取以下措施：（一）在脚手架外侧设置全封闭防尘网，主体工程完工前不得拆除；（二）设置泥浆池、泥浆沟，确保施工作业产生的泥浆不外溢。
清单义务适用
-/
def check_da13e6aa35ea_14 : Rule := ⟨.duty, "房屋建筑施工除执行本条例第十三条规定之外，还应当采取以下措施：", ["在脚手架外侧设置全封闭防尘网，主体工程完工前不得拆除", "设置泥浆池、泥浆沟，确保施工作业产生的泥浆不外溢"]⟩
theorem rule_da13e6aa35ea_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_da13e6aa35ea_14.items[k]? = some s) (a : eligible e s) :
    review check_da13e6aa35ea_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_da13e6aa35ea_14 e k s h a
example : tests check_da13e6aa35ea_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
