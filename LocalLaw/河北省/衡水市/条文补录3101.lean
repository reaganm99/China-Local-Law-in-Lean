import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第十九条（节选）　业主因故不能参加业主大会会议的，可以书面委托代理人参加，
可选委托、授权及邀请
-/
def check_56d1cfab6dd6_19 : Rule := ⟨"业主因故不能参加业主大会会议的，", none, some "书面", .entrust, "委托", "代理人参加"⟩
theorem rule_56d1cfab6dd6_19 (e : Evidence) (c : Claim) :
    review check_56d1cfab6dd6_19 e c = .supported ↔ supported check_56d1cfab6dd6_19 e c :=
  supported_iff check_56d1cfab6dd6_19 e c
example : tests check_56d1cfab6dd6_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十条（节选）　业主委员会委员可以按照业主大会的决定领取一定的津贴。
可选办理方式
-/
def check_56d1cfab6dd6_30 : Rule := ⟨"业主委员会委员", none, some "按照业主大会的决定", .method, "领取", "一定的津贴"⟩
theorem rule_56d1cfab6dd6_30 (e : Evidence) (c : Claim) :
    review check_56d1cfab6dd6_30 e c = .supported ↔ supported check_56d1cfab6dd6_30 e c :=
  supported_iff check_56d1cfab6dd6_30 e c
example : tests check_56d1cfab6dd6_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
