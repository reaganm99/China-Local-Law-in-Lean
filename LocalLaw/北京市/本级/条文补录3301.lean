import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第五条（节选）　法律、法规对市人大常委会讨论、决定重大事项作出规定的，从其规定。
已有规定转致核对
-/
def check_e3ac9ceea7c0_5 : Rule := ⟨"", "法律、法规对市人大常委会讨论、决定重大事项", "作出规定", .existing⟩
theorem rule_e3ac9ceea7c0_5 (e : Evidence) :
    review check_e3ac9ceea7c0_5 e = .refer ↔ directs check_e3ac9ceea7c0_5 e :=
  refer_iff check_e3ac9ceea7c0_5 e
example : tests check_e3ac9ceea7c0_5 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二条（节选）　国家对地方金融监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_29dd9e4fd8af_2 : Rule := ⟨"", "国家对地方金融监督管理", "另有规定", .alternative⟩
theorem rule_29dd9e4fd8af_2 (e : Evidence) :
    review check_29dd9e4fd8af_2 e = .refer ↔ directs check_29dd9e4fd8af_2 e :=
  refer_iff check_29dd9e4fd8af_2 e
example : tests check_29dd9e4fd8af_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十四条（节选）　违反本办法规定的行为，法律法规有规定的，从其规定；
已有规定转致核对
-/
def check_663cc1b16af1_34 : Rule := ⟨"违反本办法规定的行为，", "法律法规", "有规定", .existing⟩
theorem rule_663cc1b16af1_34 (e : Evidence) :
    review check_663cc1b16af1_34 e = .refer ↔ directs check_663cc1b16af1_34 e :=
  refer_iff check_663cc1b16af1_34 e
example : tests check_663cc1b16af1_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二条（节选）　法律、法规对历史建筑、宗教活动场所、不可移动文物、风景名胜区等范围内房屋建筑的使用安全管理另有规定的，从其规定。
另有规定转致核对
-/
def check_0358d2cfdd3e_2 : Rule := ⟨"", "法律、法规对历史建筑、宗教活动场所、不可移动文物、风景名胜区等范围内房屋建筑的使用安全管理", "另有规定", .alternative⟩
theorem rule_0358d2cfdd3e_2 (e : Evidence) :
    review check_0358d2cfdd3e_2 e = .refer ↔ directs check_0358d2cfdd3e_2 e :=
  refer_iff check_0358d2cfdd3e_2 e
example : tests check_0358d2cfdd3e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十八条（节选）　违反本条例规定的其他行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a1d28a3cc3d7_68 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_a1d28a3cc3d7_68 (e : Evidence) :
    review check_a1d28a3cc3d7_68 e = .refer ↔ directs check_a1d28a3cc3d7_68 e :=
  refer_iff check_a1d28a3cc3d7_68 e
example : tests check_a1d28a3cc3d7_68 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_89753a224609_45 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_89753a224609_45 (e : Evidence) :
    review check_89753a224609_45 e = .refer ↔ directs check_89753a224609_45 e :=
  refer_iff check_89753a224609_45 e
example : tests check_89753a224609_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十五条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_3c0366df0d92_15 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_3c0366df0d92_15 (e : Evidence) :
    review check_3c0366df0d92_15 e = .refer ↔ directs check_3c0366df0d92_15 e :=
  refer_iff check_3c0366df0d92_15 e
example : tests check_3c0366df0d92_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
