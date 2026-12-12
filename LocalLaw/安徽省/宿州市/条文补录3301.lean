import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文节选
第九条（节选）　本条例规定的行为，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_e0afbd5dfaa8_9 : Rule := ⟨"本条例规定的行为，", "法律、法规", "另有规定", .alternative⟩
theorem rule_e0afbd5dfaa8_9 (e : Evidence) :
    review check_e0afbd5dfaa8_9 e = .refer ↔ directs check_e0afbd5dfaa8_9 e :=
  refer_iff check_e0afbd5dfaa8_9 e
example : tests check_e0afbd5dfaa8_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第二条（节选）　法律、法规和国家有关规定对国家公园、自然保护区、自然公园等公园的管理和保护以及历史文物保护、古树名木保护等另有规定的，从其规定。
另有规定转致核对
-/
def check_ad63e44c3c02_2 : Rule := ⟨"", "法律、法规和国家有关规定对国家公园、自然保护区、自然公园等公园的管理和保护以及历史文物保护、古树名木保护等", "另有规定", .alternative⟩
theorem rule_ad63e44c3c02_2 (e : Evidence) :
    review check_ad63e44c3c02_2 e = .refer ↔ directs check_ad63e44c3c02_2 e :=
  refer_iff check_ad63e44c3c02_2 e
example : tests check_ad63e44c3c02_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第三十四条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_14f988fc7124_34 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_14f988fc7124_34 (e : Evidence) :
    review check_14f988fc7124_34 e = .refer ↔ directs check_14f988fc7124_34 e :=
  refer_iff check_14f988fc7124_34 e
example : tests check_14f988fc7124_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
