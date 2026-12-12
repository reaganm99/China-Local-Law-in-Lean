import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_fa2edce6597d_17 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_fa2edce6597d_17 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_17 e c = .supported ↔ supported check_fa2edce6597d_17 e c :=
  supported_iff check_fa2edce6597d_17 e c
example : tests check_fa2edce6597d_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fa2edce6597d_19 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_fa2edce6597d_19 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_19 e c = .supported ↔ supported check_fa2edce6597d_19 e c :=
  supported_iff check_fa2edce6597d_19 e c
example : tests check_fa2edce6597d_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三十二条（节选）　常务委员会会议审议法规案，可以组织公民旁听和新闻媒体报道。
可选组织及规划
-/
def check_fa2edce6597d_32 : Rule := ⟨"常务委员会会议审议法规案，", none, none, .organization, "组织", "公民旁听和新闻媒体报道"⟩
theorem rule_fa2edce6597d_32 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_32 e c = .supported ↔ supported check_fa2edce6597d_32 e c :=
  supported_iff check_fa2edce6597d_32 e c
example : tests check_fa2edce6597d_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三十六条（节选）　拟提请常务委员会会议表决的法规案，法制工作委员会可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_fa2edce6597d_36 : Rule := ⟨"拟提请常务委员会会议表决的法规案，法制工作委员会", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_fa2edce6597d_36 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_36 e c = .supported ↔ supported check_fa2edce6597d_36 e c :=
  supported_iff check_fa2edce6597d_36 e c
example : tests check_fa2edce6597d_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三十八条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_fa2edce6597d_38 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_fa2edce6597d_38 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_38 e c = .supported ↔ supported check_fa2edce6597d_38 e c :=
  supported_iff check_fa2edce6597d_38 e c
example : tests check_fa2edce6597d_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第三十二条（节选）　在符合保护要求的前提下，可以利用历史建筑开展文化创意、休闲旅游、文化体验、文化研究等活动，
可选办理方式
-/
def check_9c8f83b0b965_32 : Rule := ⟨"在符合保护要求的前提下，", none, none, .method, "利用", "历史建筑开展文化创意、休闲旅游、文化体验、文化研究等活动"⟩
theorem rule_9c8f83b0b965_32 (e : Evidence) (c : Claim) :
    review check_9c8f83b0b965_32 e c = .supported ↔ supported check_9c8f83b0b965_32 e c :=
  supported_iff check_9c8f83b0b965_32 e c
example : tests check_9c8f83b0b965_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
