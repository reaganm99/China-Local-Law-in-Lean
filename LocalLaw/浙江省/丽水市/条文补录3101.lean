import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十五条（节选）　高等学校、科研机构、职业学校（含技工院校）可以聘请具有创新实践经验的企业家、科研人员和技能人才担任兼职教师或者研究员。
可选委托、授权及邀请
-/
def check_c473d4a755b9_25 : Rule := ⟨"高等学校、科研机构、职业学校（含技工院校）", none, none, .entrust, "聘请", "具有创新实践经验的企业家、科研人员和技能人才担任兼职教师或者研究员"⟩
theorem rule_c473d4a755b9_25 (e : Evidence) (c : Claim) :
    review check_c473d4a755b9_25 e c = .supported ↔ supported check_c473d4a755b9_25 e c :=
  supported_iff check_c473d4a755b9_25 e c
example : tests check_c473d4a755b9_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e412f7978218_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e412f7978218_18 (e : Evidence) (c : Claim) :
    review check_e412f7978218_18 e c = .supported ↔ supported check_e412f7978218_18 e c :=
  supported_iff check_e412f7978218_18 e c
example : tests check_e412f7978218_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e412f7978218_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e412f7978218_20 (e : Evidence) (c : Claim) :
    review check_e412f7978218_20 e c = .supported ↔ supported check_e412f7978218_20 e c :=
  supported_iff check_e412f7978218_20 e c
example : tests check_e412f7978218_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_e412f7978218_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_e412f7978218_31 (e : Evidence) (c : Claim) :
    review check_e412f7978218_31 e c = .supported ↔ supported check_e412f7978218_31 e c :=
  supported_iff check_e412f7978218_31 e c
example : tests check_e412f7978218_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_e412f7978218_41 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_e412f7978218_41 (e : Evidence) (c : Claim) :
    review check_e412f7978218_41 e c = .supported ↔ supported check_e412f7978218_41 e c :=
  supported_iff check_e412f7978218_41 e c
example : tests check_e412f7978218_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e412f7978218_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e412f7978218_42 (e : Evidence) (c : Claim) :
    review check_e412f7978218_42 e c = .supported ↔ supported check_e412f7978218_42 e c :=
  supported_iff check_e412f7978218_42 e c
example : tests check_e412f7978218_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十六条（节选）　电梯主要部件损坏或者电梯发生故障，危及房屋安全、人身财产安全或者严重影响业主居住使用的，可以按照《丽水市物业管理条例》有关规定，通过简易程序申请使用物业专项维修资金。
可选办理方式
-/
def check_3a127ea42977_16 : Rule := ⟨"电梯主要部件损坏或者电梯发生故障，危及房屋安全、人身财产安全或者严重影响业主居住使用的，", none, some "按照《丽水市物业管理条例》有关规定", .method, "通过", "简易程序申请使用物业专项维修资金"⟩
theorem rule_3a127ea42977_16 (e : Evidence) (c : Claim) :
    review check_3a127ea42977_16 e c = .supported ↔ supported check_3a127ea42977_16 e c :=
  supported_iff check_3a127ea42977_16 e c
example : tests check_3a127ea42977_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
