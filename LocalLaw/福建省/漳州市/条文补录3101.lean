import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a97c2fdcdf8b_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a97c2fdcdf8b_25 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_25 e c = .supported ↔ supported check_a97c2fdcdf8b_25 e c :=
  supported_iff check_a97c2fdcdf8b_25 e c
example : tests check_a97c2fdcdf8b_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a97c2fdcdf8b_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a97c2fdcdf8b_27 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_27 e c = .supported ↔ supported check_a97c2fdcdf8b_27 e c :=
  supported_iff check_a97c2fdcdf8b_27 e c
example : tests check_a97c2fdcdf8b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十四条（节选）　根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a97c2fdcdf8b_34 : Rule := ⟨"根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a97c2fdcdf8b_34 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_34 e c = .supported ↔ supported check_a97c2fdcdf8b_34 e c :=
  supported_iff check_a97c2fdcdf8b_34 e c
example : tests check_a97c2fdcdf8b_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十四条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_a97c2fdcdf8b_44 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_a97c2fdcdf8b_44 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_44 e c = .supported ↔ supported check_a97c2fdcdf8b_44 e c :=
  supported_iff check_a97c2fdcdf8b_44 e c
example : tests check_a97c2fdcdf8b_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十五条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a97c2fdcdf8b_45 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a97c2fdcdf8b_45 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_45 e c = .supported ↔ supported check_a97c2fdcdf8b_45 e c :=
  supported_iff check_a97c2fdcdf8b_45 e c
example : tests check_a97c2fdcdf8b_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a97c2fdcdf8b_46 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a97c2fdcdf8b_46 (e : Evidence) (c : Claim) :
    review check_a97c2fdcdf8b_46 e c = .supported ↔ supported check_a97c2fdcdf8b_46 e c :=
  supported_iff check_a97c2fdcdf8b_46 e c
example : tests check_a97c2fdcdf8b_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第二十六条（节选）　对污染农用地土壤，破坏生态环境，损害社会公共利益的行为，检察机关或者符合条件的组织可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_14f6752e9731_26 : Rule := ⟨"对污染农用地土壤，破坏生态环境，损害社会公共利益的行为，检察机关或者符合条件的组织", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_14f6752e9731_26 (e : Evidence) (c : Claim) :
    review check_14f6752e9731_26 e c = .supported ↔ supported check_14f6752e9731_26 e c :=
  supported_iff check_14f6752e9731_26 e c
example : tests check_14f6752e9731_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
