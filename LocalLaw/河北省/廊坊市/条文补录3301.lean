import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十九条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c37eababe586_29 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_c37eababe586_29 (e : Evidence) :
    review check_c37eababe586_29 e = .refer ↔ directs check_c37eababe586_29 e :=
  refer_iff check_c37eababe586_29 e
example : tests check_c37eababe586_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_3fee6be7c462_48 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_3fee6be7c462_48 (e : Evidence) :
    review check_3fee6be7c462_48 e = .refer ↔ directs check_3fee6be7c462_48 e :=
  refer_iff check_3fee6be7c462_48 e
example : tests check_3fee6be7c462_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十七条（节选）　违反本规定，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e3cf3aa6b199_17 : Rule := ⟨"违反本规定，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_e3cf3aa6b199_17 (e : Evidence) :
    review check_e3cf3aa6b199_17 e = .refer ↔ directs check_e3cf3aa6b199_17 e :=
  refer_iff check_e3cf3aa6b199_17 e
example : tests check_e3cf3aa6b199_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第二十八条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ed712c418b8c_28 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_ed712c418b8c_28 (e : Evidence) :
    review check_ed712c418b8c_28 e = .refer ↔ directs check_ed712c418b8c_28 e :=
  refer_iff check_ed712c418b8c_28 e
example : tests check_ed712c418b8c_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f974640b952f_46 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f974640b952f_46 (e : Evidence) :
    review check_f974640b952f_46 e = .refer ↔ directs check_f974640b952f_46 e :=
  refer_iff check_f974640b952f_46 e
example : tests check_f974640b952f_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
