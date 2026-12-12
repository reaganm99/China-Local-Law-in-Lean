import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二条（节选）　因应急搜救等特定工作需要饲养犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f16a70cecd1a_2 : Rule := ⟨"因应急搜救等特定工作需要饲养犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_f16a70cecd1a_2 (e : Evidence) :
    review check_f16a70cecd1a_2 e = .refer ↔ directs check_f16a70cecd1a_2 e :=
  refer_iff check_f16a70cecd1a_2 e
example : tests check_f16a70cecd1a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_660871b695af_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_660871b695af_29 (e : Evidence) :
    review check_660871b695af_29 e = .refer ↔ directs check_660871b695af_29 e :=
  refer_iff check_660871b695af_29 e
example : tests check_660871b695af_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
