import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十五条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ee196aaff2f9_55 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_ee196aaff2f9_55 (e : Evidence) :
    review check_ee196aaff2f9_55 e = .refer ↔ directs check_ee196aaff2f9_55 e :=
  refer_iff check_ee196aaff2f9_55 e
example : tests check_ee196aaff2f9_55 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十三条（节选）　国家、省另有规定的，从其规定。
另有规定转致核对
-/
def check_d4e08f31507b_13 : Rule := ⟨"", "国家、省", "另有规定", .alternative⟩
theorem rule_d4e08f31507b_13 (e : Evidence) :
    review check_d4e08f31507b_13 e = .refer ↔ directs check_d4e08f31507b_13 e :=
  refer_iff check_d4e08f31507b_13 e
example : tests check_d4e08f31507b_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第六条（节选）　市人民政府确定的轨道交通经营单位具体负责本市轨道交通的建设和运营，并按照本条例的授权实施相关行政处罚，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_28c96519ed73_6 : Rule := ⟨"市人民政府确定的轨道交通经营单位具体负责本市轨道交通的建设和运营，并按照本条例的授权实施相关行政处罚，", "法律、法规", "另有规定", .alternative⟩
theorem rule_28c96519ed73_6 (e : Evidence) :
    review check_28c96519ed73_6 e = .refer ↔ directs check_28c96519ed73_6 e :=
  refer_iff check_28c96519ed73_6 e
example : tests check_28c96519ed73_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
