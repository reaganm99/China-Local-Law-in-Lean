import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十三条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_582952536ed1_33 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_582952536ed1_33 (e : Evidence) :
    review check_582952536ed1_33 e = .refer ↔ directs check_582952536ed1_33 e :=
  refer_iff check_582952536ed1_33 e
example : tests check_582952536ed1_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a828623c4362_56 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_a828623c4362_56 (e : Evidence) :
    review check_a828623c4362_56 e = .refer ↔ directs check_a828623c4362_56 e :=
  refer_iff check_a828623c4362_56 e
example : tests check_a828623c4362_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第二十八条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_897f0c3823e0_28 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_897f0c3823e0_28 (e : Evidence) :
    review check_897f0c3823e0_28 e = .refer ↔ directs check_897f0c3823e0_28 e :=
  refer_iff check_897f0c3823e0_28 e
example : tests check_897f0c3823e0_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第三十六条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_669c880f94e6_36 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_669c880f94e6_36 (e : Evidence) :
    review check_669c880f94e6_36 e = .refer ↔ directs check_669c880f94e6_36 e :=
  refer_iff check_669c880f94e6_36 e
example : tests check_669c880f94e6_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第二十条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ba19949f90c4_20 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_ba19949f90c4_20 (e : Evidence) :
    review check_ba19949f90c4_20 e = .refer ↔ directs check_ba19949f90c4_20 e :=
  refer_iff check_ba19949f90c4_20 e
example : tests check_ba19949f90c4_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
