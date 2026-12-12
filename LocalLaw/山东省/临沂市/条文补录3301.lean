import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_40881c0ebe39_43 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_40881c0ebe39_43 (e : Evidence) :
    review check_40881c0ebe39_43 e = .refer ↔ directs check_40881c0ebe39_43 e :=
  refer_iff check_40881c0ebe39_43 e
example : tests check_40881c0ebe39_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_48a761f06ac4_38 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_48a761f06ac4_38 (e : Evidence) :
    review check_48a761f06ac4_38 e = .refer ↔ directs check_48a761f06ac4_38 e :=
  refer_iff check_48a761f06ac4_38 e
example : tests check_48a761f06ac4_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_a2182ab675fe_55 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_a2182ab675fe_55 (e : Evidence) :
    review check_a2182ab675fe_55 e = .refer ↔ directs check_a2182ab675fe_55 e :=
  refer_iff check_a2182ab675fe_55 e
example : tests check_a2182ab675fe_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_dfa819ccc36d_68 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_dfa819ccc36d_68 (e : Evidence) :
    review check_dfa819ccc36d_68 e = .refer ↔ directs check_dfa819ccc36d_68 e :=
  refer_iff check_dfa819ccc36d_68 e
example : tests check_dfa819ccc36d_68 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_d85671a16a8c_57 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_d85671a16a8c_57 (e : Evidence) :
    review check_d85671a16a8c_57 e = .refer ↔ directs check_d85671a16a8c_57 e :=
  refer_iff check_d85671a16a8c_57 e
example : tests check_d85671a16a8c_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_0321c164980a_42 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0321c164980a_42 (e : Evidence) :
    review check_0321c164980a_42 e = .refer ↔ directs check_0321c164980a_42 e :=
  refer_iff check_0321c164980a_42 e
example : tests check_0321c164980a_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_e9af02c37e22_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_e9af02c37e22_40 (e : Evidence) :
    review check_e9af02c37e22_40 e = .refer ↔ directs check_e9af02c37e22_40 e :=
  refer_iff check_e9af02c37e22_40 e
example : tests check_e9af02c37e22_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_73eaa93fea6d_44 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_73eaa93fea6d_44 (e : Evidence) :
    review check_73eaa93fea6d_44 e = .refer ↔ directs check_73eaa93fea6d_44 e :=
  refer_iff check_73eaa93fea6d_44 e
example : tests check_73eaa93fea6d_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_ac1a5c626e46_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_ac1a5c626e46_37 (e : Evidence) :
    review check_ac1a5c626e46_37 e = .refer ↔ directs check_ac1a5c626e46_37 e :=
  refer_iff check_ac1a5c626e46_37 e
example : tests check_ac1a5c626e46_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_8f262eb76525_49 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_8f262eb76525_49 (e : Evidence) :
    review check_8f262eb76525_49 e = .refer ↔ directs check_8f262eb76525_49 e :=
  refer_iff check_8f262eb76525_49 e
example : tests check_8f262eb76525_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_43f16a4da418_59 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_43f16a4da418_59 (e : Evidence) :
    review check_43f16a4da418_59 e = .refer ↔ directs check_43f16a4da418_59 e :=
  refer_iff check_43f16a4da418_59 e
example : tests check_43f16a4da418_59 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_211ac0401dbe_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_211ac0401dbe_39 (e : Evidence) :
    review check_211ac0401dbe_39 e = .refer ↔ directs check_211ac0401dbe_39 e :=
  refer_iff check_211ac0401dbe_39 e
example : tests check_211ac0401dbe_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_24b216551924_30 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_24b216551924_30 (e : Evidence) :
    review check_24b216551924_30 e = .refer ↔ directs check_24b216551924_30 e :=
  refer_iff check_24b216551924_30 e
example : tests check_24b216551924_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
