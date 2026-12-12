import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第九条（节选）　各专门委员会和法制工作机构进行立法调研，可以邀请有关的人大代表、立法咨询专家参加。
可选委托、授权及邀请
-/
def check_0e5a96aecc88_9 : Rule := ⟨"各专门委员会和法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的人大代表、立法咨询专家参加"⟩
theorem rule_0e5a96aecc88_9 (e : Evidence) (c : Claim) :
    review check_0e5a96aecc88_9 e c = .supported ↔ supported check_0e5a96aecc88_9 e c :=
  supported_iff check_0e5a96aecc88_9 e c
example : tests check_0e5a96aecc88_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第十六条（节选）　自治条例、单行条例、地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表意见进一步审议，
可选委托、授权及邀请
-/
def check_0e5a96aecc88_16 : Rule := ⟨"自治条例、单行条例、地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表意见进一步审议"⟩
theorem rule_0e5a96aecc88_16 (e : Evidence) (c : Claim) :
    review check_0e5a96aecc88_16 e c = .supported ↔ supported check_0e5a96aecc88_16 e c :=
  supported_iff check_0e5a96aecc88_16 e c
example : tests check_0e5a96aecc88_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第三十一条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_0e5a96aecc88_31 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_0e5a96aecc88_31 (e : Evidence) (c : Claim) :
    review check_0e5a96aecc88_31 e c = .supported ↔ supported check_0e5a96aecc88_31 e c :=
  supported_iff check_0e5a96aecc88_31 e c
example : tests check_0e5a96aecc88_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
