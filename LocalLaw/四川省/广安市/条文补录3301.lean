import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_a86f31bf00d7_10 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_a86f31bf00d7_10 (e : Evidence) :
    review check_a86f31bf00d7_10 e = .refer ↔ directs check_a86f31bf00d7_10 e :=
  refer_iff check_a86f31bf00d7_10 e
example : tests check_a86f31bf00d7_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第三条（节选）　法律、法规对城市公共汽车客运安全已有规定的，从其规定。
已有规定转致核对
-/
def check_8c036ffcaf24_3 : Rule := ⟨"", "法律、法规对城市公共汽车客运安全", "已有规定", .existing⟩
theorem rule_8c036ffcaf24_3 (e : Evidence) :
    review check_8c036ffcaf24_3 e = .refer ↔ directs check_8c036ffcaf24_3 e :=
  refer_iff check_8c036ffcaf24_3 e
example : tests check_8c036ffcaf24_3 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二十八条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_35c5acb87b53_28 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_35c5acb87b53_28 (e : Evidence) :
    review check_35c5acb87b53_28 e = .refer ↔ directs check_35c5acb87b53_28 e :=
  refer_iff check_35c5acb87b53_28 e
example : tests check_35c5acb87b53_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二条（节选）　邓小平故里历史文化遗存的保护、管理和传承、利用，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_23d23624f703_2 : Rule := ⟨"邓小平故里历史文化遗存的保护、管理和传承、利用，", "法律法规", "已有规定", .existing⟩
theorem rule_23d23624f703_2 (e : Evidence) :
    review check_23d23624f703_2 e = .refer ↔ directs check_23d23624f703_2 e :=
  refer_iff check_23d23624f703_2 e
example : tests check_23d23624f703_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
