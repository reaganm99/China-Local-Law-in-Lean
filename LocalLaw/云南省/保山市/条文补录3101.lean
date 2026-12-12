import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十六条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_6ff3f224b483_16 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_6ff3f224b483_16 (e : Evidence) (c : Claim) :
    review check_6ff3f224b483_16 e c = .supported ↔ supported check_6ff3f224b483_16 e c :=
  supported_iff check_6ff3f224b483_16 e c
example : tests check_6ff3f224b483_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6ff3f224b483_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人民代表大会代表的意见进一步审议"⟩
theorem rule_6ff3f224b483_23 (e : Evidence) (c : Claim) :
    review check_6ff3f224b483_23 e c = .supported ↔ supported check_6ff3f224b483_23 e c :=
  supported_iff check_6ff3f224b483_23 e c
example : tests check_6ff3f224b483_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第二十六条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_6ff3f224b483_26 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_6ff3f224b483_26 (e : Evidence) (c : Claim) :
    review check_6ff3f224b483_26 e c = .supported ↔ supported check_6ff3f224b483_26 e c :=
  supported_iff check_6ff3f224b483_26 e c
example : tests check_6ff3f224b483_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第二十八条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6ff3f224b483_28 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6ff3f224b483_28 (e : Evidence) (c : Claim) :
    review check_6ff3f224b483_28 e c = .supported ↔ supported check_6ff3f224b483_28 e c :=
  supported_iff check_6ff3f224b483_28 e c
example : tests check_6ff3f224b483_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十一条（节选）　有条件的县（市、区）可以开展区域联网供水。
可选组织及规划
-/
def check_98ccfe2faed2_11 : Rule := ⟨"有条件的县（市、区）", none, none, .organization, "开展", "区域联网供水"⟩
theorem rule_98ccfe2faed2_11 (e : Evidence) (c : Claim) :
    review check_98ccfe2faed2_11 e c = .supported ↔ supported check_98ccfe2faed2_11 e c :=
  supported_iff check_98ccfe2faed2_11 e c
example : tests check_98ccfe2faed2_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
