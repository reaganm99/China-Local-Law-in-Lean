import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第二十条（节选）　经业主大会决定，业主委员会部分成员可以享有一定的津贴。
可选办理方式
-/
def check_1a4ffbbdf7ea_20 : Rule := ⟨"经业主大会决定，业主委员会部分成员", some "经业主大会决定", none, .method, "享有", "一定的津贴"⟩
theorem rule_1a4ffbbdf7ea_20 (e : Evidence) (c : Claim) :
    review check_1a4ffbbdf7ea_20 e c = .supported ↔ supported check_1a4ffbbdf7ea_20 e c :=
  supported_iff check_1a4ffbbdf7ea_20 e c
example : tests check_1a4ffbbdf7ea_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_75f964af02f9_19 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_75f964af02f9_19 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_19 e c = .supported ↔ supported check_75f964af02f9_19 e c :=
  supported_iff check_75f964af02f9_19 e c
example : tests check_75f964af02f9_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_75f964af02f9_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_75f964af02f9_21 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_21 e c = .supported ↔ supported check_75f964af02f9_21 e c :=
  supported_iff check_75f964af02f9_21 e c
example : tests check_75f964af02f9_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_75f964af02f9_32 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_75f964af02f9_32 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_32 e c = .supported ↔ supported check_75f964af02f9_32 e c :=
  supported_iff check_75f964af02f9_32 e c
example : tests check_75f964af02f9_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_75f964af02f9_42 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_75f964af02f9_42 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_42 e c = .supported ↔ supported check_75f964af02f9_42 e c :=
  supported_iff check_75f964af02f9_42 e c
example : tests check_75f964af02f9_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十三条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_75f964af02f9_43 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_75f964af02f9_43 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_43 e c = .supported ↔ supported check_75f964af02f9_43 e c :=
  supported_iff check_75f964af02f9_43 e c
example : tests check_75f964af02f9_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第六十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定的期限和范围内暂时调整或者暂时停止适用市地方性法规设定的部分规定，
可选决策程序
-/
def check_75f964af02f9_60 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定的期限和范围内暂时调整或者暂时停止适用市地方性法规设定的部分规定"⟩
theorem rule_75f964af02f9_60 (e : Evidence) (c : Claim) :
    review check_75f964af02f9_60 e c = .supported ↔ supported check_75f964af02f9_60 e c :=
  supported_iff check_75f964af02f9_60 e c
example : tests check_75f964af02f9_60 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
