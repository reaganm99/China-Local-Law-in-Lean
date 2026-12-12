import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_60a7b5b6846c_25 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有行政处罚规定", .penalty⟩
theorem rule_60a7b5b6846c_25 (e : Evidence) :
    review check_60a7b5b6846c_25 e = .refer ↔ directs check_60a7b5b6846c_25 e :=
  refer_iff check_60a7b5b6846c_25 e
example : tests check_60a7b5b6846c_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二条（节选）　法律法规对文物、非物质文化遗产、古树名木、传统地名等的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_a45f5beba1f6_2 : Rule := ⟨"", "法律法规对文物、非物质文化遗产、古树名木、传统地名等的保护", "另有规定", .alternative⟩
theorem rule_a45f5beba1f6_2 (e : Evidence) :
    review check_a45f5beba1f6_2 e = .refer ↔ directs check_a45f5beba1f6_2 e :=
  refer_iff check_a45f5beba1f6_2 e
example : tests check_a45f5beba1f6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律法规对其处罚另有规定的，从其规定。
处罚转致核对
-/
def check_73df2149e8f0_22 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规对其处罚", "另有规定", .penalty⟩
theorem rule_73df2149e8f0_22 (e : Evidence) :
    review check_73df2149e8f0_22 e = .refer ↔ directs check_73df2149e8f0_22 e :=
  refer_iff check_73df2149e8f0_22 e
example : tests check_73df2149e8f0_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规、湖南省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4d364b380e72_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、湖南省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4d364b380e72_34 (e : Evidence) :
    review check_4d364b380e72_34 e = .refer ↔ directs check_4d364b380e72_34 e :=
  refer_iff check_4d364b380e72_34 e
example : tests check_4d364b380e72_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第十六条（节选）　违反本规定的行为，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_cf17ff6df55b_16 : Rule := ⟨"违反本规定的行为，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_cf17ff6df55b_16 (e : Evidence) :
    review check_cf17ff6df55b_16 e = .refer ↔ directs check_cf17ff6df55b_16 e :=
  refer_iff check_cf17ff6df55b_16 e
example : tests check_cf17ff6df55b_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
