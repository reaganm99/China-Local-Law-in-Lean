import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十三条（节选）　建设单位应当履行下列扬尘污染防治责任：（一）将施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度，扬尘污染防治费用列入工程造价；（二）将施工现场扬尘污染防治措施列入招标文件；（三）在施工承包合同中明确施工单位的扬尘污染防治责任并督促落实；（四）其他扬尘污染防治责任。
清单义务适用
-/
def check_68710c08cc61_33 : Rule := ⟨.duty, "建设单位应当履行下列扬尘污染防治责任：", ["将施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度，扬尘污染防治费用列入工程造价", "将施工现场扬尘污染防治措施列入招标文件", "在施工承包合同中明确施工单位的扬尘污染防治责任并督促落实", "其他扬尘污染防治责任"]⟩
theorem rule_68710c08cc61_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_68710c08cc61_33.items[k]? = some s) (a : eligible e s) :
    review check_68710c08cc61_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_68710c08cc61_33 e k s h a
example : tests check_68710c08cc61_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十九条（节选）　休闲船舶经营人是安全责任主体，应当遵守下列安全规定：（一）制定安全生产责任制度，编制突发事件应急预案；（二）制定乘客安全须知，并张贴于船舶显著位置；（三）为船舶配备自动识别装置、定位、消防、救生、通信等设备；（四）船舶出停泊点前及返航后，从事垂钓活动的应当向渔业渔政主管部门报告，从事旅游、观光活动的应当向交通运输主管部门和海事管理机构报告；（五）建立船舶安全营运档案，做好船舶检修、船员培训和船舶营运情况记录；（六）法律、法规规定的其他要求。
清单义务适用
-/
def check_2e3bed6c48d0_29 : Rule := ⟨.duty, "休闲船舶经营人是安全责任主体，应当遵守下列安全规定：", ["制定安全生产责任制度，编制突发事件应急预案", "制定乘客安全须知，并张贴于船舶显著位置", "为船舶配备自动识别装置、定位、消防、救生、通信等设备", "船舶出停泊点前及返航后，从事垂钓活动的应当向渔业渔政主管部门报告，从事旅游、观光活动的应当向交通运输主管部门和海事管理机构报告", "建立船舶安全营运档案，做好船舶检修、船员培训和船舶营运情况记录", "法律、法规规定的其他要求"]⟩
theorem rule_2e3bed6c48d0_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e3bed6c48d0_29.items[k]? = some s) (a : eligible e s) :
    review check_2e3bed6c48d0_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e3bed6c48d0_29 e k s h a
example : tests check_2e3bed6c48d0_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
