import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十八条（节选）　违反本条例规定，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f610e5a9c0ba_48 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_f610e5a9c0ba_48 (e : Evidence) :
    review check_f610e5a9c0ba_48 e = .refer ↔ directs check_f610e5a9c0ba_48 e :=
  refer_iff check_f610e5a9c0ba_48 e
example : tests check_f610e5a9c0ba_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二条（节选）　法律、法规对地下管线管理另有规定的，从其规定。
另有规定转致核对
-/
def check_365cc74902ec_2 : Rule := ⟨"", "法律、法规对地下管线管理", "另有规定", .alternative⟩
theorem rule_365cc74902ec_2 (e : Evidence) :
    review check_365cc74902ec_2 e = .refer ↔ directs check_365cc74902ec_2 e :=
  refer_iff check_365cc74902ec_2 e
example : tests check_365cc74902ec_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十八条（节选）　法律、法规对水污染防治、饮用水源地保护、水库管理等另有规定的，从其规定。
另有规定转致核对
-/
def check_766cd8f4d8c7_48 : Rule := ⟨"", "法律、法规对水污染防治、饮用水源地保护、水库管理等", "另有规定", .alternative⟩
theorem rule_766cd8f4d8c7_48 (e : Evidence) :
    review check_766cd8f4d8c7_48 e = .refer ↔ directs check_766cd8f4d8c7_48 e :=
  refer_iff check_766cd8f4d8c7_48 e
example : tests check_766cd8f4d8c7_48 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二条（节选）　长江、太湖、天目湖等河道的保护管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9009cfd5370c_2 : Rule := ⟨"长江、太湖、天目湖等河道的保护管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_9009cfd5370c_2 (e : Evidence) :
    review check_9009cfd5370c_2 e = .refer ↔ directs check_9009cfd5370c_2 e :=
  refer_iff check_9009cfd5370c_2 e
example : tests check_9009cfd5370c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
