import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_526414e6e088_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_526414e6e088_31 (e : Evidence) :
    review check_526414e6e088_31 e = .refer ↔ directs check_526414e6e088_31 e :=
  refer_iff check_526414e6e088_31 e
example : tests check_526414e6e088_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第三十六条（节选）　违反本条例，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_80299e21f8eb_36 : Rule := ⟨"违反本条例，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_80299e21f8eb_36 (e : Evidence) :
    review check_80299e21f8eb_36 e = .refer ↔ directs check_80299e21f8eb_36 e :=
  refer_iff check_80299e21f8eb_36 e
example : tests check_80299e21f8eb_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二条（节选）　法律、法规对农业生产排水和工业废水处理另有规定的，从其规定。
另有规定转致核对
-/
def check_81ad4ce469b3_2 : Rule := ⟨"", "法律、法规对农业生产排水和工业废水处理", "另有规定", .alternative⟩
theorem rule_81ad4ce469b3_2 (e : Evidence) :
    review check_81ad4ce469b3_2 e = .refer ↔ directs check_81ad4ce469b3_2 e :=
  refer_iff check_81ad4ce469b3_2 e
example : tests check_81ad4ce469b3_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十八条（节选）　对违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_50efdab57984_28 : Rule := ⟨"对违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_50efdab57984_28 (e : Evidence) :
    review check_50efdab57984_28 e = .refer ↔ directs check_50efdab57984_28 e :=
  refer_iff check_50efdab57984_28 e
example : tests check_50efdab57984_28 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二条（节选）　对生产经营场所、宗教活动场所、文物保护单位、历史建筑、历史文化街区、风景名胜区等范围内的房屋安全管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_706422380809_2 : Rule := ⟨"对生产经营场所、宗教活动场所、文物保护单位、历史建筑、历史文化街区、风景名胜区等范围内的房屋安全管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_706422380809_2 (e : Evidence) :
    review check_706422380809_2 e = .refer ↔ directs check_706422380809_2 e :=
  refer_iff check_706422380809_2 e
example : tests check_706422380809_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三十八条（节选）　对违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_c5c7a528b6c9_38 : Rule := ⟨"对违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_c5c7a528b6c9_38 (e : Evidence) :
    review check_c5c7a528b6c9_38 e = .refer ↔ directs check_c5c7a528b6c9_38 e :=
  refer_iff check_c5c7a528b6c9_38 e
example : tests check_c5c7a528b6c9_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十一条（节选）　对违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_0f57e5f208ac_31 : Rule := ⟨"对违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_0f57e5f208ac_31 (e : Evidence) :
    review check_0f57e5f208ac_31 e = .refer ↔ directs check_0f57e5f208ac_31 e :=
  refer_iff check_0f57e5f208ac_31 e
example : tests check_0f57e5f208ac_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_915e26d67ffc_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_915e26d67ffc_31 (e : Evidence) :
    review check_915e26d67ffc_31 e = .refer ↔ directs check_915e26d67ffc_31 e :=
  refer_iff check_915e26d67ffc_31 e
example : tests check_915e26d67ffc_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
