import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第四十一条（节选）　对于违反本条例的行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_ff2f8f34ec24_41 : Rule := ⟨"对于违反本条例的行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_ff2f8f34ec24_41 (e : Evidence) :
    review check_ff2f8f34ec24_41 e = .refer ↔ directs check_ff2f8f34ec24_41 e :=
  refer_iff check_ff2f8f34ec24_41 e
example : tests check_ff2f8f34ec24_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十一条（节选）　对于违反本条例的行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_a9054735f30c_41 : Rule := ⟨"对于违反本条例的行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_a9054735f30c_41 (e : Evidence) :
    review check_a9054735f30c_41 e = .refer ↔ directs check_a9054735f30c_41 e :=
  refer_iff check_a9054735f30c_41 e
example : tests check_a9054735f30c_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二条（节选）　有关法律、法规对风景名胜区、森林公园、湿地公园等保护管理另有规定的，从其规定。
另有规定转致核对
-/
def check_d615cb1ded8d_2 : Rule := ⟨"", "有关法律、法规对风景名胜区、森林公园、湿地公园等保护管理", "另有规定", .alternative⟩
theorem rule_d615cb1ded8d_2 (e : Evidence) :
    review check_d615cb1ded8d_2 e = .refer ↔ directs check_d615cb1ded8d_2 e :=
  refer_iff check_d615cb1ded8d_2 e
example : tests check_d615cb1ded8d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第六十三条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_de04d8fbddfd_63 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_de04d8fbddfd_63 (e : Evidence) :
    review check_de04d8fbddfd_63 e = .refer ↔ directs check_de04d8fbddfd_63 e :=
  refer_iff check_de04d8fbddfd_63 e
example : tests check_de04d8fbddfd_63 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
