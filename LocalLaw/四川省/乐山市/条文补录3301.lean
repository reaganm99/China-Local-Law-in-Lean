import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_c5a493458b75_24 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_c5a493458b75_24 (e : Evidence) :
    review check_c5a493458b75_24 e = .refer ↔ directs check_c5a493458b75_24 e :=
  refer_iff check_c5a493458b75_24 e
example : tests check_c5a493458b75_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_2aaf9b5d74ea_39 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "另有法律责任规定", .liability⟩
theorem rule_2aaf9b5d74ea_39 (e : Evidence) :
    review check_2aaf9b5d74ea_39 e = .refer ↔ directs check_2aaf9b5d74ea_39 e :=
  refer_iff check_2aaf9b5d74ea_39 e
example : tests check_2aaf9b5d74ea_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十四条（节选）　违反本条例规定的不文明行为，法律、法规、规章已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c7e8ba34d264_34 : Rule := ⟨"违反本条例规定的不文明行为，", "法律、法规、规章", "已有法律责任规定", .liability⟩
theorem rule_c7e8ba34d264_34 (e : Evidence) :
    review check_c7e8ba34d264_34 e = .refer ↔ directs check_c7e8ba34d264_34 e :=
  refer_iff check_c7e8ba34d264_34 e
example : tests check_c7e8ba34d264_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0388459e1c40_24 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_0388459e1c40_24 (e : Evidence) :
    review check_0388459e1c40_24 e = .refer ↔ directs check_0388459e1c40_24 e :=
  refer_iff check_0388459e1c40_24 e
example : tests check_0388459e1c40_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
