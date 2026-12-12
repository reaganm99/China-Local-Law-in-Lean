import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_75f8636c416e_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_75f8636c416e_7 (e : Evidence) :
    review check_75f8636c416e_7 e = .refer ↔ directs check_75f8636c416e_7 e :=
  refer_iff check_75f8636c416e_7 e
example : tests check_75f8636c416e_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4b13ea9cd0e2_36 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_4b13ea9cd0e2_36 (e : Evidence) :
    review check_4b13ea9cd0e2_36 e = .refer ↔ directs check_4b13ea9cd0e2_36 e :=
  refer_iff check_4b13ea9cd0e2_36 e
example : tests check_4b13ea9cd0e2_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_68bf4bd9a833_25 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_68bf4bd9a833_25 (e : Evidence) :
    review check_68bf4bd9a833_25 e = .refer ↔ directs check_68bf4bd9a833_25 e :=
  refer_iff check_68bf4bd9a833_25 e
example : tests check_68bf4bd9a833_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第五十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b3e9e3a88205_54 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b3e9e3a88205_54 (e : Evidence) :
    review check_b3e9e3a88205_54 e = .refer ↔ directs check_b3e9e3a88205_54 e :=
  refer_iff check_b3e9e3a88205_54 e
example : tests check_b3e9e3a88205_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_81a53972a5c9_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_81a53972a5c9_26 (e : Evidence) :
    review check_81a53972a5c9_26 e = .refer ↔ directs check_81a53972a5c9_26 e :=
  refer_iff check_81a53972a5c9_26 e
example : tests check_81a53972a5c9_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
