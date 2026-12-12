import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_11d725c005da_15 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_11d725c005da_15 (e : Evidence) :
    review check_11d725c005da_15 e = .refer ↔ directs check_11d725c005da_15 e :=
  refer_iff check_11d725c005da_15 e
example : tests check_11d725c005da_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十七条（节选）　法律、法规对水环境污染防治已有规定的，从其规定。
已有规定转致核对
-/
def check_f29a83a2fd30_37 : Rule := ⟨"", "法律、法规对水环境污染防治", "已有规定", .existing⟩
theorem rule_f29a83a2fd30_37 (e : Evidence) :
    review check_f29a83a2fd30_37 e = .refer ↔ directs check_f29a83a2fd30_37 e :=
  refer_iff check_f29a83a2fd30_37 e
example : tests check_f29a83a2fd30_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第十九条（节选）　法律、法规对查处道路非法客运另有规定的，从其规定。
另有规定转致核对
-/
def check_5c099da75f33_19 : Rule := ⟨"", "法律、法规对查处道路非法客运", "另有规定", .alternative⟩
theorem rule_5c099da75f33_19 (e : Evidence) :
    review check_5c099da75f33_19 e = .refer ↔ directs check_5c099da75f33_19 e :=
  refer_iff check_5c099da75f33_19 e
example : tests check_5c099da75f33_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、法规、规章已有规定的，从其规定。
已有规定转致核对
-/
def check_cbae8a51b995_64 : Rule := ⟨"违反本条例规定的行为，", "法律、法规、规章", "已有规定", .existing⟩
theorem rule_cbae8a51b995_64 (e : Evidence) :
    review check_cbae8a51b995_64 e = .refer ↔ directs check_cbae8a51b995_64 e :=
  refer_iff check_cbae8a51b995_64 e
example : tests check_cbae8a51b995_64 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
