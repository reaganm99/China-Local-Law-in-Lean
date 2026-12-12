import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十九条（节选）　自治区人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用其制定的地方性法规的部分规定。
可选决策程序
-/
def check_a43a4efdddf9_19 : Rule := ⟨"自治区人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用其制定的地方性法规的部分规定"⟩
theorem rule_a43a4efdddf9_19 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_19 e c = .supported ↔ supported check_a43a4efdddf9_19 e c :=
  supported_iff check_a43a4efdddf9_19 e c
example : tests check_a43a4efdddf9_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治区人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a43a4efdddf9_23 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治区人民代表大会代表参加"⟩
theorem rule_a43a4efdddf9_23 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_23 e c = .supported ↔ supported check_a43a4efdddf9_23 e c :=
  supported_iff check_a43a4efdddf9_23 e c
example : tests check_a43a4efdddf9_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a43a4efdddf9_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a43a4efdddf9_28 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_28 e c = .supported ↔ supported check_a43a4efdddf9_28 e c :=
  supported_iff check_a43a4efdddf9_28 e c
example : tests check_a43a4efdddf9_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十四条（节选）　列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a43a4efdddf9_44 : Rule := ⟨"列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a43a4efdddf9_44 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_44 e c = .supported ↔ supported check_a43a4efdddf9_44 e c :=
  supported_iff check_a43a4efdddf9_44 e c
example : tests check_a43a4efdddf9_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十五条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_a43a4efdddf9_45 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_a43a4efdddf9_45 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_45 e c = .supported ↔ supported check_a43a4efdddf9_45 e c :=
  supported_iff check_a43a4efdddf9_45 e c
example : tests check_a43a4efdddf9_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十六条（节选）　对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a43a4efdddf9_46 : Rule := ⟨"对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a43a4efdddf9_46 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_46 e c = .supported ↔ supported check_a43a4efdddf9_46 e c :=
  supported_iff check_a43a4efdddf9_46 e c
example : tests check_a43a4efdddf9_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十九条（节选）　自治区人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_f8fbae7d799a_29 : Rule := ⟨"自治区人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_f8fbae7d799a_29 (e : Evidence) (c : Claim) :
    review check_f8fbae7d799a_29 e c = .supported ↔ supported check_f8fbae7d799a_29 e c :=
  supported_iff check_f8fbae7d799a_29 e c
example : tests check_f8fbae7d799a_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十条（节选）　处理具有民事权利义务内容的矛盾纠纷时，经双方当事人同意，可以委托相关调解组织调解。
可选委托、授权及邀请
-/
def check_ddd6bba47abd_30 : Rule := ⟨"处理具有民事权利义务内容的矛盾纠纷时，经双方当事人同意，", some "经双方当事人同意", none, .entrust, "委托", "相关调解组织调解"⟩
theorem rule_ddd6bba47abd_30 (e : Evidence) (c : Claim) :
    review check_ddd6bba47abd_30 e c = .supported ↔ supported check_ddd6bba47abd_30 e c :=
  supported_iff check_ddd6bba47abd_30 e c
example : tests check_ddd6bba47abd_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十二条（节选）　行政复议机关办理行政复议案件，可以进行调解，
可选办理方式
-/
def check_ddd6bba47abd_32 : Rule := ⟨"行政复议机关办理行政复议案件，", none, none, .method, "进行", "调解"⟩
theorem rule_ddd6bba47abd_32 (e : Evidence) (c : Claim) :
    review check_ddd6bba47abd_32 e c = .supported ↔ supported check_ddd6bba47abd_32 e c :=
  supported_iff check_ddd6bba47abd_32 e c
example : tests check_ddd6bba47abd_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十四条（节选）　对已经立案的民商事案件，经当事人同意，可以依法进行调解，
可选办理方式
-/
def check_ddd6bba47abd_34 : Rule := ⟨"对已经立案的民商事案件，经当事人同意，", some "经当事人同意", some "依法", .method, "进行", "调解"⟩
theorem rule_ddd6bba47abd_34 (e : Evidence) (c : Claim) :
    review check_ddd6bba47abd_34 e c = .supported ↔ supported check_ddd6bba47abd_34 e c :=
  supported_iff check_ddd6bba47abd_34 e c
example : tests check_ddd6bba47abd_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
