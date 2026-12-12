import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第十七条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_090687d1e266_17 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_090687d1e266_17 (e : Evidence) (c : Claim) :
    review check_090687d1e266_17 e c = .supported ↔ supported check_090687d1e266_17 e c :=
  supported_iff check_090687d1e266_17 e c
example : tests check_090687d1e266_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据自治州人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_090687d1e266_24 : Rule := ⟨"法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据自治州人民代表大会代表的意见进一步审议"⟩
theorem rule_090687d1e266_24 (e : Evidence) (c : Claim) :
    review check_090687d1e266_24 e c = .supported ↔ supported check_090687d1e266_24 e c :=
  supported_iff check_090687d1e266_24 e c
example : tests check_090687d1e266_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第二十七条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_090687d1e266_27 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_090687d1e266_27 (e : Evidence) (c : Claim) :
    review check_090687d1e266_27 e c = .supported ↔ supported check_090687d1e266_27 e c :=
  supported_iff check_090687d1e266_27 e c
example : tests check_090687d1e266_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第二十九条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_090687d1e266_29 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_090687d1e266_29 (e : Evidence) (c : Claim) :
    review check_090687d1e266_29 e c = .supported ↔ supported check_090687d1e266_29 e c :=
  supported_iff check_090687d1e266_29 e c
example : tests check_090687d1e266_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
