import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第三条（节选）　法律、法规对涉企行政检查另有规定的，从其规定。
另有规定转致核对
-/
def check_a7fbb1ecba24_3 : Rule := ⟨"", "法律、法规对涉企行政检查", "另有规定", .alternative⟩
theorem rule_a7fbb1ecba24_3 (e : Evidence) :
    review check_a7fbb1ecba24_3 e = .refer ↔ directs check_a7fbb1ecba24_3 e :=
  refer_iff check_a7fbb1ecba24_3 e
example : tests check_a7fbb1ecba24_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第九条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_293e5007a7be_9 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_293e5007a7be_9 (e : Evidence) :
    review check_293e5007a7be_9 e = .refer ↔ directs check_293e5007a7be_9 e :=
  refer_iff check_293e5007a7be_9 e
example : tests check_293e5007a7be_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二条（节选）　法律、法规对高速公路、国道、省道用地范围内广告设施的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7efeecd3398a_2 : Rule := ⟨"", "法律、法规对高速公路、国道、省道用地范围内广告设施的管理", "另有规定", .alternative⟩
theorem rule_7efeecd3398a_2 (e : Evidence) :
    review check_7efeecd3398a_2 e = .refer ↔ directs check_7efeecd3398a_2 e :=
  refer_iff check_7efeecd3398a_2 e
example : tests check_7efeecd3398a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十九条（节选）　对违反本条例规定，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3d363891cc18_39 : Rule := ⟨"对违反本条例规定，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_3d363891cc18_39 (e : Evidence) :
    review check_3d363891cc18_39 e = .refer ↔ directs check_3d363891cc18_39 e :=
  refer_iff check_3d363891cc18_39 e
example : tests check_3d363891cc18_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三十七条（节选）　对违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_2c8c98e524ed_37 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_2c8c98e524ed_37 (e : Evidence) :
    review check_2c8c98e524ed_37 e = .refer ↔ directs check_2c8c98e524ed_37 e :=
  refer_iff check_2c8c98e524ed_37 e
example : tests check_2c8c98e524ed_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
