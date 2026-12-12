import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十八条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bee3c3390662_18 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bee3c3390662_18 (e : Evidence) :
    review check_bee3c3390662_18 e = .refer ↔ directs check_bee3c3390662_18 e :=
  refer_iff check_bee3c3390662_18 e
example : tests check_bee3c3390662_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0515e26b9ec8_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0515e26b9ec8_29 (e : Evidence) :
    review check_0515e26b9ec8_29 e = .refer ↔ directs check_0515e26b9ec8_29 e :=
  refer_iff check_0515e26b9ec8_29 e
example : tests check_0515e26b9ec8_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f11c667e11e8_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f11c667e11e8_35 (e : Evidence) :
    review check_f11c667e11e8_35 e = .refer ↔ directs check_f11c667e11e8_35 e :=
  refer_iff check_f11c667e11e8_35 e
example : tests check_f11c667e11e8_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会通过的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_866070201625_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会通过的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_866070201625_27 (e : Evidence) :
    review check_866070201625_27 e = .refer ↔ directs check_866070201625_27 e :=
  refer_iff check_866070201625_27 e
example : tests check_866070201625_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_d9b4fb1db304_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "有法律责任规定", .liability⟩
theorem rule_d9b4fb1db304_24 (e : Evidence) :
    review check_d9b4fb1db304_24 e = .refer ↔ directs check_d9b4fb1db304_24 e :=
  refer_iff check_d9b4fb1db304_24 e
example : tests check_d9b4fb1db304_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第二十二条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会通过的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fab9b548bbe1_22 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会通过的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_fab9b548bbe1_22 (e : Evidence) :
    review check_fab9b548bbe1_22 e = .refer ↔ directs check_fab9b548bbe1_22 e :=
  refer_iff check_fab9b548bbe1_22 e
example : tests check_fab9b548bbe1_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_f3155e3327e6_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_f3155e3327e6_7 (e : Evidence) :
    review check_f3155e3327e6_7 e = .refer ↔ directs check_f3155e3327e6_7 e :=
  refer_iff check_f3155e3327e6_7 e
example : tests check_f3155e3327e6_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_68e3f826fcbd_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_68e3f826fcbd_36 (e : Evidence) :
    review check_68e3f826fcbd_36 e = .refer ↔ directs check_68e3f826fcbd_36 e :=
  refer_iff check_68e3f826fcbd_36 e
example : tests check_68e3f826fcbd_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二条（节选）　法律、法规对红色文化遗址中的文物、英雄烈士纪念设施保护和利用已有规定的，从其规定。
已有规定转致核对
-/
def check_833689853cc3_2 : Rule := ⟨"", "法律、法规对红色文化遗址中的文物、英雄烈士纪念设施保护和利用", "已有规定", .existing⟩
theorem rule_833689853cc3_2 (e : Evidence) :
    review check_833689853cc3_2 e = .refer ↔ directs check_833689853cc3_2 e :=
  refer_iff check_833689853cc3_2 e
example : tests check_833689853cc3_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_833689853cc3_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_833689853cc3_31 (e : Evidence) :
    review check_833689853cc3_31 e = .refer ↔ directs check_833689853cc3_31 e :=
  refer_iff check_833689853cc3_31 e
example : tests check_833689853cc3_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_57375bba726f_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_57375bba726f_24 (e : Evidence) :
    review check_57375bba726f_24 e = .refer ↔ directs check_57375bba726f_24 e :=
  refer_iff check_57375bba726f_24 e
example : tests check_57375bba726f_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8ae9c336785c_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8ae9c336785c_28 (e : Evidence) :
    review check_8ae9c336785c_28 e = .refer ↔ directs check_8ae9c336785c_28 e :=
  refer_iff check_8ae9c336785c_28 e
example : tests check_8ae9c336785c_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_57b87593fd10_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_57b87593fd10_35 (e : Evidence) :
    review check_57b87593fd10_35 e = .refer ↔ directs check_57b87593fd10_35 e :=
  refer_iff check_57b87593fd10_35 e
example : tests check_57b87593fd10_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第二十条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f015a54d8ddb_20 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f015a54d8ddb_20 (e : Evidence) :
    review check_f015a54d8ddb_20 e = .refer ↔ directs check_f015a54d8ddb_20 e :=
  refer_iff check_f015a54d8ddb_20 e
example : tests check_f015a54d8ddb_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9dc24a9dc065_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9dc24a9dc065_28 (e : Evidence) :
    review check_9dc24a9dc065_28 e = .refer ↔ directs check_9dc24a9dc065_28 e :=
  refer_iff check_9dc24a9dc065_28 e
example : tests check_9dc24a9dc065_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3bd5ade0056f_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3bd5ade0056f_23 (e : Evidence) :
    review check_3bd5ade0056f_23 e = .refer ↔ directs check_3bd5ade0056f_23 e :=
  refer_iff check_3bd5ade0056f_23 e
example : tests check_3bd5ade0056f_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8d97717d95e4_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8d97717d95e4_36 (e : Evidence) :
    review check_8d97717d95e4_36 e = .refer ↔ directs check_8d97717d95e4_36 e :=
  refer_iff check_8d97717d95e4_36 e
example : tests check_8d97717d95e4_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第十二条（节选）　违反本规定，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e9fe932e6b89_12 : Rule := ⟨"违反本规定，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_e9fe932e6b89_12 (e : Evidence) :
    review check_e9fe932e6b89_12 e = .refer ↔ directs check_e9fe932e6b89_12 e :=
  refer_iff check_e9fe932e6b89_12 e
example : tests check_e9fe932e6b89_12 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a0f77e9bab36_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a0f77e9bab36_27 (e : Evidence) :
    review check_a0f77e9bab36_27 e = .refer ↔ directs check_a0f77e9bab36_27 e :=
  refer_iff check_a0f77e9bab36_27 e
example : tests check_a0f77e9bab36_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
