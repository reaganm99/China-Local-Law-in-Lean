import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_fa2edce6597d_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_fa2edce6597d_3 (e : Evidence) :
    review check_fa2edce6597d_3 e = .refer ↔ directs check_fa2edce6597d_3 e :=
  refer_iff check_fa2edce6597d_3 e
example : tests check_fa2edce6597d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_9f9e3262f5df_45 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_9f9e3262f5df_45 (e : Evidence) :
    review check_9f9e3262f5df_45 e = .refer ↔ directs check_9f9e3262f5df_45 e :=
  refer_iff check_9f9e3262f5df_45 e
example : tests check_9f9e3262f5df_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第三十三条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_9c8f83b0b965_33 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_9c8f83b0b965_33 (e : Evidence) :
    review check_9c8f83b0b965_33 e = .refer ↔ directs check_9c8f83b0b965_33 e :=
  refer_iff check_9c8f83b0b965_33 e
example : tests check_9c8f83b0b965_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c530c4d65959_20 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c530c4d65959_20 (e : Evidence) :
    review check_c530c4d65959_20 e = .refer ↔ directs check_c530c4d65959_20 e :=
  refer_iff check_c530c4d65959_20 e
example : tests check_c530c4d65959_20 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二十三条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_2700e951775a_23 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_2700e951775a_23 (e : Evidence) :
    review check_2700e951775a_23 e = .refer ↔ directs check_2700e951775a_23 e :=
  refer_iff check_2700e951775a_23 e
example : tests check_2700e951775a_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第四十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_df40b98d88bb_46 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_df40b98d88bb_46 (e : Evidence) :
    review check_df40b98d88bb_46 e = .refer ↔ directs check_df40b98d88bb_46 e :=
  refer_iff check_df40b98d88bb_46 e
example : tests check_df40b98d88bb_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三十五条（节选）　违反本条例，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_33408a3b4faf_35 : Rule := ⟨"违反本条例，", "法律法规", "已有规定", .existing⟩
theorem rule_33408a3b4faf_35 (e : Evidence) :
    review check_33408a3b4faf_35 e = .refer ↔ directs check_33408a3b4faf_35 e :=
  refer_iff check_33408a3b4faf_35 e
example : tests check_33408a3b4faf_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第二十二条（节选）　违反本条例规定，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_8fa10b9555eb_22 : Rule := ⟨"违反本条例规定，", "法律法规", "有规定", .existing⟩
theorem rule_8fa10b9555eb_22 (e : Evidence) :
    review check_8fa10b9555eb_22 e = .refer ↔ directs check_8fa10b9555eb_22 e :=
  refer_iff check_8fa10b9555eb_22 e
example : tests check_8fa10b9555eb_22 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第三十一条（节选）　违反本条例规定，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_daadd49ada24_31 : Rule := ⟨"违反本条例规定，", "法律法规", "有规定", .existing⟩
theorem rule_daadd49ada24_31 (e : Evidence) :
    review check_daadd49ada24_31 e = .refer ↔ directs check_daadd49ada24_31 e :=
  refer_iff check_daadd49ada24_31 e
example : tests check_daadd49ada24_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_fb02ac69ccf7_32 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_fb02ac69ccf7_32 (e : Evidence) :
    review check_fb02ac69ccf7_32 e = .refer ↔ directs check_fb02ac69ccf7_32 e :=
  refer_iff check_fb02ac69ccf7_32 e
example : tests check_fb02ac69ccf7_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第二十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_36ecfb962fd3_20 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_36ecfb962fd3_20 (e : Evidence) :
    review check_36ecfb962fd3_20 e = .refer ↔ directs check_36ecfb962fd3_20 e :=
  refer_iff check_36ecfb962fd3_20 e
example : tests check_36ecfb962fd3_20 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
