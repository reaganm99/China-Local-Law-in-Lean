import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十九条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_0c4bde179be1_19 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_0c4bde179be1_19 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_19 e c = .supported ↔ supported check_0c4bde179be1_19 e c :=
  supported_iff check_0c4bde179be1_19 e c
example : tests check_0c4bde179be1_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关的自治区人民代表大会代表和驻桂全国人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0c4bde179be1_20 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治区人民代表大会代表和驻桂全国人民代表大会代表参加"⟩
theorem rule_0c4bde179be1_20 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_20 e c = .supported ↔ supported check_0c4bde179be1_20 e c :=
  supported_iff check_0c4bde179be1_20 e c
example : tests check_0c4bde179be1_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十五条（节选）　列入自治区人民代表大会会议议程的法规案，必要时主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_0c4bde179be1_25 : Rule := ⟨"列入自治区人民代表大会会议议程的法规案，必要时主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_0c4bde179be1_25 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_25 e c = .supported ↔ supported check_0c4bde179be1_25 e c :=
  supported_iff check_0c4bde179be1_25 e c
example : tests check_0c4bde179be1_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0c4bde179be1_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0c4bde179be1_27 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_27 e c = .supported ↔ supported check_0c4bde179be1_27 e c :=
  supported_iff check_0c4bde179be1_27 e c
example : tests check_0c4bde179be1_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十三条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_0c4bde179be1_43 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_0c4bde179be1_43 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_43 e c = .supported ↔ supported check_0c4bde179be1_43 e c :=
  supported_iff check_0c4bde179be1_43 e c
example : tests check_0c4bde179be1_43 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十六条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0c4bde179be1_46 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0c4bde179be1_46 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_46 e c = .supported ↔ supported check_0c4bde179be1_46 e c :=
  supported_iff check_0c4bde179be1_46 e c
example : tests check_0c4bde179be1_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_0c4bde179be1_49 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_0c4bde179be1_49 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_49 e c = .supported ↔ supported check_0c4bde179be1_49 e c :=
  supported_iff check_0c4bde179be1_49 e c
example : tests check_0c4bde179be1_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第九十条（节选）　设区的市可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_0c4bde179be1_90 : Rule := ⟨"设区的市", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_0c4bde179be1_90 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_90 e c = .supported ↔ supported check_0c4bde179be1_90 e c :=
  supported_iff check_0c4bde179be1_90 e c
example : tests check_0c4bde179be1_90 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
