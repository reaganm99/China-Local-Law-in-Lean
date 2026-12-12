import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十四条（节选）　在自然保护区核心区、缓冲区之外的白头叶猴栖息地范围内，在不危害白头叶猴、破坏栖息地的前提下，可以开展参观白头叶猴及相关研学、自然教育等生态旅游活动。
可选组织及规划
-/
def check_719c4c6a3d9c_24 : Rule := ⟨"在自然保护区核心区、缓冲区之外的白头叶猴栖息地范围内，在不危害白头叶猴、破坏栖息地的前提下，", none, none, .organization, "开展", "参观白头叶猴及相关研学、自然教育等生态旅游活动"⟩
theorem rule_719c4c6a3d9c_24 (e : Evidence) (c : Claim) :
    review check_719c4c6a3d9c_24 e c = .supported ↔ supported check_719c4c6a3d9c_24 e c :=
  supported_iff check_719c4c6a3d9c_24 e c
example : tests check_719c4c6a3d9c_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_95b01c94bf01_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_95b01c94bf01_26 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_26 e c = .supported ↔ supported check_95b01c94bf01_26 e c :=
  supported_iff check_95b01c94bf01_26 e c
example : tests check_95b01c94bf01_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_95b01c94bf01_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_95b01c94bf01_28 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_28 e c = .supported ↔ supported check_95b01c94bf01_28 e c :=
  supported_iff check_95b01c94bf01_28 e c
example : tests check_95b01c94bf01_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或全体会议，
可选议事与提交程序
-/
def check_95b01c94bf01_34 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或全体会议"⟩
theorem rule_95b01c94bf01_34 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_34 e c = .supported ↔ supported check_95b01c94bf01_34 e c :=
  supported_iff check_95b01c94bf01_34 e c
example : tests check_95b01c94bf01_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_95b01c94bf01_44 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_95b01c94bf01_44 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_44 e c = .supported ↔ supported check_95b01c94bf01_44 e c :=
  supported_iff check_95b01c94bf01_44 e c
example : tests check_95b01c94bf01_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_95b01c94bf01_45 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_95b01c94bf01_45 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_45 e c = .supported ↔ supported check_95b01c94bf01_45 e c :=
  supported_iff check_95b01c94bf01_45 e c
example : tests check_95b01c94bf01_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十七条（节选）　列入常务委员会会议审议的法规案，因各方面对该法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_95b01c94bf01_47 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对该法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_95b01c94bf01_47 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_47 e c = .supported ↔ supported check_95b01c94bf01_47 e c :=
  supported_iff check_95b01c94bf01_47 e c
example : tests check_95b01c94bf01_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动可以委托第三方机构进行。
可选委托、授权及邀请
-/
def check_95b01c94bf01_71 : Rule := ⟨"市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动", none, none, .entrust, "委托", "第三方机构进行"⟩
theorem rule_95b01c94bf01_71 (e : Evidence) (c : Claim) :
    review check_95b01c94bf01_71 e c = .supported ↔ supported check_95b01c94bf01_71 e c :=
  supported_iff check_95b01c94bf01_71 e c
example : tests check_95b01c94bf01_71 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
