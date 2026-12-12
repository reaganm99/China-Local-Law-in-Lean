import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_937947e8bcaf_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_937947e8bcaf_26 (e : Evidence) :
    review check_937947e8bcaf_26 e = .refer ↔ directs check_937947e8bcaf_26 e :=
  refer_iff check_937947e8bcaf_26 e
example : tests check_937947e8bcaf_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9fe9c63433b4_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9fe9c63433b4_23 (e : Evidence) :
    review check_9fe9c63433b4_23 e = .refer ↔ directs check_9fe9c63433b4_23 e :=
  refer_iff check_9fe9c63433b4_23 e
example : tests check_9fe9c63433b4_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_704841aea4cf_53 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_704841aea4cf_53 (e : Evidence) :
    review check_704841aea4cf_53 e = .refer ↔ directs check_704841aea4cf_53 e :=
  refer_iff check_704841aea4cf_53 e
example : tests check_704841aea4cf_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c0ab153d938a_33 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c0ab153d938a_33 (e : Evidence) :
    review check_c0ab153d938a_33 e = .refer ↔ directs check_c0ab153d938a_33 e :=
  refer_iff check_c0ab153d938a_33 e
example : tests check_c0ab153d938a_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b1187f136563_32 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b1187f136563_32 (e : Evidence) :
    review check_b1187f136563_32 e = .refer ↔ directs check_b1187f136563_32 e :=
  refer_iff check_b1187f136563_32 e
example : tests check_b1187f136563_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_a7dab256e405_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "有法律责任规定", .liability⟩
theorem rule_a7dab256e405_30 (e : Evidence) :
    review check_a7dab256e405_30 e = .refer ↔ directs check_a7dab256e405_30 e :=
  refer_iff check_a7dab256e405_30 e
example : tests check_a7dab256e405_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_c3575f281dbf_29 : Rule := ⟨"违反本条例规定，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_c3575f281dbf_29 (e : Evidence) :
    review check_c3575f281dbf_29 e = .refer ↔ directs check_c3575f281dbf_29 e :=
  refer_iff check_c3575f281dbf_29 e
example : tests check_c3575f281dbf_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_100b8614b602_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_100b8614b602_30 (e : Evidence) :
    review check_100b8614b602_30 e = .refer ↔ directs check_100b8614b602_30 e :=
  refer_iff check_100b8614b602_30 e
example : tests check_100b8614b602_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第四十三条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bc072e6bf9dd_43 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bc072e6bf9dd_43 (e : Evidence) :
    review check_bc072e6bf9dd_43 e = .refer ↔ directs check_bc072e6bf9dd_43 e :=
  refer_iff check_bc072e6bf9dd_43 e
example : tests check_bc072e6bf9dd_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十七条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5b4100ec8d2b_27 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5b4100ec8d2b_27 (e : Evidence) :
    review check_5b4100ec8d2b_27 e = .refer ↔ directs check_5b4100ec8d2b_27 e :=
  refer_iff check_5b4100ec8d2b_27 e
example : tests check_5b4100ec8d2b_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第十六条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5dbc1ac5490f_16 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5dbc1ac5490f_16 (e : Evidence) :
    review check_5dbc1ac5490f_16 e = .refer ↔ directs check_5dbc1ac5490f_16 e :=
  refer_iff check_5dbc1ac5490f_16 e
example : tests check_5dbc1ac5490f_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d1f860fe7ac5_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d1f860fe7ac5_26 (e : Evidence) :
    review check_d1f860fe7ac5_26 e = .refer ↔ directs check_d1f860fe7ac5_26 e :=
  refer_iff check_d1f860fe7ac5_26 e
example : tests check_d1f860fe7ac5_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c433522ff25f_37 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c433522ff25f_37 (e : Evidence) :
    review check_c433522ff25f_37 e = .refer ↔ directs check_c433522ff25f_37 e :=
  refer_iff check_c433522ff25f_37 e
example : tests check_c433522ff25f_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_18b4a453138b_38 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_18b4a453138b_38 (e : Evidence) :
    review check_18b4a453138b_38 e = .refer ↔ directs check_18b4a453138b_38 e :=
  refer_iff check_18b4a453138b_38 e
example : tests check_18b4a453138b_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_a5576143d476_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "有法律责任规定", .liability⟩
theorem rule_a5576143d476_34 (e : Evidence) :
    review check_a5576143d476_34 e = .refer ↔ directs check_a5576143d476_34 e :=
  refer_iff check_a5576143d476_34 e
example : tests check_a5576143d476_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第二十六条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b33ce7ed29b7_26 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_b33ce7ed29b7_26 (e : Evidence) :
    review check_b33ce7ed29b7_26 e = .refer ↔ directs check_b33ce7ed29b7_26 e :=
  refer_iff check_b33ce7ed29b7_26 e
example : tests check_b33ce7ed29b7_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二十五条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f835dac31e6c_25 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f835dac31e6c_25 (e : Evidence) :
    review check_f835dac31e6c_25 e = .refer ↔ directs check_f835dac31e6c_25 e :=
  refer_iff check_f835dac31e6c_25 e
example : tests check_f835dac31e6c_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十九条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8d38ffc76a67_19 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8d38ffc76a67_19 (e : Evidence) :
    review check_8d38ffc76a67_19 e = .refer ↔ directs check_8d38ffc76a67_19 e :=
  refer_iff check_8d38ffc76a67_19 e
example : tests check_8d38ffc76a67_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a3c4bd92e616_48 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a3c4bd92e616_48 (e : Evidence) :
    review check_a3c4bd92e616_48 e = .refer ↔ directs check_a3c4bd92e616_48 e :=
  refer_iff check_a3c4bd92e616_48 e
example : tests check_a3c4bd92e616_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
