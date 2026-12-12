import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五十三条（节选）　常务委员会行使立法、监督、讨论决定重大事项、任免国家机关工作人员等职权的活动，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9873515ea450_53 : Rule := ⟨"常务委员会行使立法、监督、讨论决定重大事项、任免国家机关工作人员等职权的活动，", "法律、法规", "另有规定", .alternative⟩
theorem rule_9873515ea450_53 (e : Evidence) :
    review check_9873515ea450_53 e = .refer ↔ directs check_9873515ea450_53 e :=
  refer_iff check_9873515ea450_53 e
example : tests check_9873515ea450_53 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第二十条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_30883d445a01_20 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_30883d445a01_20 (e : Evidence) :
    review check_30883d445a01_20 e = .refer ↔ directs check_30883d445a01_20 e :=
  refer_iff check_30883d445a01_20 e
example : tests check_30883d445a01_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十六条（节选）　法律、法规对登记时限另有规定的，从其规定。
另有规定转致核对
-/
def check_d00e61dcbfa1_16 : Rule := ⟨"", "法律、法规对登记时限", "另有规定", .alternative⟩
theorem rule_d00e61dcbfa1_16 (e : Evidence) :
    review check_d00e61dcbfa1_16 e = .refer ↔ directs check_d00e61dcbfa1_16 e :=
  refer_iff check_d00e61dcbfa1_16 e
example : tests check_d00e61dcbfa1_16 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十一条（节选）　法律、法规对集体土地范围内房屋登记另有规定的，从其规定。
另有规定转致核对
-/
def check_d00e61dcbfa1_71 : Rule := ⟨"", "法律、法规对集体土地范围内房屋登记", "另有规定", .alternative⟩
theorem rule_d00e61dcbfa1_71 (e : Evidence) :
    review check_d00e61dcbfa1_71 e = .refer ↔ directs check_d00e61dcbfa1_71 e :=
  refer_iff check_d00e61dcbfa1_71 e
example : tests check_d00e61dcbfa1_71 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
