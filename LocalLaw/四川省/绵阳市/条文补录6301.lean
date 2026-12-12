import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十一条（节选）　推进社会信用体系建设，相关行政管理部门应当按规定将因文明行为受到行政奖励和因不文明行为受到行政处罚的信息推送至绵阳市公共信用信息平台。
明示办理依据核对
-/
def check_b44bda08991f_31 : Rule :=
  ⟨"推进社会信用体系建设，相关行政管理部门应当", false, "按规定", "将因文明行为受到行政奖励和因不文明行为受到行政处罚的信息推送至绵阳市公共信用信息平台", .rules, false⟩
theorem rule_b44bda08991f_31 (e : Evidence) :
    review check_b44bda08991f_31 e = .met ↔ observed check_b44bda08991f_31 e :=
  met_iff check_b44bda08991f_31 e
example : tests check_b44bda08991f_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
