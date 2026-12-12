import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六十五条（节选）　违反本条例规定的有关行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d79d5dd38fd4_65 : Rule := ⟨"违反本条例规定的有关行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_d79d5dd38fd4_65 (e : Evidence) :
    review check_d79d5dd38fd4_65 e = .refer ↔ directs check_d79d5dd38fd4_65 e :=
  refer_iff check_d79d5dd38fd4_65 e
example : tests check_d79d5dd38fd4_65 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第二十九条（节选）　违反本条例规定的有关行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_db5909ecc6ec_29 : Rule := ⟨"违反本条例规定的有关行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_db5909ecc6ec_29 (e : Evidence) :
    review check_db5909ecc6ec_29 e = .refer ↔ directs check_db5909ecc6ec_29 e :=
  refer_iff check_db5909ecc6ec_29 e
example : tests check_db5909ecc6ec_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第四十条（节选）　违反本条例规定实施不文明行为，法律法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_8449a2a20fc1_40 : Rule := ⟨"违反本条例规定实施不文明行为，", "法律法规", "已有行政处罚规定", .penalty⟩
theorem rule_8449a2a20fc1_40 (e : Evidence) :
    review check_8449a2a20fc1_40 e = .refer ↔ directs check_8449a2a20fc1_40 e :=
  refer_iff check_8449a2a20fc1_40 e
example : tests check_8449a2a20fc1_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ad368ed28607_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ad368ed28607_47 (e : Evidence) :
    review check_ad368ed28607_47 e = .refer ↔ directs check_ad368ed28607_47 e :=
  refer_iff check_ad368ed28607_47 e
example : tests check_ad368ed28607_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_2c8d2bc94a76_23 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_2c8d2bc94a76_23 (e : Evidence) :
    review check_2c8d2bc94a76_23 e = .refer ↔ directs check_2c8d2bc94a76_23 e :=
  refer_iff check_2c8d2bc94a76_23 e
example : tests check_2c8d2bc94a76_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
