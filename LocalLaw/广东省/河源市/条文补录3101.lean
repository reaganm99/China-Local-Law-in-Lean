import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十二条（节选）　村民委员会可以根据村民自治原则，召集村民会议，
可选议事与提交程序
-/
def check_c1ef0ed3419a_12 : Rule := ⟨"村民委员会", none, some "根据村民自治原则", .convene, "召集", "村民会议"⟩
theorem rule_c1ef0ed3419a_12 (e : Evidence) (c : Claim) :
    review check_c1ef0ed3419a_12 e c = .supported ↔ supported check_c1ef0ed3419a_12 e c :=
  supported_iff check_c1ef0ed3419a_12 e c
example : tests check_c1ef0ed3419a_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十五条（节选）　市人民代表大会专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_e7f25b64f67b_25 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e7f25b64f67b_25 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_25 e c = .supported ↔ supported check_e7f25b64f67b_25 e c :=
  supported_iff check_e7f25b64f67b_25 e c
example : tests check_e7f25b64f67b_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e7f25b64f67b_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e7f25b64f67b_32 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_32 e c = .supported ↔ supported check_e7f25b64f67b_32 e c :=
  supported_iff check_e7f25b64f67b_32 e c
example : tests check_e7f25b64f67b_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e7f25b64f67b_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e7f25b64f67b_34 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_34 e c = .supported ↔ supported check_e7f25b64f67b_34 e c :=
  supported_iff check_e7f25b64f67b_34 e c
example : tests check_e7f25b64f67b_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十八条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_e7f25b64f67b_48 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_e7f25b64f67b_48 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_48 e c = .supported ↔ supported check_e7f25b64f67b_48 e c :=
  supported_iff check_e7f25b64f67b_48 e c
example : tests check_e7f25b64f67b_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e7f25b64f67b_49 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e7f25b64f67b_49 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_49 e c = .supported ↔ supported check_e7f25b64f67b_49 e c :=
  supported_iff check_e7f25b64f67b_49 e c
example : tests check_e7f25b64f67b_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_e7f25b64f67b_58 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_e7f25b64f67b_58 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_58 e c = .supported ↔ supported check_e7f25b64f67b_58 e c :=
  supported_iff check_e7f25b64f67b_58 e c
example : tests check_e7f25b64f67b_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十二条（节选）　地方性法规案的论证、表决前评估和地方性法规立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_e7f25b64f67b_72 : Rule := ⟨"地方性法规案的论证、表决前评估和地方性法规立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_e7f25b64f67b_72 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_72 e c = .supported ↔ supported check_e7f25b64f67b_72 e c :=
  supported_iff check_e7f25b64f67b_72 e c
example : tests check_e7f25b64f67b_72 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_e7f25b64f67b_76 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_e7f25b64f67b_76 (e : Evidence) (c : Claim) :
    review check_e7f25b64f67b_76 e c = .supported ↔ supported check_e7f25b64f67b_76 e c :=
  supported_iff check_e7f25b64f67b_76 e c
example : tests check_e7f25b64f67b_76 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
