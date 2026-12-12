import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第七条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）确认新选出的市人民代表大会代表的代表资格；（四）决定列席会议人员名单；（五）会议的其他准备事项。
清单义务适用
-/
def check_64f67de40245_7 : Rule := ⟨.duty, "市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：", ["提出会议议程草案", "提出主席团和秘书长名单草案", "确认新选出的市人民代表大会代表的代表资格", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_64f67de40245_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_64f67de40245_7.items[k]? = some s) (a : eligible e s) :
    review check_64f67de40245_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64f67de40245_7 e k s h a
example : tests check_64f67de40245_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十八条（节选）　从事河道采砂的单位和个人应当遵守以下规定：（一）按照河道采砂许可确定的时间、地点、采砂控制量、开采范围、开采高程、作业方式等进行开采，提供相关资料，接受监督检查；（二）在采砂现场和采区边界设置警示标志；（三）及时清运开采的砂石，不得在河道管理范围内擅自设置砂场、堆积砂石或者弃料；（四）不得危及防洪安全、生态安全和堤岸、水工程、水文、桥梁、管线等设施安全；（五）及时平整作业场地，修复河道；（六）采砂设备不得在禁采区滞留；（七）禁采期内，采砂设备不得在河道管理范围内滞留；（八）法律法规的其他规定。
清单义务适用
-/
def check_014df20eb905_28 : Rule := ⟨.duty, "从事河道采砂的单位和个人应当遵守以下规定：", ["按照河道采砂许可确定的时间、地点、采砂控制量、开采范围、开采高程、作业方式等进行开采，提供相关资料，接受监督检查", "在采砂现场和采区边界设置警示标志", "及时清运开采的砂石，不得在河道管理范围内擅自设置砂场、堆积砂石或者弃料", "不得危及防洪安全、生态安全和堤岸、水工程、水文、桥梁、管线等设施安全", "及时平整作业场地，修复河道", "采砂设备不得在禁采区滞留", "禁采期内，采砂设备不得在河道管理范围内滞留", "法律法规的其他规定"]⟩
theorem rule_014df20eb905_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_014df20eb905_28.items[k]? = some s) (a : eligible e s) :
    review check_014df20eb905_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_014df20eb905_28 e k s h a
example : tests check_014df20eb905_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
