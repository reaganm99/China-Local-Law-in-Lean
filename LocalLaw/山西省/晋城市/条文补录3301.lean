import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_63739f6a5d7f_57 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_63739f6a5d7f_57 (e : Evidence) :
    review check_63739f6a5d7f_57 e = .refer ↔ directs check_63739f6a5d7f_57 e :=
  refer_iff check_63739f6a5d7f_57 e
example : tests check_63739f6a5d7f_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f22978287496_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f22978287496_39 (e : Evidence) :
    review check_f22978287496_39 e = .refer ↔ directs check_f22978287496_39 e :=
  refer_iff check_f22978287496_39 e
example : tests check_f22978287496_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5800c291cb21_48 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5800c291cb21_48 (e : Evidence) :
    review check_5800c291cb21_48 e = .refer ↔ directs check_5800c291cb21_48 e :=
  refer_iff check_5800c291cb21_48 e
example : tests check_5800c291cb21_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2d6f0502d85c_33 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2d6f0502d85c_33 (e : Evidence) :
    review check_2d6f0502d85c_33 e = .refer ↔ directs check_2d6f0502d85c_33 e :=
  refer_iff check_2d6f0502d85c_33 e
example : tests check_2d6f0502d85c_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9391715c42a3_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9391715c42a3_23 (e : Evidence) :
    review check_9391715c42a3_23 e = .refer ↔ directs check_9391715c42a3_23 e :=
  refer_iff check_9391715c42a3_23 e
example : tests check_9391715c42a3_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_75f9b2eea2da_40 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_75f9b2eea2da_40 (e : Evidence) :
    review check_75f9b2eea2da_40 e = .refer ↔ directs check_75f9b2eea2da_40 e :=
  refer_iff check_75f9b2eea2da_40 e
example : tests check_75f9b2eea2da_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二条（节选）　法律、行政法规、本省人民代表大会及其常务委员会制定的地方性法规对风景名胜区、自然保护区范围内的村庄以及历史文化名村另有规定的，从其规定。
另有规定转致核对
-/
def check_f1fafba5e8d3_2 : Rule := ⟨"", "法律、行政法规、本省人民代表大会及其常务委员会制定的地方性法规对风景名胜区、自然保护区范围内的村庄以及历史文化名村", "另有规定", .alternative⟩
theorem rule_f1fafba5e8d3_2 (e : Evidence) :
    review check_f1fafba5e8d3_2 e = .refer ↔ directs check_f1fafba5e8d3_2 e :=
  refer_iff check_f1fafba5e8d3_2 e
example : tests check_f1fafba5e8d3_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f1fafba5e8d3_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f1fafba5e8d3_35 (e : Evidence) :
    review check_f1fafba5e8d3_35 e = .refer ↔ directs check_f1fafba5e8d3_35 e :=
  refer_iff check_f1fafba5e8d3_35 e
example : tests check_f1fafba5e8d3_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_597826c4111f_50 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_597826c4111f_50 (e : Evidence) :
    review check_597826c4111f_50 e = .refer ↔ directs check_597826c4111f_50 e :=
  refer_iff check_597826c4111f_50 e
example : tests check_597826c4111f_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第二十五条（节选）　对违反本条例规定的行为，法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_018d9e7c0ba6_25 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_018d9e7c0ba6_25 (e : Evidence) :
    review check_018d9e7c0ba6_25 e = .refer ↔ directs check_018d9e7c0ba6_25 e :=
  refer_iff check_018d9e7c0ba6_25 e
example : tests check_018d9e7c0ba6_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2b42f313ba9f_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2b42f313ba9f_23 (e : Evidence) :
    review check_2b42f313ba9f_23 e = .refer ↔ directs check_2b42f313ba9f_23 e :=
  refer_iff check_2b42f313ba9f_23 e
example : tests check_2b42f313ba9f_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c1de956f4ed7_56 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c1de956f4ed7_56 (e : Evidence) :
    review check_c1de956f4ed7_56 e = .refer ↔ directs check_c1de956f4ed7_56 e :=
  refer_iff check_c1de956f4ed7_56 e
example : tests check_c1de956f4ed7_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f9da8cd4ec11_51 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f9da8cd4ec11_51 (e : Evidence) :
    review check_f9da8cd4ec11_51 e = .refer ↔ directs check_f9da8cd4ec11_51 e :=
  refer_iff check_f9da8cd4ec11_51 e
example : tests check_f9da8cd4ec11_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_148d9875ddd9_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_148d9875ddd9_39 (e : Evidence) :
    review check_148d9875ddd9_39 e = .refer ↔ directs check_148d9875ddd9_39 e :=
  refer_iff check_148d9875ddd9_39 e
example : tests check_148d9875ddd9_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_902c95b2f951_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_902c95b2f951_35 (e : Evidence) :
    review check_902c95b2f951_35 e = .refer ↔ directs check_902c95b2f951_35 e :=
  refer_iff check_902c95b2f951_35 e
example : tests check_902c95b2f951_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
