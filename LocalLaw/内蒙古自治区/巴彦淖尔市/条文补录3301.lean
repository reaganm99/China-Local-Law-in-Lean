import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第二条（节选）　国家和自治区对军用犬、警用犬、导盲犬、应急救援犬、海关工作用犬以及动物园观赏犬、科研用犬等特定用途犬只另有规定的，从其规定。
另有规定转致核对
-/
def check_dd0c30e2b8cb_2 : Rule := ⟨"", "国家和自治区对军用犬、警用犬、导盲犬、应急救援犬、海关工作用犬以及动物园观赏犬、科研用犬等特定用途犬只", "另有规定", .alternative⟩
theorem rule_dd0c30e2b8cb_2 (e : Evidence) :
    review check_dd0c30e2b8cb_2 e = .refer ↔ directs check_dd0c30e2b8cb_2 e :=
  refer_iff check_dd0c30e2b8cb_2 e
example : tests check_dd0c30e2b8cb_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十九条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_dd0c30e2b8cb_19 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_dd0c30e2b8cb_19 (e : Evidence) :
    review check_dd0c30e2b8cb_19 e = .refer ↔ directs check_dd0c30e2b8cb_19 e :=
  refer_iff check_dd0c30e2b8cb_19 e
example : tests check_dd0c30e2b8cb_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四十五条（节选）　违反本条例规定的行为，有关法律、法规已作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_b15b544c0e05_45 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已作出具体处罚规定", .penalty⟩
theorem rule_b15b544c0e05_45 (e : Evidence) :
    review check_b15b544c0e05_45 e = .refer ↔ directs check_b15b544c0e05_45 e :=
  refer_iff check_b15b544c0e05_45 e
example : tests check_b15b544c0e05_45 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
