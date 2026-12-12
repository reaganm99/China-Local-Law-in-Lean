import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_d5c8356ed507_2 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等的管理", "另有规定", .alternative⟩
theorem rule_d5c8356ed507_2 (e : Evidence) :
    review check_d5c8356ed507_2 e = .refer ↔ directs check_d5c8356ed507_2 e :=
  refer_iff check_d5c8356ed507_2 e
example : tests check_d5c8356ed507_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十三条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d5c8356ed507_33 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_d5c8356ed507_33 (e : Evidence) :
    review check_d5c8356ed507_33 e = .refer ↔ directs check_d5c8356ed507_33 e :=
  refer_iff check_d5c8356ed507_33 e
example : tests check_d5c8356ed507_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第四十条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dbc64dfbe1ad_40 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_dbc64dfbe1ad_40 (e : Evidence) :
    review check_dbc64dfbe1ad_40 e = .refer ↔ directs check_dbc64dfbe1ad_40 e :=
  refer_iff check_dbc64dfbe1ad_40 e
example : tests check_dbc64dfbe1ad_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十七条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9d349b93e0eb_27 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_9d349b93e0eb_27 (e : Evidence) :
    review check_9d349b93e0eb_27 e = .refer ↔ directs check_9d349b93e0eb_27 e :=
  refer_iff check_9d349b93e0eb_27 e
example : tests check_9d349b93e0eb_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
