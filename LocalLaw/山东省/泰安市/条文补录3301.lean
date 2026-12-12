import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_7604100afbcc_34 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_7604100afbcc_34 (e : Evidence) :
    review check_7604100afbcc_34 e = .refer ↔ directs check_7604100afbcc_34 e :=
  refer_iff check_7604100afbcc_34 e
example : tests check_7604100afbcc_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_f8bb4b746ed3_27 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_f8bb4b746ed3_27 (e : Evidence) :
    review check_f8bb4b746ed3_27 e = .refer ↔ directs check_f8bb4b746ed3_27 e :=
  refer_iff check_f8bb4b746ed3_27 e
example : tests check_f8bb4b746ed3_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二条（节选）　涉及基本农田的保护和利用，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_cc68abffa4dd_2 : Rule := ⟨"涉及基本农田的保护和利用，", "法律、行政法规", "有规定", .existing⟩
theorem rule_cc68abffa4dd_2 (e : Evidence) :
    review check_cc68abffa4dd_2 e = .refer ↔ directs check_cc68abffa4dd_2 e :=
  refer_iff check_cc68abffa4dd_2 e
example : tests check_cc68abffa4dd_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_c8210db2d647_20 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c8210db2d647_20 (e : Evidence) :
    review check_c8210db2d647_20 e = .refer ↔ directs check_c8210db2d647_20 e :=
  refer_iff check_c8210db2d647_20 e
example : tests check_c8210db2d647_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
