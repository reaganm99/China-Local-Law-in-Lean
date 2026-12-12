import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7e4f1afb9755_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7e4f1afb9755_35 (e : Evidence) :
    review check_7e4f1afb9755_35 e = .refer ↔ directs check_7e4f1afb9755_35 e :=
  refer_iff check_7e4f1afb9755_35 e
example : tests check_7e4f1afb9755_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第二条（节选）　军用、警用、搜救等特种犬只以及科研机构、动物园、专业表演团体等单位饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_ac45902f3a66_2 : Rule := ⟨"军用、警用、搜救等特种犬只以及科研机构、动物园、专业表演团体等单位饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_ac45902f3a66_2 (e : Evidence) :
    review check_ac45902f3a66_2 e = .refer ↔ directs check_ac45902f3a66_2 e :=
  refer_iff check_ac45902f3a66_2 e
example : tests check_ac45902f3a66_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b837ab368e97_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_b837ab368e97_38 (e : Evidence) :
    review check_b837ab368e97_38 e = .refer ↔ directs check_b837ab368e97_38 e :=
  refer_iff check_b837ab368e97_38 e
example : tests check_b837ab368e97_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_43791976b6d3_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_43791976b6d3_6 (e : Evidence) :
    review check_43791976b6d3_6 e = .refer ↔ directs check_43791976b6d3_6 e :=
  refer_iff check_43791976b6d3_6 e
example : tests check_43791976b6d3_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第三十条（节选）　违反本条例规定的情形，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_92d9d18e5196_30 : Rule := ⟨"违反本条例规定的情形，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_92d9d18e5196_30 (e : Evidence) :
    review check_92d9d18e5196_30 e = .refer ↔ directs check_92d9d18e5196_30 e :=
  refer_iff check_92d9d18e5196_30 e
example : tests check_92d9d18e5196_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_47ceeebc13d5_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_47ceeebc13d5_27 (e : Evidence) :
    review check_47ceeebc13d5_27 e = .refer ↔ directs check_47ceeebc13d5_27 e :=
  refer_iff check_47ceeebc13d5_27 e
example : tests check_47ceeebc13d5_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十九条（节选）　违反本条例的规定，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6f5d7de4f754_29 : Rule := ⟨"违反本条例的规定，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_6f5d7de4f754_29 (e : Evidence) :
    review check_6f5d7de4f754_29 e = .refer ↔ directs check_6f5d7de4f754_29 e :=
  refer_iff check_6f5d7de4f754_29 e
example : tests check_6f5d7de4f754_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
