import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十六条（节选）　违反本条例规定的行为，相关法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0ce5bdf6fc37_26 : Rule := ⟨"违反本条例规定的行为，", "相关法律法规", "已规定法律责任", .liability⟩
theorem rule_0ce5bdf6fc37_26 (e : Evidence) :
    review check_0ce5bdf6fc37_26 e = .refer ↔ directs check_0ce5bdf6fc37_26 e :=
  refer_iff check_0ce5bdf6fc37_26 e
example : tests check_0ce5bdf6fc37_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十八条（节选）　违反本条例的其他行为，法律、法规已规定相应法律责任的，从其规定。
责任转致核对
-/
def check_2049b3595901_58 : Rule := ⟨"违反本条例的其他行为，", "法律、法规", "已规定相应法律责任", .liability⟩
theorem rule_2049b3595901_58 (e : Evidence) :
    review check_2049b3595901_58 e = .refer ↔ directs check_2049b3595901_58 e :=
  refer_iff check_2049b3595901_58 e
example : tests check_2049b3595901_58 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_89a2459f3a48_26 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_89a2459f3a48_26 (e : Evidence) :
    review check_89a2459f3a48_26 e = .refer ↔ directs check_89a2459f3a48_26 e :=
  refer_iff check_89a2459f3a48_26 e
example : tests check_89a2459f3a48_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第四十条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_6d9a4a2ff15a_40 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_6d9a4a2ff15a_40 (e : Evidence) :
    review check_6d9a4a2ff15a_40 e = .refer ↔ directs check_6d9a4a2ff15a_40 e :=
  refer_iff check_6d9a4a2ff15a_40 e
example : tests check_6d9a4a2ff15a_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已规定相应法律责任的，从其规定。
责任转致核对
-/
def check_6b16d6615c3e_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定相应法律责任", .liability⟩
theorem rule_6b16d6615c3e_40 (e : Evidence) :
    review check_6b16d6615c3e_40 e = .refer ↔ directs check_6b16d6615c3e_40 e :=
  refer_iff check_6b16d6615c3e_40 e
example : tests check_6b16d6615c3e_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_ee056cda4e03_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_ee056cda4e03_31 (e : Evidence) :
    review check_ee056cda4e03_31 e = .refer ↔ directs check_ee056cda4e03_31 e :=
  refer_iff check_ee056cda4e03_31 e
example : tests check_ee056cda4e03_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
