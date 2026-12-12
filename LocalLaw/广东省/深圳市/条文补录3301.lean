import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五十五条（节选）　公共交通车辆停车场、道路客货运输场的规划、建设和管理，其他法规有规定的，从其规定；
已有规定转致核对
-/
def check_e77d893e5646_55 : Rule := ⟨"公共交通车辆停车场、道路客货运输场的规划、建设和管理，", "其他法规", "有规定", .existing⟩
theorem rule_e77d893e5646_55 (e : Evidence) :
    review check_e77d893e5646_55 e = .refer ↔ directs check_e77d893e5646_55 e :=
  refer_iff check_e77d893e5646_55 e
example : tests check_e77d893e5646_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二条（节选）　有关法律、法规对消防、道路交通、铁路交通、水上交通、民用航空、核电等安全管理另有规定的，从其规定。
另有规定转致核对
-/
def check_622b7411ad0a_2 : Rule := ⟨"", "有关法律、法规对消防、道路交通、铁路交通、水上交通、民用航空、核电等安全管理", "另有规定", .alternative⟩
theorem rule_622b7411ad0a_2 (e : Evidence) :
    review check_622b7411ad0a_2 e = .refer ↔ directs check_622b7411ad0a_2 e :=
  refer_iff check_622b7411ad0a_2 e
example : tests check_622b7411ad0a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第三十八条（节选）　少数民族食用畜禽的屠宰，国家另有规定的，从其规定。
另有规定转致核对
-/
def check_202d958cc967_38 : Rule := ⟨"少数民族食用畜禽的屠宰，", "国家", "另有规定", .alternative⟩
theorem rule_202d958cc967_38 (e : Evidence) :
    review check_202d958cc967_38 e = .refer ↔ directs check_202d958cc967_38 e :=
  refer_iff check_202d958cc967_38 e
example : tests check_202d958cc967_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
