import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十二条（节选）　罢免案应当写明罢免理由，并且提供有关的材料。
同一义务下的连续要求记录
-/
def check_04048ecbfdd0_52 : Rule :=
  ⟨"罢免案", ["写明罢免理由", "并且提供有关的材料"]⟩
theorem rule_04048ecbfdd0_52 (e : Evidence) :
    complete check_04048ecbfdd0_52 e = true ↔ e.sameCase = true ∧ e.context check_04048ecbfdd0_52.subject = .yes ∧
      (∃ a ∈ check_04048ecbfdd0_52.actions, documented check_04048ecbfdd0_52 e a = true) ∧
      ∀ a ∈ check_04048ecbfdd0_52.actions, e.applicable a = .no ∨ documented check_04048ecbfdd0_52 e a = true :=
  complete_iff check_04048ecbfdd0_52 e
set_option maxRecDepth 4096 in
example : tests check_04048ecbfdd0_52 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第四条（节选）　城市水土保持工作应当坚持预防为主、全面规划、综合防治、因地制宜、加强管理、注重效益的方针，坚持开发利用与治理保护相结合的原则。
同一义务下的连续要求记录
-/
def check_57e9a59c4355_4 : Rule :=
  ⟨"城市水土保持工作", ["坚持预防为主、全面规划、综合防治、因地制宜、加强管理、注重效益的方针", "坚持开发利用与治理保护相结合的原则"]⟩
theorem rule_57e9a59c4355_4 (e : Evidence) :
    complete check_57e9a59c4355_4 e = true ↔ e.sameCase = true ∧ e.context check_57e9a59c4355_4.subject = .yes ∧
      (∃ a ∈ check_57e9a59c4355_4.actions, documented check_57e9a59c4355_4 e a = true) ∧
      ∀ a ∈ check_57e9a59c4355_4.actions, e.applicable a = .no ∨ documented check_57e9a59c4355_4 e a = true :=
  complete_iff check_57e9a59c4355_4 e
set_option maxRecDepth 4096 in
example : tests check_57e9a59c4355_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第九条（节选）　景区旅游服务网点应当统一规划，合理布局。
同一义务下的连续要求记录
-/
def check_93f65d7999e0_9 : Rule :=
  ⟨"景区旅游服务网点", ["统一规划", "合理布局"]⟩
theorem rule_93f65d7999e0_9 (e : Evidence) :
    complete check_93f65d7999e0_9 e = true ↔ e.sameCase = true ∧ e.context check_93f65d7999e0_9.subject = .yes ∧
      (∃ a ∈ check_93f65d7999e0_9.actions, documented check_93f65d7999e0_9 e a = true) ∧
      ∀ a ∈ check_93f65d7999e0_9.actions, e.applicable a = .no ∨ documented check_93f65d7999e0_9 e a = true :=
  complete_iff check_93f65d7999e0_9 e
set_option maxRecDepth 4096 in
example : tests check_93f65d7999e0_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十九条（节选）　企业应当依照竞业限制合同的约定，向负有竞业限制义务的原员工按年度支付一定的补偿费。
同一义务下的连续要求记录
-/
def check_047e107cf487_39 : Rule :=
  ⟨"企业", ["依照竞业限制合同的约定", "向负有竞业限制义务的原员工按年度支付一定的补偿费"]⟩
theorem rule_047e107cf487_39 (e : Evidence) :
    complete check_047e107cf487_39 e = true ↔ e.sameCase = true ∧ e.context check_047e107cf487_39.subject = .yes ∧
      (∃ a ∈ check_047e107cf487_39.actions, documented check_047e107cf487_39 e a = true) ∧
      ∀ a ∈ check_047e107cf487_39.actions, e.applicable a = .no ∨ documented check_047e107cf487_39 e a = true :=
  complete_iff check_047e107cf487_39 e
set_option maxRecDepth 4096 in
example : tests check_047e107cf487_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
