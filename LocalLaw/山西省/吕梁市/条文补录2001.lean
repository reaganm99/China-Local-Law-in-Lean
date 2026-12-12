import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第二十二条（节选）　业主委员会执行业主大会的决定事项，履行以下职责：（一）召集业主大会会议，报告物业管理的实施情况；（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；（三）及时了解业主、物业使用人的意见和建议，督促业主按时交纳物业费，监督和协助物业服务人履行物业服务合同；（四）组织和监督住宅专项维修资金的筹集和使用；（五）监督管理规约的实施；（六）制定印章管理制度；（七）做好和保管会议记录、业主共有部分的档案、会计凭证以及账簿、财务报表等有关资料；（八）法律、法规规定和业主大会赋予的其他职责。
清单职责适用
-/
def check_704841aea4cf_22 : Rule := ⟨.responsibility, "业主委员会执行业主大会的决定事项，履行以下职责：", ["召集业主大会会议，报告物业管理的实施情况", "代表业主与业主大会选聘的物业服务人签订物业服务合同", "及时了解业主、物业使用人的意见和建议，督促业主按时交纳物业费，监督和协助物业服务人履行物业服务合同", "组织和监督住宅专项维修资金的筹集和使用", "监督管理规约的实施", "制定印章管理制度", "做好和保管会议记录、业主共有部分的档案、会计凭证以及账簿、财务报表等有关资料", "法律、法规规定和业主大会赋予的其他职责"]⟩
theorem rule_704841aea4cf_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_704841aea4cf_22.items[k]? = some s) (a : eligible e s) :
    review check_704841aea4cf_22 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_704841aea4cf_22 e k s h a
example : tests check_704841aea4cf_22 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十六条（节选）　在本市施工现场作业的非道路移动机械所有人、使用人应当遵守以下规定：（一）按照规定履行备案手续；（二）作业机械符合本市执行的排放标准；（三）定期对作业机械进行排放检测和维修养护；（四）对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用；（五）购买使用的油品不得低于本市执行的国家阶段性标准；（六）接受相关行政管理部门的监督检查；（七）法律、法规规定的其他事项。
清单义务适用
-/
def check_5b4100ec8d2b_26 : Rule := ⟨.duty, "在本市施工现场作业的非道路移动机械所有人、使用人应当遵守以下规定：", ["按照规定履行备案手续", "作业机械符合本市执行的排放标准", "定期对作业机械进行排放检测和维修养护", "对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用", "购买使用的油品不得低于本市执行的国家阶段性标准", "接受相关行政管理部门的监督检查", "法律、法规规定的其他事项"]⟩
theorem rule_5b4100ec8d2b_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_5b4100ec8d2b_26.items[k]? = some s) (a : eligible e s) :
    review check_5b4100ec8d2b_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5b4100ec8d2b_26 e k s h a
example : tests check_5b4100ec8d2b_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第十一条（节选）　电梯销售单位，应当遵守以下规定：（一）销售的电梯及零部件，符合法律法规、安全技术规范以及相关标准要求；（二）建立电梯检查验收和销售记录制度；（三）销售境外制造电梯应当符合我国法律法规的规定，并由境外制造企业明确的境内注册代理商，承担电梯质量和安全责任。
清单义务适用
-/
def check_b33ce7ed29b7_11 : Rule := ⟨.duty, "电梯销售单位，应当遵守以下规定：", ["销售的电梯及零部件，符合法律法规、安全技术规范以及相关标准要求", "建立电梯检查验收和销售记录制度", "销售境外制造电梯应当符合我国法律法规的规定，并由境外制造企业明确的境内注册代理商，承担电梯质量和安全责任"]⟩
theorem rule_b33ce7ed29b7_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_b33ce7ed29b7_11.items[k]? = some s) (a : eligible e s) :
    review check_b33ce7ed29b7_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b33ce7ed29b7_11 e k s h a
example : tests check_b33ce7ed29b7_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
