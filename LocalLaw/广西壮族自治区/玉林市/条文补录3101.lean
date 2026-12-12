import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ff8c0b74d175_32 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ff8c0b74d175_32 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_32 e c = .supported ↔ supported check_ff8c0b74d175_32 e c :=
  supported_iff check_ff8c0b74d175_32 e c
example : tests check_ff8c0b74d175_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ff8c0b74d175_34 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ff8c0b74d175_34 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_34 e c = .supported ↔ supported check_ff8c0b74d175_34 e c :=
  supported_iff check_ff8c0b74d175_34 e c
example : tests check_ff8c0b74d175_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十三条（节选）　法规草案交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_ff8c0b74d175_43 : Rule := ⟨"法规草案交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_ff8c0b74d175_43 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_43 e c = .supported ↔ supported check_ff8c0b74d175_43 e c :=
  supported_iff check_ff8c0b74d175_43 e c
example : tests check_ff8c0b74d175_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十四条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ff8c0b74d175_44 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ff8c0b74d175_44 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_44 e c = .supported ↔ supported check_ff8c0b74d175_44 e c :=
  supported_iff check_ff8c0b74d175_44 e c
example : tests check_ff8c0b74d175_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十五条（节选）　列入常务委员会会议审议的法规案，因重大问题存在较大分歧意见而搁置审议满两年的，或者因暂不表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ff8c0b74d175_55 : Rule := ⟨"列入常务委员会会议审议的法规案，因重大问题存在较大分歧意见而搁置审议满两年的，或者因暂不表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ff8c0b74d175_55 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_55 e c = .supported ↔ supported check_ff8c0b74d175_55 e c :=
  supported_iff check_ff8c0b74d175_55 e c
example : tests check_ff8c0b74d175_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十二条（节选）　市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动可以委托第三方进行。
可选委托、授权及邀请
-/
def check_ff8c0b74d175_82 : Rule := ⟨"市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动", none, none, .entrust, "委托", "第三方进行"⟩
theorem rule_ff8c0b74d175_82 (e : Evidence) (c : Claim) :
    review check_ff8c0b74d175_82 e c = .supported ↔ supported check_ff8c0b74d175_82 e c :=
  supported_iff check_ff8c0b74d175_82 e c
example : tests check_ff8c0b74d175_82 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十八条（节选）　对专业性强或者涉及面广的年度绩效目标，绩效管理工作机构、绩效管理考评单位可以委托专业机构、高等院校、科研院所、社会中介组织等第三方机构开展绩效评估或者满意度评价。
可选委托、授权及邀请
-/
def check_9e157b928472_18 : Rule := ⟨"对专业性强或者涉及面广的年度绩效目标，绩效管理工作机构、绩效管理考评单位", none, none, .entrust, "委托", "专业机构、高等院校、科研院所、社会中介组织等第三方机构开展绩效评估或者满意度评价"⟩
theorem rule_9e157b928472_18 (e : Evidence) (c : Claim) :
    review check_9e157b928472_18 e c = .supported ↔ supported check_9e157b928472_18 e c :=
  supported_iff check_9e157b928472_18 e c
example : tests check_9e157b928472_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
