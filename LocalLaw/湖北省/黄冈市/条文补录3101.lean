import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十条（节选）　立法规划、立法计划在执行过程中根据实际需要可以进行适当调整，
可选办理方式
-/
def check_8d26e9c8970b_10 : Rule := ⟨"立法规划、立法计划在执行过程中根据实际需要", none, none, .method, "进行", "适当调整"⟩
theorem rule_8d26e9c8970b_10 (e : Evidence) (c : Claim) :
    review check_8d26e9c8970b_10 e c = .supported ↔ supported check_8d26e9c8970b_10 e c :=
  supported_iff check_8d26e9c8970b_10 e c
example : tests check_8d26e9c8970b_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_8d26e9c8970b_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_8d26e9c8970b_25 (e : Evidence) (c : Claim) :
    review check_8d26e9c8970b_25 e c = .supported ↔ supported check_8d26e9c8970b_25 e c :=
  supported_iff check_8d26e9c8970b_25 e c
example : tests check_8d26e9c8970b_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8d26e9c8970b_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8d26e9c8970b_27 (e : Evidence) (c : Claim) :
    review check_8d26e9c8970b_27 e c = .supported ↔ supported check_8d26e9c8970b_27 e c :=
  supported_iff check_8d26e9c8970b_27 e c
example : tests check_8d26e9c8970b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十六条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会、常务委员会工作机构的成员或者市人民代表大会代表列席会议，
可选委托、授权及邀请
-/
def check_8d26e9c8970b_36 : Rule := ⟨"有关专门委员会审议法规案时，", none, none, .entrust, "邀请", "其他专门委员会、常务委员会工作机构的成员或者市人民代表大会代表列席会议"⟩
theorem rule_8d26e9c8970b_36 (e : Evidence) (c : Claim) :
    review check_8d26e9c8970b_36 e c = .supported ↔ supported check_8d26e9c8970b_36 e c :=
  supported_iff check_8d26e9c8970b_36 e c
example : tests check_8d26e9c8970b_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第四十八条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_8d26e9c8970b_48 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_8d26e9c8970b_48 (e : Evidence) (c : Claim) :
    review check_8d26e9c8970b_48 e c = .supported ↔ supported check_8d26e9c8970b_48 e c :=
  supported_iff check_8d26e9c8970b_48 e c
example : tests check_8d26e9c8970b_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十四条（节选）　政府举办的养老服务机构以及自然人、法人、非法人组织兴办的非营利性养老服务机构的养老服务设施用地，可以使用国有划拨土地或者农民集体所有的土地；
可选办理方式
-/
def check_2fd93f15a258_44 : Rule := ⟨"政府举办的养老服务机构以及自然人、法人、非法人组织兴办的非营利性养老服务机构的养老服务设施用地，", none, none, .method, "使用", "国有划拨土地或者农民集体所有的土地"⟩
theorem rule_2fd93f15a258_44 (e : Evidence) (c : Claim) :
    review check_2fd93f15a258_44 e c = .supported ↔ supported check_2fd93f15a258_44 e c :=
  supported_iff check_2fd93f15a258_44 e c
example : tests check_2fd93f15a258_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十二条（节选）　加装人协商分摊的资金，可以使用符合规定的住房公积金、住宅专项维修资金。
可选办理方式
-/
def check_9b64ef0f7cd7_12 : Rule := ⟨"加装人协商分摊的资金，", none, none, .method, "使用", "符合规定的住房公积金、住宅专项维修资金"⟩
theorem rule_9b64ef0f7cd7_12 (e : Evidence) (c : Claim) :
    review check_9b64ef0f7cd7_12 e c = .supported ↔ supported check_9b64ef0f7cd7_12 e c :=
  supported_iff check_9b64ef0f7cd7_12 e c
example : tests check_9b64ef0f7cd7_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
