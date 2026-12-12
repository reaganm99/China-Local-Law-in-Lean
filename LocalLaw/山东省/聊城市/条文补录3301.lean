import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二条（节选）　文物、古树名木、地名文化遗产、非物质文化遗产和世界文化遗产等的规划、保护和管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_3fcc33cad437_2 : Rule := ⟨"文物、古树名木、地名文化遗产、非物质文化遗产和世界文化遗产等的规划、保护和管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_3fcc33cad437_2 (e : Evidence) :
    review check_3fcc33cad437_2 e = .refer ↔ directs check_3fcc33cad437_2 e :=
  refer_iff check_3fcc33cad437_2 e
example : tests check_3fcc33cad437_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十七条（节选）　法律、行政法规和省地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f51297b3b9c9_57 : Rule := ⟨"", "法律、行政法规和省地方性法规", "另有规定", .alternative⟩
theorem rule_f51297b3b9c9_57 (e : Evidence) :
    review check_f51297b3b9c9_57 e = .refer ↔ directs check_f51297b3b9c9_57 e :=
  refer_iff check_f51297b3b9c9_57 e
example : tests check_f51297b3b9c9_57 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二条（节选）　法律、法规对消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_3c46f8904565_2 : Rule := ⟨"", "法律、法规对消防工作", "另有规定", .alternative⟩
theorem rule_3c46f8904565_2 (e : Evidence) :
    review check_3c46f8904565_2 e = .refer ↔ directs check_3c46f8904565_2 e :=
  refer_iff check_3c46f8904565_2 e
example : tests check_3c46f8904565_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
