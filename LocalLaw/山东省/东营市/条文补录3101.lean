import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第二十条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_797c8ad1598d_20 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_797c8ad1598d_20 (e : Evidence) (c : Claim) :
    review check_797c8ad1598d_20 e c = .supported ↔ supported check_797c8ad1598d_20 e c :=
  supported_iff check_797c8ad1598d_20 e c
example : tests check_797c8ad1598d_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_797c8ad1598d_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_797c8ad1598d_26 (e : Evidence) (c : Claim) :
    review check_797c8ad1598d_26 e c = .supported ↔ supported check_797c8ad1598d_26 e c :=
  supported_iff check_797c8ad1598d_26 e c
example : tests check_797c8ad1598d_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_797c8ad1598d_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_797c8ad1598d_28 (e : Evidence) (c : Claim) :
    review check_797c8ad1598d_28 e c = .supported ↔ supported check_797c8ad1598d_28 e c :=
  supported_iff check_797c8ad1598d_28 e c
example : tests check_797c8ad1598d_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_797c8ad1598d_46 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_797c8ad1598d_46 (e : Evidence) (c : Claim) :
    review check_797c8ad1598d_46 e c = .supported ↔ supported check_797c8ad1598d_46 e c :=
  supported_iff check_797c8ad1598d_46 e c
example : tests check_797c8ad1598d_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四十八条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_797c8ad1598d_48 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_797c8ad1598d_48 (e : Evidence) (c : Claim) :
    review check_797c8ad1598d_48 e c = .supported ↔ supported check_797c8ad1598d_48 e c :=
  supported_iff check_797c8ad1598d_48 e c
example : tests check_797c8ad1598d_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十三条（节选）　各级爱卫会可以根据工作需要聘请兼职爱国卫生督查员，
可选委托、授权及邀请
-/
def check_43baf589ed49_33 : Rule := ⟨"各级爱卫会", none, some "根据工作需要", .entrust, "聘请", "兼职爱国卫生督查员"⟩
theorem rule_43baf589ed49_33 (e : Evidence) (c : Claim) :
    review check_43baf589ed49_33 e c = .supported ↔ supported check_43baf589ed49_33 e c :=
  supported_iff check_43baf589ed49_33 e c
example : tests check_43baf589ed49_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第九条（节选）　鼓励开展政府主导下的区域水权交易，具备调水条件的不同区域之间，在用水总量控制指标和江河水量分配指标范围内可以进行市场化交易。
可选办理方式
-/
def check_106482520aac_9 : Rule := ⟨"鼓励开展政府主导下的区域水权交易，具备调水条件的不同区域之间，在用水总量控制指标和江河水量分配指标范围内", none, none, .method, "进行", "市场化交易"⟩
theorem rule_106482520aac_9 (e : Evidence) (c : Claim) :
    review check_106482520aac_9 e c = .supported ↔ supported check_106482520aac_9 e c :=
  supported_iff check_106482520aac_9 e c
example : tests check_106482520aac_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
