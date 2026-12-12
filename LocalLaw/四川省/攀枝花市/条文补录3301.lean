import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_9f0735402250_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_9f0735402250_6 (e : Evidence) :
    review check_9f0735402250_6 e = .refer ↔ directs check_9f0735402250_6 e :=
  refer_iff check_9f0735402250_6 e
example : tests check_9f0735402250_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第四十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f6dbdcda5567_42 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f6dbdcda5567_42 (e : Evidence) :
    review check_f6dbdcda5567_42 e = .refer ↔ directs check_f6dbdcda5567_42 e :=
  refer_iff check_f6dbdcda5567_42 e
example : tests check_f6dbdcda5567_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十九条（节选）　对于违反本条例规定的不文明行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_541bb13ef9fa_39 : Rule := ⟨"对于违反本条例规定的不文明行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_541bb13ef9fa_39 (e : Evidence) :
    review check_541bb13ef9fa_39 e = .refer ↔ directs check_541bb13ef9fa_39 e :=
  refer_iff check_541bb13ef9fa_39 e
example : tests check_541bb13ef9fa_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c23d817f35af_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_c23d817f35af_45 (e : Evidence) :
    review check_c23d817f35af_45 e = .refer ↔ directs check_c23d817f35af_45 e :=
  refer_iff check_c23d817f35af_45 e
example : tests check_c23d817f35af_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第二十条（节选）　违反本规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_db7acd05272a_20 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_db7acd05272a_20 (e : Evidence) :
    review check_db7acd05272a_20 e = .refer ↔ directs check_db7acd05272a_20 e :=
  refer_iff check_db7acd05272a_20 e
example : tests check_db7acd05272a_20 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
