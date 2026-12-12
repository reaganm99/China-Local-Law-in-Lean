import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，从其规定。
处罚转致核对
-/
def check_6c24c17b7428_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已作出处罚规定", .penalty⟩
theorem rule_6c24c17b7428_40 (e : Evidence) :
    review check_6c24c17b7428_40 e = .refer ↔ directs check_6c24c17b7428_40 e :=
  refer_iff check_6c24c17b7428_40 e
example : tests check_6c24c17b7428_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_0cdb35d78054_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_0cdb35d78054_5 (e : Evidence) :
    review check_0cdb35d78054_5 e = .refer ↔ directs check_0cdb35d78054_5 e :=
  refer_iff check_0cdb35d78054_5 e
example : tests check_0cdb35d78054_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第三十一条（节选）　违反本条例规定的其他行为，有关法律、法规已作出处罚规定的，从其规定。
处罚转致核对
-/
def check_381442d90b91_31 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已作出处罚规定", .penalty⟩
theorem rule_381442d90b91_31 (e : Evidence) :
    review check_381442d90b91_31 e = .refer ↔ directs check_381442d90b91_31 e :=
  refer_iff check_381442d90b91_31 e
example : tests check_381442d90b91_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_3e4fb5724ef6_29 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_3e4fb5724ef6_29 (e : Evidence) :
    review check_3e4fb5724ef6_29 e = .refer ↔ directs check_3e4fb5724ef6_29 e :=
  refer_iff check_3e4fb5724ef6_29 e
example : tests check_3e4fb5724ef6_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、湿地、饮用水水源地、城市公园、森林公园内山体水体的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_0a46cba3cfdc_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、湿地、饮用水水源地、城市公园、森林公园内山体水体的保护", "另有规定", .alternative⟩
theorem rule_0a46cba3cfdc_2 (e : Evidence) :
    review check_0a46cba3cfdc_2 e = .refer ↔ directs check_0a46cba3cfdc_2 e :=
  refer_iff check_0a46cba3cfdc_2 e
example : tests check_0a46cba3cfdc_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第三十六条（节选）　违反本条例规定的其他行为，有关法律、法规已作出处罚规定的，从其规定。
处罚转致核对
-/
def check_0aa6eda68f80_36 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已作出处罚规定", .penalty⟩
theorem rule_0aa6eda68f80_36 (e : Evidence) :
    review check_0aa6eda68f80_36 e = .refer ↔ directs check_0aa6eda68f80_36 e :=
  refer_iff check_0aa6eda68f80_36 e
example : tests check_0aa6eda68f80_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第四十一条（节选）　违反本条例，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_b11a3c6d4e53_41 : Rule := ⟨"违反本条例，", "法律法规", "另有规定", .alternative⟩
theorem rule_b11a3c6d4e53_41 (e : Evidence) :
    review check_b11a3c6d4e53_41 e = .refer ↔ directs check_b11a3c6d4e53_41 e :=
  refer_iff check_b11a3c6d4e53_41 e
example : tests check_b11a3c6d4e53_41 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
