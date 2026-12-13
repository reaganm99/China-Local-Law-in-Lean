import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十条（节选）　城镇排水设施覆盖范围内的排水单位和个人，应当将污水排入城镇污水设施；尚未覆盖的地区，应当按国家有关规定处理，防止污水直接排放。
同句分段核对义务与义务
-/
def check_6b0da92686d8_10 : Rule :=
  ⟨⟨"城镇排水设施覆盖范围内的排水单位和个人，", .duty, "将污水排入城镇污水设施"⟩, ⟨"尚未覆盖的地区，", .duty, "按国家有关规定处理，防止污水直接排放"⟩⟩
theorem rule_6b0da92686d8_10 (a b : Evidence) :
    review check_6b0da92686d8_10 a b =
      (interpret check_6b0da92686d8_10.first.mode .yes, interpret check_6b0da92686d8_10.second.mode .yes) ↔
      (a.applies check_6b0da92686d8_10.first = .yes ∧ a.occurrence check_6b0da92686d8_10.first = .yes) ∧
      (b.applies check_6b0da92686d8_10.second = .yes ∧ b.occurrence check_6b0da92686d8_10.second = .yes) :=
  review_iff check_6b0da92686d8_10 a b
example : tests check_6b0da92686d8_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十三条（节选）　对非物质文化遗产代表性项目的利用，应当尊重其原真形式和文化内涵，不得歪曲、贬损、滥用和过度开发。
同句分段核对义务与禁止
-/
def check_008e04bcb31b_23 : Rule :=
  ⟨⟨"对非物质文化遗产代表性项目的利用，", .duty, "尊重其原真形式和文化内涵"⟩, ⟨"", .ban, "歪曲、贬损、滥用和过度开发"⟩⟩
theorem rule_008e04bcb31b_23 (a b : Evidence) :
    review check_008e04bcb31b_23 a b =
      (interpret check_008e04bcb31b_23.first.mode .yes, interpret check_008e04bcb31b_23.second.mode .yes) ↔
      (a.applies check_008e04bcb31b_23.first = .yes ∧ a.occurrence check_008e04bcb31b_23.first = .yes) ∧
      (b.applies check_008e04bcb31b_23.second = .yes ∧ b.occurrence check_008e04bcb31b_23.second = .yes) :=
  review_iff check_008e04bcb31b_23 a b
example : tests check_008e04bcb31b_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十六条（节选）　非物质文化遗产保护机构可以依法接受组织或者个人捐赠资金、资料和实物，并建立健全管理使用制度，任何组织和个人不得侵占、挪用。
同句分段核对可选行为与禁止
-/
def check_008e04bcb31b_36 : Rule :=
  ⟨⟨"非物质文化遗产保护机构", .option, "依法接受组织或者个人捐赠资金、资料和实物，并建立健全管理使用制度"⟩, ⟨"任何组织和个人", .ban, "侵占、挪用"⟩⟩
theorem rule_008e04bcb31b_36 (a b : Evidence) :
    review check_008e04bcb31b_36 a b =
      (interpret check_008e04bcb31b_36.first.mode .yes, interpret check_008e04bcb31b_36.second.mode .yes) ↔
      (a.applies check_008e04bcb31b_36.first = .yes ∧ a.occurrence check_008e04bcb31b_36.first = .yes) ∧
      (b.applies check_008e04bcb31b_36.second = .yes ∧ b.occurrence check_008e04bcb31b_36.second = .yes) :=
  review_iff check_008e04bcb31b_36 a b
example : tests check_008e04bcb31b_36 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
