import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第二十一条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a749ce24d6e2_21 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a749ce24d6e2_21 (e : Evidence) :
    review check_a749ce24d6e2_21 e = .refer ↔ directs check_a749ce24d6e2_21 e :=
  refer_iff check_a749ce24d6e2_21 e
example : tests check_a749ce24d6e2_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_726f3aaf580b_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_726f3aaf580b_23 (e : Evidence) :
    review check_726f3aaf580b_23 e = .refer ↔ directs check_726f3aaf580b_23 e :=
  refer_iff check_726f3aaf580b_23 e
example : tests check_726f3aaf580b_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_77e73790b1e4_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_77e73790b1e4_30 (e : Evidence) :
    review check_77e73790b1e4_30 e = .refer ↔ directs check_77e73790b1e4_30 e :=
  refer_iff check_77e73790b1e4_30 e
example : tests check_77e73790b1e4_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_43854c23a3e5_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_43854c23a3e5_23 (e : Evidence) :
    review check_43854c23a3e5_23 e = .refer ↔ directs check_43854c23a3e5_23 e :=
  refer_iff check_43854c23a3e5_23 e
example : tests check_43854c23a3e5_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dd9d1d476297_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_dd9d1d476297_29 (e : Evidence) :
    review check_dd9d1d476297_29 e = .refer ↔ directs check_dd9d1d476297_29 e :=
  refer_iff check_dd9d1d476297_29 e
example : tests check_dd9d1d476297_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bbe16b5affee_26 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bbe16b5affee_26 (e : Evidence) :
    review check_bbe16b5affee_26 e = .refer ↔ directs check_bbe16b5affee_26 e :=
  refer_iff check_bbe16b5affee_26 e
example : tests check_bbe16b5affee_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b9a31a5a3abc_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b9a31a5a3abc_39 (e : Evidence) :
    review check_b9a31a5a3abc_39 e = .refer ↔ directs check_b9a31a5a3abc_39 e :=
  refer_iff check_b9a31a5a3abc_39 e
example : tests check_b9a31a5a3abc_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_84180c84804b_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_84180c84804b_24 (e : Evidence) :
    review check_84180c84804b_24 e = .refer ↔ directs check_84180c84804b_24 e :=
  refer_iff check_84180c84804b_24 e
example : tests check_84180c84804b_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十五条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7661bf7ace8c_25 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_7661bf7ace8c_25 (e : Evidence) :
    review check_7661bf7ace8c_25 e = .refer ↔ directs check_7661bf7ace8c_25 e :=
  refer_iff check_7661bf7ace8c_25 e
example : tests check_7661bf7ace8c_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b2f38f12b7e2_33 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b2f38f12b7e2_33 (e : Evidence) :
    review check_b2f38f12b7e2_33 e = .refer ↔ directs check_b2f38f12b7e2_33 e :=
  refer_iff check_b2f38f12b7e2_33 e
example : tests check_b2f38f12b7e2_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f2c6e0804ee0_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f2c6e0804ee0_24 (e : Evidence) :
    review check_f2c6e0804ee0_24 e = .refer ↔ directs check_f2c6e0804ee0_24 e :=
  refer_iff check_f2c6e0804ee0_24 e
example : tests check_f2c6e0804ee0_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
