import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第七十条（节选）　法律、行政法规对乡村振兴促进工作另有规定的，从其规定。
另有规定转致核对
-/
def check_2774f6746c99_70 : Rule := ⟨"", "法律、行政法规对乡村振兴促进工作", "另有规定", .alternative⟩
theorem rule_2774f6746c99_70 (e : Evidence) :
    review check_2774f6746c99_70 e = .refer ↔ directs check_2774f6746c99_70 e :=
  refer_iff check_2774f6746c99_70 e
example : tests check_2774f6746c99_70 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四十九条（节选）　法律、行政法规对科技成果转化另有规定的，从其规定。
另有规定转致核对
-/
def check_e2406d99cb28_49 : Rule := ⟨"", "法律、行政法规对科技成果转化", "另有规定", .alternative⟩
theorem rule_e2406d99cb28_49 (e : Evidence) :
    review check_e2406d99cb28_49 e = .refer ↔ directs check_e2406d99cb28_49 e :=
  refer_iff check_e2406d99cb28_49 e
example : tests check_e2406d99cb28_49 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十九条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_342de8a767b8_19 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_342de8a767b8_19 (e : Evidence) :
    review check_342de8a767b8_19 e = .refer ↔ directs check_342de8a767b8_19 e :=
  refer_iff check_342de8a767b8_19 e
example : tests check_342de8a767b8_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二条（节选）　法律、行政法规对反家庭暴力另有规定的，从其规定。
另有规定转致核对
-/
def check_b1f945b5241f_2 : Rule := ⟨"", "法律、行政法规对反家庭暴力", "另有规定", .alternative⟩
theorem rule_b1f945b5241f_2 (e : Evidence) :
    review check_b1f945b5241f_2 e = .refer ↔ directs check_b1f945b5241f_2 e :=
  refer_iff check_b1f945b5241f_2 e
example : tests check_b1f945b5241f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第二十一条（节选）　法律、法规对委托人委托司法鉴定另有规定的，从其规定。
另有规定转致核对
-/
def check_a7757cac9279_21 : Rule := ⟨"", "法律、法规对委托人委托司法鉴定", "另有规定", .alternative⟩
theorem rule_a7757cac9279_21 (e : Evidence) :
    review check_a7757cac9279_21 e = .refer ↔ directs check_a7757cac9279_21 e :=
  refer_iff check_a7757cac9279_21 e
example : tests check_a7757cac9279_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十三条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_bfd7338bf585_13 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_bfd7338bf585_13 (e : Evidence) :
    review check_bfd7338bf585_13 e = .refer ↔ directs check_bfd7338bf585_13 e :=
  refer_iff check_bfd7338bf585_13 e
example : tests check_bfd7338bf585_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十九条（节选）　法律、行政法规对国家级新区建设发展另有规定的，从其规定。
另有规定转致核对
-/
def check_f25e31399f35_59 : Rule := ⟨"", "法律、行政法规对国家级新区建设发展", "另有规定", .alternative⟩
theorem rule_f25e31399f35_59 (e : Evidence) :
    review check_f25e31399f35_59 e = .refer ↔ directs check_f25e31399f35_59 e :=
  refer_iff check_f25e31399f35_59 e
example : tests check_f25e31399f35_59 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四十五条（节选）　法律、行政法规对哲学社会科学普及工作另有规定的，从其规定。
另有规定转致核对
-/
def check_0f36afe8b8b3_45 : Rule := ⟨"", "法律、行政法规对哲学社会科学普及工作", "另有规定", .alternative⟩
theorem rule_0f36afe8b8b3_45 (e : Evidence) :
    review check_0f36afe8b8b3_45 e = .refer ↔ directs check_0f36afe8b8b3_45 e :=
  refer_iff check_0f36afe8b8b3_45 e
example : tests check_0f36afe8b8b3_45 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十二条（节选）　法律、法规对黑土地等优质耕地的保护、利用和相关治理、修复等活动另有规定的，从其规定。
另有规定转致核对
-/
def check_c35184502caf_22 : Rule := ⟨"", "法律、法规对黑土地等优质耕地的保护、利用和相关治理、修复等活动", "另有规定", .alternative⟩
theorem rule_c35184502caf_22 (e : Evidence) :
    review check_c35184502caf_22 e = .refer ↔ directs check_c35184502caf_22 e :=
  refer_iff check_c35184502caf_22 e
example : tests check_c35184502caf_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十六条（节选）　法律、行政法规对土地管理已有规定的，从其规定。
已有规定转致核对
-/
def check_c35184502caf_56 : Rule := ⟨"", "法律、行政法规对土地管理", "已有规定", .existing⟩
theorem rule_c35184502caf_56 (e : Evidence) :
    review check_c35184502caf_56 e = .refer ↔ directs check_c35184502caf_56 e :=
  refer_iff check_c35184502caf_56 e
example : tests check_c35184502caf_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十二条（节选）　违反大气污染防治规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_97badc8bd6e7_62 : Rule := ⟨"违反大气污染防治规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_97badc8bd6e7_62 (e : Evidence) :
    review check_97badc8bd6e7_62 e = .refer ↔ directs check_97badc8bd6e7_62 e :=
  refer_iff check_97badc8bd6e7_62 e
example : tests check_97badc8bd6e7_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二条（节选）　法律、行政法规对宗教事务管理另有规定的，从其规定。
另有规定转致核对
-/
def check_38e54e2cbd06_2 : Rule := ⟨"", "法律、行政法规对宗教事务管理", "另有规定", .alternative⟩
theorem rule_38e54e2cbd06_2 (e : Evidence) :
    review check_38e54e2cbd06_2 e = .refer ↔ directs check_38e54e2cbd06_2 e :=
  refer_iff check_38e54e2cbd06_2 e
example : tests check_38e54e2cbd06_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第三十二条（节选）　法律、行政法规对种子管理有规定的，从其规定。
已有规定转致核对
-/
def check_9c206fe880b5_32 : Rule := ⟨"", "法律、行政法规对种子管理", "有规定", .existing⟩
theorem rule_9c206fe880b5_32 (e : Evidence) :
    review check_9c206fe880b5_32 e = .refer ↔ directs check_9c206fe880b5_32 e :=
  refer_iff check_9c206fe880b5_32 e
example : tests check_9c206fe880b5_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十八条（节选）　法律、行政法规对志愿服务另有规定的，从其规定。
另有规定转致核对
-/
def check_73d48fc7b4ed_58 : Rule := ⟨"", "法律、行政法规对志愿服务", "另有规定", .alternative⟩
theorem rule_73d48fc7b4ed_58 (e : Evidence) :
    review check_73d48fc7b4ed_58 e = .refer ↔ directs check_73d48fc7b4ed_58 e :=
  refer_iff check_73d48fc7b4ed_58 e
example : tests check_73d48fc7b4ed_58 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三十七条（节选）　法律、行政法规对投资促进和服务保障另有规定的，从其规定。
另有规定转致核对
-/
def check_bd7007b3b854_37 : Rule := ⟨"", "法律、行政法规对投资促进和服务保障", "另有规定", .alternative⟩
theorem rule_bd7007b3b854_37 (e : Evidence) :
    review check_bd7007b3b854_37 e = .refer ↔ directs check_bd7007b3b854_37 e :=
  refer_iff check_bd7007b3b854_37 e
example : tests check_bd7007b3b854_37 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三十四条（节选）　有关法律、行政法规对政府非税收入管理另有规定的，从其规定。
另有规定转致核对
-/
def check_c6a58f4084db_34 : Rule := ⟨"", "有关法律、行政法规对政府非税收入管理", "另有规定", .alternative⟩
theorem rule_c6a58f4084db_34 (e : Evidence) :
    review check_c6a58f4084db_34 e = .refer ↔ directs check_c6a58f4084db_34 e :=
  refer_iff check_c6a58f4084db_34 e
example : tests check_c6a58f4084db_34 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第二条（节选）　法律、行政法规以及国家对促进数字经济发展另有规定的，从其规定。
另有规定转致核对
-/
def check_40d861e5aaf1_2 : Rule := ⟨"", "法律、行政法规以及国家对促进数字经济发展", "另有规定", .alternative⟩
theorem rule_40d861e5aaf1_2 (e : Evidence) :
    review check_40d861e5aaf1_2 e = .refer ↔ directs check_40d861e5aaf1_2 e :=
  refer_iff check_40d861e5aaf1_2 e
example : tests check_40d861e5aaf1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第二条（节选）　法律、行政法规和国家对机关事务管理工作另有规定的，从其规定。
另有规定转致核对
-/
def check_cfbe950072cf_2 : Rule := ⟨"", "法律、行政法规和国家对机关事务管理工作", "另有规定", .alternative⟩
theorem rule_cfbe950072cf_2 (e : Evidence) :
    review check_cfbe950072cf_2 e = .refer ↔ directs check_cfbe950072cf_2 e :=
  refer_iff check_cfbe950072cf_2 e
example : tests check_cfbe950072cf_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第二条（节选）　法律、行政法规对林长制另有规定的，从其规定。
另有规定转致核对
-/
def check_08e2b34a6958_2 : Rule := ⟨"", "法律、行政法规对林长制", "另有规定", .alternative⟩
theorem rule_08e2b34a6958_2 (e : Evidence) :
    review check_08e2b34a6958_2 e = .refer ↔ directs check_08e2b34a6958_2 e :=
  refer_iff check_08e2b34a6958_2 e
example : tests check_08e2b34a6958_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十九条（节选）　违反本条例规定的行为，《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_ed81c7c294a7_59 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规", "另有规定", .alternative⟩
theorem rule_ed81c7c294a7_59 (e : Evidence) :
    review check_ed81c7c294a7_59 e = .refer ↔ directs check_ed81c7c294a7_59 e :=
  refer_iff check_ed81c7c294a7_59 e
example : tests check_ed81c7c294a7_59 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第八十一条（节选）　法律、行政法规对促进民营经济发展工作另有规定的，从其规定。
另有规定转致核对
-/
def check_ed5cd00fb3b2_81 : Rule := ⟨"", "法律、行政法规对促进民营经济发展工作", "另有规定", .alternative⟩
theorem rule_ed5cd00fb3b2_81 (e : Evidence) :
    review check_ed5cd00fb3b2_81 e = .refer ↔ directs check_ed5cd00fb3b2_81 e :=
  refer_iff check_ed5cd00fb3b2_81 e
example : tests check_ed5cd00fb3b2_81 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第五十二条（节选）　有关法律、行政法规对水土保持另有规定的，从其规定。
另有规定转致核对
-/
def check_6a7349b3b443_52 : Rule := ⟨"", "有关法律、行政法规对水土保持", "另有规定", .alternative⟩
theorem rule_6a7349b3b443_52 (e : Evidence) :
    review check_6a7349b3b443_52 e = .refer ↔ directs check_6a7349b3b443_52 e :=
  refer_iff check_6a7349b3b443_52 e
example : tests check_6a7349b3b443_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十四条（节选）　法律、行政法规对水污染防治另有规定的，从其规定。
另有规定转致核对
-/
def check_2c25f6946a96_44 : Rule := ⟨"", "法律、行政法规对水污染防治", "另有规定", .alternative⟩
theorem rule_2c25f6946a96_44 (e : Evidence) :
    review check_2c25f6946a96_44 e = .refer ↔ directs check_2c25f6946a96_44 e :=
  refer_iff check_2c25f6946a96_44 e
example : tests check_2c25f6946a96_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第五十二条（节选）　法律、行政法规对法律援助工作及其监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_f3f7af0b30d0_52 : Rule := ⟨"", "法律、行政法规对法律援助工作及其监督管理", "另有规定", .alternative⟩
theorem rule_f3f7af0b30d0_52 (e : Evidence) :
    review check_f3f7af0b30d0_52 e = .refer ↔ directs check_f3f7af0b30d0_52 e :=
  refer_iff check_f3f7af0b30d0_52 e
example : tests check_f3f7af0b30d0_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四十三条（节选）　法律、行政法规对测绘地理信息工作另有规定的，从其规定。
另有规定转致核对
-/
def check_e6885318f8d5_43 : Rule := ⟨"", "法律、行政法规对测绘地理信息工作", "另有规定", .alternative⟩
theorem rule_e6885318f8d5_43 (e : Evidence) :
    review check_e6885318f8d5_43 e = .refer ↔ directs check_e6885318f8d5_43 e :=
  refer_iff check_e6885318f8d5_43 e
example : tests check_e6885318f8d5_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六十五条（节选）　经营者违反本条例规定侵害消费者合法权益，有关法律、法规对行政处罚机关和处罚方式已有规定的，从其规定。
已有规定转致核对
-/
def check_5f56872ff003_65 : Rule := ⟨"经营者违反本条例规定侵害消费者合法权益，", "有关法律、法规对行政处罚机关和处罚方式", "已有规定", .existing⟩
theorem rule_5f56872ff003_65 (e : Evidence) :
    review check_5f56872ff003_65 e = .refer ↔ directs check_5f56872ff003_65 e :=
  refer_iff check_5f56872ff003_65 e
example : tests check_5f56872ff003_65 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二条（节选）　法律、行政法规对消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_b3b514684164_2 : Rule := ⟨"", "法律、行政法规对消防工作", "另有规定", .alternative⟩
theorem rule_b3b514684164_2 (e : Evidence) :
    review check_b3b514684164_2 e = .refer ↔ directs check_b3b514684164_2 e :=
  refer_iff check_b3b514684164_2 e
example : tests check_b3b514684164_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第四十四条（节选）　对违反本条例规定的行为，有关法律、行政法规已经作出法律责任规定的，从其规定。
责任转致核对
-/
def check_dd381af9db56_44 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已经作出法律责任规定", .liability⟩
theorem rule_dd381af9db56_44 (e : Evidence) :
    review check_dd381af9db56_44 e = .refer ↔ directs check_dd381af9db56_44 e :=
  refer_iff check_dd381af9db56_44 e
example : tests check_dd381af9db56_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十八条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_687c4032369b_18 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_687c4032369b_18 (e : Evidence) :
    review check_687c4032369b_18 e = .refer ↔ directs check_687c4032369b_18 e :=
  refer_iff check_687c4032369b_18 e
example : tests check_687c4032369b_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第四十七条（节选）　法律、行政法规对电梯安全另有规定的，从其规定。
另有规定转致核对
-/
def check_d706d33accc0_47 : Rule := ⟨"", "法律、行政法规对电梯安全", "另有规定", .alternative⟩
theorem rule_d706d33accc0_47 (e : Evidence) :
    review check_d706d33accc0_47 e = .refer ↔ directs check_d706d33accc0_47 e :=
  refer_iff check_d706d33accc0_47 e
example : tests check_d706d33accc0_47 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二条（节选）　法律、行政法规对知识产权保护另有规定的，从其规定。
另有规定转致核对
-/
def check_7035628d2f11_2 : Rule := ⟨"", "法律、行政法规对知识产权保护", "另有规定", .alternative⟩
theorem rule_7035628d2f11_2 (e : Evidence) :
    review check_7035628d2f11_2 e = .refer ↔ directs check_7035628d2f11_2 e :=
  refer_iff check_7035628d2f11_2 e
example : tests check_7035628d2f11_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第五十三条（节选）　法律、法规对社会信用管理另有规定的，从其规定。
另有规定转致核对
-/
def check_2d20dc786b57_53 : Rule := ⟨"", "法律、法规对社会信用管理", "另有规定", .alternative⟩
theorem rule_2d20dc786b57_53 (e : Evidence) :
    review check_2d20dc786b57_53 e = .refer ↔ directs check_2d20dc786b57_53 e :=
  refer_iff check_2d20dc786b57_53 e
example : tests check_2d20dc786b57_53 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_cb770fcd9e39_54 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_cb770fcd9e39_54 (e : Evidence) :
    review check_cb770fcd9e39_54 e = .refer ↔ directs check_cb770fcd9e39_54 e :=
  refer_iff check_cb770fcd9e39_54 e
example : tests check_cb770fcd9e39_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第四十八条（节选）　有关法律、行政法规对节约用水另有规定的，从其规定。
另有规定转致核对
-/
def check_98188cfec13d_48 : Rule := ⟨"", "有关法律、行政法规对节约用水", "另有规定", .alternative⟩
theorem rule_98188cfec13d_48 (e : Evidence) :
    review check_98188cfec13d_48 e = .refer ↔ directs check_98188cfec13d_48 e :=
  refer_iff check_98188cfec13d_48 e
example : tests check_98188cfec13d_48 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十六条（节选）　法律、法规、规章对实施监督检查另有规定的，从其规定。
另有规定转致核对
-/
def check_5c0b07f7e66c_56 : Rule := ⟨"", "法律、法规、规章对实施监督检查", "另有规定", .alternative⟩
theorem rule_5c0b07f7e66c_56 (e : Evidence) :
    review check_5c0b07f7e66c_56 e = .refer ↔ directs check_5c0b07f7e66c_56 e :=
  refer_iff check_5c0b07f7e66c_56 e
example : tests check_5c0b07f7e66c_56 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十七条（节选）　国家对出租汽车的经营管理另有规定的，从其规定。
另有规定转致核对
-/
def check_12453068b92d_87 : Rule := ⟨"", "国家对出租汽车的经营管理", "另有规定", .alternative⟩
theorem rule_12453068b92d_87 (e : Evidence) :
    review check_12453068b92d_87 e = .refer ↔ directs check_12453068b92d_87 e :=
  refer_iff check_12453068b92d_87 e
example : tests check_12453068b92d_87 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十六条（节选）　法律、行政法规对野生动物保护已有规定的，从其规定。
已有规定转致核对
-/
def check_1ee7c0d77968_26 : Rule := ⟨"", "法律、行政法规对野生动物保护", "已有规定", .existing⟩
theorem rule_1ee7c0d77968_26 (e : Evidence) :
    review check_1ee7c0d77968_26 e = .refer ↔ directs check_1ee7c0d77968_26 e :=
  refer_iff check_1ee7c0d77968_26 e
example : tests check_1ee7c0d77968_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第四十三条（节选）　法律、行政法规对促进革命老区振兴发展工作另有规定的，从其规定。
另有规定转致核对
-/
def check_1c689c164d0a_43 : Rule := ⟨"", "法律、行政法规对促进革命老区振兴发展工作", "另有规定", .alternative⟩
theorem rule_1c689c164d0a_43 (e : Evidence) :
    review check_1c689c164d0a_43 e = .refer ↔ directs check_1c689c164d0a_43 e :=
  refer_iff check_1c689c164d0a_43 e
example : tests check_1c689c164d0a_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百零三条（节选）　法律、行政法规对食品安全违法行为另有法律责任规定的，从其规定。
责任转致核对
-/
def check_0060519ef94d_103 : Rule := ⟨"", "法律、行政法规对食品安全违法行为", "另有法律责任规定", .liability⟩
theorem rule_0060519ef94d_103 (e : Evidence) :
    review check_0060519ef94d_103 e = .refer ↔ directs check_0060519ef94d_103 e :=
  refer_iff check_0060519ef94d_103 e
example : tests check_0060519ef94d_103 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二条（节选）　法律、行政法规对黑土地保护利用另有规定的，从其规定。
另有规定转致核对
-/
def check_66727f392d76_2 : Rule := ⟨"", "法律、行政法规对黑土地保护利用", "另有规定", .alternative⟩
theorem rule_66727f392d76_2 (e : Evidence) :
    review check_66727f392d76_2 e = .refer ↔ directs check_66727f392d76_2 e :=
  refer_iff check_66727f392d76_2 e
example : tests check_66727f392d76_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第十六条（节选）　危害气象设施和气象探测环境行为，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_baa0f220def7_16 : Rule := ⟨"危害气象设施和气象探测环境行为，", "法律、法规", "已有规定", .existing⟩
theorem rule_baa0f220def7_16 (e : Evidence) :
    review check_baa0f220def7_16 e = .refer ↔ directs check_baa0f220def7_16 e :=
  refer_iff check_baa0f220def7_16 e
example : tests check_baa0f220def7_16 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
