import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第二条（节选）　军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1d38b14489e8_2 : Rule := ⟨"军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_1d38b14489e8_2 (e : Evidence) :
    review check_1d38b14489e8_2 e = .refer ↔ directs check_1d38b14489e8_2 e :=
  refer_iff check_1d38b14489e8_2 e
example : tests check_1d38b14489e8_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_83908b107ac3_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_83908b107ac3_48 (e : Evidence) :
    review check_83908b107ac3_48 e = .refer ↔ directs check_83908b107ac3_48 e :=
  refer_iff check_83908b107ac3_48 e
example : tests check_83908b107ac3_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_e692d64eda79_31 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_e692d64eda79_31 (e : Evidence) :
    review check_e692d64eda79_31 e = .refer ↔ directs check_e692d64eda79_31 e :=
  refer_iff check_e692d64eda79_31 e
example : tests check_e692d64eda79_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_461c8651c8b6_34 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_461c8651c8b6_34 (e : Evidence) :
    review check_461c8651c8b6_34 e = .refer ↔ directs check_461c8651c8b6_34 e :=
  refer_iff check_461c8651c8b6_34 e
example : tests check_461c8651c8b6_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第五十一条（节选）　本条例规定的不文明行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_cc49fe915bac_51 : Rule := ⟨"本条例规定的不文明行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_cc49fe915bac_51 (e : Evidence) :
    review check_cc49fe915bac_51 e = .refer ↔ directs check_cc49fe915bac_51 e :=
  refer_iff check_cc49fe915bac_51 e
example : tests check_cc49fe915bac_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
