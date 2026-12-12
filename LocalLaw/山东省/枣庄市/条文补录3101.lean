import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第十二条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_1a1ff0c24bb8_12 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_1a1ff0c24bb8_12 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_12 e c = .supported ↔ supported check_1a1ff0c24bb8_12 e c :=
  supported_iff check_1a1ff0c24bb8_12 e c
example : tests check_1a1ff0c24bb8_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_1a1ff0c24bb8_13 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_1a1ff0c24bb8_13 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_13 e c = .supported ↔ supported check_1a1ff0c24bb8_13 e c :=
  supported_iff check_1a1ff0c24bb8_13 e c
example : tests check_1a1ff0c24bb8_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1a1ff0c24bb8_19 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1a1ff0c24bb8_19 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_19 e c = .supported ↔ supported check_1a1ff0c24bb8_19 e c :=
  supported_iff check_1a1ff0c24bb8_19 e c
example : tests check_1a1ff0c24bb8_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1a1ff0c24bb8_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1a1ff0c24bb8_21 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_21 e c = .supported ↔ supported check_1a1ff0c24bb8_21 e c :=
  supported_iff check_1a1ff0c24bb8_21 e c
example : tests check_1a1ff0c24bb8_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第二十八条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_1a1ff0c24bb8_28 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_1a1ff0c24bb8_28 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_28 e c = .supported ↔ supported check_1a1ff0c24bb8_28 e c :=
  supported_iff check_1a1ff0c24bb8_28 e c
example : tests check_1a1ff0c24bb8_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1a1ff0c24bb8_41 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1a1ff0c24bb8_41 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_41 e c = .supported ↔ supported check_1a1ff0c24bb8_41 e c :=
  supported_iff check_1a1ff0c24bb8_41 e c
example : tests check_1a1ff0c24bb8_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1a1ff0c24bb8_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1a1ff0c24bb8_42 (e : Evidence) (c : Claim) :
    review check_1a1ff0c24bb8_42 e c = .supported ↔ supported check_1a1ff0c24bb8_42 e c :=
  supported_iff check_1a1ff0c24bb8_42 e c
example : tests check_1a1ff0c24bb8_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十一条（节选）　承担文明行为促进工作职责的有关部门，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_47f0f1481999_31 : Rule := ⟨"承担文明行为促进工作职责的有关部门，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_47f0f1481999_31 (e : Evidence) (c : Claim) :
    review check_47f0f1481999_31 e c = .supported ↔ supported check_47f0f1481999_31 e c :=
  supported_iff check_47f0f1481999_31 e c
example : tests check_47f0f1481999_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第二十八条（节选）　供气、用气任何一方对燃气计量装置准确度有异议的，可以申请法定计量检定机构检定，
可选申请及提议
-/
def check_82a418a2be96_28 : Rule := ⟨"供气、用气任何一方对燃气计量装置准确度有异议的，", none, none, .request, "申请", "法定计量检定机构检定"⟩
theorem rule_82a418a2be96_28 (e : Evidence) (c : Claim) :
    review check_82a418a2be96_28 e c = .supported ↔ supported check_82a418a2be96_28 e c :=
  supported_iff check_82a418a2be96_28 e c
example : tests check_82a418a2be96_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
