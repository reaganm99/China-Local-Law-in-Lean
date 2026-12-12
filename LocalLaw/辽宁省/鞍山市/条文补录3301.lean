import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二条（节选）　法律、法规对风景名胜区、水源保护区、郊野公园、森林公园、自然保护区、野生动植物园、湿地、林地、矿山等绿化另有规定的，从其规定。
另有规定转致核对
-/
def check_b6151985deb4_2 : Rule := ⟨"", "法律、法规对风景名胜区、水源保护区、郊野公园、森林公园、自然保护区、野生动植物园、湿地、林地、矿山等绿化", "另有规定", .alternative⟩
theorem rule_b6151985deb4_2 (e : Evidence) :
    review check_b6151985deb4_2 e = .refer ↔ directs check_b6151985deb4_2 e :=
  refer_iff check_b6151985deb4_2 e
example : tests check_b6151985deb4_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》已有规定的，从其规定。
已有规定转致核对
-/
def check_217b2e9e0490_34 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》", "已有规定", .existing⟩
theorem rule_217b2e9e0490_34 (e : Evidence) :
    review check_217b2e9e0490_34 e = .refer ↔ directs check_217b2e9e0490_34 e :=
  refer_iff check_217b2e9e0490_34 e
example : tests check_217b2e9e0490_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
