import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十三条（节选）　违反本条例规定，相关法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1191758c33a3_43 : Rule := ⟨"违反本条例规定，", "相关法律法规", "已有法律责任规定", .liability⟩
theorem rule_1191758c33a3_43 (e : Evidence) :
    review check_1191758c33a3_43 e = .refer ↔ directs check_1191758c33a3_43 e :=
  refer_iff check_1191758c33a3_43 e
example : tests check_1191758c33a3_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第五十五条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5d78b5f33c4b_55 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_5d78b5f33c4b_55 (e : Evidence) :
    review check_5d78b5f33c4b_55 e = .refer ↔ directs check_5d78b5f33c4b_55 e :=
  refer_iff check_5d78b5f33c4b_55 e
example : tests check_5d78b5f33c4b_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五十五条（节选）　对违反本条例的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c0c1300d0bb2_55 : Rule := ⟨"对违反本条例的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_c0c1300d0bb2_55 (e : Evidence) :
    review check_c0c1300d0bb2_55 e = .refer ↔ directs check_c0c1300d0bb2_55 e :=
  refer_iff check_c0c1300d0bb2_55 e
example : tests check_c0c1300d0bb2_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_37a0abc9ece6_42 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_37a0abc9ece6_42 (e : Evidence) :
    review check_37a0abc9ece6_42 e = .refer ↔ directs check_37a0abc9ece6_42 e :=
  refer_iff check_37a0abc9ece6_42 e
example : tests check_37a0abc9ece6_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十六条（节选）　对违反本条例的行为，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_0f896e9abd33_36 : Rule := ⟨"对违反本条例的行为，", "法律法规", "有规定", .existing⟩
theorem rule_0f896e9abd33_36 (e : Evidence) :
    review check_0f896e9abd33_36 e = .refer ↔ directs check_0f896e9abd33_36 e :=
  refer_iff check_0f896e9abd33_36 e
example : tests check_0f896e9abd33_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_4ef4e43f5313_42 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_4ef4e43f5313_42 (e : Evidence) :
    review check_4ef4e43f5313_42 e = .refer ↔ directs check_4ef4e43f5313_42 e :=
  refer_iff check_4ef4e43f5313_42 e
example : tests check_4ef4e43f5313_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三十五条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_75e68386fdae_35 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_75e68386fdae_35 (e : Evidence) :
    review check_75e68386fdae_35 e = .refer ↔ directs check_75e68386fdae_35 e :=
  refer_iff check_75e68386fdae_35 e
example : tests check_75e68386fdae_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第二十一条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4166e0b9b397_21 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_4166e0b9b397_21 (e : Evidence) :
    review check_4166e0b9b397_21 e = .refer ↔ directs check_4166e0b9b397_21 e :=
  refer_iff check_4166e0b9b397_21 e
example : tests check_4166e0b9b397_21 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第四十一条（节选）　违反本条例规定，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_78435a9a53f3_41 : Rule := ⟨"违反本条例规定，", "法律法规", "有规定", .existing⟩
theorem rule_78435a9a53f3_41 (e : Evidence) :
    review check_78435a9a53f3_41 e = .refer ↔ directs check_78435a9a53f3_41 e :=
  refer_iff check_78435a9a53f3_41 e
example : tests check_78435a9a53f3_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第二十三条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_0fd1376cb0b7_23 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_0fd1376cb0b7_23 (e : Evidence) :
    review check_0fd1376cb0b7_23 e = .refer ↔ directs check_0fd1376cb0b7_23 e :=
  refer_iff check_0fd1376cb0b7_23 e
example : tests check_0fd1376cb0b7_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第三十二条（节选）　违反本条例规定，相关法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_47a37fefe171_32 : Rule := ⟨"违反本条例规定，", "相关法律法规", "已有法律责任规定", .liability⟩
theorem rule_47a37fefe171_32 (e : Evidence) :
    review check_47a37fefe171_32 e = .refer ↔ directs check_47a37fefe171_32 e :=
  refer_iff check_47a37fefe171_32 e
example : tests check_47a37fefe171_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
