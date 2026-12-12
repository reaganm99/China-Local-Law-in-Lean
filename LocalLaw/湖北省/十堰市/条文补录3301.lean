import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_e85621a53e60_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_e85621a53e60_3 (e : Evidence) :
    review check_e85621a53e60_3 e = .refer ↔ directs check_e85621a53e60_3 e :=
  refer_iff check_e85621a53e60_3 e
example : tests check_e85621a53e60_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十二条（节选）　违反本条例，法律法规有规定的，从其规定；
已有规定转致核对
-/
def check_2c1429b4073b_52 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_2c1429b4073b_52 (e : Evidence) :
    review check_2c1429b4073b_52 e = .refer ↔ directs check_2c1429b4073b_52 e :=
  refer_iff check_2c1429b4073b_52 e
example : tests check_2c1429b4073b_52 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第三十一条（节选）　违反本条例，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_2fa121d39c19_31 : Rule := ⟨"违反本条例，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_2fa121d39c19_31 (e : Evidence) :
    review check_2fa121d39c19_31 e = .refer ↔ directs check_2fa121d39c19_31 e :=
  refer_iff check_2fa121d39c19_31 e
example : tests check_2fa121d39c19_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十五条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_3641c42cccde_25 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_3641c42cccde_25 (e : Evidence) :
    review check_3641c42cccde_25 e = .refer ↔ directs check_3641c42cccde_25 e :=
  refer_iff check_3641c42cccde_25 e
example : tests check_3641c42cccde_25 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第三十五条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_cc817380cd62_35 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_cc817380cd62_35 (e : Evidence) :
    review check_cc817380cd62_35 e = .refer ↔ directs check_cc817380cd62_35 e :=
  refer_iff check_cc817380cd62_35 e
example : tests check_cc817380cd62_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三十五条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_9ac9a2dbc9d8_35 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_9ac9a2dbc9d8_35 (e : Evidence) :
    review check_9ac9a2dbc9d8_35 e = .refer ↔ directs check_9ac9a2dbc9d8_35 e :=
  refer_iff check_9ac9a2dbc9d8_35 e
example : tests check_9ac9a2dbc9d8_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第四十二条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_5a029a726531_42 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_5a029a726531_42 (e : Evidence) :
    review check_5a029a726531_42 e = .refer ↔ directs check_5a029a726531_42 e :=
  refer_iff check_5a029a726531_42 e
example : tests check_5a029a726531_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十六条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_c55f873407d4_56 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_c55f873407d4_56 (e : Evidence) :
    review check_c55f873407d4_56 e = .refer ↔ directs check_c55f873407d4_56 e :=
  refer_iff check_c55f873407d4_56 e
example : tests check_c55f873407d4_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十八条（节选）　违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_b0528f446874_18 : Rule := ⟨"违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_b0528f446874_18 (e : Evidence) :
    review check_b0528f446874_18 e = .refer ↔ directs check_b0528f446874_18 e :=
  refer_iff check_b0528f446874_18 e
example : tests check_b0528f446874_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
