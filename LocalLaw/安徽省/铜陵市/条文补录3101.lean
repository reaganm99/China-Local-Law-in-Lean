import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_18a350655311_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_18a350655311_12 (e : Evidence) (c : Claim) :
    review check_18a350655311_12 e c = .supported ↔ supported check_18a350655311_12 e c :=
  supported_iff check_18a350655311_12 e c
example : tests check_18a350655311_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_18a350655311_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_18a350655311_14 (e : Evidence) (c : Claim) :
    review check_18a350655311_14 e c = .supported ↔ supported check_18a350655311_14 e c :=
  supported_iff check_18a350655311_14 e c
example : tests check_18a350655311_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第四条（节选）　对本市经济社会发展作出突出贡献的非本市居民，可以按照有关规定给予奖励、授予荣誉市民称号。
可选办理方式
-/
def check_6de6d2071930_4 : Rule := ⟨"对本市经济社会发展作出突出贡献的非本市居民，", none, some "按照有关规定", .method, "给予", "奖励、授予荣誉市民称号"⟩
theorem rule_6de6d2071930_4 (e : Evidence) (c : Claim) :
    review check_6de6d2071930_4 e c = .supported ↔ supported check_6de6d2071930_4 e c :=
  supported_iff check_6de6d2071930_4 e c
example : tests check_6de6d2071930_4 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十二条（节选）　居民委员会、村民委员会、业主委员会等可以组织将文明行为相关内容纳入居民公约、村规民约、管理规约，
可选组织及规划
-/
def check_96e99a09e514_32 : Rule := ⟨"居民委员会、村民委员会、业主委员会等", none, none, .organization, "组织", "将文明行为相关内容纳入居民公约、村规民约、管理规约"⟩
theorem rule_96e99a09e514_32 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_32 e c = .supported ↔ supported check_96e99a09e514_32 e c :=
  supported_iff check_96e99a09e514_32 e c
example : tests check_96e99a09e514_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十九条（节选）　利害关系人认为加装电梯影响通风、采光、通行、安全，产生噪音的，可以提出异议。
可选申请及提议
-/
def check_39a349172ede_19 : Rule := ⟨"利害关系人认为加装电梯影响通风、采光、通行、安全，产生噪音的，", none, none, .request, "提出", "异议"⟩
theorem rule_39a349172ede_19 (e : Evidence) (c : Claim) :
    review check_39a349172ede_19 e c = .supported ↔ supported check_39a349172ede_19 e c :=
  supported_iff check_39a349172ede_19 e c
example : tests check_39a349172ede_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
