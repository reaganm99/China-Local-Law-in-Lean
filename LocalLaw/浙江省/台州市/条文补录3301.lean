import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第二十条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_09e0775738ae_20 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_09e0775738ae_20 (e : Evidence) :
    review check_09e0775738ae_20 e = .refer ↔ directs check_09e0775738ae_20 e :=
  refer_iff check_09e0775738ae_20 e
example : tests check_09e0775738ae_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第二十二条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b7a5371a28f7_22 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b7a5371a28f7_22 (e : Evidence) :
    review check_b7a5371a28f7_22 e = .refer ↔ directs check_b7a5371a28f7_22 e :=
  refer_iff check_b7a5371a28f7_22 e
example : tests check_b7a5371a28f7_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_de02767fde9a_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_de02767fde9a_33 (e : Evidence) :
    review check_de02767fde9a_33 e = .refer ↔ directs check_de02767fde9a_33 e :=
  refer_iff check_de02767fde9a_33 e
example : tests check_de02767fde9a_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十九条（节选）　国家和省对城市更新中新增建筑容积率计算有规定的，从其规定。
已有规定转致核对
-/
def check_4464008d9449_29 : Rule := ⟨"", "国家和省对城市更新中新增建筑容积率计算", "有规定", .existing⟩
theorem rule_4464008d9449_29 (e : Evidence) :
    review check_4464008d9449_29 e = .refer ↔ directs check_4464008d9449_29 e :=
  refer_iff check_4464008d9449_29 e
example : tests check_4464008d9449_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4464008d9449_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4464008d9449_35 (e : Evidence) :
    review check_4464008d9449_35 e = .refer ↔ directs check_4464008d9449_35 e :=
  refer_iff check_4464008d9449_35 e
example : tests check_4464008d9449_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b709531ec42e_48 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b709531ec42e_48 (e : Evidence) :
    review check_b709531ec42e_48 e = .refer ↔ directs check_b709531ec42e_48 e :=
  refer_iff check_b709531ec42e_48 e
example : tests check_b709531ec42e_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bc11b548a2a2_41 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bc11b548a2a2_41 (e : Evidence) :
    review check_bc11b548a2a2_41 e = .refer ↔ directs check_bc11b548a2a2_41 e :=
  refer_iff check_bc11b548a2a2_41 e
example : tests check_bc11b548a2a2_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_173307afd12c_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_173307afd12c_43 (e : Evidence) :
    review check_173307afd12c_43 e = .refer ↔ directs check_173307afd12c_43 e :=
  refer_iff check_173307afd12c_43 e
example : tests check_173307afd12c_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第十五条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f51160a49b48_15 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f51160a49b48_15 (e : Evidence) :
    review check_f51160a49b48_15 e = .refer ↔ directs check_f51160a49b48_15 e :=
  refer_iff check_f51160a49b48_15 e
example : tests check_f51160a49b48_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ac19a48ff19b_31 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ac19a48ff19b_31 (e : Evidence) :
    review check_ac19a48ff19b_31 e = .refer ↔ directs check_ac19a48ff19b_31 e :=
  refer_iff check_ac19a48ff19b_31 e
example : tests check_ac19a48ff19b_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十五条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_938631de3541_25 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_938631de3541_25 (e : Evidence) :
    review check_938631de3541_25 e = .refer ↔ directs check_938631de3541_25 e :=
  refer_iff check_938631de3541_25 e
example : tests check_938631de3541_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a6797460486_53 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2a6797460486_53 (e : Evidence) :
    review check_2a6797460486_53 e = .refer ↔ directs check_2a6797460486_53 e :=
  refer_iff check_2a6797460486_53 e
example : tests check_2a6797460486_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十三条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1893699d781c_23 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1893699d781c_23 (e : Evidence) :
    review check_1893699d781c_23 e = .refer ↔ directs check_1893699d781c_23 e :=
  refer_iff check_1893699d781c_23 e
example : tests check_1893699d781c_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_898bf84f1a66_27 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_898bf84f1a66_27 (e : Evidence) :
    review check_898bf84f1a66_27 e = .refer ↔ directs check_898bf84f1a66_27 e :=
  refer_iff check_898bf84f1a66_27 e
example : tests check_898bf84f1a66_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
