import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_344d81a25f43_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_344d81a25f43_5 (e : Evidence) :
    review check_344d81a25f43_5 e = .refer ↔ directs check_344d81a25f43_5 e :=
  refer_iff check_344d81a25f43_5 e
example : tests check_344d81a25f43_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十八条（节选）　违反本条例规定，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6181c52bb955_38 : Rule := ⟨"违反本条例规定，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_6181c52bb955_38 (e : Evidence) :
    review check_6181c52bb955_38 e = .refer ↔ directs check_6181c52bb955_38 e :=
  refer_iff check_6181c52bb955_38 e
example : tests check_6181c52bb955_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第二条（节选）　法律、法规对和美乡村建设已有规定的，从其规定。
已有规定转致核对
-/
def check_a64400ca802b_2 : Rule := ⟨"", "法律、法规对和美乡村建设", "已有规定", .existing⟩
theorem rule_a64400ca802b_2 (e : Evidence) :
    review check_a64400ca802b_2 e = .refer ↔ directs check_a64400ca802b_2 e :=
  refer_iff check_a64400ca802b_2 e
example : tests check_a64400ca802b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二条（节选）　法律、法规对机动车停车场的规划与建设、服务与管理等活动已有规定的，从其规定。
已有规定转致核对
-/
def check_0eab1c420efe_2 : Rule := ⟨"", "法律、法规对机动车停车场的规划与建设、服务与管理等活动", "已有规定", .existing⟩
theorem rule_0eab1c420efe_2 (e : Evidence) :
    review check_0eab1c420efe_2 e = .refer ↔ directs check_0eab1c420efe_2 e :=
  refer_iff check_0eab1c420efe_2 e
example : tests check_0eab1c420efe_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
