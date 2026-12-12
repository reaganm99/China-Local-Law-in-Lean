import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_afc6089e8fc8_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经作出处罚规定", .penalty⟩
theorem rule_afc6089e8fc8_37 (e : Evidence) :
    review check_afc6089e8fc8_37 e = .refer ↔ directs check_afc6089e8fc8_37 e :=
  refer_iff check_afc6089e8fc8_37 e
example : tests check_afc6089e8fc8_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第二条（节选）　军用、警用犬以及动物园、科研实验用犬等特种犬的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_eec5fca10179_2 : Rule := ⟨"军用、警用犬以及动物园、科研实验用犬等特种犬的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_eec5fca10179_2 (e : Evidence) :
    review check_eec5fca10179_2 e = .refer ↔ directs check_eec5fca10179_2 e :=
  refer_iff check_eec5fca10179_2 e
example : tests check_eec5fca10179_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第二十四条（节选）　违反本条例的行为，法律、法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_98023ace6ed6_24 : Rule := ⟨"违反本条例的行为，", "法律、法规", "已经作出处罚规定", .penalty⟩
theorem rule_98023ace6ed6_24 (e : Evidence) :
    review check_98023ace6ed6_24 e = .refer ↔ directs check_98023ace6ed6_24 e :=
  refer_iff check_98023ace6ed6_24 e
example : tests check_98023ace6ed6_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
