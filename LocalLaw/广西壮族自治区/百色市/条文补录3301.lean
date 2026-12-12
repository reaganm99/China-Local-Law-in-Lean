import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ab2bef1e2114_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_ab2bef1e2114_29 (e : Evidence) :
    review check_ab2bef1e2114_29 e = .refer ↔ directs check_ab2bef1e2114_29 e :=
  refer_iff check_ab2bef1e2114_29 e
example : tests check_ab2bef1e2114_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二条（节选）　停车场的规划、建设、使用和管理，其他法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_d8bfaac483b1_2 : Rule := ⟨"停车场的规划、建设、使用和管理，", "其他法律、法规", "有规定", .existing⟩
theorem rule_d8bfaac483b1_2 (e : Evidence) :
    review check_d8bfaac483b1_2 e = .refer ↔ directs check_d8bfaac483b1_2 e :=
  refer_iff check_d8bfaac483b1_2 e
example : tests check_d8bfaac483b1_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d8bfaac483b1_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d8bfaac483b1_35 (e : Evidence) :
    review check_d8bfaac483b1_35 e = .refer ↔ directs check_d8bfaac483b1_35 e :=
  refer_iff check_d8bfaac483b1_35 e
example : tests check_d8bfaac483b1_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二条（节选）　自然保护区、风景名胜区、水源保护区、湿地公园、森林公园等区域的城市绿化，以及古树名木的保护和管理，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_b254d3e25eaa_2 : Rule := ⟨"自然保护区、风景名胜区、水源保护区、湿地公园、森林公园等区域的城市绿化，以及古树名木的保护和管理，", "法律、法规", "已有规定", .existing⟩
theorem rule_b254d3e25eaa_2 (e : Evidence) :
    review check_b254d3e25eaa_2 e = .refer ↔ directs check_b254d3e25eaa_2 e :=
  refer_iff check_b254d3e25eaa_2 e
example : tests check_b254d3e25eaa_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第二十七条（节选）　法律法规对扬尘污染防治活动以及监督管理已有规定的，从其规定。
已有规定转致核对
-/
def check_dda2eaa1bdba_27 : Rule := ⟨"", "法律法规对扬尘污染防治活动以及监督管理", "已有规定", .existing⟩
theorem rule_dda2eaa1bdba_27 (e : Evidence) :
    review check_dda2eaa1bdba_27 e = .refer ↔ directs check_dda2eaa1bdba_27 e :=
  refer_iff check_dda2eaa1bdba_27 e
example : tests check_dda2eaa1bdba_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1f6e60c8bd0c_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_1f6e60c8bd0c_30 (e : Evidence) :
    review check_1f6e60c8bd0c_30 e = .refer ↔ directs check_1f6e60c8bd0c_30 e :=
  refer_iff check_1f6e60c8bd0c_30 e
example : tests check_1f6e60c8bd0c_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十三条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_a34a827487c2_13 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_a34a827487c2_13 (e : Evidence) :
    review check_a34a827487c2_13 e = .refer ↔ directs check_a34a827487c2_13 e :=
  refer_iff check_a34a827487c2_13 e
example : tests check_a34a827487c2_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
