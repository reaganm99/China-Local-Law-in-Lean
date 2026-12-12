import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十四条（节选）　发生伤亡和造成重大经济损失的供用电事故，法律、法规对调查处理另有规定的，从其规定。
另有规定转致核对
-/
def check_84dfb87b5f1a_34 : Rule := ⟨"发生伤亡和造成重大经济损失的供用电事故，", "法律、法规对调查处理", "另有规定", .alternative⟩
theorem rule_84dfb87b5f1a_34 (e : Evidence) :
    review check_84dfb87b5f1a_34 e = .refer ↔ directs check_84dfb87b5f1a_34 e :=
  refer_iff check_84dfb87b5f1a_34 e
example : tests check_84dfb87b5f1a_34 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_78a7762085a8_43 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_78a7762085a8_43 (e : Evidence) :
    review check_78a7762085a8_43 e = .refer ↔ directs check_78a7762085a8_43 e :=
  refer_iff check_78a7762085a8_43 e
example : tests check_78a7762085a8_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第四十三条（节选）　违反本条例规定涉及村道的处罚，《云南省农村公路条例》有规定的，从其规定。
已有规定转致核对
-/
def check_cf49fd4f3a54_43 : Rule := ⟨"违反本条例规定涉及村道的处罚，", "《云南省农村公路条例》", "有规定", .existing⟩
theorem rule_cf49fd4f3a54_43 (e : Evidence) :
    review check_cf49fd4f3a54_43 e = .refer ↔ directs check_cf49fd4f3a54_43 e :=
  refer_iff check_cf49fd4f3a54_43 e
example : tests check_cf49fd4f3a54_43 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第五十条（节选）　其他违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7174976d2d29_50 : Rule := ⟨"其他违反本条例规定的行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_7174976d2d29_50 (e : Evidence) :
    review check_7174976d2d29_50 e = .refer ↔ directs check_7174976d2d29_50 e :=
  refer_iff check_7174976d2d29_50 e
example : tests check_7174976d2d29_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十四条（节选）　对违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f8a63c1ff232_44 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_f8a63c1ff232_44 (e : Evidence) :
    review check_f8a63c1ff232_44 e = .refer ↔ directs check_f8a63c1ff232_44 e :=
  refer_iff check_f8a63c1ff232_44 e
example : tests check_f8a63c1ff232_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第五十条（节选）　违反本办法规定的其他行为，有关法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_56303d26da9f_50 : Rule := ⟨"违反本办法规定的其他行为，", "有关法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_56303d26da9f_50 (e : Evidence) :
    review check_56303d26da9f_50 e = .refer ↔ directs check_56303d26da9f_50 e :=
  refer_iff check_56303d26da9f_50 e
example : tests check_56303d26da9f_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十五条（节选）　国家、省对禁渔有特别规定的，从其规定。
已有规定转致核对
-/
def check_825220ef7a38_45 : Rule := ⟨"", "国家、省对禁渔", "有特别规定", .existing⟩
theorem rule_825220ef7a38_45 (e : Evidence) :
    review check_825220ef7a38_45 e = .refer ↔ directs check_825220ef7a38_45 e :=
  refer_iff check_825220ef7a38_45 e
example : tests check_825220ef7a38_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_825220ef7a38_72 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_825220ef7a38_72 (e : Evidence) :
    review check_825220ef7a38_72 e = .refer ↔ directs check_825220ef7a38_72 e :=
  refer_iff check_825220ef7a38_72 e
example : tests check_825220ef7a38_72 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十七条（节选）　法律、法规对政府采购货物、服务的招标投标活动另有规定的，从其规定。
另有规定转致核对
-/
def check_9f542fa7761f_57 : Rule := ⟨"", "法律、法规对政府采购货物、服务的招标投标活动", "另有规定", .alternative⟩
theorem rule_9f542fa7761f_57 (e : Evidence) :
    review check_9f542fa7761f_57 e = .refer ↔ directs check_9f542fa7761f_57 e :=
  refer_iff check_9f542fa7761f_57 e
example : tests check_9f542fa7761f_57 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十四条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_d6c95ee6fdca_84 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_d6c95ee6fdca_84 (e : Evidence) :
    review check_d6c95ee6fdca_84 e = .refer ↔ directs check_d6c95ee6fdca_84 e :=
  refer_iff check_d6c95ee6fdca_84 e
example : tests check_d6c95ee6fdca_84 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_945afbc0a546_55 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_945afbc0a546_55 (e : Evidence) :
    review check_945afbc0a546_55 e = .refer ↔ directs check_945afbc0a546_55 e :=
  refer_iff check_945afbc0a546_55 e
example : tests check_945afbc0a546_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十九条（节选）　违反本条例规定，法律法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_7c44ac69deaa_69 : Rule := ⟨"违反本条例规定，", "法律法规对法律责任", "已有规定", .liability⟩
theorem rule_7c44ac69deaa_69 (e : Evidence) :
    review check_7c44ac69deaa_69 e = .refer ↔ directs check_7c44ac69deaa_69 e :=
  refer_iff check_7c44ac69deaa_69 e
example : tests check_7c44ac69deaa_69 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第四十一条（节选）　违反本条例规定的行为，《中华人民共和国科学技术进步法》及其他法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_44be6c3b5df0_41 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国科学技术进步法》及其他法律、法规", "有处罚规定", .penalty⟩
theorem rule_44be6c3b5df0_41 (e : Evidence) :
    review check_44be6c3b5df0_41 e = .refer ↔ directs check_44be6c3b5df0_41 e :=
  refer_iff check_44be6c3b5df0_41 e
example : tests check_44be6c3b5df0_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第六条（节选）　国家对申报条件另有规定的，从其规定。
另有规定转致核对
-/
def check_e4a7f96d9fec_6 : Rule := ⟨"", "国家对申报条件", "另有规定", .alternative⟩
theorem rule_e4a7f96d9fec_6 (e : Evidence) :
    review check_e4a7f96d9fec_6 e = .refer ↔ directs check_e4a7f96d9fec_6 e :=
  refer_iff check_e4a7f96d9fec_6 e
example : tests check_e4a7f96d9fec_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二条（节选）　法律、行政法规对铁路安全管理活动已有规定的，从其规定。
已有规定转致核对
-/
def check_89d26a5e34bd_2 : Rule := ⟨"", "法律、行政法规对铁路安全管理活动", "已有规定", .existing⟩
theorem rule_89d26a5e34bd_2 (e : Evidence) :
    review check_89d26a5e34bd_2 e = .refer ↔ directs check_89d26a5e34bd_2 e :=
  refer_iff check_89d26a5e34bd_2 e
example : tests check_89d26a5e34bd_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_a6c1c93fcfac_74 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_a6c1c93fcfac_74 (e : Evidence) :
    review check_a6c1c93fcfac_74 e = .refer ↔ directs check_a6c1c93fcfac_74 e :=
  refer_iff check_a6c1c93fcfac_74 e
example : tests check_a6c1c93fcfac_74 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第五十一条（节选）　违反本条例规定的其他行为，有关法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_ad2cf94bfbcd_51 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_ad2cf94bfbcd_51 (e : Evidence) :
    review check_ad2cf94bfbcd_51 e = .refer ↔ directs check_ad2cf94bfbcd_51 e :=
  refer_iff check_ad2cf94bfbcd_51 e
example : tests check_ad2cf94bfbcd_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
