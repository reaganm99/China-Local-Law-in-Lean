import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文节选
第十四条（节选）　法律、法规对医疗废物管理已有规定的，从其规定。
已有规定转致核对
-/
def check_a2e226b1d298_14 : Rule := ⟨"", "法律、法规对医疗废物管理", "已有规定", .existing⟩
theorem rule_a2e226b1d298_14 (e : Evidence) :
    review check_a2e226b1d298_14 e = .refer ↔ directs check_a2e226b1d298_14 e :=
  refer_iff check_a2e226b1d298_14 e
example : tests check_a2e226b1d298_14 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第三十一条（节选）　法律、法规对建筑垃圾管理已有规定的，从其规定。
已有规定转致核对
-/
def check_0404b09ee550_31 : Rule := ⟨"", "法律、法规对建筑垃圾管理", "已有规定", .existing⟩
theorem rule_0404b09ee550_31 (e : Evidence) :
    review check_0404b09ee550_31 e = .refer ↔ directs check_0404b09ee550_31 e :=
  refer_iff check_0404b09ee550_31 e
example : tests check_0404b09ee550_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十九条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5e45bb5eadd5_19 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_5e45bb5eadd5_19 (e : Evidence) :
    review check_5e45bb5eadd5_19 e = .refer ↔ directs check_5e45bb5eadd5_19 e :=
  refer_iff check_5e45bb5eadd5_19 e
example : tests check_5e45bb5eadd5_19 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第三十一条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_eeaafe91fb3f_31 : Rule := ⟨"违反本条例规定实施不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_eeaafe91fb3f_31 (e : Evidence) :
    review check_eeaafe91fb3f_31 e = .refer ↔ directs check_eeaafe91fb3f_31 e :=
  refer_iff check_eeaafe91fb3f_31 e
example : tests check_eeaafe91fb3f_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十六条（节选）　法律、法规对煤矸石污染环境防治和综合利用另有规定的，从其规定。
另有规定转致核对
-/
def check_2a112754cd8e_26 : Rule := ⟨"", "法律、法规对煤矸石污染环境防治和综合利用", "另有规定", .alternative⟩
theorem rule_2a112754cd8e_26 (e : Evidence) :
    review check_2a112754cd8e_26 e = .refer ↔ directs check_2a112754cd8e_26 e :=
  refer_iff check_2a112754cd8e_26 e
example : tests check_2a112754cd8e_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
