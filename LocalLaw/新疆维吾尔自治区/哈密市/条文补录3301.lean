import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第十条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_0e16491dc8bb_10 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_0e16491dc8bb_10 (e : Evidence) :
    review check_0e16491dc8bb_10 e = .refer ↔ directs check_0e16491dc8bb_10 e :=
  refer_iff check_0e16491dc8bb_10 e
example : tests check_0e16491dc8bb_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十条（节选）　国家和自治区对城市更新中新增建筑容积率计算有规定的，从其规定。
已有规定转致核对
-/
def check_cf8fad24ff9a_30 : Rule := ⟨"", "国家和自治区对城市更新中新增建筑容积率计算", "有规定", .existing⟩
theorem rule_cf8fad24ff9a_30 (e : Evidence) :
    review check_cf8fad24ff9a_30 e = .refer ↔ directs check_cf8fad24ff9a_30 e :=
  refer_iff check_cf8fad24ff9a_30 e
example : tests check_cf8fad24ff9a_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第二条（节选）　法律法规对生态保护红线、自然保护地、沙化土地封禁保护区等另有规定的，从其规定。
另有规定转致核对
-/
def check_5fe796f193c5_2 : Rule := ⟨"", "法律法规对生态保护红线、自然保护地、沙化土地封禁保护区等", "另有规定", .alternative⟩
theorem rule_5fe796f193c5_2 (e : Evidence) :
    review check_5fe796f193c5_2 e = .refer ↔ directs check_5fe796f193c5_2 e :=
  refer_iff check_5fe796f193c5_2 e
example : tests check_5fe796f193c5_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
