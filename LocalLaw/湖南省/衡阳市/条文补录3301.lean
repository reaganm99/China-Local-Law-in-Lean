import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_1085f4ddfce7_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_1085f4ddfce7_4 (e : Evidence) :
    review check_1085f4ddfce7_4 e = .refer ↔ directs check_1085f4ddfce7_4 e :=
  refer_iff check_1085f4ddfce7_4 e
example : tests check_1085f4ddfce7_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第一条（节选）　军用、警用、救援、导盲等特种犬只以及动物园、科研机构、专业表演团体等单位因特定用途饲养犬只的管理，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_92fda7f46466_1 : Rule := ⟨"军用、警用、救援、导盲等特种犬只以及动物园、科研机构、专业表演团体等单位因特定用途饲养犬只的管理，", "法律法规", "另有规定", .alternative⟩
theorem rule_92fda7f46466_1 (e : Evidence) :
    review check_92fda7f46466_1 e = .refer ↔ directs check_92fda7f46466_1 e :=
  refer_iff check_92fda7f46466_1 e
example : tests check_92fda7f46466_1 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十七条（节选）　违反本条例规定的不文明行为，其他法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_5c08062ae83b_27 : Rule := ⟨"违反本条例规定的不文明行为，", "其他法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_5c08062ae83b_27 (e : Evidence) :
    review check_5c08062ae83b_27 e = .refer ↔ directs check_5c08062ae83b_27 e :=
  refer_iff check_5c08062ae83b_27 e
example : tests check_5c08062ae83b_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
