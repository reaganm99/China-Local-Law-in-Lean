import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十九条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_23b6aaa64ac6_39 : Rule := ⟨"违反本条例规定实施不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_23b6aaa64ac6_39 (e : Evidence) :
    review check_23b6aaa64ac6_39 e = .refer ↔ directs check_23b6aaa64ac6_39 e :=
  refer_iff check_23b6aaa64ac6_39 e
example : tests check_23b6aaa64ac6_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规、辽宁省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5ddcb8b48d9d_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规、辽宁省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5ddcb8b48d9d_34 (e : Evidence) :
    review check_5ddcb8b48d9d_34 e = .refer ↔ directs check_5ddcb8b48d9d_34 e :=
  refer_iff check_5ddcb8b48d9d_34 e
example : tests check_5ddcb8b48d9d_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规、辽宁省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a5e490a7b2b_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规、辽宁省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2a5e490a7b2b_31 (e : Evidence) :
    review check_2a5e490a7b2b_31 e = .refer ↔ directs check_2a5e490a7b2b_31 e :=
  refer_iff check_2a5e490a7b2b_31 e
example : tests check_2a5e490a7b2b_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规、辽宁省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0e10219e9434_40 : Rule := ⟨"违反本条例规定，", "法律、行政法规、辽宁省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0e10219e9434_40 (e : Evidence) :
    review check_0e10219e9434_40 e = .refer ↔ directs check_0e10219e9434_40 e :=
  refer_iff check_0e10219e9434_40 e
example : tests check_0e10219e9434_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二条（节选）　法律、法规对畜禽养殖污染防治另有规定的，从其规定。
另有规定转致核对
-/
def check_52fbd9d273eb_2 : Rule := ⟨"", "法律、法规对畜禽养殖污染防治", "另有规定", .alternative⟩
theorem rule_52fbd9d273eb_2 (e : Evidence) :
    review check_52fbd9d273eb_2 e = .refer ↔ directs check_52fbd9d273eb_2 e :=
  refer_iff check_52fbd9d273eb_2 e
example : tests check_52fbd9d273eb_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第三十五条（节选）　违反本条例规定的其他违法行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_52fbd9d273eb_35 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_52fbd9d273eb_35 (e : Evidence) :
    review check_52fbd9d273eb_35 e = .refer ↔ directs check_52fbd9d273eb_35 e :=
  refer_iff check_52fbd9d273eb_35 e
example : tests check_52fbd9d273eb_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
