import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第二十二条（节选）　市人民代表大会专门委员会和市人大常委会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_31c058ae6067_22 : Rule := ⟨"市人民代表大会专门委员会和市人大常委会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_31c058ae6067_22 (e : Evidence) (c : Claim) :
    review check_31c058ae6067_22 e c = .supported ↔ supported check_31c058ae6067_22 e c :=
  supported_iff check_31c058ae6067_22 e c
example : tests check_31c058ae6067_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第二十五条（节选）　审议地方性法规案中对重大问题有分歧意见的，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_31c058ae6067_25 : Rule := ⟨"审议地方性法规案中对重大问题有分歧意见的，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_31c058ae6067_25 (e : Evidence) (c : Claim) :
    review check_31c058ae6067_25 e c = .supported ↔ supported check_31c058ae6067_25 e c :=
  supported_iff check_31c058ae6067_25 e c
example : tests check_31c058ae6067_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第二十八条（节选）　审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人大常委会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_31c058ae6067_28 : Rule := ⟨"审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人大常委会根据代表的意见进一步审议"⟩
theorem rule_31c058ae6067_28 (e : Evidence) (c : Claim) :
    review check_31c058ae6067_28 e c = .supported ↔ supported check_31c058ae6067_28 e c :=
  supported_iff check_31c058ae6067_28 e c
example : tests check_31c058ae6067_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十条（节选）　市人民代表大会有关专门委员会、市人大常委会有关工作机构审议或者审查地方性法规案时，可以邀请其他专门委员会或者常委会有关工作机构的成员、人民代表大会代表、专家列席会议，
可选委托、授权及邀请
-/
def check_31c058ae6067_40 : Rule := ⟨"市人民代表大会有关专门委员会、市人大常委会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常委会有关工作机构的成员、人民代表大会代表、专家列席会议"⟩
theorem rule_31c058ae6067_40 (e : Evidence) (c : Claim) :
    review check_31c058ae6067_40 e c = .supported ↔ supported check_31c058ae6067_40 e c :=
  supported_iff check_31c058ae6067_40 e c
example : tests check_31c058ae6067_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_31c058ae6067_44 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_31c058ae6067_44 (e : Evidence) (c : Claim) :
    review check_31c058ae6067_44 e c = .supported ↔ supported check_31c058ae6067_44 e c :=
  supported_iff check_31c058ae6067_44 e c
example : tests check_31c058ae6067_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十一条（节选）　废旧家具家电等体积较大的废弃物品，可以实行预约上门回收。
可选办理方式
-/
def check_1ce80707bce2_11 : Rule := ⟨"废旧家具家电等体积较大的废弃物品，", none, none, .method, "实行", "预约上门回收"⟩
theorem rule_1ce80707bce2_11 (e : Evidence) (c : Claim) :
    review check_1ce80707bce2_11 e c = .supported ↔ supported check_1ce80707bce2_11 e c :=
  supported_iff check_1ce80707bce2_11 e c
example : tests check_1ce80707bce2_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
