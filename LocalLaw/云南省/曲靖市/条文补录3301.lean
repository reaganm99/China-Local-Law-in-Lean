import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_4495c8815c41_23 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_4495c8815c41_23 (e : Evidence) :
    review check_4495c8815c41_23 e = .refer ↔ directs check_4495c8815c41_23 e :=
  refer_iff check_4495c8815c41_23 e
example : tests check_4495c8815c41_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十七条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_7eb5eaa6fd6e_17 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_7eb5eaa6fd6e_17 (e : Evidence) :
    review check_7eb5eaa6fd6e_17 e = .refer ↔ directs check_7eb5eaa6fd6e_17 e :=
  refer_iff check_7eb5eaa6fd6e_17 e
example : tests check_7eb5eaa6fd6e_17 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_d30f74bd1776_29 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_d30f74bd1776_29 (e : Evidence) :
    review check_d30f74bd1776_29 e = .refer ↔ directs check_d30f74bd1776_29 e :=
  refer_iff check_d30f74bd1776_29 e
example : tests check_d30f74bd1776_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
