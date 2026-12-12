import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第五十八条（节选）　城市管理规范、城市管理行政执法以及违反本条例行为的处理，法律、行政法规、安徽省人民代表大会及其常务委员会制定的法规另有规定的，从其规定。
另有规定转致核对
-/
def check_574d7433afa3_58 : Rule := ⟨"城市管理规范、城市管理行政执法以及违反本条例行为的处理，", "法律、行政法规、安徽省人民代表大会及其常务委员会制定的法规", "另有规定", .alternative⟩
theorem rule_574d7433afa3_58 (e : Evidence) :
    review check_574d7433afa3_58 e = .refer ↔ directs check_574d7433afa3_58 e :=
  refer_iff check_574d7433afa3_58 e
example : tests check_574d7433afa3_58 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第二十条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_73100aae5da5_20 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_73100aae5da5_20 (e : Evidence) :
    review check_73100aae5da5_20 e = .refer ↔ directs check_73100aae5da5_20 e :=
  refer_iff check_73100aae5da5_20 e
example : tests check_73100aae5da5_20 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
