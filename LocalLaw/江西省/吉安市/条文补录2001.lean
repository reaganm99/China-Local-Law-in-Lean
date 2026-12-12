import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十七条（节选）　市、县（市、区）人民政府应当提供下列基本殡葬公共服务：（一）遗体接运、暂存、火化；（二）骨灰寄存；（三）生态安葬。
清单义务适用
-/
def check_2015f1aeed8e_17 : Rule := ⟨.duty, "市、县（市、区）人民政府应当提供下列基本殡葬公共服务：", ["遗体接运、暂存、火化", "骨灰寄存", "生态安葬"]⟩
theorem rule_2015f1aeed8e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_2015f1aeed8e_17.items[k]? = some s) (a : eligible e s) :
    review check_2015f1aeed8e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2015f1aeed8e_17 e k s h a
example : tests check_2015f1aeed8e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第五条（节选）　安福武功山风景名胜区旅游管理委员会（以下简称安福武功山管委会）是市人民政府的派出机构，在吉安武功山景区内主要履行以下职责：（一）宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章；（二）参与编制、组织实施武功山风景名胜区规划；（三）制定、实施吉安武功山景区的具体保护和管理制度；（四）调查、鉴定和登记吉安武功山景区内的景观、资源，建立相关档案，并对环境进行监测；（五）开展生态保护、文明旅游、科普教育等宣传活动；（六）规范、监督吉安武功山景区内的生产、建设、旅游、经营等活动；（七）负责吉安武功山景区内有关单位的相关协调工作；（八）管理吉安武功山景区内基础设施及其他公共设施，改善服务条件；（九）依法查处吉安武功山景区内破坏景观、资源、环境和公共设施的违法行为；（十）履行市人民政府赋予的其他职责。
清单职责适用
-/
def check_1c5f80e3536d_5 : Rule := ⟨.responsibility, "安福武功山风景名胜区旅游管理委员会（以下简称安福武功山管委会）是市人民政府的派出机构，在吉安武功山景区内主要履行以下职责：", ["宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章", "参与编制、组织实施武功山风景名胜区规划", "制定、实施吉安武功山景区的具体保护和管理制度", "调查、鉴定和登记吉安武功山景区内的景观、资源，建立相关档案，并对环境进行监测", "开展生态保护、文明旅游、科普教育等宣传活动", "规范、监督吉安武功山景区内的生产、建设、旅游、经营等活动", "负责吉安武功山景区内有关单位的相关协调工作", "管理吉安武功山景区内基础设施及其他公共设施，改善服务条件", "依法查处吉安武功山景区内破坏景观、资源、环境和公共设施的违法行为", "履行市人民政府赋予的其他职责"]⟩
theorem rule_1c5f80e3536d_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c5f80e3536d_5.items[k]? = some s) (a : eligible e s) :
    review check_1c5f80e3536d_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1c5f80e3536d_5 e k s h a
example : tests check_1c5f80e3536d_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
