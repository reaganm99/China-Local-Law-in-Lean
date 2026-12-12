import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_689b32c685c6_11 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_689b32c685c6_11 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_11 e c = .supported ↔ supported check_689b32c685c6_11 e c :=
  supported_iff check_689b32c685c6_11 e c
example : tests check_689b32c685c6_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十八条（节选）　市人民代表大会专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_689b32c685c6_28 : Rule := ⟨"市人民代表大会专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_689b32c685c6_28 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_28 e c = .supported ↔ supported check_689b32c685c6_28 e c :=
  supported_iff check_689b32c685c6_28 e c
example : tests check_689b32c685c6_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_689b32c685c6_29 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_689b32c685c6_29 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_29 e c = .supported ↔ supported check_689b32c685c6_29 e c :=
  supported_iff check_689b32c685c6_29 e c
example : tests check_689b32c685c6_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_689b32c685c6_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_689b32c685c6_30 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_30 e c = .supported ↔ supported check_689b32c685c6_30 e c :=
  supported_iff check_689b32c685c6_30 e c
example : tests check_689b32c685c6_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十九条（节选）　市人民代表大会有关专门委员会审议或者常务委员会有关工作机构审查法规案时，可以邀请其他专门委员会或者常务委员会工作机构成员和提案人列席会议，
可选委托、授权及邀请
-/
def check_689b32c685c6_39 : Rule := ⟨"市人民代表大会有关专门委员会审议或者常务委员会有关工作机构审查法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会工作机构成员和提案人列席会议"⟩
theorem rule_689b32c685c6_39 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_39 e c = .supported ↔ supported check_689b32c685c6_39 e c :=
  supported_iff check_689b32c685c6_39 e c
example : tests check_689b32c685c6_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十四条（节选）　列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_689b32c685c6_44 : Rule := ⟨"列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_689b32c685c6_44 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_44 e c = .supported ↔ supported check_689b32c685c6_44 e c :=
  supported_iff check_689b32c685c6_44 e c
example : tests check_689b32c685c6_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十五条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_689b32c685c6_55 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_689b32c685c6_55 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_55 e c = .supported ↔ supported check_689b32c685c6_55 e c :=
  supported_iff check_689b32c685c6_55 e c
example : tests check_689b32c685c6_55 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定。
可选决策程序
-/
def check_689b32c685c6_58 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定"⟩
theorem rule_689b32c685c6_58 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_58 e c = .supported ↔ supported check_689b32c685c6_58 e c :=
  supported_iff check_689b32c685c6_58 e c
example : tests check_689b32c685c6_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
