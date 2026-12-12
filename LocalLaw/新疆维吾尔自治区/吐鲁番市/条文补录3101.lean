import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十条（节选）　市人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_e0cec71978f7_30 : Rule := ⟨"市人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_e0cec71978f7_30 (e : Evidence) (c : Claim) :
    review check_e0cec71978f7_30 e c = .supported ↔ supported check_e0cec71978f7_30 e c :=
  supported_iff check_e0cec71978f7_30 e c
example : tests check_e0cec71978f7_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6a70113aa015_24 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6a70113aa015_24 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_24 e c = .supported ↔ supported check_6a70113aa015_24 e c :=
  supported_iff check_6a70113aa015_24 e c
example : tests check_6a70113aa015_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6a70113aa015_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6a70113aa015_26 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_26 e c = .supported ↔ supported check_6a70113aa015_26 e c :=
  supported_iff check_6a70113aa015_26 e c
example : tests check_6a70113aa015_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十条（节选）　常务委员会会议第一次审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该地方性法规的必要性、可行性等方面存在重大问题，可以提出搁置审议的动议，
可选申请及提议
-/
def check_6a70113aa015_40 : Rule := ⟨"常务委员会会议第一次审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该地方性法规的必要性、可行性等方面存在重大问题，", none, none, .request, "提出", "搁置审议的动议"⟩
theorem rule_6a70113aa015_40 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_40 e c = .supported ↔ supported check_6a70113aa015_40 e c :=
  supported_iff check_6a70113aa015_40 e c
example : tests check_6a70113aa015_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案，经主任会议决定，可以邀请本市选举的全国人民代表大会代表和自治区人民代表大会代表列席，
可选委托、授权及邀请
-/
def check_6a70113aa015_41 : Rule := ⟨"常务委员会会议审议地方性法规案，经主任会议决定，", some "经主任会议决定", none, .entrust, "邀请", "本市选举的全国人民代表大会代表和自治区人民代表大会代表列席"⟩
theorem rule_6a70113aa015_41 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_41 e c = .supported ↔ supported check_6a70113aa015_41 e c :=
  supported_iff check_6a70113aa015_41 e c
example : tests check_6a70113aa015_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十五条（节选）　列入常务委员会会议审议的地方性法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_6a70113aa015_45 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_6a70113aa015_45 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_45 e c = .supported ↔ supported check_6a70113aa015_45 e c :=
  supported_iff check_6a70113aa015_45 e c
example : tests check_6a70113aa015_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
