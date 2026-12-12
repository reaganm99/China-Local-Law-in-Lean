import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_351d3dfb8959_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_351d3dfb8959_38 (e : Evidence) :
    review check_351d3dfb8959_38 e = .refer ↔ directs check_351d3dfb8959_38 e :=
  refer_iff check_351d3dfb8959_38 e
example : tests check_351d3dfb8959_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第九条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_27c17fb32b75_9 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_27c17fb32b75_9 (e : Evidence) :
    review check_27c17fb32b75_9 e = .refer ↔ directs check_27c17fb32b75_9 e :=
  refer_iff check_27c17fb32b75_9 e
example : tests check_27c17fb32b75_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十五条（节选）　法律、法规及保护规划对保护责任人的责任有特别规定的，从其规定。
已有规定转致核对
-/
def check_05671ee0ffd9_35 : Rule := ⟨"", "法律、法规及保护规划对保护责任人的责任", "有特别规定", .existing⟩
theorem rule_05671ee0ffd9_35 (e : Evidence) :
    review check_05671ee0ffd9_35 e = .refer ↔ directs check_05671ee0ffd9_35 e :=
  refer_iff check_05671ee0ffd9_35 e
example : tests check_05671ee0ffd9_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第五十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_05671ee0ffd9_52 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_05671ee0ffd9_52 (e : Evidence) :
    review check_05671ee0ffd9_52 e = .refer ↔ directs check_05671ee0ffd9_52 e :=
  refer_iff check_05671ee0ffd9_52 e
example : tests check_05671ee0ffd9_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第三十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7794bf47bbd3_32 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7794bf47bbd3_32 (e : Evidence) :
    review check_7794bf47bbd3_32 e = .refer ↔ directs check_7794bf47bbd3_32 e :=
  refer_iff check_7794bf47bbd3_32 e
example : tests check_7794bf47bbd3_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四十二条（节选）　对于违反本条例规定的不文明行为，法律、法规已经有处罚规定的，从其规定。
处罚转致核对
-/
def check_7271edafc76c_42 : Rule := ⟨"对于违反本条例规定的不文明行为，", "法律、法规", "已经有处罚规定", .penalty⟩
theorem rule_7271edafc76c_42 (e : Evidence) :
    review check_7271edafc76c_42 e = .refer ↔ directs check_7271edafc76c_42 e :=
  refer_iff check_7271edafc76c_42 e
example : tests check_7271edafc76c_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_23566d75acb0_28 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_23566d75acb0_28 (e : Evidence) :
    review check_23566d75acb0_28 e = .refer ↔ directs check_23566d75acb0_28 e :=
  refer_iff check_23566d75acb0_28 e
example : tests check_23566d75acb0_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9ddc0d9a03f8_34 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_9ddc0d9a03f8_34 (e : Evidence) :
    review check_9ddc0d9a03f8_34 e = .refer ↔ directs check_9ddc0d9a03f8_34 e :=
  refer_iff check_9ddc0d9a03f8_34 e
example : tests check_9ddc0d9a03f8_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二十八条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_c33ddbb2cd12_28 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_c33ddbb2cd12_28 (e : Evidence) :
    review check_c33ddbb2cd12_28 e = .refer ↔ directs check_c33ddbb2cd12_28 e :=
  refer_iff check_c33ddbb2cd12_28 e
example : tests check_c33ddbb2cd12_28 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
