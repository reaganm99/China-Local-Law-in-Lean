import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_820c4fada633_11 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的州人民代表大会代表参加"⟩
theorem rule_820c4fada633_11 (e : Evidence) (c : Claim) :
    review check_820c4fada633_11 e c = .supported ↔ supported check_820c4fada633_11 e c :=
  supported_iff check_820c4fada633_11 e c
example : tests check_820c4fada633_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十八条（节选）　如果主任会议认为法规案有重大问题需要进一步研究，可以建议提案人修改完善后再提出。
可选申请及提议
-/
def check_820c4fada633_18 : Rule := ⟨"如果主任会议认为法规案有重大问题需要进一步研究，", none, none, .request, "建议", "提案人修改完善后再提出"⟩
theorem rule_820c4fada633_18 (e : Evidence) (c : Claim) :
    review check_820c4fada633_18 e c = .supported ↔ supported check_820c4fada633_18 e c :=
  supported_iff check_820c4fada633_18 e c
example : tests check_820c4fada633_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_820c4fada633_30 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_820c4fada633_30 (e : Evidence) (c : Claim) :
    review check_820c4fada633_30 e c = .supported ↔ supported check_820c4fada633_30 e c :=
  supported_iff check_820c4fada633_30 e c
example : tests check_820c4fada633_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十一条（节选）　根据各代表团的审议情况，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_820c4fada633_31 : Rule := ⟨"根据各代表团的审议情况，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_820c4fada633_31 (e : Evidence) (c : Claim) :
    review check_820c4fada633_31 e c = .supported ↔ supported check_820c4fada633_31 e c :=
  supported_iff check_820c4fada633_31 e c
example : tests check_820c4fada633_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
