import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十二条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_ddab9aed31ca_52 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_ddab9aed31ca_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_ddab9aed31ca_52.items[k]? = some s) (a : eligible e s) :
    review check_ddab9aed31ca_52 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ddab9aed31ca_52 e k s h a
example : tests check_ddab9aed31ca_52 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十条（节选）　城镇环境卫生责任区的责任人应当履行以下职责：（一）保持公用设施整洁、完好；（二）保持环境卫生整洁，无乱倒的垃圾、污水，无粪便，无污迹，无渣土等；（三）及时清除冰雪、积水、泥沙；（四）法律、法规、规章规定的其他环境卫生职责。
清单义务适用
-/
def check_58291c31fa99_20 : Rule := ⟨.duty, "城镇环境卫生责任区的责任人应当履行以下职责：", ["保持公用设施整洁、完好", "保持环境卫生整洁，无乱倒的垃圾、污水，无粪便，无污迹，无渣土等", "及时清除冰雪、积水、泥沙", "法律、法规、规章规定的其他环境卫生职责"]⟩
theorem rule_58291c31fa99_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_58291c31fa99_20.items[k]? = some s) (a : eligible e s) :
    review check_58291c31fa99_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_58291c31fa99_20 e k s h a
example : tests check_58291c31fa99_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十五条（节选）　园林绿化施工应当符合下列扬尘污染防治要求：（一）种植土、弃土等及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；（二）栽植行道树，所挖树穴不能及时栽植的，对种植土和树穴采取覆盖、洒水等防尘措施；（三）道路中心隔离带、分车带以及路边绿化时，回填土壤低于路缘石；（四）绿化带、行道树下的裸露地面，采取绿化、透水铺装或者覆盖等防尘措施。
清单义务适用
-/
def check_c17c298c4dee_15 : Rule := ⟨.duty, "园林绿化施工应当符合下列扬尘污染防治要求：", ["种植土、弃土等及时清运，不能及时清运的，采取覆盖、洒水等防尘措施", "栽植行道树，所挖树穴不能及时栽植的，对种植土和树穴采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边绿化时，回填土壤低于路缘石", "绿化带、行道树下的裸露地面，采取绿化、透水铺装或者覆盖等防尘措施"]⟩
theorem rule_c17c298c4dee_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_c17c298c4dee_15.items[k]? = some s) (a : eligible e s) :
    review check_c17c298c4dee_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c17c298c4dee_15 e k s h a
example : tests check_c17c298c4dee_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十六条（节选）　道路养护与保洁应当符合下列扬尘污染防治要求：（一）城市主次道路应当实行机械化清扫保洁，并根据气象条件和扬尘污染防治需要，采取洒水、冲洗、雾炮等防尘措施；（二）国道、省道、县道、乡村主要道路和运煤专用公路推广机械化清扫保洁；（三）采用人工方式清扫的，采取有效的抑尘措施；（四）道路及其附属设施破损造成扬尘污染的，应当及时修复。
清单义务适用
-/
def check_c17c298c4dee_16 : Rule := ⟨.duty, "道路养护与保洁应当符合下列扬尘污染防治要求：", ["城市主次道路应当实行机械化清扫保洁，并根据气象条件和扬尘污染防治需要，采取洒水、冲洗、雾炮等防尘措施", "国道、省道、县道、乡村主要道路和运煤专用公路推广机械化清扫保洁", "采用人工方式清扫的，采取有效的抑尘措施", "道路及其附属设施破损造成扬尘污染的，应当及时修复"]⟩
theorem rule_c17c298c4dee_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_c17c298c4dee_16.items[k]? = some s) (a : eligible e s) :
    review check_c17c298c4dee_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c17c298c4dee_16 e k s h a
example : tests check_c17c298c4dee_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第二十条（节选）　煤炭开发与利用应当符合下列扬尘污染防治要求：（一）露天开采煤炭应当实施分区作业，并采取喷淋、运输道路硬化绿化等措施；（二）煤炭洗选加工企业应当按照要求设置储煤棚，安装抑尘设备，并对厂区道路、固定作业场所地面采取硬化、绿化、清扫、洒水等措施；（三）尾矿库应当采取设置围档、覆盖防尘网（布）、复垦等措施；（四）采矿权人在采矿过程中以及停止开采或者关闭煤矿前，应当制定生态修复计划，采取回填、绿化等措施，恢复生态植被。
清单义务适用
-/
def check_c17c298c4dee_20 : Rule := ⟨.duty, "煤炭开发与利用应当符合下列扬尘污染防治要求：", ["露天开采煤炭应当实施分区作业，并采取喷淋、运输道路硬化绿化等措施", "煤炭洗选加工企业应当按照要求设置储煤棚，安装抑尘设备，并对厂区道路、固定作业场所地面采取硬化、绿化、清扫、洒水等措施", "尾矿库应当采取设置围档、覆盖防尘网（布）、复垦等措施", "采矿权人在采矿过程中以及停止开采或者关闭煤矿前，应当制定生态修复计划，采取回填、绿化等措施，恢复生态植被"]⟩
theorem rule_c17c298c4dee_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_c17c298c4dee_20.items[k]? = some s) (a : eligible e s) :
    review check_c17c298c4dee_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c17c298c4dee_20 e k s h a
example : tests check_c17c298c4dee_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第六条（节选）　市、靖边县人民政府应当设立或者确定专门保护管理机构负责统万城遗址保护的具体工作，履行以下职责：（一）协助保护规划编制的相关工作并组织实施；（二）对遗址保护区划内实施的有关建设规划和项目提出意见；（三）负责日常保护和管理；（四）协助开展考古工作；（五）组织出土文物的征集、收藏工作；（六）组织开展展示利用、学术研究、宣传教育、交流合作等活动；（七）建立健全保护管理的规章制度和档案资料；（八）其他与遗址保护有关的工作。
清单义务适用
-/
def check_e57a31b82af3_6 : Rule := ⟨.duty, "市、靖边县人民政府应当设立或者确定专门保护管理机构负责统万城遗址保护的具体工作，履行以下职责：", ["协助保护规划编制的相关工作并组织实施", "对遗址保护区划内实施的有关建设规划和项目提出意见", "负责日常保护和管理", "协助开展考古工作", "组织出土文物的征集、收藏工作", "组织开展展示利用、学术研究、宣传教育、交流合作等活动", "建立健全保护管理的规章制度和档案资料", "其他与遗址保护有关的工作"]⟩
theorem rule_e57a31b82af3_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_e57a31b82af3_6.items[k]? = some s) (a : eligible e s) :
    review check_e57a31b82af3_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e57a31b82af3_6 e k s h a
example : tests check_e57a31b82af3_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
