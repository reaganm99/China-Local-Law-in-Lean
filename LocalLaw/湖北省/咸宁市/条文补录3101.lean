import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_e2c60e2ae236_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_e2c60e2ae236_25 (e : Evidence) (c : Claim) :
    review check_e2c60e2ae236_25 e c = .supported ↔ supported check_e2c60e2ae236_25 e c :=
  supported_iff check_e2c60e2ae236_25 e c
example : tests check_e2c60e2ae236_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e2c60e2ae236_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e2c60e2ae236_27 (e : Evidence) (c : Claim) :
    review check_e2c60e2ae236_27 e c = .supported ↔ supported check_e2c60e2ae236_27 e c :=
  supported_iff check_e2c60e2ae236_27 e c
example : tests check_e2c60e2ae236_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四十七条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_e2c60e2ae236_47 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_e2c60e2ae236_47 (e : Evidence) (c : Claim) :
    review check_e2c60e2ae236_47 e c = .supported ↔ supported check_e2c60e2ae236_47 e c :=
  supported_iff check_e2c60e2ae236_47 e c
example : tests check_e2c60e2ae236_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四十八条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e2c60e2ae236_48 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e2c60e2ae236_48 (e : Evidence) (c : Claim) :
    review check_e2c60e2ae236_48 e c = .supported ↔ supported check_e2c60e2ae236_48 e c :=
  supported_iff check_e2c60e2ae236_48 e c
example : tests check_e2c60e2ae236_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十六条（节选）　市、县（市、区）人民政府根据需要可以设立夜市等临时市场。
可选组织及规划
-/
def check_750efd66a66d_16 : Rule := ⟨"市、县（市、区）人民政府根据需要", none, none, .organization, "设立", "夜市等临时市场"⟩
theorem rule_750efd66a66d_16 (e : Evidence) (c : Claim) :
    review check_750efd66a66d_16 e c = .supported ↔ supported check_750efd66a66d_16 e c :=
  supported_iff check_750efd66a66d_16 e c
example : tests check_750efd66a66d_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十五条（节选）　履行文明行为促进工作职责的单位可以组建文明劝导队伍，
可选组织及规划
-/
def check_fadb820f5d6d_45 : Rule := ⟨"履行文明行为促进工作职责的单位", none, none, .organization, "组建", "文明劝导队伍"⟩
theorem rule_fadb820f5d6d_45 (e : Evidence) (c : Claim) :
    review check_fadb820f5d6d_45 e c = .supported ↔ supported check_fadb820f5d6d_45 e c :=
  supported_iff check_fadb820f5d6d_45 e c
example : tests check_fadb820f5d6d_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
