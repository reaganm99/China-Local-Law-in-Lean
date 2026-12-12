import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第十二条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_5da7cfe53458_12 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_5da7cfe53458_12 (e : Evidence) :
    review check_5da7cfe53458_12 e = .refer ↔ directs check_5da7cfe53458_12 e :=
  refer_iff check_5da7cfe53458_12 e
example : tests check_5da7cfe53458_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_20af533136c1_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_20af533136c1_30 (e : Evidence) :
    review check_20af533136c1_30 e = .refer ↔ directs check_20af533136c1_30 e :=
  refer_iff check_20af533136c1_30 e
example : tests check_20af533136c1_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十三条（节选）　违反本办法，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d49ce57f65e5_33 : Rule := ⟨"违反本办法，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_d49ce57f65e5_33 (e : Evidence) :
    review check_d49ce57f65e5_33 e = .refer ↔ directs check_d49ce57f65e5_33 e :=
  refer_iff check_d49ce57f65e5_33 e
example : tests check_d49ce57f65e5_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第十七条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a5a2842ebe55_17 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a5a2842ebe55_17 (e : Evidence) :
    review check_a5a2842ebe55_17 e = .refer ↔ directs check_a5a2842ebe55_17 e :=
  refer_iff check_a5a2842ebe55_17 e
example : tests check_a5a2842ebe55_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第二十条（节选）　对违反本条例规定的行为，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e4ea228da7ef_20 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e4ea228da7ef_20 (e : Evidence) :
    review check_e4ea228da7ef_20 e = .refer ↔ directs check_e4ea228da7ef_20 e :=
  refer_iff check_e4ea228da7ef_20 e
example : tests check_e4ea228da7ef_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0896c1ab7523_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0896c1ab7523_27 (e : Evidence) :
    review check_0896c1ab7523_27 e = .refer ↔ directs check_0896c1ab7523_27 e :=
  refer_iff check_0896c1ab7523_27 e
example : tests check_0896c1ab7523_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d04c33921bfa_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d04c33921bfa_23 (e : Evidence) :
    review check_d04c33921bfa_23 e = .refer ↔ directs check_d04c33921bfa_23 e :=
  refer_iff check_d04c33921bfa_23 e
example : tests check_d04c33921bfa_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f236c8fc8fb0_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f236c8fc8fb0_24 (e : Evidence) :
    review check_f236c8fc8fb0_24 e = .refer ↔ directs check_f236c8fc8fb0_24 e :=
  refer_iff check_f236c8fc8fb0_24 e
example : tests check_f236c8fc8fb0_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_731e89f3927c_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_731e89f3927c_26 (e : Evidence) :
    review check_731e89f3927c_26 e = .refer ↔ directs check_731e89f3927c_26 e :=
  refer_iff check_731e89f3927c_26 e
example : tests check_731e89f3927c_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第二十二条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_91f42dcfaf89_22 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_91f42dcfaf89_22 (e : Evidence) :
    review check_91f42dcfaf89_22 e = .refer ↔ directs check_91f42dcfaf89_22 e :=
  refer_iff check_91f42dcfaf89_22 e
example : tests check_91f42dcfaf89_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d2a646298fb4_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d2a646298fb4_30 (e : Evidence) :
    review check_d2a646298fb4_30 e = .refer ↔ directs check_d2a646298fb4_30 e :=
  refer_iff check_d2a646298fb4_30 e
example : tests check_d2a646298fb4_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第四十五条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_06d3b005f081_45 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_06d3b005f081_45 (e : Evidence) :
    review check_06d3b005f081_45 e = .refer ↔ directs check_06d3b005f081_45 e :=
  refer_iff check_06d3b005f081_45 e
example : tests check_06d3b005f081_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4e761cd0c6ec_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4e761cd0c6ec_23 (e : Evidence) :
    review check_4e761cd0c6ec_23 e = .refer ↔ directs check_4e761cd0c6ec_23 e :=
  refer_iff check_4e761cd0c6ec_23 e
example : tests check_4e761cd0c6ec_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_66cb47dcb11d_32 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_66cb47dcb11d_32 (e : Evidence) :
    review check_66cb47dcb11d_32 e = .refer ↔ directs check_66cb47dcb11d_32 e :=
  refer_iff check_66cb47dcb11d_32 e
example : tests check_66cb47dcb11d_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
