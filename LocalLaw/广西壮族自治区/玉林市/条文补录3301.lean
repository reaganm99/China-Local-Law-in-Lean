import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第四十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5958eb69a7e1_41 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5958eb69a7e1_41 (e : Evidence) :
    review check_5958eb69a7e1_41 e = .refer ↔ directs check_5958eb69a7e1_41 e :=
  refer_iff check_5958eb69a7e1_41 e
example : tests check_5958eb69a7e1_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_654e8fc2e62e_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_654e8fc2e62e_36 (e : Evidence) :
    review check_654e8fc2e62e_36 e = .refer ↔ directs check_654e8fc2e62e_36 e :=
  refer_iff check_654e8fc2e62e_36 e
example : tests check_654e8fc2e62e_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第三十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1a77aa2fed82_37 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_1a77aa2fed82_37 (e : Evidence) :
    review check_1a77aa2fed82_37 e = .refer ↔ directs check_1a77aa2fed82_37 e :=
  refer_iff check_1a77aa2fed82_37 e
example : tests check_1a77aa2fed82_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第五十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cd9587d1fa35_52 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_cd9587d1fa35_52 (e : Evidence) :
    review check_cd9587d1fa35_52 e = .refer ↔ directs check_cd9587d1fa35_52 e :=
  refer_iff check_cd9587d1fa35_52 e
example : tests check_cd9587d1fa35_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二条（节选）　本市城市规划区内古树名木的保护和管理，有关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_0b0dd09056fd_2 : Rule := ⟨"本市城市规划区内古树名木的保护和管理，", "有关法律、法规", "已有规定", .existing⟩
theorem rule_0b0dd09056fd_2 (e : Evidence) :
    review check_0b0dd09056fd_2 e = .refer ↔ directs check_0b0dd09056fd_2 e :=
  refer_iff check_0b0dd09056fd_2 e
example : tests check_0b0dd09056fd_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规、本自治区法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0b0dd09056fd_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、本自治区法规", "已有法律责任规定", .liability⟩
theorem rule_0b0dd09056fd_23 (e : Evidence) :
    review check_0b0dd09056fd_23 e = .refer ↔ directs check_0b0dd09056fd_23 e :=
  refer_iff check_0b0dd09056fd_23 e
example : tests check_0b0dd09056fd_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第十三条（节选）　违反本条例的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_52205bd049f5_13 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_52205bd049f5_13 (e : Evidence) :
    review check_52205bd049f5_13 e = .refer ↔ directs check_52205bd049f5_13 e :=
  refer_iff check_52205bd049f5_13 e
example : tests check_52205bd049f5_13 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_ff8c0b74d175_10 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_ff8c0b74d175_10 (e : Evidence) :
    review check_ff8c0b74d175_10 e = .refer ↔ directs check_ff8c0b74d175_10 e :=
  refer_iff check_ff8c0b74d175_10 e
example : tests check_ff8c0b74d175_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第二十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f9cf6eaa915d_21 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f9cf6eaa915d_21 (e : Evidence) :
    review check_f9cf6eaa915d_21 e = .refer ↔ directs check_f9cf6eaa915d_21 e :=
  refer_iff check_f9cf6eaa915d_21 e
example : tests check_f9cf6eaa915d_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5d82162787d4_15 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5d82162787d4_15 (e : Evidence) :
    review check_5d82162787d4_15 e = .refer ↔ directs check_5d82162787d4_15 e :=
  refer_iff check_5d82162787d4_15 e
example : tests check_5d82162787d4_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
