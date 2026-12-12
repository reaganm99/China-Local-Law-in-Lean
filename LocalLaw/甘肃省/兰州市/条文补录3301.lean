import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第二十一条（节选）　法律、法规对控烟工作另有规定的，从其规定。
另有规定转致核对
-/
def check_0910a5af7287_21 : Rule := ⟨"", "法律、法规对控烟工作", "另有规定", .alternative⟩
theorem rule_0910a5af7287_21 (e : Evidence) :
    review check_0910a5af7287_21 e = .refer ↔ directs check_0910a5af7287_21 e :=
  refer_iff check_0910a5af7287_21 e
example : tests check_0910a5af7287_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c7b9dc5af577_43 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_c7b9dc5af577_43 (e : Evidence) :
    review check_c7b9dc5af577_43 e = .refer ↔ directs check_c7b9dc5af577_43 e :=
  refer_iff check_c7b9dc5af577_43 e
example : tests check_c7b9dc5af577_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四条（节选）　法律对设区的市制定地方性法规事项另有规定的，从其规定。
另有规定转致核对
-/
def check_e40e3e9871ba_4 : Rule := ⟨"", "法律对设区的市制定地方性法规事项", "另有规定", .alternative⟩
theorem rule_e40e3e9871ba_4 (e : Evidence) :
    review check_e40e3e9871ba_4 e = .refer ↔ directs check_e40e3e9871ba_4 e :=
  refer_iff check_e40e3e9871ba_4 e
example : tests check_e40e3e9871ba_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第四十九条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_22902c37acd9_49 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_22902c37acd9_49 (e : Evidence) :
    review check_22902c37acd9_49 e = .refer ↔ directs check_22902c37acd9_49 e :=
  refer_iff check_22902c37acd9_49 e
example : tests check_22902c37acd9_49 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三十二条（节选）　违反本条例规定的其他行为，有关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_cb1297de6897_32 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有规定", .existing⟩
theorem rule_cb1297de6897_32 (e : Evidence) :
    review check_cb1297de6897_32 e = .refer ↔ directs check_cb1297de6897_32 e :=
  refer_iff check_cb1297de6897_32 e
example : tests check_cb1297de6897_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
