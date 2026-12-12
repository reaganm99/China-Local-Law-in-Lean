import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议提出的地方性法规案，可以交由市人民代表大会有关的专门委员会或者常务委员会有关的工作机构负责起草或者组织起草。
可选委托、授权及邀请
-/
def check_30daabc5cd8f_13 : Rule := ⟨"市人民代表大会常务委员会主任会议提出的地方性法规案，", none, none, .entrust, "交由", "市人民代表大会有关的专门委员会或者常务委员会有关的工作机构负责起草或者组织起草"⟩
theorem rule_30daabc5cd8f_13 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_13 e c = .supported ↔ supported check_30daabc5cd8f_13 e c :=
  supported_iff check_30daabc5cd8f_13 e c
example : tests check_30daabc5cd8f_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_30daabc5cd8f_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_30daabc5cd8f_21 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_21 e c = .supported ↔ supported check_30daabc5cd8f_21 e c :=
  supported_iff check_30daabc5cd8f_21 e c
example : tests check_30daabc5cd8f_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_30daabc5cd8f_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_30daabc5cd8f_25 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_25 e c = .supported ↔ supported check_30daabc5cd8f_25 e c :=
  supported_iff check_30daabc5cd8f_25 e c
example : tests check_30daabc5cd8f_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_30daabc5cd8f_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_30daabc5cd8f_27 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_27 e c = .supported ↔ supported check_30daabc5cd8f_27 e c :=
  supported_iff check_30daabc5cd8f_27 e c
example : tests check_30daabc5cd8f_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_30daabc5cd8f_34 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_30daabc5cd8f_34 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_34 e c = .supported ↔ supported check_30daabc5cd8f_34 e c :=
  supported_iff check_30daabc5cd8f_34 e c
example : tests check_30daabc5cd8f_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以组织对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_30daabc5cd8f_45 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构", none, none, .organization, "组织", "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_30daabc5cd8f_45 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_45 e c = .supported ↔ supported check_30daabc5cd8f_45 e c :=
  supported_iff check_30daabc5cd8f_45 e c
example : tests check_30daabc5cd8f_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_30daabc5cd8f_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_30daabc5cd8f_50 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_50 e c = .supported ↔ supported check_30daabc5cd8f_50 e c :=
  supported_iff check_30daabc5cd8f_50 e c
example : tests check_30daabc5cd8f_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
