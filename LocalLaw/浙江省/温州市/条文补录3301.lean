import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_997e8192ec38_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_997e8192ec38_29 (e : Evidence) :
    review check_997e8192ec38_29 e = .refer ↔ directs check_997e8192ec38_29 e :=
  refer_iff check_997e8192ec38_29 e
example : tests check_997e8192ec38_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ef31bf28e3d3_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ef31bf28e3d3_23 (e : Evidence) :
    review check_ef31bf28e3d3_23 e = .refer ↔ directs check_ef31bf28e3d3_23 e :=
  refer_iff check_ef31bf28e3d3_23 e
example : tests check_ef31bf28e3d3_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a77f55251856_24 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a77f55251856_24 (e : Evidence) :
    review check_a77f55251856_24 e = .refer ↔ directs check_a77f55251856_24 e :=
  refer_iff check_a77f55251856_24 e
example : tests check_a77f55251856_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bbae76bc49ab_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bbae76bc49ab_40 (e : Evidence) :
    review check_bbae76bc49ab_40 e = .refer ↔ directs check_bbae76bc49ab_40 e :=
  refer_iff check_bbae76bc49ab_40 e
example : tests check_bbae76bc49ab_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dc034aa30139_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_dc034aa30139_37 (e : Evidence) :
    review check_dc034aa30139_37 e = .refer ↔ directs check_dc034aa30139_37 e :=
  refer_iff check_dc034aa30139_37 e
example : tests check_dc034aa30139_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第二条（节选）　法律、法规对饮用水水源保护、湿地保护、风景名胜区保护、森林保护、水资源利用管理、渔业管理等另有规定的，从其规定。
另有规定转致核对
-/
def check_081b90d7483a_2 : Rule := ⟨"", "法律、法规对饮用水水源保护、湿地保护、风景名胜区保护、森林保护、水资源利用管理、渔业管理等", "另有规定", .alternative⟩
theorem rule_081b90d7483a_2 (e : Evidence) :
    review check_081b90d7483a_2 e = .refer ↔ directs check_081b90d7483a_2 e :=
  refer_iff check_081b90d7483a_2 e
example : tests check_081b90d7483a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_081b90d7483a_22 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_081b90d7483a_22 (e : Evidence) :
    review check_081b90d7483a_22 e = .refer ↔ directs check_081b90d7483a_22 e :=
  refer_iff check_081b90d7483a_22 e
example : tests check_081b90d7483a_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b8aa228f2dde_20 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b8aa228f2dde_20 (e : Evidence) :
    review check_b8aa228f2dde_20 e = .refer ↔ directs check_b8aa228f2dde_20 e :=
  refer_iff check_b8aa228f2dde_20 e
example : tests check_b8aa228f2dde_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a02c5e47175c_62 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a02c5e47175c_62 (e : Evidence) :
    review check_a02c5e47175c_62 e = .refer ↔ directs check_a02c5e47175c_62 e :=
  refer_iff check_a02c5e47175c_62 e
example : tests check_a02c5e47175c_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0c1985eb45d7_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0c1985eb45d7_35 (e : Evidence) :
    review check_0c1985eb45d7_35 e = .refer ↔ directs check_0c1985eb45d7_35 e :=
  refer_iff check_0c1985eb45d7_35 e
example : tests check_0c1985eb45d7_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ab14418ded0d_18 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ab14418ded0d_18 (e : Evidence) :
    review check_ab14418ded0d_18 e = .refer ↔ directs check_ab14418ded0d_18 e :=
  refer_iff check_ab14418ded0d_18 e
example : tests check_ab14418ded0d_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第十二条（节选）　法律、行政法规、省的地方性法规对政府采购电梯有不同规定的，从其规定。
已有规定转致核对
-/
def check_66a98cf0ce13_12 : Rule := ⟨"", "法律、行政法规、省的地方性法规对政府采购电梯", "有不同规定", .existing⟩
theorem rule_66a98cf0ce13_12 (e : Evidence) :
    review check_66a98cf0ce13_12 e = .refer ↔ directs check_66a98cf0ce13_12 e :=
  refer_iff check_66a98cf0ce13_12 e
example : tests check_66a98cf0ce13_12 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_66a98cf0ce13_24 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_66a98cf0ce13_24 (e : Evidence) :
    review check_66a98cf0ce13_24 e = .refer ↔ directs check_66a98cf0ce13_24 e :=
  refer_iff check_66a98cf0ce13_24 e
example : tests check_66a98cf0ce13_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c206b574bfef_45 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c206b574bfef_45 (e : Evidence) :
    review check_c206b574bfef_45 e = .refer ↔ directs check_c206b574bfef_45 e :=
  refer_iff check_c206b574bfef_45 e
example : tests check_c206b574bfef_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
