import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d3ef94b8b963_44 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d3ef94b8b963_44 (e : Evidence) :
    review check_d3ef94b8b963_44 e = .refer ↔ directs check_d3ef94b8b963_44 e :=
  refer_iff check_d3ef94b8b963_44 e
example : tests check_d3ef94b8b963_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十八条（节选）　违反本条例规定实施不文明行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_21fdee3ac3dc_38 : Rule := ⟨"违反本条例规定实施不文明行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_21fdee3ac3dc_38 (e : Evidence) :
    review check_21fdee3ac3dc_38 e = .refer ↔ directs check_21fdee3ac3dc_38 e :=
  refer_iff check_21fdee3ac3dc_38 e
example : tests check_21fdee3ac3dc_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_71a5902281b4_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_71a5902281b4_42 (e : Evidence) :
    review check_71a5902281b4_42 e = .refer ↔ directs check_71a5902281b4_42 e :=
  refer_iff check_71a5902281b4_42 e
example : tests check_71a5902281b4_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
