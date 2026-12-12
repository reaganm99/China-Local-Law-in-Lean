import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十七条（节选）　有关的专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b81f696610d8_17 : Rule := ⟨"有关的专门委员会、常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b81f696610d8_17 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_17 e c = .supported ↔ supported check_b81f696610d8_17 e c :=
  supported_iff check_b81f696610d8_17 e c
example : tests check_b81f696610d8_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b81f696610d8_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b81f696610d8_25 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_25 e c = .supported ↔ supported check_b81f696610d8_25 e c :=
  supported_iff check_b81f696610d8_25 e c
example : tests check_b81f696610d8_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b81f696610d8_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b81f696610d8_27 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_27 e c = .supported ↔ supported check_b81f696610d8_27 e c :=
  supported_iff check_b81f696610d8_27 e c
example : tests check_b81f696610d8_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b81f696610d8_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b81f696610d8_31 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_31 e c = .supported ↔ supported check_b81f696610d8_31 e c :=
  supported_iff check_b81f696610d8_31 e c
example : tests check_b81f696610d8_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b81f696610d8_40 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b81f696610d8_40 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_40 e c = .supported ↔ supported check_b81f696610d8_40 e c :=
  supported_iff check_b81f696610d8_40 e c
example : tests check_b81f696610d8_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十二条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b81f696610d8_42 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b81f696610d8_42 (e : Evidence) (c : Claim) :
    review check_b81f696610d8_42 e c = .supported ↔ supported check_b81f696610d8_42 e c :=
  supported_iff check_b81f696610d8_42 e c
example : tests check_b81f696610d8_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十四条（节选）　有条件的县（市、区）可以设立医疗康复质量控制分中心。
可选组织及规划
-/
def check_1cb202aeb7f6_14 : Rule := ⟨"有条件的县（市、区）", none, none, .organization, "设立", "医疗康复质量控制分中心"⟩
theorem rule_1cb202aeb7f6_14 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_14 e c = .supported ↔ supported check_1cb202aeb7f6_14 e c :=
  supported_iff check_1cb202aeb7f6_14 e c
example : tests check_1cb202aeb7f6_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十八条（节选）　有条件的县（市、区）可以采取场地租金减免、水电气优惠等措施支持社会力量开办非营利性的孤独症儿童服务机构。
可选办理方式
-/
def check_1cb202aeb7f6_28 : Rule := ⟨"有条件的县（市、区）", none, none, .method, "采取", "场地租金减免、水电气优惠等措施支持社会力量开办非营利性的孤独症儿童服务机构"⟩
theorem rule_1cb202aeb7f6_28 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_28 e c = .supported ↔ supported check_1cb202aeb7f6_28 e c :=
  supported_iff check_1cb202aeb7f6_28 e c
example : tests check_1cb202aeb7f6_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三十条（节选）　自我管理服务可以收取一定的费用，
可选办理方式
-/
def check_e27151783690_30 : Rule := ⟨"自我管理服务", none, none, .method, "收取", "一定的费用"⟩
theorem rule_e27151783690_30 (e : Evidence) (c : Claim) :
    review check_e27151783690_30 e c = .supported ↔ supported check_e27151783690_30 e c :=
  supported_iff check_e27151783690_30 e c
example : tests check_e27151783690_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
