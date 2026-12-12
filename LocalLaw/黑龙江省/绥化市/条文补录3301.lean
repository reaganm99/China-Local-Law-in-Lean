import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3b7ebb80b7b3_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_3b7ebb80b7b3_36 (e : Evidence) :
    review check_3b7ebb80b7b3_36 e = .refer ↔ directs check_3b7ebb80b7b3_36 e :=
  refer_iff check_3b7ebb80b7b3_36 e
example : tests check_3b7ebb80b7b3_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_6afa2c987780_14 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_6afa2c987780_14 (e : Evidence) :
    review check_6afa2c987780_14 e = .refer ↔ directs check_6afa2c987780_14 e :=
  refer_iff check_6afa2c987780_14 e
example : tests check_6afa2c987780_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第二十一条（节选）　法律法规对饮用水水源保护有规定的，从其规定。
已有规定转致核对
-/
def check_bd0653492104_21 : Rule := ⟨"", "法律法规对饮用水水源保护", "有规定", .existing⟩
theorem rule_bd0653492104_21 (e : Evidence) :
    review check_bd0653492104_21 e = .refer ↔ directs check_bd0653492104_21 e :=
  refer_iff check_bd0653492104_21 e
example : tests check_bd0653492104_21 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_d8e0969f6ada_39 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_d8e0969f6ada_39 (e : Evidence) :
    review check_d8e0969f6ada_39 e = .refer ↔ directs check_d8e0969f6ada_39 e :=
  refer_iff check_d8e0969f6ada_39 e
example : tests check_d8e0969f6ada_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规对其法律责任另有规定的，从其规定。
责任转致核对
-/
def check_210b5451dcb0_43 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对其法律责任", "另有规定", .liability⟩
theorem rule_210b5451dcb0_43 (e : Evidence) :
    review check_210b5451dcb0_43 e = .refer ↔ directs check_210b5451dcb0_43 e :=
  refer_iff check_210b5451dcb0_43 e
example : tests check_210b5451dcb0_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第三十七条（节选）　法律、法规对水环境污染防治已有规定的，从其规定。
已有规定转致核对
-/
def check_3807ba8aef1f_37 : Rule := ⟨"", "法律、法规对水环境污染防治", "已有规定", .existing⟩
theorem rule_3807ba8aef1f_37 (e : Evidence) :
    review check_3807ba8aef1f_37 e = .refer ↔ directs check_3807ba8aef1f_37 e :=
  refer_iff check_3807ba8aef1f_37 e
example : tests check_3807ba8aef1f_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第二十三条（节选）　法律、法规对小型农田水利设施建设、管护另有规定的，从其规定。
另有规定转致核对
-/
def check_eb61a839c594_23 : Rule := ⟨"", "法律、法规对小型农田水利设施建设、管护", "另有规定", .alternative⟩
theorem rule_eb61a839c594_23 (e : Evidence) :
    review check_eb61a839c594_23 e = .refer ↔ directs check_eb61a839c594_23 e :=
  refer_iff check_eb61a839c594_23 e
example : tests check_eb61a839c594_23 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_ccd3b0747a7a_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有规定", .existing⟩
theorem rule_ccd3b0747a7a_38 (e : Evidence) :
    review check_ccd3b0747a7a_38 e = .refer ↔ directs check_ccd3b0747a7a_38 e :=
  refer_iff check_ccd3b0747a7a_38 e
example : tests check_ccd3b0747a7a_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
