import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十三条（节选）　农村村民一户一宅规划面积按照省规定的标准执行，各县（市、区）人民政府可以结合本地实际作出规定，
可选决策程序
-/
def check_3b9c2e28eaf3_13 : Rule := ⟨"农村村民一户一宅规划面积按照省规定的标准执行，各县（市、区）人民政府", none, some "结合本地实际", .decision, "作出", "规定"⟩
theorem rule_3b9c2e28eaf3_13 (e : Evidence) (c : Claim) :
    review check_3b9c2e28eaf3_13 e c = .supported ↔ supported check_3b9c2e28eaf3_13 e c :=
  supported_iff check_3b9c2e28eaf3_13 e c
example : tests check_3b9c2e28eaf3_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十八条（节选）　城镇开发边界是在国土空间规划中划定的，一定时期内因城镇发展需要，可以集中进行城镇开发建设，
可选办理方式
-/
def check_3b9c2e28eaf3_38 : Rule := ⟨"城镇开发边界是在国土空间规划中划定的，一定时期内因城镇发展需要，", none, some "集中", .method, "进行", "城镇开发建设"⟩
theorem rule_3b9c2e28eaf3_38 (e : Evidence) (c : Claim) :
    review check_3b9c2e28eaf3_38 e c = .supported ↔ supported check_3b9c2e28eaf3_38 e c :=
  supported_iff check_3b9c2e28eaf3_38 e c
example : tests check_3b9c2e28eaf3_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十八条（节选）　有关专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a8ca1805338b_18 : Rule := ⟨"有关专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_a8ca1805338b_18 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_18 e c = .supported ↔ supported check_a8ca1805338b_18 e c :=
  supported_iff check_a8ca1805338b_18 e c
example : tests check_a8ca1805338b_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a8ca1805338b_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a8ca1805338b_25 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_25 e c = .supported ↔ supported check_a8ca1805338b_25 e c :=
  supported_iff check_a8ca1805338b_25 e c
example : tests check_a8ca1805338b_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a8ca1805338b_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a8ca1805338b_27 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_27 e c = .supported ↔ supported check_a8ca1805338b_27 e c :=
  supported_iff check_a8ca1805338b_27 e c
example : tests check_a8ca1805338b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十一条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a8ca1805338b_41 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a8ca1805338b_41 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_41 e c = .supported ↔ supported check_a8ca1805338b_41 e c :=
  supported_iff check_a8ca1805338b_41 e c
example : tests check_a8ca1805338b_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十二条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_a8ca1805338b_52 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_a8ca1805338b_52 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_52 e c = .supported ↔ supported check_a8ca1805338b_52 e c :=
  supported_iff check_a8ca1805338b_52 e c
example : tests check_a8ca1805338b_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a8ca1805338b_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a8ca1805338b_53 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_53 e c = .supported ↔ supported check_a8ca1805338b_53 e c :=
  supported_iff check_a8ca1805338b_53 e c
example : tests check_a8ca1805338b_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十四条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_a8ca1805338b_54 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_a8ca1805338b_54 (e : Evidence) (c : Claim) :
    review check_a8ca1805338b_54 e c = .supported ↔ supported check_a8ca1805338b_54 e c :=
  supported_iff check_a8ca1805338b_54 e c
example : tests check_a8ca1805338b_54 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十四条（节选）　在森林高火险区、森林高火险期内，县级以上人民政府可以发布命令，
可选办理方式
-/
def check_3abda6679910_14 : Rule := ⟨"在森林高火险区、森林高火险期内，县级以上人民政府", none, none, .method, "发布", "命令"⟩
theorem rule_3abda6679910_14 (e : Evidence) (c : Claim) :
    review check_3abda6679910_14 e c = .supported ↔ supported check_3abda6679910_14 e c :=
  supported_iff check_3abda6679910_14 e c
example : tests check_3abda6679910_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
