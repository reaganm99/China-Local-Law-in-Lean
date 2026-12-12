import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十六条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_6a4070e826e5_16 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_6a4070e826e5_16 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_16 e c = .supported ↔ supported check_6a4070e826e5_16 e c :=
  supported_iff check_6a4070e826e5_16 e c
example : tests check_6a4070e826e5_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十七条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6a4070e826e5_17 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_6a4070e826e5_17 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_17 e c = .supported ↔ supported check_6a4070e826e5_17 e c :=
  supported_iff check_6a4070e826e5_17 e c
example : tests check_6a4070e826e5_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6a4070e826e5_22 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6a4070e826e5_22 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_22 e c = .supported ↔ supported check_6a4070e826e5_22 e c :=
  supported_iff check_6a4070e826e5_22 e c
example : tests check_6a4070e826e5_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6a4070e826e5_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6a4070e826e5_24 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_24 e c = .supported ↔ supported check_6a4070e826e5_24 e c :=
  supported_iff check_6a4070e826e5_24 e c
example : tests check_6a4070e826e5_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第二十九条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_6a4070e826e5_29 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_6a4070e826e5_29 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_29 e c = .supported ↔ supported check_6a4070e826e5_29 e c :=
  supported_iff check_6a4070e826e5_29 e c
example : tests check_6a4070e826e5_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_6a4070e826e5_44 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_6a4070e826e5_44 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_44 e c = .supported ↔ supported check_6a4070e826e5_44 e c :=
  supported_iff check_6a4070e826e5_44 e c
example : tests check_6a4070e826e5_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6a4070e826e5_45 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6a4070e826e5_45 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_45 e c = .supported ↔ supported check_6a4070e826e5_45 e c :=
  supported_iff check_6a4070e826e5_45 e c
example : tests check_6a4070e826e5_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十四条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_10f051256158_14 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_10f051256158_14 (e : Evidence) (c : Claim) :
    review check_10f051256158_14 e c = .supported ↔ supported check_10f051256158_14 e c :=
  supported_iff check_10f051256158_14 e c
example : tests check_10f051256158_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十二条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_10f051256158_22 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_10f051256158_22 (e : Evidence) (c : Claim) :
    review check_10f051256158_22 e c = .supported ↔ supported check_10f051256158_22 e c :=
  supported_iff check_10f051256158_22 e c
example : tests check_10f051256158_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十二条（节选）　秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_4644d65bf309_22 : Rule := ⟨"秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_4644d65bf309_22 (e : Evidence) (c : Claim) :
    review check_4644d65bf309_22 e c = .supported ↔ supported check_4644d65bf309_22 e c :=
  supported_iff check_4644d65bf309_22 e c
example : tests check_4644d65bf309_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十二条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_4644d65bf309_32 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_4644d65bf309_32 (e : Evidence) (c : Claim) :
    review check_4644d65bf309_32 e c = .supported ↔ supported check_4644d65bf309_32 e c :=
  supported_iff check_4644d65bf309_32 e c
example : tests check_4644d65bf309_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十七条（节选）　市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_4644d65bf309_37 : Rule := ⟨"市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_4644d65bf309_37 (e : Evidence) (c : Claim) :
    review check_4644d65bf309_37 e c = .supported ↔ supported check_4644d65bf309_37 e c :=
  supported_iff check_4644d65bf309_37 e c
example : tests check_4644d65bf309_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
