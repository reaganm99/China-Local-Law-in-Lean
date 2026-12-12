import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等管理另有规定的，从其规定。
另有规定转致核对
-/
def check_2908e4d3bf54_2 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等管理", "另有规定", .alternative⟩
theorem rule_2908e4d3bf54_2 (e : Evidence) :
    review check_2908e4d3bf54_2 e = .refer ↔ directs check_2908e4d3bf54_2 e :=
  refer_iff check_2908e4d3bf54_2 e
example : tests check_2908e4d3bf54_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第二十二条（节选）　法律法规对建筑垃圾管理已有规定的，从其规定。
已有规定转致核对
-/
def check_2c926536c027_22 : Rule := ⟨"", "法律法规对建筑垃圾管理", "已有规定", .existing⟩
theorem rule_2c926536c027_22 (e : Evidence) :
    review check_2c926536c027_22 e = .refer ↔ directs check_2c926536c027_22 e :=
  refer_iff check_2c926536c027_22 e
example : tests check_2c926536c027_22 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第十六条（节选）　法律、法规对餐厨垃圾管理另有规定的，从其规定。
另有规定转致核对
-/
def check_98797d239613_16 : Rule := ⟨"", "法律、法规对餐厨垃圾管理", "另有规定", .alternative⟩
theorem rule_98797d239613_16 (e : Evidence) :
    review check_98797d239613_16 e = .refer ↔ directs check_98797d239613_16 e :=
  refer_iff check_98797d239613_16 e
example : tests check_98797d239613_16 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
