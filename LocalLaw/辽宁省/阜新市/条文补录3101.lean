import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十五条（节选）　必要时，常务委员会法制工作机构可以组织专家对立法规划和立法计划草案进行论证；
可选组织及规划
-/
def check_d7aad9c26b2b_15 : Rule := ⟨"必要时，常务委员会法制工作机构", some "必要时", none, .organization, "组织", "专家对立法规划和立法计划草案进行论证"⟩
theorem rule_d7aad9c26b2b_15 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_15 e c = .supported ↔ supported check_d7aad9c26b2b_15 e c :=
  supported_iff check_d7aad9c26b2b_15 e c
example : tests check_d7aad9c26b2b_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十五条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_d7aad9c26b2b_25 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_d7aad9c26b2b_25 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_25 e c = .supported ↔ supported check_d7aad9c26b2b_25 e c :=
  supported_iff check_d7aad9c26b2b_25 e c
example : tests check_d7aad9c26b2b_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d7aad9c26b2b_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d7aad9c26b2b_32 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_32 e c = .supported ↔ supported check_d7aad9c26b2b_32 e c :=
  supported_iff check_d7aad9c26b2b_32 e c
example : tests check_d7aad9c26b2b_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d7aad9c26b2b_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d7aad9c26b2b_34 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_34 e c = .supported ↔ supported check_d7aad9c26b2b_34 e c :=
  supported_iff check_d7aad9c26b2b_34 e c
example : tests check_d7aad9c26b2b_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_d7aad9c26b2b_46 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_d7aad9c26b2b_46 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_46 e c = .supported ↔ supported check_d7aad9c26b2b_46 e c :=
  supported_iff check_d7aad9c26b2b_46 e c
example : tests check_d7aad9c26b2b_46 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d7aad9c26b2b_58 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d7aad9c26b2b_58 (e : Evidence) (c : Claim) :
    review check_d7aad9c26b2b_58 e c = .supported ↔ supported check_d7aad9c26b2b_58 e c :=
  supported_iff check_d7aad9c26b2b_58 e c
example : tests check_d7aad9c26b2b_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十九条（节选）　市人民政府可以根据本条例规定，制定农村垃圾具体管理办法。
可选组织及规划
-/
def check_d37c537ce573_29 : Rule := ⟨"市人民政府", none, some "根据本条例规定", .organization, "制定", "农村垃圾具体管理办法"⟩
theorem rule_d37c537ce573_29 (e : Evidence) (c : Claim) :
    review check_d37c537ce573_29 e c = .supported ↔ supported check_d37c537ce573_29 e c :=
  supported_iff check_d37c537ce573_29 e c
example : tests check_d37c537ce573_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十三条（节选）　居民小区配建的车位、车库不能满足业主需求的，在不影响道路通行、消防安全且符合有关法律法规规定的前提下，经业主依法共同决定，可以利用业主共有场地依法设置车辆临时停放场所。
可选办理方式
-/
def check_51a6279df315_13 : Rule := ⟨"居民小区配建的车位、车库不能满足业主需求的，在不影响道路通行、消防安全且符合有关法律法规规定的前提下，经业主依法共同决定，", some "经业主依法共同决定", none, .method, "利用", "业主共有场地依法设置车辆临时停放场所"⟩
theorem rule_51a6279df315_13 (e : Evidence) (c : Claim) :
    review check_51a6279df315_13 e c = .supported ↔ supported check_51a6279df315_13 e c :=
  supported_iff check_51a6279df315_13 e c
example : tests check_51a6279df315_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十四条（节选）　完成清洁取暖年度目标任务的县，市人民政府可以给予适当奖励。
可选办理方式
-/
def check_272fcc10bcc2_14 : Rule := ⟨"完成清洁取暖年度目标任务的县，市人民政府", none, none, .method, "给予", "适当奖励"⟩
theorem rule_272fcc10bcc2_14 (e : Evidence) (c : Claim) :
    review check_272fcc10bcc2_14 e c = .supported ↔ supported check_272fcc10bcc2_14 e c :=
  supported_iff check_272fcc10bcc2_14 e c
example : tests check_272fcc10bcc2_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
