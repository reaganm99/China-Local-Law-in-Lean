import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第二十一条（节选）　违反本条例的其他行为，有关法律、法规有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_7613adcc27f1_21 : Rule := ⟨"违反本条例的其他行为，", "有关法律、法规", "有行政处罚规定", .penalty⟩
theorem rule_7613adcc27f1_21 (e : Evidence) :
    review check_7613adcc27f1_21 e = .refer ↔ directs check_7613adcc27f1_21 e :=
  refer_iff check_7613adcc27f1_21 e
example : tests check_7613adcc27f1_21 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_4fa823215d34_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_4fa823215d34_3 (e : Evidence) :
    review check_4fa823215d34_3 e = .refer ↔ directs check_4fa823215d34_3 e :=
  refer_iff check_4fa823215d34_3 e
example : tests check_4fa823215d34_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第三十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_98cb4917326c_33 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_98cb4917326c_33 (e : Evidence) :
    review check_98cb4917326c_33 e = .refer ↔ directs check_98cb4917326c_33 e :=
  refer_iff check_98cb4917326c_33 e
example : tests check_98cb4917326c_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第三十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c79171b821f6_33 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c79171b821f6_33 (e : Evidence) :
    review check_c79171b821f6_33 e = .refer ↔ directs check_c79171b821f6_33 e :=
  refer_iff check_c79171b821f6_33 e
example : tests check_c79171b821f6_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_67eb48eeb82e_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_67eb48eeb82e_35 (e : Evidence) :
    review check_67eb48eeb82e_35 e = .refer ↔ directs check_67eb48eeb82e_35 e :=
  refer_iff check_67eb48eeb82e_35 e
example : tests check_67eb48eeb82e_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第四十六条（节选）　违反本条例的其他破坏、污染水环境的行为，法律、法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_2abe3c5e78cf_46 : Rule := ⟨"违反本条例的其他破坏、污染水环境的行为，", "法律、法规", "已有行政处罚规定", .penalty⟩
theorem rule_2abe3c5e78cf_46 (e : Evidence) :
    review check_2abe3c5e78cf_46 e = .refer ↔ directs check_2abe3c5e78cf_46 e :=
  refer_iff check_2abe3c5e78cf_46 e
example : tests check_2abe3c5e78cf_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_bc82e1c760da_29 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_bc82e1c760da_29 (e : Evidence) :
    review check_bc82e1c760da_29 e = .refer ↔ directs check_bc82e1c760da_29 e :=
  refer_iff check_bc82e1c760da_29 e
example : tests check_bc82e1c760da_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十六条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_21b60e3b6c96_36 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_21b60e3b6c96_36 (e : Evidence) :
    review check_21b60e3b6c96_36 e = .refer ↔ directs check_21b60e3b6c96_36 e :=
  refer_iff check_21b60e3b6c96_36 e
example : tests check_21b60e3b6c96_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第十八条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_af7edc5a3775_18 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_af7edc5a3775_18 (e : Evidence) :
    review check_af7edc5a3775_18 e = .refer ↔ directs check_af7edc5a3775_18 e :=
  refer_iff check_af7edc5a3775_18 e
example : tests check_af7edc5a3775_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
