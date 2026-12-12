import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十八条（节选）　国家、省、市另有规定的，从其规定。
另有规定转致核对
-/
def check_67ab0d795a1d_18 : Rule := ⟨"", "国家、省、市", "另有规定", .alternative⟩
theorem rule_67ab0d795a1d_18 (e : Evidence) :
    review check_67ab0d795a1d_18 e = .refer ↔ directs check_67ab0d795a1d_18 e :=
  refer_iff check_67ab0d795a1d_18 e
example : tests check_67ab0d795a1d_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_bd806be771ec_47 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_bd806be771ec_47 (e : Evidence) :
    review check_bd806be771ec_47 e = .refer ↔ directs check_bd806be771ec_47 e :=
  refer_iff check_bd806be771ec_47 e
example : tests check_bd806be771ec_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_481b91635ff2_29 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_481b91635ff2_29 (e : Evidence) :
    review check_481b91635ff2_29 e = .refer ↔ directs check_481b91635ff2_29 e :=
  refer_iff check_481b91635ff2_29 e
example : tests check_481b91635ff2_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
