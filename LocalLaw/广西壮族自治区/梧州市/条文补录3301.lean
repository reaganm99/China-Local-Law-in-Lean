import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十七条（节选）　违反本条例的行为，法律法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_7425016024ba_27 : Rule := ⟨"违反本条例的行为，", "法律法规", "另有法律责任规定", .liability⟩
theorem rule_7425016024ba_27 (e : Evidence) :
    review check_7425016024ba_27 e = .refer ↔ directs check_7425016024ba_27 e :=
  refer_iff check_7425016024ba_27 e
example : tests check_7425016024ba_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第四十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_51a243f639ad_41 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_51a243f639ad_41 (e : Evidence) :
    review check_51a243f639ad_41 e = .refer ↔ directs check_51a243f639ad_41 e :=
  refer_iff check_51a243f639ad_41 e
example : tests check_51a243f639ad_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_eced47e0f1b6_22 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_eced47e0f1b6_22 (e : Evidence) :
    review check_eced47e0f1b6_22 e = .refer ↔ directs check_eced47e0f1b6_22 e :=
  refer_iff check_eced47e0f1b6_22 e
example : tests check_eced47e0f1b6_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
