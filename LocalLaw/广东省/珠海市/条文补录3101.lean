import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二十条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_4bf95396d49a_20 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_4bf95396d49a_20 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_20 e c = .supported ↔ supported check_4bf95396d49a_20 e c :=
  supported_iff check_4bf95396d49a_20 e c
example : tests check_4bf95396d49a_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_4bf95396d49a_27 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_4bf95396d49a_27 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_27 e c = .supported ↔ supported check_4bf95396d49a_27 e c :=
  supported_iff check_4bf95396d49a_27 e c
example : tests check_4bf95396d49a_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_4bf95396d49a_29 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_4bf95396d49a_29 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_29 e c = .supported ↔ supported check_4bf95396d49a_29 e c :=
  supported_iff check_4bf95396d49a_29 e c
example : tests check_4bf95396d49a_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，因各方面对制定法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_4bf95396d49a_47 : Rule := ⟨"列入常务委员会会议议程的法规案，因各方面对制定法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_4bf95396d49a_47 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_47 e c = .supported ↔ supported check_4bf95396d49a_47 e c :=
  supported_iff check_4bf95396d49a_47 e c
example : tests check_4bf95396d49a_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_4bf95396d49a_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_4bf95396d49a_49 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_49 e c = .supported ↔ supported check_4bf95396d49a_49 e c :=
  supported_iff check_4bf95396d49a_49 e c
example : tests check_4bf95396d49a_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六十六条（节选）　提请市人民代表大会常务委员会审议的法规案，根据需要，主任会议可以交由常务委员会有关工作机构进行研究，
可选委托、授权及邀请
-/
def check_4bf95396d49a_66 : Rule := ⟨"提请市人民代表大会常务委员会审议的法规案，根据需要，主任会议", some "根据需要", none, .entrust, "交由", "常务委员会有关工作机构进行研究"⟩
theorem rule_4bf95396d49a_66 (e : Evidence) (c : Claim) :
    review check_4bf95396d49a_66 e c = .supported ↔ supported check_4bf95396d49a_66 e c :=
  supported_iff check_4bf95396d49a_66 e c
example : tests check_4bf95396d49a_66 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第七条（节选）　律师可以参加各种形式的普法活动，
可选议事与提交程序
-/
def check_13467acd212a_7 : Rule := ⟨"律师", none, none, .convene, "参加", "各种形式的普法活动"⟩
theorem rule_13467acd212a_7 (e : Evidence) (c : Claim) :
    review check_13467acd212a_7 e c = .supported ↔ supported check_13467acd212a_7 e c :=
  supported_iff check_13467acd212a_7 e c
example : tests check_13467acd212a_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第四十一条（节选）　公民、法人和其他组织持合法有效证明，可以利用公开的档案、文件。
可选办理方式
-/
def check_fe9a5c343e04_41 : Rule := ⟨"公民、法人和其他组织持合法有效证明，", none, none, .method, "利用", "公开的档案、文件"⟩
theorem rule_fe9a5c343e04_41 (e : Evidence) (c : Claim) :
    review check_fe9a5c343e04_41 e c = .supported ↔ supported check_fe9a5c343e04_41 e c :=
  supported_iff check_fe9a5c343e04_41 e c
example : tests check_fe9a5c343e04_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
