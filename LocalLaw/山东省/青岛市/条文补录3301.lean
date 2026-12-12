import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_be1e75f810e4_44 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_be1e75f810e4_44 (e : Evidence) :
    review check_be1e75f810e4_44 e = .refer ↔ directs check_be1e75f810e4_44 e :=
  refer_iff check_be1e75f810e4_44 e
example : tests check_be1e75f810e4_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_606dcbaa7d03_38 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_606dcbaa7d03_38 (e : Evidence) :
    review check_606dcbaa7d03_38 e = .refer ↔ directs check_606dcbaa7d03_38 e :=
  refer_iff check_606dcbaa7d03_38 e
example : tests check_606dcbaa7d03_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四十八条（节选）　违反本条例规定的其他违法行为，法律法规已有规定的，从其规定；
已有规定转致核对
-/
def check_ad6801cd932a_48 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律法规", "已有规定", .existing⟩
theorem rule_ad6801cd932a_48 (e : Evidence) :
    review check_ad6801cd932a_48 e = .refer ↔ directs check_ad6801cd932a_48 e :=
  refer_iff check_ad6801cd932a_48 e
example : tests check_ad6801cd932a_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_b1ab4f580d0f_40 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_b1ab4f580d0f_40 (e : Evidence) :
    review check_b1ab4f580d0f_40 e = .refer ↔ directs check_b1ab4f580d0f_40 e :=
  refer_iff check_b1ab4f580d0f_40 e
example : tests check_b1ab4f580d0f_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第三十五条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_639bd327ba7c_35 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_639bd327ba7c_35 (e : Evidence) :
    review check_639bd327ba7c_35 e = .refer ↔ directs check_639bd327ba7c_35 e :=
  refer_iff check_639bd327ba7c_35 e
example : tests check_639bd327ba7c_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
