import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二条（节选）　法律法规对水资源管理已有规定的，从其规定。
已有规定转致核对
-/
def check_0c97cf09bbbb_2 : Rule := ⟨"", "法律法规对水资源管理", "已有规定", .existing⟩
theorem rule_0c97cf09bbbb_2 (e : Evidence) :
    review check_0c97cf09bbbb_2 e = .refer ↔ directs check_0c97cf09bbbb_2 e :=
  refer_iff check_0c97cf09bbbb_2 e
example : tests check_0c97cf09bbbb_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_edf68f6de4a6_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_edf68f6de4a6_26 (e : Evidence) :
    review check_edf68f6de4a6_26 e = .refer ↔ directs check_edf68f6de4a6_26 e :=
  refer_iff check_edf68f6de4a6_26 e
example : tests check_edf68f6de4a6_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4c63a627c2ee_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_4c63a627c2ee_43 (e : Evidence) :
    review check_4c63a627c2ee_43 e = .refer ↔ directs check_4c63a627c2ee_43 e :=
  refer_iff check_4c63a627c2ee_43 e
example : tests check_4c63a627c2ee_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十九条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_23e49bfa13ee_19 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_23e49bfa13ee_19 (e : Evidence) :
    review check_23e49bfa13ee_19 e = .refer ↔ directs check_23e49bfa13ee_19 e :=
  refer_iff check_23e49bfa13ee_19 e
example : tests check_23e49bfa13ee_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
