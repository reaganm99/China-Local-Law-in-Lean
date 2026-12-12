import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1b4b68a579c9_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1b4b68a579c9_35 (e : Evidence) :
    review check_1b4b68a579c9_35 e = .refer ↔ directs check_1b4b68a579c9_35 e :=
  refer_iff check_1b4b68a579c9_35 e
example : tests check_1b4b68a579c9_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十一条（节选）　涉及文化古迹和具有纪念意义的建筑，维护管理责任人对其外立面实施装饰装修、改造、维护等行为，法律法规有特别规定的，从其规定。
已有规定转致核对
-/
def check_d2c355d8f302_11 : Rule := ⟨"涉及文化古迹和具有纪念意义的建筑，维护管理责任人对其外立面实施装饰装修、改造、维护等行为，", "法律法规", "有特别规定", .existing⟩
theorem rule_d2c355d8f302_11 (e : Evidence) :
    review check_d2c355d8f302_11 e = .refer ↔ directs check_d2c355d8f302_11 e :=
  refer_iff check_d2c355d8f302_11 e
example : tests check_d2c355d8f302_11 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第十条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4dbe3a627dbe_10 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_4dbe3a627dbe_10 (e : Evidence) :
    review check_4dbe3a627dbe_10 e = .refer ↔ directs check_4dbe3a627dbe_10 e :=
  refer_iff check_4dbe3a627dbe_10 e
example : tests check_4dbe3a627dbe_10 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_bc323a212755_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_bc323a212755_30 (e : Evidence) :
    review check_bc323a212755_30 e = .refer ↔ directs check_bc323a212755_30 e :=
  refer_iff check_bc323a212755_30 e
example : tests check_bc323a212755_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a37af1cb31b6_29 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_a37af1cb31b6_29 (e : Evidence) :
    review check_a37af1cb31b6_29 e = .refer ↔ directs check_a37af1cb31b6_29 e :=
  refer_iff check_a37af1cb31b6_29 e
example : tests check_a37af1cb31b6_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十九条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_521d6bdf6a3e_19 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_521d6bdf6a3e_19 (e : Evidence) :
    review check_521d6bdf6a3e_19 e = .refer ↔ directs check_521d6bdf6a3e_19 e :=
  refer_iff check_521d6bdf6a3e_19 e
example : tests check_521d6bdf6a3e_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文节选
第十五条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_847742aa417b_15 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_847742aa417b_15 (e : Evidence) :
    review check_847742aa417b_15 e = .refer ↔ directs check_847742aa417b_15 e :=
  refer_iff check_847742aa417b_15 e
example : tests check_847742aa417b_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_97fb5d52596e_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_97fb5d52596e_23 (e : Evidence) :
    review check_97fb5d52596e_23 e = .refer ↔ directs check_97fb5d52596e_23 e :=
  refer_iff check_97fb5d52596e_23 e
example : tests check_97fb5d52596e_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_807655db570e_20 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_807655db570e_20 (e : Evidence) :
    review check_807655db570e_20 e = .refer ↔ directs check_807655db570e_20 e :=
  refer_iff check_807655db570e_20 e
example : tests check_807655db570e_20 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
