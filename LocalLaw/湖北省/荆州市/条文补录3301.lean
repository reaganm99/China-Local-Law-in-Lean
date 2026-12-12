import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第二十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_7c25b2964ba1_28 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_7c25b2964ba1_28 (e : Evidence) :
    review check_7c25b2964ba1_28 e = .refer ↔ directs check_7c25b2964ba1_28 e :=
  refer_iff check_7c25b2964ba1_28 e
example : tests check_7c25b2964ba1_28 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第三十五条（节选）　违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_de46115e1705_35 : Rule := ⟨"违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_de46115e1705_35 (e : Evidence) :
    review check_de46115e1705_35 e = .refer ↔ directs check_de46115e1705_35 e :=
  refer_iff check_de46115e1705_35 e
example : tests check_de46115e1705_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第三十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_cf7f1cc76ff7_30 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_cf7f1cc76ff7_30 (e : Evidence) :
    review check_cf7f1cc76ff7_30 e = .refer ↔ directs check_cf7f1cc76ff7_30 e :=
  refer_iff check_cf7f1cc76ff7_30 e
example : tests check_cf7f1cc76ff7_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_158a42322335_27 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_158a42322335_27 (e : Evidence) :
    review check_158a42322335_27 e = .refer ↔ directs check_158a42322335_27 e :=
  refer_iff check_158a42322335_27 e
example : tests check_158a42322335_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第四十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_da85bf6c716e_41 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_da85bf6c716e_41 (e : Evidence) :
    review check_da85bf6c716e_41 e = .refer ↔ directs check_da85bf6c716e_41 e :=
  refer_iff check_da85bf6c716e_41 e
example : tests check_da85bf6c716e_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_de020c3de45f_18 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_de020c3de45f_18 (e : Evidence) :
    review check_de020c3de45f_18 e = .refer ↔ directs check_de020c3de45f_18 e :=
  refer_iff check_de020c3de45f_18 e
example : tests check_de020c3de45f_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
