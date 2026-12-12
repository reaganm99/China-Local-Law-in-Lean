import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十七条（节选）　专门委员会和常务委员会办事工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a86f31bf00d7_27 : Rule := ⟨"专门委员会和常务委员会办事工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_a86f31bf00d7_27 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_27 e c = .supported ↔ supported check_a86f31bf00d7_27 e c :=
  supported_iff check_a86f31bf00d7_27 e c
example : tests check_a86f31bf00d7_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a86f31bf00d7_31 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a86f31bf00d7_31 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_31 e c = .supported ↔ supported check_a86f31bf00d7_31 e c :=
  supported_iff check_a86f31bf00d7_31 e c
example : tests check_a86f31bf00d7_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a86f31bf00d7_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a86f31bf00d7_33 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_33 e c = .supported ↔ supported check_a86f31bf00d7_33 e c :=
  supported_iff check_a86f31bf00d7_33 e c
example : tests check_a86f31bf00d7_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a86f31bf00d7_48 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a86f31bf00d7_48 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_48 e c = .supported ↔ supported check_a86f31bf00d7_48 e c :=
  supported_iff check_a86f31bf00d7_48 e c
example : tests check_a86f31bf00d7_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第五十条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a86f31bf00d7_50 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a86f31bf00d7_50 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_50 e c = .supported ↔ supported check_a86f31bf00d7_50 e c :=
  supported_iff check_a86f31bf00d7_50 e c
example : tests check_a86f31bf00d7_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十三条（节选）　地方性法规实施满一年的，常务委员会可以根据需要开展执法检查，
可选组织及规划
-/
def check_a86f31bf00d7_63 : Rule := ⟨"地方性法规实施满一年的，常务委员会", none, some "根据需要", .organization, "开展", "执法检查"⟩
theorem rule_a86f31bf00d7_63 (e : Evidence) (c : Claim) :
    review check_a86f31bf00d7_63 e c = .supported ↔ supported check_a86f31bf00d7_63 e c :=
  supported_iff check_a86f31bf00d7_63 e c
example : tests check_a86f31bf00d7_63 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十一条（节选）　市、县级人民政府根据集中式饮用水水源保护区的开采年限、水质状况或者用水需求变化等情况，可以提出调整集中式饮用水水源保护区范围的方案，
可选申请及提议
-/
def check_6d672fd32cbf_11 : Rule := ⟨"市、县级人民政府根据集中式饮用水水源保护区的开采年限、水质状况或者用水需求变化等情况，", none, none, .request, "提出", "调整集中式饮用水水源保护区范围的方案"⟩
theorem rule_6d672fd32cbf_11 (e : Evidence) (c : Claim) :
    review check_6d672fd32cbf_11 e c = .supported ↔ supported check_6d672fd32cbf_11 e c :=
  supported_iff check_6d672fd32cbf_11 e c
example : tests check_6d672fd32cbf_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
