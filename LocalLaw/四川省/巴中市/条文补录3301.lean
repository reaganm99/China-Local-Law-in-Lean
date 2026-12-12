import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_a86a5b2b49ea_10 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_a86a5b2b49ea_10 (e : Evidence) :
    review check_a86a5b2b49ea_10 e = .refer ↔ directs check_a86a5b2b49ea_10 e :=
  refer_iff check_a86a5b2b49ea_10 e
example : tests check_a86a5b2b49ea_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十八条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_489506208185_48 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_489506208185_48 (e : Evidence) :
    review check_489506208185_48 e = .refer ↔ directs check_489506208185_48 e :=
  refer_iff check_489506208185_48 e
example : tests check_489506208185_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fcefaa2f431f_33 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_fcefaa2f431f_33 (e : Evidence) :
    review check_fcefaa2f431f_33 e = .refer ↔ directs check_fcefaa2f431f_33 e :=
  refer_iff check_fcefaa2f431f_33 e
example : tests check_fcefaa2f431f_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8a715ae5fc2c_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_8a715ae5fc2c_30 (e : Evidence) :
    review check_8a715ae5fc2c_30 e = .refer ↔ directs check_8a715ae5fc2c_30 e :=
  refer_iff check_8a715ae5fc2c_30 e
example : tests check_8a715ae5fc2c_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_05d6aa0fa83f_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_05d6aa0fa83f_47 (e : Evidence) :
    review check_05d6aa0fa83f_47 e = .refer ↔ directs check_05d6aa0fa83f_47 e :=
  refer_iff check_05d6aa0fa83f_47 e
example : tests check_05d6aa0fa83f_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
