import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第十九条（节选）　承担文明行为促进工作职责的有关部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_2555d66fe92e_19 : Rule := ⟨"承担文明行为促进工作职责的有关部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_2555d66fe92e_19 (e : Evidence) (c : Claim) :
    review check_2555d66fe92e_19 e c = .supported ↔ supported check_2555d66fe92e_19 e c :=
  supported_iff check_2555d66fe92e_19 e c
example : tests check_2555d66fe92e_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_918c4982f5e0_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_918c4982f5e0_19 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_19 e c = .supported ↔ supported check_918c4982f5e0_19 e c :=
  supported_iff check_918c4982f5e0_19 e c
example : tests check_918c4982f5e0_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_918c4982f5e0_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_918c4982f5e0_24 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_24 e c = .supported ↔ supported check_918c4982f5e0_24 e c :=
  supported_iff check_918c4982f5e0_24 e c
example : tests check_918c4982f5e0_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_918c4982f5e0_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_918c4982f5e0_26 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_26 e c = .supported ↔ supported check_918c4982f5e0_26 e c :=
  supported_iff check_918c4982f5e0_26 e c
example : tests check_918c4982f5e0_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十三条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_918c4982f5e0_33 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_918c4982f5e0_33 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_33 e c = .supported ↔ supported check_918c4982f5e0_33 e c :=
  supported_iff check_918c4982f5e0_33 e c
example : tests check_918c4982f5e0_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四十五条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_918c4982f5e0_45 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_918c4982f5e0_45 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_45 e c = .supported ↔ supported check_918c4982f5e0_45 e c :=
  supported_iff check_918c4982f5e0_45 e c
example : tests check_918c4982f5e0_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_918c4982f5e0_47 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_918c4982f5e0_47 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_47 e c = .supported ↔ supported check_918c4982f5e0_47 e c :=
  supported_iff check_918c4982f5e0_47 e c
example : tests check_918c4982f5e0_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，可以开展立法协商，
可选组织及规划
-/
def check_918c4982f5e0_64 : Rule := ⟨"市人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_918c4982f5e0_64 (e : Evidence) (c : Claim) :
    review check_918c4982f5e0_64 e c = .supported ↔ supported check_918c4982f5e0_64 e c :=
  supported_iff check_918c4982f5e0_64 e c
example : tests check_918c4982f5e0_64 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
