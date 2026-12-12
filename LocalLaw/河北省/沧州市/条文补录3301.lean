import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第三十条（节选）　其他违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f5e44d2c5062_30 : Rule := ⟨"其他违反本条例规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_f5e44d2c5062_30 (e : Evidence) :
    review check_f5e44d2c5062_30 e = .refer ↔ directs check_f5e44d2c5062_30 e :=
  refer_iff check_f5e44d2c5062_30 e
example : tests check_f5e44d2c5062_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_97292c2c5e99_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_97292c2c5e99_4 (e : Evidence) :
    review check_97292c2c5e99_4 e = .refer ↔ directs check_97292c2c5e99_4 e :=
  refer_iff check_97292c2c5e99_4 e
example : tests check_97292c2c5e99_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第三十四条（节选）　对其他违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_123e0dc55969_34 : Rule := ⟨"对其他违反本规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_123e0dc55969_34 (e : Evidence) :
    review check_123e0dc55969_34 e = .refer ↔ directs check_123e0dc55969_34 e :=
  refer_iff check_123e0dc55969_34 e
example : tests check_123e0dc55969_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
