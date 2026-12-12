import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第二条（节选）　军用、警用、搜救等特种犬只以及动物园、科研机构、专业表演团体等单位饲养的特定用途犬只的管理，国家和自治区另有规定的，从其规定。
另有规定转致核对
-/
def check_87a1d7fc743c_2 : Rule := ⟨"军用、警用、搜救等特种犬只以及动物园、科研机构、专业表演团体等单位饲养的特定用途犬只的管理，", "国家和自治区", "另有规定", .alternative⟩
theorem rule_87a1d7fc743c_2 (e : Evidence) :
    review check_87a1d7fc743c_2 e = .refer ↔ directs check_87a1d7fc743c_2 e :=
  refer_iff check_87a1d7fc743c_2 e
example : tests check_87a1d7fc743c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、水源保护区、森林公园、湿地、林地、古树名木等绿化另有规定的，从其规定。
另有规定转致核对
-/
def check_5beb8b9688e2_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、水源保护区、森林公园、湿地、林地、古树名木等绿化", "另有规定", .alternative⟩
theorem rule_5beb8b9688e2_2 (e : Evidence) :
    review check_5beb8b9688e2_2 e = .refer ↔ directs check_5beb8b9688e2_2 e :=
  refer_iff check_5beb8b9688e2_2 e
example : tests check_5beb8b9688e2_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_321b9ca12ad7_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_321b9ca12ad7_7 (e : Evidence) :
    review check_321b9ca12ad7_7 e = .refer ↔ directs check_321b9ca12ad7_7 e :=
  refer_iff check_321b9ca12ad7_7 e
example : tests check_321b9ca12ad7_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
