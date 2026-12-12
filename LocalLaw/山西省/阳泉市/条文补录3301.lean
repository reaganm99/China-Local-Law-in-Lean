import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十七条（节选）　违反本办法规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_28d1f0f418bf_37 : Rule := ⟨"违反本办法规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_28d1f0f418bf_37 (e : Evidence) :
    review check_28d1f0f418bf_37 e = .refer ↔ directs check_28d1f0f418bf_37 e :=
  refer_iff check_28d1f0f418bf_37 e
example : tests check_28d1f0f418bf_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十九条（节选）　违反本办法规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_853157b2be41_19 : Rule := ⟨"违反本办法规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_853157b2be41_19 (e : Evidence) :
    review check_853157b2be41_19 e = .refer ↔ directs check_853157b2be41_19 e :=
  refer_iff check_853157b2be41_19 e
example : tests check_853157b2be41_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f00cbfab531b_37 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f00cbfab531b_37 (e : Evidence) :
    review check_f00cbfab531b_37 e = .refer ↔ directs check_f00cbfab531b_37 e :=
  refer_iff check_f00cbfab531b_37 e
example : tests check_f00cbfab531b_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e7df511470a1_42 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e7df511470a1_42 (e : Evidence) :
    review check_e7df511470a1_42 e = .refer ↔ directs check_e7df511470a1_42 e :=
  refer_iff check_e7df511470a1_42 e
example : tests check_e7df511470a1_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第二十二条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_ae9c86965c4f_22 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有规定", .existing⟩
theorem rule_ae9c86965c4f_22 (e : Evidence) :
    review check_ae9c86965c4f_22 e = .refer ↔ directs check_ae9c86965c4f_22 e :=
  refer_iff check_ae9c86965c4f_22 e
example : tests check_ae9c86965c4f_22 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4a9ba984cbda_33 : Rule := ⟨"违反本条例规定，", "法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规", "已有规定", .existing⟩
theorem rule_4a9ba984cbda_33 (e : Evidence) :
    review check_4a9ba984cbda_33 e = .refer ↔ directs check_4a9ba984cbda_33 e :=
  refer_iff check_4a9ba984cbda_33 e
example : tests check_4a9ba984cbda_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十九条（节选）　违反本办法规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_682d85304e29_29 : Rule := ⟨"违反本办法规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_682d85304e29_29 (e : Evidence) :
    review check_682d85304e29_29 e = .refer ↔ directs check_682d85304e29_29 e :=
  refer_iff check_682d85304e29_29 e
example : tests check_682d85304e29_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第二十条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_206f65518703_20 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_206f65518703_20 (e : Evidence) :
    review check_206f65518703_20 e = .refer ↔ directs check_206f65518703_20 e :=
  refer_iff check_206f65518703_20 e
example : tests check_206f65518703_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_464a96bedbd1_53 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_464a96bedbd1_53 (e : Evidence) :
    review check_464a96bedbd1_53 e = .refer ↔ directs check_464a96bedbd1_53 e :=
  refer_iff check_464a96bedbd1_53 e
example : tests check_464a96bedbd1_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规、山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6d4f4192b9b5_37 : Rule := ⟨"违反本条例规定，", "法律、行政法规、山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6d4f4192b9b5_37 (e : Evidence) :
    review check_6d4f4192b9b5_37 e = .refer ↔ directs check_6d4f4192b9b5_37 e :=
  refer_iff check_6d4f4192b9b5_37 e
example : tests check_6d4f4192b9b5_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5b0652b90ba5_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有规定", .existing⟩
theorem rule_5b0652b90ba5_24 (e : Evidence) :
    review check_5b0652b90ba5_24 e = .refer ↔ directs check_5b0652b90ba5_24 e :=
  refer_iff check_5b0652b90ba5_24 e
example : tests check_5b0652b90ba5_24 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_c71f2b232db9_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规和山西省人民代表大会及其常务委员会制定的地方性法规", "已有规定", .existing⟩
theorem rule_c71f2b232db9_26 (e : Evidence) :
    review check_c71f2b232db9_26 e = .refer ↔ directs check_c71f2b232db9_26 e :=
  refer_iff check_c71f2b232db9_26 e
example : tests check_c71f2b232db9_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四十条（节选）　违反本条例规定，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_aaa2613985c0_40 : Rule := ⟨"违反本条例规定，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_aaa2613985c0_40 (e : Evidence) :
    review check_aaa2613985c0_40 e = .refer ↔ directs check_aaa2613985c0_40 e :=
  refer_iff check_aaa2613985c0_40 e
example : tests check_aaa2613985c0_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十五条（节选）　违反本规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f817f495db3f_15 : Rule := ⟨"违反本规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f817f495db3f_15 (e : Evidence) :
    review check_f817f495db3f_15 e = .refer ↔ directs check_f817f495db3f_15 e :=
  refer_iff check_f817f495db3f_15 e
example : tests check_f817f495db3f_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3fc70492ab2d_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3fc70492ab2d_24 (e : Evidence) :
    review check_3fc70492ab2d_24 e = .refer ↔ directs check_3fc70492ab2d_24 e :=
  refer_iff check_3fc70492ab2d_24 e
example : tests check_3fc70492ab2d_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
