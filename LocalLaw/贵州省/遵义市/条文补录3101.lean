import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人大代表参加。
可选委托、授权及邀请
-/
def check_125278d274f5_16 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表参加"⟩
theorem rule_125278d274f5_16 (e : Evidence) (c : Claim) :
    review check_125278d274f5_16 e c = .supported ↔ supported check_125278d274f5_16 e c :=
  supported_iff check_125278d274f5_16 e c
example : tests check_125278d274f5_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，
可选委托、授权及邀请
-/
def check_125278d274f5_22 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见作进一步审议"⟩
theorem rule_125278d274f5_22 (e : Evidence) (c : Claim) :
    review check_125278d274f5_22 e c = .supported ↔ supported check_125278d274f5_22 e c :=
  supported_iff check_125278d274f5_22 e c
example : tests check_125278d274f5_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十三条（节选）　主任会议决定不提请常务委员会会议审议的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_125278d274f5_43 : Rule := ⟨"主任会议决定不提请常务委员会会议审议的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_125278d274f5_43 (e : Evidence) (c : Claim) :
    review check_125278d274f5_43 e c = .supported ↔ supported check_125278d274f5_43 e c :=
  supported_iff check_125278d274f5_43 e c
example : tests check_125278d274f5_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
