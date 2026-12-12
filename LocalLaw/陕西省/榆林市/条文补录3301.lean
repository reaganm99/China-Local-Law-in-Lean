import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_ddab9aed31ca_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_ddab9aed31ca_7 (e : Evidence) :
    review check_ddab9aed31ca_7 e = .refer ↔ directs check_ddab9aed31ca_7 e :=
  refer_iff check_ddab9aed31ca_7 e
example : tests check_ddab9aed31ca_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_78dccac06942_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_78dccac06942_26 (e : Evidence) :
    review check_78dccac06942_26 e = .refer ↔ directs check_78dccac06942_26 e :=
  refer_iff check_78dccac06942_26 e
example : tests check_78dccac06942_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e57a31b82af3_34 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_e57a31b82af3_34 (e : Evidence) :
    review check_e57a31b82af3_34 e = .refer ↔ directs check_e57a31b82af3_34 e :=
  refer_iff check_e57a31b82af3_34 e
example : tests check_e57a31b82af3_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ec45eede29ec_31 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_ec45eede29ec_31 (e : Evidence) :
    review check_ec45eede29ec_31 e = .refer ↔ directs check_ec45eede29ec_31 e :=
  refer_iff check_ec45eede29ec_31 e
example : tests check_ec45eede29ec_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
