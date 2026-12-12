import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二十四条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f2245953167f_24 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f2245953167f_24 (e : Evidence) :
    review check_f2245953167f_24 e = .refer ↔ directs check_f2245953167f_24 e :=
  refer_iff check_f2245953167f_24 e
example : tests check_f2245953167f_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d94837381a7b_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d94837381a7b_43 (e : Evidence) :
    review check_d94837381a7b_43 e = .refer ↔ directs check_d94837381a7b_43 e :=
  refer_iff check_d94837381a7b_43 e
example : tests check_d94837381a7b_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二条（节选）　法律、法规对名人文化资源中文物、档案、非物质文化遗产、英雄烈士纪念设施、历史建筑等的保护利用已有规定的，从其规定。
已有规定转致核对
-/
def check_2a953d9968cd_2 : Rule := ⟨"", "法律、法规对名人文化资源中文物、档案、非物质文化遗产、英雄烈士纪念设施、历史建筑等的保护利用", "已有规定", .existing⟩
theorem rule_2a953d9968cd_2 (e : Evidence) :
    review check_2a953d9968cd_2 e = .refer ↔ directs check_2a953d9968cd_2 e :=
  refer_iff check_2a953d9968cd_2 e
example : tests check_2a953d9968cd_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1cd8e404c84f_45 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1cd8e404c84f_45 (e : Evidence) :
    review check_1cd8e404c84f_45 e = .refer ↔ directs check_1cd8e404c84f_45 e :=
  refer_iff check_1cd8e404c84f_45 e
example : tests check_1cd8e404c84f_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_94a8a79196ed_32 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_94a8a79196ed_32 (e : Evidence) :
    review check_94a8a79196ed_32 e = .refer ↔ directs check_94a8a79196ed_32 e :=
  refer_iff check_94a8a79196ed_32 e
example : tests check_94a8a79196ed_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_635aa00eeb3c_26 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_635aa00eeb3c_26 (e : Evidence) :
    review check_635aa00eeb3c_26 e = .refer ↔ directs check_635aa00eeb3c_26 e :=
  refer_iff check_635aa00eeb3c_26 e
example : tests check_635aa00eeb3c_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_289913d1a614_36 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_289913d1a614_36 (e : Evidence) :
    review check_289913d1a614_36 e = .refer ↔ directs check_289913d1a614_36 e :=
  refer_iff check_289913d1a614_36 e
example : tests check_289913d1a614_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第二十八条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a1d6f6b3aecc_28 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a1d6f6b3aecc_28 (e : Evidence) :
    review check_a1d6f6b3aecc_28 e = .refer ↔ directs check_a1d6f6b3aecc_28 e :=
  refer_iff check_a1d6f6b3aecc_28 e
example : tests check_a1d6f6b3aecc_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_77715e9478cf_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_77715e9478cf_34 (e : Evidence) :
    review check_77715e9478cf_34 e = .refer ↔ directs check_77715e9478cf_34 e :=
  refer_iff check_77715e9478cf_34 e
example : tests check_77715e9478cf_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二条（节选）　法律法规对自然保护区、风景名胜区等范围内的村庄和历史文化名村的保护利用另有规定的，从其规定。
另有规定转致核对
-/
def check_bdb1d17e94fa_2 : Rule := ⟨"", "法律法规对自然保护区、风景名胜区等范围内的村庄和历史文化名村的保护利用", "另有规定", .alternative⟩
theorem rule_bdb1d17e94fa_2 (e : Evidence) :
    review check_bdb1d17e94fa_2 e = .refer ↔ directs check_bdb1d17e94fa_2 e :=
  refer_iff check_bdb1d17e94fa_2 e
example : tests check_bdb1d17e94fa_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bdb1d17e94fa_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bdb1d17e94fa_37 (e : Evidence) :
    review check_bdb1d17e94fa_37 e = .refer ↔ directs check_bdb1d17e94fa_37 e :=
  refer_iff check_bdb1d17e94fa_37 e
example : tests check_bdb1d17e94fa_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_28af1bb4ab61_32 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_28af1bb4ab61_32 (e : Evidence) :
    review check_28af1bb4ab61_32 e = .refer ↔ directs check_28af1bb4ab61_32 e :=
  refer_iff check_28af1bb4ab61_32 e
example : tests check_28af1bb4ab61_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4f57cfc90048_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4f57cfc90048_29 (e : Evidence) :
    review check_4f57cfc90048_29 e = .refer ↔ directs check_4f57cfc90048_29 e :=
  refer_iff check_4f57cfc90048_29 e
example : tests check_4f57cfc90048_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c234ef54cf3c_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c234ef54cf3c_52 (e : Evidence) :
    review check_c234ef54cf3c_52 e = .refer ↔ directs check_c234ef54cf3c_52 e :=
  refer_iff check_c234ef54cf3c_52 e
example : tests check_c234ef54cf3c_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第十九条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_34aa106691ef_19 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_34aa106691ef_19 (e : Evidence) :
    review check_34aa106691ef_19 e = .refer ↔ directs check_34aa106691ef_19 e :=
  refer_iff check_34aa106691ef_19 e
example : tests check_34aa106691ef_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_da67583dbcee_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_da67583dbcee_29 (e : Evidence) :
    review check_da67583dbcee_29 e = .refer ↔ directs check_da67583dbcee_29 e :=
  refer_iff check_da67583dbcee_29 e
example : tests check_da67583dbcee_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6d4f9e0783da_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6d4f9e0783da_29 (e : Evidence) :
    review check_6d4f9e0783da_29 e = .refer ↔ directs check_6d4f9e0783da_29 e :=
  refer_iff check_6d4f9e0783da_29 e
example : tests check_6d4f9e0783da_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
