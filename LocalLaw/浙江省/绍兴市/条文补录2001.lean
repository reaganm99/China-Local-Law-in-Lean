import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十八条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_1d643f0b43b8_48 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_1d643f0b43b8_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_1d643f0b43b8_48.items[k]? = some s) (a : eligible e s) :
    review check_1d643f0b43b8_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1d643f0b43b8_48 e k s h a
example : tests check_1d643f0b43b8_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十六条（节选）　名人文化资源保护责任人履行下列责任：（一）负责保养维护和修缮修复等工作；（二）开展日常巡查，采取防火、防盗、防损坏等安全措施；（三）制止污损、侵占、破坏名人文化资源的行为；（四）发现重大险情或者隐患，立即向名人文化资源保护利用有关部门或者乡镇人民政府、街道办事处报告；（五）配合名人文化资源保护利用有关部门进行监督检查、维修、宣传；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_2a953d9968cd_16 : Rule := ⟨.responsibility, "名人文化资源保护责任人履行下列责任：", ["负责保养维护和修缮修复等工作", "开展日常巡查，采取防火、防盗、防损坏等安全措施", "制止污损、侵占、破坏名人文化资源的行为", "发现重大险情或者隐患，立即向名人文化资源保护利用有关部门或者乡镇人民政府、街道办事处报告", "配合名人文化资源保护利用有关部门进行监督检查、维修、宣传", "法律、法规规定的其他职责"]⟩
theorem rule_2a953d9968cd_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_2a953d9968cd_16.items[k]? = some s) (a : eligible e s) :
    review check_2a953d9968cd_16 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_2a953d9968cd_16 e k s h a
example : tests check_2a953d9968cd_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十七条（节选）　运营单位应当提供下列信息服务：（一）在车站醒目位置公布首末班列车运营时间、城市轨道交通线网示意图、进出站指示、换乘指示、列车运行状况提示、票价信息；（二）提供列车到达时间、间隔时间、安全提示、无障碍通行以及气象灾害预警信号和防御指南等信息；（三）提供问询、查询、失物招领服务；（四）及时发布运营计划调整等信息。
清单义务适用
-/
def check_1cd8e404c84f_27 : Rule := ⟨.duty, "运营单位应当提供下列信息服务：", ["在车站醒目位置公布首末班列车运营时间、城市轨道交通线网示意图、进出站指示、换乘指示、列车运行状况提示、票价信息", "提供列车到达时间、间隔时间、安全提示、无障碍通行以及气象灾害预警信号和防御指南等信息", "提供问询、查询、失物招领服务", "及时发布运营计划调整等信息"]⟩
theorem rule_1cd8e404c84f_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_1cd8e404c84f_27.items[k]? = some s) (a : eligible e s) :
    review check_1cd8e404c84f_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1cd8e404c84f_27 e k s h a
example : tests check_1cd8e404c84f_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第十三条（节选）　筹备组应当做好以下筹备工作：（一）确认并依法公示业主人数、业主姓名以及所拥有的专有部分面积；（二）确定首次业主大会会议召开的时间、形式和内容；（三）草拟业主大会议事规则、管理规约；（四）依法确定首次业主大会会议表决规则；（五）制定业主委员会委员、候补委员候选人产生办法，并确定候选人名单；（六）制定业主委员会选举办法；（七）召开首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_c234ef54cf3c_13 : Rule := ⟨.duty, "筹备组应当做好以下筹备工作：", ["确认并依法公示业主人数、业主姓名以及所拥有的专有部分面积", "确定首次业主大会会议召开的时间、形式和内容", "草拟业主大会议事规则、管理规约", "依法确定首次业主大会会议表决规则", "制定业主委员会委员、候补委员候选人产生办法，并确定候选人名单", "制定业主委员会选举办法", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_c234ef54cf3c_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_c234ef54cf3c_13.items[k]? = some s) (a : eligible e s) :
    review check_c234ef54cf3c_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c234ef54cf3c_13 e k s h a
example : tests check_c234ef54cf3c_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第二十一条（节选）　业主委员会是业主大会的执行机构，应当履行以下职责：（一）起草年度资金收支方案，公布收支情况；（二）拟订共有物业及其收益的管理使用办法草案；（三）组织筹集和监督使用物业维修资金；（四）拟订物业服务人选聘方案，物业服务的事项、质量要求以及收费方案或者其他公摊费用的收取标准方案；（五）督促业主、物业使用人支付物业费；（六）监督和保障物业服务人履行合同，维护业主合法权益，调解物业管理纠纷；（七）配合街道办事处、乡镇人民政府以及居（村）民委员会做好物业管理区域的社区建设工作；（八）法律、法规规定或者业主大会赋予的其他职责。
清单义务适用
-/
def check_c234ef54cf3c_21 : Rule := ⟨.duty, "业主委员会是业主大会的执行机构，应当履行以下职责：", ["起草年度资金收支方案，公布收支情况", "拟订共有物业及其收益的管理使用办法草案", "组织筹集和监督使用物业维修资金", "拟订物业服务人选聘方案，物业服务的事项、质量要求以及收费方案或者其他公摊费用的收取标准方案", "督促业主、物业使用人支付物业费", "监督和保障物业服务人履行合同，维护业主合法权益，调解物业管理纠纷", "配合街道办事处、乡镇人民政府以及居（村）民委员会做好物业管理区域的社区建设工作", "法律、法规规定或者业主大会赋予的其他职责"]⟩
theorem rule_c234ef54cf3c_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_c234ef54cf3c_21.items[k]? = some s) (a : eligible e s) :
    review check_c234ef54cf3c_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c234ef54cf3c_21 e k s h a
example : tests check_c234ef54cf3c_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第十二条（节选）　电梯制造单位应当对其制造的电梯质量安全负责，并履行下列义务：（一）提供必要的技术服务和必需的备品配件；（二）提供电梯施工、使用管理、维护保养、故障处理和应急救援等技术指导；（三）永久保存安全技术规范要求的出厂随附技术资料副本；（四）不得设置控制密码等技术障碍影响电梯正常运行；（五）法律、法规、安全技术规范和相关标准等规定的其他义务。
清单义务适用
-/
def check_34aa106691ef_12 : Rule := ⟨.duty, "电梯制造单位应当对其制造的电梯质量安全负责，并履行下列义务：", ["提供必要的技术服务和必需的备品配件", "提供电梯施工、使用管理、维护保养、故障处理和应急救援等技术指导", "永久保存安全技术规范要求的出厂随附技术资料副本", "不得设置控制密码等技术障碍影响电梯正常运行", "法律、法规、安全技术规范和相关标准等规定的其他义务"]⟩
theorem rule_34aa106691ef_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_34aa106691ef_12.items[k]? = some s) (a : eligible e s) :
    review check_34aa106691ef_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_34aa106691ef_12 e k s h a
example : tests check_34aa106691ef_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第十三条（节选）　电梯使用单位是电梯使用安全的责任主体，应当履行下列电梯安全管理义务：（一）按照规定设置电梯安全管理机构，配备电梯安全总监和电梯安全员，建立电梯安全管理制度、设备台账和安全技术档案；（二）制定电梯应急救援预案，定期组织应急救援演练；（三）在电梯显著位置张贴特种设备使用标志、安全注意事项、警示标志，明示电梯维护保养单位二十四小时值班电话；（四）组织电梯日常检查，保持电梯机房、轿厢、井道、底坑等环境卫生整洁；（五）对电梯维护保养作业进行现场监督和确认，配合做好现场安全工作；（六）引导和监督乘用人安全、正确乘用电梯，及时劝阻、制止非正常使用电梯行为；（七）按照规定申报定期检验、开展自行检测或者委托电梯检测机构进行检测，及时整改检验、检测中发现的问题和隐患；（八）对检验、检测发现需要停止使用的电梯，立即停止使用，并在显著位置设置停用标识，采取必要的安全防护措施；（九）法律、法规、安全技术规范和相关标准等规定的其他义务。
清单义务适用
-/
def check_34aa106691ef_13 : Rule := ⟨.duty, "电梯使用单位是电梯使用安全的责任主体，应当履行下列电梯安全管理义务：", ["按照规定设置电梯安全管理机构，配备电梯安全总监和电梯安全员，建立电梯安全管理制度、设备台账和安全技术档案", "制定电梯应急救援预案，定期组织应急救援演练", "在电梯显著位置张贴特种设备使用标志、安全注意事项、警示标志，明示电梯维护保养单位二十四小时值班电话", "组织电梯日常检查，保持电梯机房、轿厢、井道、底坑等环境卫生整洁", "对电梯维护保养作业进行现场监督和确认，配合做好现场安全工作", "引导和监督乘用人安全、正确乘用电梯，及时劝阻、制止非正常使用电梯行为", "按照规定申报定期检验、开展自行检测或者委托电梯检测机构进行检测，及时整改检验、检测中发现的问题和隐患", "对检验、检测发现需要停止使用的电梯，立即停止使用，并在显著位置设置停用标识，采取必要的安全防护措施", "法律、法规、安全技术规范和相关标准等规定的其他义务"]⟩
theorem rule_34aa106691ef_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_34aa106691ef_13.items[k]? = some s) (a : eligible e s) :
    review check_34aa106691ef_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_34aa106691ef_13 e k s h a
example : tests check_34aa106691ef_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
