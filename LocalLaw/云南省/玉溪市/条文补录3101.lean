import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十六条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_9585e9b28bbf_16 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_9585e9b28bbf_16 (e : Evidence) (c : Claim) :
    review check_9585e9b28bbf_16 e c = .supported ↔ supported check_9585e9b28bbf_16 e c :=
  supported_iff check_9585e9b28bbf_16 e c
example : tests check_9585e9b28bbf_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_9585e9b28bbf_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人民代表大会代表的意见进一步审议"⟩
theorem rule_9585e9b28bbf_23 (e : Evidence) (c : Claim) :
    review check_9585e9b28bbf_23 e c = .supported ↔ supported check_9585e9b28bbf_23 e c :=
  supported_iff check_9585e9b28bbf_23 e c
example : tests check_9585e9b28bbf_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第二十六条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_9585e9b28bbf_26 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_9585e9b28bbf_26 (e : Evidence) (c : Claim) :
    review check_9585e9b28bbf_26 e c = .supported ↔ supported check_9585e9b28bbf_26 e c :=
  supported_iff check_9585e9b28bbf_26 e c
example : tests check_9585e9b28bbf_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第二十八条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_9585e9b28bbf_28 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_9585e9b28bbf_28 (e : Evidence) (c : Claim) :
    review check_9585e9b28bbf_28 e c = .supported ↔ supported check_9585e9b28bbf_28 e c :=
  supported_iff check_9585e9b28bbf_28 e c
example : tests check_9585e9b28bbf_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第八条（节选）　工业遗产在保持原有外观风貌、典型构件的基础上，可以通过必要的改造和添加设施等方式适应现代生产生活需要。
可选办理方式
-/
def check_b6de7b4ee791_8 : Rule := ⟨"工业遗产在保持原有外观风貌、典型构件的基础上，", none, none, .method, "通过", "必要的改造和添加设施等方式适应现代生产生活需要"⟩
theorem rule_b6de7b4ee791_8 (e : Evidence) (c : Claim) :
    review check_b6de7b4ee791_8 e c = .supported ↔ supported check_b6de7b4ee791_8 e c :=
  supported_iff check_b6de7b4ee791_8 e c
example : tests check_b6de7b4ee791_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
