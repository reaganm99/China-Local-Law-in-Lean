import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第十七条（节选）　河道采砂许可证由县（区）人民政府水行政主管部门按照市人民政府水行政主管部门规定的样式印制，应当包括下列主要内容：（一）砂场名称和编码；（二）采砂单位或者个人的名称（姓名）；（三）采砂总量、期限、地点、范围、控制高程；（四）作业方式以及采砂机具名称。
清单义务适用
-/
def check_4f12ed2a15e7_17 : Rule := ⟨.duty, "河道采砂许可证由县（区）人民政府水行政主管部门按照市人民政府水行政主管部门规定的样式印制，应当包括下列主要内容：", ["砂场名称和编码", "采砂单位或者个人的名称（姓名）", "采砂总量、期限、地点、范围、控制高程", "作业方式以及采砂机具名称"]⟩
theorem rule_4f12ed2a15e7_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f12ed2a15e7_17.items[k]? = some s) (a : eligible e s) :
    review check_4f12ed2a15e7_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f12ed2a15e7_17 e k s h a
example : tests check_4f12ed2a15e7_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第二十六条（节选）　从事河道采砂活动的单位和个人应当遵守以下规定：（一）悬挂市人民政府水行政主管部门规定样式的采砂作业公示牌；（二）按照河道采砂许可证批准的地点、范围、开采总量、作业方式和期限等进行开采；（三）终（中）止采砂行为的，按照县（区）人民政府水行政主管部门的规定清理采砂设备、弃料、堆体等障碍物，并对作业现场进行修复；（四）法律、法规的其他规定。
清单义务适用
-/
def check_4f12ed2a15e7_26 : Rule := ⟨.duty, "从事河道采砂活动的单位和个人应当遵守以下规定：", ["悬挂市人民政府水行政主管部门规定样式的采砂作业公示牌", "按照河道采砂许可证批准的地点、范围、开采总量、作业方式和期限等进行开采", "终（中）止采砂行为的，按照县（区）人民政府水行政主管部门的规定清理采砂设备、弃料、堆体等障碍物，并对作业现场进行修复", "法律、法规的其他规定"]⟩
theorem rule_4f12ed2a15e7_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f12ed2a15e7_26.items[k]? = some s) (a : eligible e s) :
    review check_4f12ed2a15e7_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f12ed2a15e7_26 e k s h a
example : tests check_4f12ed2a15e7_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第十条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）履行房屋使用安全责任；（七）配合物业服务人执行政府依法实施的应急处置措施和其他管理措施；（八）法律、法规规定的其他义务。
清单义务适用
-/
def check_445492ab2ce7_10 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "履行房屋使用安全责任", "配合物业服务人执行政府依法实施的应急处置措施和其他管理措施", "法律、法规规定的其他义务"]⟩
theorem rule_445492ab2ce7_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_445492ab2ce7_10.items[k]? = some s) (a : eligible e s) :
    review check_445492ab2ce7_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_445492ab2ce7_10 e k s h a
example : tests check_445492ab2ce7_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
