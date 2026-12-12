import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五条（节选）　市住房和城乡建设主管部门负责全市物业管理活动的监督管理工作，履行下列职责：（一）制定物业管理相关政策；（二）组织物业管理培训；（三）指导物业管理行业协会开展自律性规范的制定和实施工作；（四）法律、法规规定的其他职责。
清单职责适用
-/
def check_e39cb1f0f207_5 : Rule := ⟨.responsibility, "市住房和城乡建设主管部门负责全市物业管理活动的监督管理工作，履行下列职责：", ["制定物业管理相关政策", "组织物业管理培训", "指导物业管理行业协会开展自律性规范的制定和实施工作", "法律、法规规定的其他职责"]⟩
theorem rule_e39cb1f0f207_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_e39cb1f0f207_5.items[k]? = some s) (a : eligible e s) :
    review check_e39cb1f0f207_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e39cb1f0f207_5 e k s h a
example : tests check_e39cb1f0f207_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
