import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第二十八条（节选）　违反本办法规定的其他行为，其他法律、法规有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_d8e6ea65a6e3_28 : Rule := ⟨"违反本办法规定的其他行为，", "其他法律、法规", "有行政处罚规定", .penalty⟩
theorem rule_d8e6ea65a6e3_28 (e : Evidence) :
    review check_d8e6ea65a6e3_28 e = .refer ↔ directs check_d8e6ea65a6e3_28 e :=
  refer_iff check_d8e6ea65a6e3_28 e
example : tests check_d8e6ea65a6e3_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第二十二条（节选）　违反本规定的其他违法行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_00a22f5ba829_22 : Rule := ⟨"违反本规定的其他违法行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_00a22f5ba829_22 (e : Evidence) :
    review check_00a22f5ba829_22 e = .refer ↔ directs check_00a22f5ba829_22 e :=
  refer_iff check_00a22f5ba829_22 e
example : tests check_00a22f5ba829_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三十三条（节选）　阿哈水库流域内的湿地保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_97601d8be6a2_33 : Rule := ⟨"阿哈水库流域内的湿地保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_97601d8be6a2_33 (e : Evidence) :
    review check_97601d8be6a2_33 e = .refer ↔ directs check_97601d8be6a2_33 e :=
  refer_iff check_97601d8be6a2_33 e
example : tests check_97601d8be6a2_33 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
