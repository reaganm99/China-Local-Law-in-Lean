import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_89e75b2d1ba3_19 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_89e75b2d1ba3_19 (e : Evidence) :
    review check_89e75b2d1ba3_19 e = .refer ↔ directs check_89e75b2d1ba3_19 e :=
  refer_iff check_89e75b2d1ba3_19 e
example : tests check_89e75b2d1ba3_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第四十二条（节选）　国家或省对地方性法规制定程序另有规定的，从其规定。
另有规定转致核对
-/
def check_3315e9bdf69c_42 : Rule := ⟨"", "国家或省对地方性法规制定程序", "另有规定", .alternative⟩
theorem rule_3315e9bdf69c_42 (e : Evidence) :
    review check_3315e9bdf69c_42 e = .refer ↔ directs check_3315e9bdf69c_42 e :=
  refer_iff check_3315e9bdf69c_42 e
example : tests check_3315e9bdf69c_42 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定；
处罚转致核对
-/
def check_46b432d5a4a8_19 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_46b432d5a4a8_19 (e : Evidence) :
    review check_46b432d5a4a8_19 e = .refer ↔ directs check_46b432d5a4a8_19 e :=
  refer_iff check_46b432d5a4a8_19 e
example : tests check_46b432d5a4a8_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十六条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_88d1553d1381_16 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_88d1553d1381_16 (e : Evidence) :
    review check_88d1553d1381_16 e = .refer ↔ directs check_88d1553d1381_16 e :=
  refer_iff check_88d1553d1381_16 e
example : tests check_88d1553d1381_16 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
