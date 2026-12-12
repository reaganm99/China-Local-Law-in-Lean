import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十四条（节选）　施工单位进行施工动火作业应当遵守下列消防安全规定：（一）制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定；（二）按照规定办理内部动火审批手续；（三）遵守动火作业视频监控规定，不得在监控范围外动火作业；（四）制定灭火和应急疏散专项预案并组织演练。
清单义务适用
-/
def check_edf68f6de4a6_14 : Rule := ⟨.duty, "施工单位进行施工动火作业应当遵守下列消防安全规定：", ["制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定", "按照规定办理内部动火审批手续", "遵守动火作业视频监控规定，不得在监控范围外动火作业", "制定灭火和应急疏散专项预案并组织演练"]⟩
theorem rule_edf68f6de4a6_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_edf68f6de4a6_14.items[k]? = some s) (a : eligible e s) :
    review check_edf68f6de4a6_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edf68f6de4a6_14 e k s h a
example : tests check_edf68f6de4a6_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
