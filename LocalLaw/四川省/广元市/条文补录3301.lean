import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d683bfa29475_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d683bfa29475_29 (e : Evidence) :
    review check_d683bfa29475_29 e = .refer ↔ directs check_d683bfa29475_29 e :=
  refer_iff check_d683bfa29475_29 e
example : tests check_d683bfa29475_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_76ff025e8a28_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_76ff025e8a28_49 (e : Evidence) :
    review check_76ff025e8a28_49 e = .refer ↔ directs check_76ff025e8a28_49 e :=
  refer_iff check_76ff025e8a28_49 e
example : tests check_76ff025e8a28_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b4f5e94db980_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_b4f5e94db980_30 (e : Evidence) :
    review check_b4f5e94db980_30 e = .refer ↔ directs check_b4f5e94db980_30 e :=
  refer_iff check_b4f5e94db980_30 e
example : tests check_b4f5e94db980_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f0810309e45a_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f0810309e45a_29 (e : Evidence) :
    review check_f0810309e45a_29 e = .refer ↔ directs check_f0810309e45a_29 e :=
  refer_iff check_f0810309e45a_29 e
example : tests check_f0810309e45a_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第四十二条（节选）　违反本条例规定的，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4ee2f5f66ba0_42 : Rule := ⟨"违反本条例规定的，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_4ee2f5f66ba0_42 (e : Evidence) :
    review check_4ee2f5f66ba0_42 e = .refer ↔ directs check_4ee2f5f66ba0_42 e :=
  refer_iff check_4ee2f5f66ba0_42 e
example : tests check_4ee2f5f66ba0_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二条（节选）　已经被公布为文物、历史建筑和烈士纪念设施的红色革命遗址遗迹，相关法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_51abef99a56e_2 : Rule := ⟨"已经被公布为文物、历史建筑和烈士纪念设施的红色革命遗址遗迹，", "相关法律法规", "已有规定", .existing⟩
theorem rule_51abef99a56e_2 (e : Evidence) :
    review check_51abef99a56e_2 e = .refer ↔ directs check_51abef99a56e_2 e :=
  refer_iff check_51abef99a56e_2 e
example : tests check_51abef99a56e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第三十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_51abef99a56e_34 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_51abef99a56e_34 (e : Evidence) :
    review check_51abef99a56e_34 e = .refer ↔ directs check_51abef99a56e_34 e :=
  refer_iff check_51abef99a56e_34 e
example : tests check_51abef99a56e_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
