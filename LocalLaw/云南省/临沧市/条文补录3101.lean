import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第十六条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_fa6f03e0910b_16 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_fa6f03e0910b_16 (e : Evidence) (c : Claim) :
    review check_fa6f03e0910b_16 e c = .supported ↔ supported check_fa6f03e0910b_16 e c :=
  supported_iff check_fa6f03e0910b_16 e c
example : tests check_fa6f03e0910b_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fa6f03e0910b_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人民代表大会代表的意见进一步审议"⟩
theorem rule_fa6f03e0910b_23 (e : Evidence) (c : Claim) :
    review check_fa6f03e0910b_23 e c = .supported ↔ supported check_fa6f03e0910b_23 e c :=
  supported_iff check_fa6f03e0910b_23 e c
example : tests check_fa6f03e0910b_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十七条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_fa6f03e0910b_27 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_fa6f03e0910b_27 (e : Evidence) (c : Claim) :
    review check_fa6f03e0910b_27 e c = .supported ↔ supported check_fa6f03e0910b_27 e c :=
  supported_iff check_fa6f03e0910b_27 e c
example : tests check_fa6f03e0910b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十九条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，
可选决策程序
-/
def check_fa6f03e0910b_29 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将地方性法规草案表决稿交付表决"⟩
theorem rule_fa6f03e0910b_29 (e : Evidence) (c : Claim) :
    review check_fa6f03e0910b_29 e c = .supported ↔ supported check_fa6f03e0910b_29 e c :=
  supported_iff check_fa6f03e0910b_29 e c
example : tests check_fa6f03e0910b_29 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_fa6f03e0910b_30 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_fa6f03e0910b_30 (e : Evidence) (c : Claim) :
    review check_fa6f03e0910b_30 e c = .supported ↔ supported check_fa6f03e0910b_30 e c :=
  supported_iff check_fa6f03e0910b_30 e c
example : tests check_fa6f03e0910b_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第三十一条（节选）　可腐烂垃圾可以采取堆肥还田、卫生填埋等源头减量措施就近就地处理，
可选办理方式
-/
def check_8ddda9670c42_31 : Rule := ⟨"可腐烂垃圾", none, none, .method, "采取", "堆肥还田、卫生填埋等源头减量措施就近就地处理"⟩
theorem rule_8ddda9670c42_31 (e : Evidence) (c : Claim) :
    review check_8ddda9670c42_31 e c = .supported ↔ supported check_8ddda9670c42_31 e c :=
  supported_iff check_8ddda9670c42_31 e c
example : tests check_8ddda9670c42_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第三十二条（节选）　农村生活污水可以根据实际情况采取集中或者分散的方式进行处理。
可选办理方式
-/
def check_8ddda9670c42_32 : Rule := ⟨"农村生活污水", none, some "根据实际情况", .method, "采取", "集中或者分散的方式进行处理"⟩
theorem rule_8ddda9670c42_32 (e : Evidence) (c : Claim) :
    review check_8ddda9670c42_32 e c = .supported ↔ supported check_8ddda9670c42_32 e c :=
  supported_iff check_8ddda9670c42_32 e c
example : tests check_8ddda9670c42_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
