import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第四十条（节选）　法律、法规对物业服务用房另有规定的，从其规定。
另有规定转致核对
-/
def check_fce4f4cb8ec2_40 : Rule := ⟨"", "法律、法规对物业服务用房", "另有规定", .alternative⟩
theorem rule_fce4f4cb8ec2_40 (e : Evidence) :
    review check_fce4f4cb8ec2_40 e = .refer ↔ directs check_fce4f4cb8ec2_40 e :=
  refer_iff check_fce4f4cb8ec2_40 e
example : tests check_fce4f4cb8ec2_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_00137d7bc0d4_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_00137d7bc0d4_6 (e : Evidence) :
    review check_00137d7bc0d4_6 e = .refer ↔ directs check_00137d7bc0d4_6 e :=
  refer_iff check_00137d7bc0d4_6 e
example : tests check_00137d7bc0d4_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十七条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_b5e6b62656eb_37 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_b5e6b62656eb_37 (e : Evidence) :
    review check_b5e6b62656eb_37 e = .refer ↔ directs check_b5e6b62656eb_37 e :=
  refer_iff check_b5e6b62656eb_37 e
example : tests check_b5e6b62656eb_37 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三十五条（节选）　违反本条例规定实施不文明行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_230b6b215b5e_35 : Rule := ⟨"违反本条例规定实施不文明行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_230b6b215b5e_35 (e : Evidence) :
    review check_230b6b215b5e_35 e = .refer ↔ directs check_230b6b215b5e_35 e :=
  refer_iff check_230b6b215b5e_35 e
example : tests check_230b6b215b5e_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第三十二条（节选）　对违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1b6df95c55ff_32 : Rule := ⟨"对违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1b6df95c55ff_32 (e : Evidence) :
    review check_1b6df95c55ff_32 e = .refer ↔ directs check_1b6df95c55ff_32 e :=
  refer_iff check_1b6df95c55ff_32 e
example : tests check_1b6df95c55ff_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十六条（节选）　其他违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b5ce8fb7e257_26 : Rule := ⟨"其他违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b5ce8fb7e257_26 (e : Evidence) :
    review check_b5ce8fb7e257_26 e = .refer ↔ directs check_b5ce8fb7e257_26 e :=
  refer_iff check_b5ce8fb7e257_26 e
example : tests check_b5ce8fb7e257_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_3a9cfdb4771e_27 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_3a9cfdb4771e_27 (e : Evidence) :
    review check_3a9cfdb4771e_27 e = .refer ↔ directs check_3a9cfdb4771e_27 e :=
  refer_iff check_3a9cfdb4771e_27 e
example : tests check_3a9cfdb4771e_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
