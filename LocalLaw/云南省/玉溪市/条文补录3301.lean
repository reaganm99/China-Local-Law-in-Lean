import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第十三条（节选）　违反本条例规定的其他行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_b6de7b4ee791_13 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_b6de7b4ee791_13 (e : Evidence) :
    review check_b6de7b4ee791_13 e = .refer ↔ directs check_b6de7b4ee791_13 e :=
  refer_iff check_b6de7b4ee791_13 e
example : tests check_b6de7b4ee791_13 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第三十二条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_db6e3f0fe175_32 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_db6e3f0fe175_32 (e : Evidence) :
    review check_db6e3f0fe175_32 e = .refer ↔ directs check_db6e3f0fe175_32 e :=
  refer_iff check_db6e3f0fe175_32 e
example : tests check_db6e3f0fe175_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二条（节选）　已经公布为文物保护单位、烈士纪念设施的革命遗址，有关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5db6512e4cd0_2 : Rule := ⟨"已经公布为文物保护单位、烈士纪念设施的革命遗址，", "有关法律、法规", "已有规定", .existing⟩
theorem rule_5db6512e4cd0_2 (e : Evidence) :
    review check_5db6512e4cd0_2 e = .refer ↔ directs check_5db6512e4cd0_2 e :=
  refer_iff check_5db6512e4cd0_2 e
example : tests check_5db6512e4cd0_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
