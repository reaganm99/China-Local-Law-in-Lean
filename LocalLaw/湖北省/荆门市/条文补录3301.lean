import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_fcaf3647d60e_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_fcaf3647d60e_4 (e : Evidence) :
    review check_fcaf3647d60e_4 e = .refer ↔ directs check_fcaf3647d60e_4 e :=
  refer_iff check_fcaf3647d60e_4 e
example : tests check_fcaf3647d60e_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十九条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_ac4e1145cbad_39 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_ac4e1145cbad_39 (e : Evidence) :
    review check_ac4e1145cbad_39 e = .refer ↔ directs check_ac4e1145cbad_39 e :=
  refer_iff check_ac4e1145cbad_39 e
example : tests check_ac4e1145cbad_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_7d02ce5c07da_27 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_7d02ce5c07da_27 (e : Evidence) :
    review check_7d02ce5c07da_27 e = .refer ↔ directs check_7d02ce5c07da_27 e :=
  refer_iff check_7d02ce5c07da_27 e
example : tests check_7d02ce5c07da_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七十二条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_0369012b6af4_72 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_0369012b6af4_72 (e : Evidence) :
    review check_0369012b6af4_72 e = .refer ↔ directs check_0369012b6af4_72 e :=
  refer_iff check_0369012b6af4_72 e
example : tests check_0369012b6af4_72 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第三十一条（节选）　法律、法规对本办法规定的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_06aadd6bd363_31 : Rule := ⟨"", "法律、法规对本办法规定的事项", "另有规定", .alternative⟩
theorem rule_06aadd6bd363_31 (e : Evidence) :
    review check_06aadd6bd363_31 e = .refer ↔ directs check_06aadd6bd363_31 e :=
  refer_iff check_06aadd6bd363_31 e
example : tests check_06aadd6bd363_31 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第二十六条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_7f8ef39a9961_26 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_7f8ef39a9961_26 (e : Evidence) :
    review check_7f8ef39a9961_26 e = .refer ↔ directs check_7f8ef39a9961_26 e :=
  refer_iff check_7f8ef39a9961_26 e
example : tests check_7f8ef39a9961_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第四十七条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_9d27e3a0d5f8_47 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_9d27e3a0d5f8_47 (e : Evidence) :
    review check_9d27e3a0d5f8_47 e = .refer ↔ directs check_9d27e3a0d5f8_47 e :=
  refer_iff check_9d27e3a0d5f8_47 e
example : tests check_9d27e3a0d5f8_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第三十一条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_4f107cc1857d_31 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_4f107cc1857d_31 (e : Evidence) :
    review check_4f107cc1857d_31 e = .refer ↔ directs check_4f107cc1857d_31 e :=
  refer_iff check_4f107cc1857d_31 e
example : tests check_4f107cc1857d_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十六条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_b688ea95188a_26 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_b688ea95188a_26 (e : Evidence) :
    review check_b688ea95188a_26 e = .refer ↔ directs check_b688ea95188a_26 e :=
  refer_iff check_b688ea95188a_26 e
example : tests check_b688ea95188a_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十八条（节选）　违反本条例规定，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_4fc121543f21_28 : Rule := ⟨"违反本条例规定，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_4fc121543f21_28 (e : Evidence) :
    review check_4fc121543f21_28 e = .refer ↔ directs check_4fc121543f21_28 e :=
  refer_iff check_4fc121543f21_28 e
example : tests check_4fc121543f21_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第四十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_855748727ad2_41 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_855748727ad2_41 (e : Evidence) :
    review check_855748727ad2_41 e = .refer ↔ directs check_855748727ad2_41 e :=
  refer_iff check_855748727ad2_41 e
example : tests check_855748727ad2_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
