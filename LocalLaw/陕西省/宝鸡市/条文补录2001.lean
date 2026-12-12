import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第六条（节选）　周原遗址保护管理机构负责周原遗址文物保护的具体工作，履行以下职责：（一）参与周原遗址保护规划的编制和实施；（二）参与配合周原遗址的考古调查、勘探、发掘工作；（三）组织周原遗址出土文物的征集、收藏工作；（四）开展有关展示利用、学术研究、宣传教育和交流合作；（五）对周原遗址保护区域内实施的有关建设规划、项目提出意见；（六）建立健全文物管理制度，编制并组织实施安全保护应急预案；（七）其他与周原遗址文物保护有关的工作。
清单职责适用
-/
def check_9abb529e6cd5_6 : Rule := ⟨.responsibility, "周原遗址保护管理机构负责周原遗址文物保护的具体工作，履行以下职责：", ["参与周原遗址保护规划的编制和实施", "参与配合周原遗址的考古调查、勘探、发掘工作", "组织周原遗址出土文物的征集、收藏工作", "开展有关展示利用、学术研究、宣传教育和交流合作", "对周原遗址保护区域内实施的有关建设规划、项目提出意见", "建立健全文物管理制度，编制并组织实施安全保护应急预案", "其他与周原遗址文物保护有关的工作"]⟩
theorem rule_9abb529e6cd5_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_9abb529e6cd5_6.items[k]? = some s) (a : eligible e s) :
    review check_9abb529e6cd5_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9abb529e6cd5_6 e k s h a
example : tests check_9abb529e6cd5_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五十五条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_b74a5cc24ea3_55 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_b74a5cc24ea3_55 (e : Evidence) (k : Nat) (s : String)
    (h : check_b74a5cc24ea3_55.items[k]? = some s) (a : eligible e s) :
    review check_b74a5cc24ea3_55 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b74a5cc24ea3_55 e k s h a
example : tests check_b74a5cc24ea3_55 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十五条（节选）　餐厨废弃物收集、运输单位应当具备以下条件：（一）具备企业法人资格；（二）具有餐厨废弃物专用收集容器；（三）具有全密闭自动装卸车辆，有防异味扩散、防遗撒、防滴漏功能，有行驶、装卸记录仪；（四）具有健全的技术、质量、安全和监测管理制度；（五）具有合法的道路运输经营许可证、车辆行驶证；（六）具有固定的办公及机械、设备、车辆停放场所；（七）法律法规规定的其他条件。
清单义务适用
-/
def check_61bfda2ad365_15 : Rule := ⟨.duty, "餐厨废弃物收集、运输单位应当具备以下条件：", ["具备企业法人资格", "具有餐厨废弃物专用收集容器", "具有全密闭自动装卸车辆，有防异味扩散、防遗撒、防滴漏功能，有行驶、装卸记录仪", "具有健全的技术、质量、安全和监测管理制度", "具有合法的道路运输经营许可证、车辆行驶证", "具有固定的办公及机械、设备、车辆停放场所", "法律法规规定的其他条件"]⟩
theorem rule_61bfda2ad365_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_61bfda2ad365_15.items[k]? = some s) (a : eligible e s) :
    review check_61bfda2ad365_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_61bfda2ad365_15 e k s h a
example : tests check_61bfda2ad365_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十九条（节选）　餐厨废弃物处置单位应当具备以下条件：（一）具备企业法人资格；（二）采用的技术、工艺符合国家标准、行业标准和环境保护要求；（三）具有健全的工艺运行、设备管理、环境监测与保护、财务管理、安全生产、计量统计等方面的管理制度；（四）具有可行的废水、废气、废渣处理技术方案和达标排放方案；（五）具有符合国家标准的环保监测设备设施；（六）法律法规规定的其他条件。
清单义务适用
-/
def check_61bfda2ad365_19 : Rule := ⟨.duty, "餐厨废弃物处置单位应当具备以下条件：", ["具备企业法人资格", "采用的技术、工艺符合国家标准、行业标准和环境保护要求", "具有健全的工艺运行、设备管理、环境监测与保护、财务管理、安全生产、计量统计等方面的管理制度", "具有可行的废水、废气、废渣处理技术方案和达标排放方案", "具有符合国家标准的环保监测设备设施", "法律法规规定的其他条件"]⟩
theorem rule_61bfda2ad365_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_61bfda2ad365_19.items[k]? = some s) (a : eligible e s) :
    review check_61bfda2ad365_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_61bfda2ad365_19 e k s h a
example : tests check_61bfda2ad365_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
