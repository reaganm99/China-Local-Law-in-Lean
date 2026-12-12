import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_94b268257578_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_94b268257578_5 (e : Evidence) :
    review check_94b268257578_5 e = .refer ↔ directs check_94b268257578_5 e :=
  refer_iff check_94b268257578_5 e
example : tests check_94b268257578_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_da7643d3e17b_47 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_da7643d3e17b_47 (e : Evidence) :
    review check_da7643d3e17b_47 e = .refer ↔ directs check_da7643d3e17b_47 e :=
  refer_iff check_da7643d3e17b_47 e
example : tests check_da7643d3e17b_47 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_eda5b6702c72_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_eda5b6702c72_31 (e : Evidence) :
    review check_eda5b6702c72_31 e = .refer ↔ directs check_eda5b6702c72_31 e :=
  refer_iff check_eda5b6702c72_31 e
example : tests check_eda5b6702c72_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_755d4a1cd18f_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_755d4a1cd18f_31 (e : Evidence) :
    review check_755d4a1cd18f_31 e = .refer ↔ directs check_755d4a1cd18f_31 e :=
  refer_iff check_755d4a1cd18f_31 e
example : tests check_755d4a1cd18f_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十四条（节选）　法律、法规对专项规划编制和审批另有规定的，从其规定。
另有规定转致核对
-/
def check_1e8de67a4b4a_14 : Rule := ⟨"", "法律、法规对专项规划编制和审批", "另有规定", .alternative⟩
theorem rule_1e8de67a4b4a_14 (e : Evidence) :
    review check_1e8de67a4b4a_14 e = .refer ↔ directs check_1e8de67a4b4a_14 e :=
  refer_iff check_1e8de67a4b4a_14 e
example : tests check_1e8de67a4b4a_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十七条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_43dd72750018_57 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_43dd72750018_57 (e : Evidence) :
    review check_43dd72750018_57 e = .refer ↔ directs check_43dd72750018_57 e :=
  refer_iff check_43dd72750018_57 e
example : tests check_43dd72750018_57 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_8876d6ab3c17_46 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_8876d6ab3c17_46 (e : Evidence) :
    review check_8876d6ab3c17_46 e = .refer ↔ directs check_8876d6ab3c17_46 e :=
  refer_iff check_8876d6ab3c17_46 e
example : tests check_8876d6ab3c17_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f8042fac423a_34 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f8042fac423a_34 (e : Evidence) :
    review check_f8042fac423a_34 e = .refer ↔ directs check_f8042fac423a_34 e :=
  refer_iff check_f8042fac423a_34 e
example : tests check_f8042fac423a_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第三十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_20238084f8b0_30 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_20238084f8b0_30 (e : Evidence) :
    review check_20238084f8b0_30 e = .refer ↔ directs check_20238084f8b0_30 e :=
  refer_iff check_20238084f8b0_30 e
example : tests check_20238084f8b0_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第三十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f565945dc484_30 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f565945dc484_30 (e : Evidence) :
    review check_f565945dc484_30 e = .refer ↔ directs check_f565945dc484_30 e :=
  refer_iff check_f565945dc484_30 e
example : tests check_f565945dc484_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十五条（节选）　驾驶电动自行车上道路行驶，违反本条例有关道路通行规定，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_7637e0731276_25 : Rule := ⟨"驾驶电动自行车上道路行驶，违反本条例有关道路通行规定，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_7637e0731276_25 (e : Evidence) :
    review check_7637e0731276_25 e = .refer ↔ directs check_7637e0731276_25 e :=
  refer_iff check_7637e0731276_25 e
example : tests check_7637e0731276_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_0e4efea901d2_29 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_0e4efea901d2_29 (e : Evidence) :
    review check_0e4efea901d2_29 e = .refer ↔ directs check_0e4efea901d2_29 e :=
  refer_iff check_0e4efea901d2_29 e
example : tests check_0e4efea901d2_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第二十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_7a7881f19f3e_28 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_7a7881f19f3e_28 (e : Evidence) :
    review check_7a7881f19f3e_28 e = .refer ↔ directs check_7a7881f19f3e_28 e :=
  refer_iff check_7a7881f19f3e_28 e
example : tests check_7a7881f19f3e_28 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
