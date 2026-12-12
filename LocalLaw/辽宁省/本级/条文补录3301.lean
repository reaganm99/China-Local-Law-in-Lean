import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十九条（节选）　金融、文化企业国有资产的监督与管理，法律、法规和国家政策另有规定的，从其规定。
另有规定转致核对
-/
def check_67cfe99e8bb9_39 : Rule := ⟨"金融、文化企业国有资产的监督与管理，", "法律、法规和国家政策", "另有规定", .alternative⟩
theorem rule_67cfe99e8bb9_39 (e : Evidence) :
    review check_67cfe99e8bb9_39 e = .refer ↔ directs check_67cfe99e8bb9_39 e :=
  refer_iff check_67cfe99e8bb9_39 e
example : tests check_67cfe99e8bb9_39 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第三十六条（节选）　违反本条例规定的其他行为，《会计法》及其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b2252afcbf85_36 : Rule := ⟨"违反本条例规定的其他行为，", "《会计法》及其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_b2252afcbf85_36 (e : Evidence) :
    review check_b2252afcbf85_36 e = .refer ↔ directs check_b2252afcbf85_36 e :=
  refer_iff check_b2252afcbf85_36 e
example : tests check_b2252afcbf85_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十七条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6dc80aa549da_47 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_6dc80aa549da_47 (e : Evidence) :
    review check_6dc80aa549da_47 e = .refer ↔ directs check_6dc80aa549da_47 e :=
  refer_iff check_6dc80aa549da_47 e
example : tests check_6dc80aa549da_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第六十三条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，从其规定。
另有规定转致核对
-/
def check_bc112a34703f_63 : Rule := ⟨"", "有关法律、法规对行政处罚的决定机关", "另有规定", .alternative⟩
theorem rule_bc112a34703f_63 (e : Evidence) :
    review check_bc112a34703f_63 e = .refer ↔ directs check_bc112a34703f_63 e :=
  refer_iff check_bc112a34703f_63 e
example : tests check_bc112a34703f_63 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二条（节选）　国家法律、行政法规和政策另有规定的，从其规定。
另有规定转致核对
-/
def check_520b224087ac_2 : Rule := ⟨"", "国家法律、行政法规和政策", "另有规定", .alternative⟩
theorem rule_520b224087ac_2 (e : Evidence) :
    review check_520b224087ac_2 e = .refer ↔ directs check_520b224087ac_2 e :=
  refer_iff check_520b224087ac_2 e
example : tests check_520b224087ac_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十八条（节选）　违反本条例规定，有关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_64cbf5323ab4_38 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有规定", .existing⟩
theorem rule_64cbf5323ab4_38 (e : Evidence) :
    review check_64cbf5323ab4_38 e = .refer ↔ directs check_64cbf5323ab4_38 e :=
  refer_iff check_64cbf5323ab4_38 e
example : tests check_64cbf5323ab4_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十八条（节选）　违反本条例规定实施不文明行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_20b8f0a91543_38 : Rule := ⟨"违反本条例规定实施不文明行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_20b8f0a91543_38 (e : Evidence) :
    review check_20b8f0a91543_38 e = .refer ↔ directs check_20b8f0a91543_38 e :=
  refer_iff check_20b8f0a91543_38 e
example : tests check_20b8f0a91543_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十五条（节选）　违反本条例规定的其他行为，《中华人民共和国水土保持法》和其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f7223c0aa50d_45 : Rule := ⟨"违反本条例规定的其他行为，", "《中华人民共和国水土保持法》和其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_f7223c0aa50d_45 (e : Evidence) :
    review check_f7223c0aa50d_45 e = .refer ↔ directs check_f7223c0aa50d_45 e :=
  refer_iff check_f7223c0aa50d_45 e
example : tests check_f7223c0aa50d_45 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第三十条（节选）　违反本条例规定的其他行为，《中华人民共和国水文条例》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5448d1d67fce_30 : Rule := ⟨"违反本条例规定的其他行为，", "《中华人民共和国水文条例》", "已有处罚规定", .penalty⟩
theorem rule_5448d1d67fce_30 (e : Evidence) :
    review check_5448d1d67fce_30 e = .refer ↔ directs check_5448d1d67fce_30 e :=
  refer_iff check_5448d1d67fce_30 e
example : tests check_5448d1d67fce_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第五十一条（节选）　违反本条例规定的其他行为，《中华人民共和国水污染防治法》等法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_759fe2726129_51 : Rule := ⟨"违反本条例规定的其他行为，", "《中华人民共和国水污染防治法》等法律、法规", "已有处罚规定", .penalty⟩
theorem rule_759fe2726129_51 (e : Evidence) :
    review check_759fe2726129_51 e = .refer ↔ directs check_759fe2726129_51 e :=
  refer_iff check_759fe2726129_51 e
example : tests check_759fe2726129_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十二条（节选）　法律、法规对通信网络、金融服务、物业服务、房地产经营、旅游、供热、医疗、教育等行业的消费者权益保护另有规定的，从其规定。
另有规定转致核对
-/
def check_7a9adcfda7c8_32 : Rule := ⟨"", "法律、法规对通信网络、金融服务、物业服务、房地产经营、旅游、供热、医疗、教育等行业的消费者权益保护", "另有规定", .alternative⟩
theorem rule_7a9adcfda7c8_32 (e : Evidence) :
    review check_7a9adcfda7c8_32 e = .refer ↔ directs check_7a9adcfda7c8_32 e :=
  refer_iff check_7a9adcfda7c8_32 e
example : tests check_7a9adcfda7c8_32 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十条（节选）　法律、法规对火灾事故责任调查另有规定的，从其规定。
另有规定转致核对
-/
def check_7de84bb45287_50 : Rule := ⟨"", "法律、法规对火灾事故责任调查", "另有规定", .alternative⟩
theorem rule_7de84bb45287_50 (e : Evidence) :
    review check_7de84bb45287_50 e = .refer ↔ directs check_7de84bb45287_50 e :=
  refer_iff check_7de84bb45287_50 e
example : tests check_7de84bb45287_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五十六条（节选）　违反本条例规定的行为，法律法规对责任追究已有规定的，从其规定。
已有规定转致核对
-/
def check_6eb7027b236e_56 : Rule := ⟨"违反本条例规定的行为，", "法律法规对责任追究", "已有规定", .existing⟩
theorem rule_6eb7027b236e_56 (e : Evidence) :
    review check_6eb7027b236e_56 e = .refer ↔ directs check_6eb7027b236e_56 e :=
  refer_iff check_6eb7027b236e_56 e
example : tests check_6eb7027b236e_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_a273af02f0cb_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_a273af02f0cb_34 (e : Evidence) :
    review check_a273af02f0cb_34 e = .refer ↔ directs check_a273af02f0cb_34 e :=
  refer_iff check_a273af02f0cb_34 e
example : tests check_a273af02f0cb_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第三条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_319c27a2b260_3 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_319c27a2b260_3 (e : Evidence) :
    review check_319c27a2b260_3 e = .refer ↔ directs check_319c27a2b260_3 e :=
  refer_iff check_319c27a2b260_3 e
example : tests check_319c27a2b260_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十九条（节选）　违反本条例规定的行为，有关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_319c27a2b260_29 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有规定", .existing⟩
theorem rule_319c27a2b260_29 (e : Evidence) :
    review check_319c27a2b260_29 e = .refer ↔ directs check_319c27a2b260_29 e :=
  refer_iff check_319c27a2b260_29 e
example : tests check_319c27a2b260_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
