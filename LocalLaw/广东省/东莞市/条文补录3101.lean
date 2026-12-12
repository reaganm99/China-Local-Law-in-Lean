import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_77da23ff9927_34 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_77da23ff9927_34 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_34 e c = .supported ↔ supported check_77da23ff9927_34 e c :=
  supported_iff check_77da23ff9927_34 e c
example : tests check_77da23ff9927_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第三十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_77da23ff9927_36 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_77da23ff9927_36 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_36 e c = .supported ↔ supported check_77da23ff9927_36 e c :=
  supported_iff check_77da23ff9927_36 e c
example : tests check_77da23ff9927_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十五条（节选）　主任会议向常务委员会提出地方性法规案，可以委托常务委员会有关的工作机构作说明。
可选委托、授权及邀请
-/
def check_77da23ff9927_45 : Rule := ⟨"主任会议向常务委员会提出地方性法规案，", none, none, .entrust, "委托", "常务委员会有关的工作机构作说明"⟩
theorem rule_77da23ff9927_45 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_45 e c = .supported ↔ supported check_77da23ff9927_45 e c :=
  supported_iff check_77da23ff9927_45 e c
example : tests check_77da23ff9927_45 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_77da23ff9927_50 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_77da23ff9927_50 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_50 e c = .supported ↔ supported check_77da23ff9927_50 e c :=
  supported_iff check_77da23ff9927_50 e c
example : tests check_77da23ff9927_50 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十九条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_77da23ff9927_59 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_77da23ff9927_59 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_59 e c = .supported ↔ supported check_77da23ff9927_59 e c :=
  supported_iff check_77da23ff9927_59 e c
example : tests check_77da23ff9927_59 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_77da23ff9927_60 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_77da23ff9927_60 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_60 e c = .supported ↔ supported check_77da23ff9927_60 e c :=
  supported_iff check_77da23ff9927_60 e c
example : tests check_77da23ff9927_60 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_77da23ff9927_61 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_77da23ff9927_61 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_61 e c = .supported ↔ supported check_77da23ff9927_61 e c :=
  supported_iff check_77da23ff9927_61 e c
example : tests check_77da23ff9927_61 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十七条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_77da23ff9927_77 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_77da23ff9927_77 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_77 e c = .supported ↔ supported check_77da23ff9927_77 e c :=
  supported_iff check_77da23ff9927_77 e c
example : tests check_77da23ff9927_77 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定。
可选决策程序
-/
def check_77da23ff9927_79 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_77da23ff9927_79 (e : Evidence) (c : Claim) :
    review check_77da23ff9927_79 e c = .supported ↔ supported check_77da23ff9927_79 e c :=
  supported_iff check_77da23ff9927_79 e c
example : tests check_77da23ff9927_79 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第三十六条（节选）　负有饮用水源水质保护监督管理职责的部门及其他机关、社会组织、企业事业单位，可以通过提供法律咨询、法律援助、提交书面意见、协助调查取证等方式支持有关组织依法提起公益诉讼。
可选办理方式
-/
def check_9e981f3d65a4_36 : Rule := ⟨"负有饮用水源水质保护监督管理职责的部门及其他机关、社会组织、企业事业单位，", none, none, .method, "通过", "提供法律咨询、法律援助、提交书面意见、协助调查取证等方式支持有关组织依法提起公益诉讼"⟩
theorem rule_9e981f3d65a4_36 (e : Evidence) (c : Claim) :
    review check_9e981f3d65a4_36 e c = .supported ↔ supported check_9e981f3d65a4_36 e c :=
  supported_iff check_9e981f3d65a4_36 e c
example : tests check_9e981f3d65a4_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
