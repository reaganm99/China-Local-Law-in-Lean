import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d12bfe2853d5_16 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d12bfe2853d5_16 (e : Evidence) (c : Claim) :
    review check_d12bfe2853d5_16 e c = .supported ↔ supported check_d12bfe2853d5_16 e c :=
  supported_iff check_d12bfe2853d5_16 e c
example : tests check_d12bfe2853d5_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d12bfe2853d5_18 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d12bfe2853d5_18 (e : Evidence) (c : Claim) :
    review check_d12bfe2853d5_18 e c = .supported ↔ supported check_d12bfe2853d5_18 e c :=
  supported_iff check_d12bfe2853d5_18 e c
example : tests check_d12bfe2853d5_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十八条（节选）　在法规案提交常务委员会全体会议表决前，对个别争议较大的重要条款，经主任会议决定，可以提请常务委员会会议先对该条款单独表决，
可选议事与提交程序
-/
def check_d12bfe2853d5_28 : Rule := ⟨"在法规案提交常务委员会全体会议表决前，对个别争议较大的重要条款，经主任会议决定，", some "经主任会议决定", none, .convene, "提请", "常务委员会会议先对该条款单独表决"⟩
theorem rule_d12bfe2853d5_28 (e : Evidence) (c : Claim) :
    review check_d12bfe2853d5_28 e c = .supported ↔ supported check_d12bfe2853d5_28 e c :=
  supported_iff check_d12bfe2853d5_28 e c
example : tests check_d12bfe2853d5_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第八条（节选）　特殊情况申报时间可以延长6个月。
可选决策程序
-/
def check_9043f43d9c55_8 : Rule := ⟨"特殊情况申报时间", none, none, .decision, "延长", "6个月"⟩
theorem rule_9043f43d9c55_8 (e : Evidence) (c : Claim) :
    review check_9043f43d9c55_8 e c = .supported ↔ supported check_9043f43d9c55_8 e c :=
  supported_iff check_9043f43d9c55_8 e c
example : tests check_9043f43d9c55_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十二条（节选）　承租或者购买保障性住房的家庭可以申请解除保障性住房合同，
可选申请及提议
-/
def check_9e2aeb89dcff_32 : Rule := ⟨"承租或者购买保障性住房的家庭", none, none, .request, "申请", "解除保障性住房合同"⟩
theorem rule_9e2aeb89dcff_32 (e : Evidence) (c : Claim) :
    review check_9e2aeb89dcff_32 e c = .supported ↔ supported check_9e2aeb89dcff_32 e c :=
  supported_iff check_9e2aeb89dcff_32 e c
example : tests check_9e2aeb89dcff_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第六条（节选）　市政设施可以实行有偿使用。
可选办理方式
-/
def check_060a05c4725d_6 : Rule := ⟨"市政设施", none, none, .method, "实行", "有偿使用"⟩
theorem rule_060a05c4725d_6 (e : Evidence) (c : Claim) :
    review check_060a05c4725d_6 e c = .supported ↔ supported check_060a05c4725d_6 e c :=
  supported_iff check_060a05c4725d_6 e c
example : tests check_060a05c4725d_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十五条（节选）　志愿者参加社会公益活动表现突出、成绩显著的，按照规定给予表彰和奖励，有困难时可以优先获得志愿服务。
可选办理方式
-/
def check_8331c10064b1_15 : Rule := ⟨"志愿者参加社会公益活动表现突出、成绩显著的，按照规定给予表彰和奖励，有困难时", none, some "优先", .method, "获得", "志愿服务"⟩
theorem rule_8331c10064b1_15 (e : Evidence) (c : Claim) :
    review check_8331c10064b1_15 e c = .supported ↔ supported check_8331c10064b1_15 e c :=
  supported_iff check_8331c10064b1_15 e c
example : tests check_8331c10064b1_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
