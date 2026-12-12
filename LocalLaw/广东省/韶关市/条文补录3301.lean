import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十七条（节选）　违反本条例规定的其他违法行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_da5f5b2408cd_27 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_da5f5b2408cd_27 (e : Evidence) :
    review check_da5f5b2408cd_27 e = .refer ↔ directs check_da5f5b2408cd_27 e :=
  refer_iff check_da5f5b2408cd_27 e
example : tests check_da5f5b2408cd_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十六条（节选）　违反本条例的规定，法律法规已作出处罚规定的，从其规定。
处罚转致核对
-/
def check_3b9c2e28eaf3_36 : Rule := ⟨"违反本条例的规定，", "法律法规", "已作出处罚规定", .penalty⟩
theorem rule_3b9c2e28eaf3_36 (e : Evidence) :
    review check_3b9c2e28eaf3_36 e = .refer ↔ directs check_3b9c2e28eaf3_36 e :=
  refer_iff check_3b9c2e28eaf3_36 e
example : tests check_3b9c2e28eaf3_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二条（节选）　已经被核定的文物、历史建筑、烈士纪念设施等红色资源，法律法规对其保护利用有相关规定的，从其规定。
已有规定转致核对
-/
def check_6ed8869a1378_2 : Rule := ⟨"已经被核定的文物、历史建筑、烈士纪念设施等红色资源，", "法律法规对其保护利用", "有相关规定", .existing⟩
theorem rule_6ed8869a1378_2 (e : Evidence) :
    review check_6ed8869a1378_2 e = .refer ↔ directs check_6ed8869a1378_2 e :=
  refer_iff check_6ed8869a1378_2 e
example : tests check_6ed8869a1378_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
