import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第二十二条（节选）　违反本办法规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b331c9de7f92_22 : Rule := ⟨"违反本办法规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b331c9de7f92_22 (e : Evidence) :
    review check_b331c9de7f92_22 e = .refer ↔ directs check_b331c9de7f92_22 e :=
  refer_iff check_b331c9de7f92_22 e
example : tests check_b331c9de7f92_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d2161f2e7789_48 : Rule := ⟨"违反本条例规定，", "法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d2161f2e7789_48 (e : Evidence) :
    review check_d2161f2e7789_48 e = .refer ↔ directs check_d2161f2e7789_48 e :=
  refer_iff check_d2161f2e7789_48 e
example : tests check_d2161f2e7789_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十四条（节选）　违反本办法规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_78ea5423b7fe_24 : Rule := ⟨"违反本办法规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_78ea5423b7fe_24 (e : Evidence) :
    review check_78ea5423b7fe_24 e = .refer ↔ directs check_78ea5423b7fe_24 e :=
  refer_iff check_78ea5423b7fe_24 e
example : tests check_78ea5423b7fe_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第十四条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0cf21354c052_14 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0cf21354c052_14 (e : Evidence) :
    review check_0cf21354c052_14 e = .refer ↔ directs check_0cf21354c052_14 e :=
  refer_iff check_0cf21354c052_14 e
example : tests check_0cf21354c052_14 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_35e55a0b33be_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_35e55a0b33be_26 (e : Evidence) :
    review check_35e55a0b33be_26 e = .refer ↔ directs check_35e55a0b33be_26 e :=
  refer_iff check_35e55a0b33be_26 e
example : tests check_35e55a0b33be_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c74753939a5b_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c74753939a5b_35 (e : Evidence) :
    review check_c74753939a5b_35 e = .refer ↔ directs check_c74753939a5b_35 e :=
  refer_iff check_c74753939a5b_35 e
example : tests check_c74753939a5b_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fd6de7a768f1_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_fd6de7a768f1_30 (e : Evidence) :
    review check_fd6de7a768f1_30 e = .refer ↔ directs check_fd6de7a768f1_30 e :=
  refer_iff check_fd6de7a768f1_30 e
example : tests check_fd6de7a768f1_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第六十一条（节选）　违反本条例规定，法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d442be7e0010_61 : Rule := ⟨"违反本条例规定，", "法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d442be7e0010_61 (e : Evidence) :
    review check_d442be7e0010_61 e = .refer ↔ directs check_d442be7e0010_61 e :=
  refer_iff check_d442be7e0010_61 e
example : tests check_d442be7e0010_61 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十三条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f2d790909ac1_43 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f2d790909ac1_43 (e : Evidence) :
    review check_f2d790909ac1_43 e = .refer ↔ directs check_f2d790909ac1_43 e :=
  refer_iff check_f2d790909ac1_43 e
example : tests check_f2d790909ac1_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_ba257292c685_45 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已经规定法律责任", .liability⟩
theorem rule_ba257292c685_45 (e : Evidence) :
    review check_ba257292c685_45 e = .refer ↔ directs check_ba257292c685_45 e :=
  refer_iff check_ba257292c685_45 e
example : tests check_ba257292c685_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0653bb47e2a6_47 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0653bb47e2a6_47 (e : Evidence) :
    review check_0653bb47e2a6_47 e = .refer ↔ directs check_0653bb47e2a6_47 e :=
  refer_iff check_0653bb47e2a6_47 e
example : tests check_0653bb47e2a6_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b2dfcd624314_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b2dfcd624314_36 (e : Evidence) :
    review check_b2dfcd624314_36 e = .refer ↔ directs check_b2dfcd624314_36 e :=
  refer_iff check_b2dfcd624314_36 e
example : tests check_b2dfcd624314_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第十二条（节选）　违反本规定，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3aa56ace5c8f_12 : Rule := ⟨"违反本规定，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_3aa56ace5c8f_12 (e : Evidence) :
    review check_3aa56ace5c8f_12 e = .refer ↔ directs check_3aa56ace5c8f_12 e :=
  refer_iff check_3aa56ace5c8f_12 e
example : tests check_3aa56ace5c8f_12 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_91d93685b12e_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_91d93685b12e_28 (e : Evidence) :
    review check_91d93685b12e_28 e = .refer ↔ directs check_91d93685b12e_28 e :=
  refer_iff check_91d93685b12e_28 e
example : tests check_91d93685b12e_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十八条（节选）　违反本条例规定的行为，有关法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_95c4083e6d74_38 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已规定法律责任", .liability⟩
theorem rule_95c4083e6d74_38 (e : Evidence) :
    review check_95c4083e6d74_38 e = .refer ↔ directs check_95c4083e6d74_38 e :=
  refer_iff check_95c4083e6d74_38 e
example : tests check_95c4083e6d74_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
