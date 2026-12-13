import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十九条（节选）　个人应当树立文明、健康、理性、绿色、节俭的消费理念，外出用餐应当按需合理点餐、适量取餐、节约用餐。
同句分段核对义务与义务
-/
def check_c455d5cc0af8_19 : Rule :=
  ⟨⟨"个人", .duty, "树立文明、健康、理性、绿色、节俭的消费理念"⟩, ⟨"外出用餐", .duty, "按需合理点餐、适量取餐、节约用餐"⟩⟩
theorem rule_c455d5cc0af8_19 (a b : Evidence) :
    review check_c455d5cc0af8_19 a b =
      (interpret check_c455d5cc0af8_19.first.mode .yes, interpret check_c455d5cc0af8_19.second.mode .yes) ↔
      (a.applies check_c455d5cc0af8_19.first = .yes ∧ a.occurrence check_c455d5cc0af8_19.first = .yes) ∧
      (b.applies check_c455d5cc0af8_19.second = .yes ∧ b.occurrence check_c455d5cc0af8_19.second = .yes) :=
  review_iff check_c455d5cc0af8_19 a b
example : tests check_c455d5cc0af8_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十一条（节选）　新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等，应当配建、增建停车场，配建停车场应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
同句分段核对义务与义务
-/
def check_70263bde4585_11 : Rule :=
  ⟨⟨"新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等，", .duty, "配建、增建停车场"⟩, ⟨"配建停车场", .duty, "与主体工程同步设计、同步施工、同步验收、同步交付使用"⟩⟩
theorem rule_70263bde4585_11 (a b : Evidence) :
    review check_70263bde4585_11 a b =
      (interpret check_70263bde4585_11.first.mode .yes, interpret check_70263bde4585_11.second.mode .yes) ↔
      (a.applies check_70263bde4585_11.first = .yes ∧ a.occurrence check_70263bde4585_11.first = .yes) ∧
      (b.applies check_70263bde4585_11.second = .yes ∧ b.occurrence check_70263bde4585_11.second = .yes) :=
  review_iff check_70263bde4585_11 a b
example : tests check_70263bde4585_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十一条（节选）　村民在保护区域内原址修建房屋，应当依法审批，其建（构）筑物布局、体量、色彩应当与周边景观、环境相协调。
同句分段核对义务与义务
-/
def check_f31e7a2909a0_21 : Rule :=
  ⟨⟨"村民在保护区域内原址修建房屋，", .duty, "依法审批"⟩, ⟨"其建（构）筑物布局、体量、色彩", .duty, "与周边景观、环境相协调"⟩⟩
theorem rule_f31e7a2909a0_21 (a b : Evidence) :
    review check_f31e7a2909a0_21 a b =
      (interpret check_f31e7a2909a0_21.first.mode .yes, interpret check_f31e7a2909a0_21.second.mode .yes) ↔
      (a.applies check_f31e7a2909a0_21.first = .yes ∧ a.occurrence check_f31e7a2909a0_21.first = .yes) ∧
      (b.applies check_f31e7a2909a0_21.second = .yes ∧ b.occurrence check_f31e7a2909a0_21.second = .yes) :=
  review_iff check_f31e7a2909a0_21 a b
example : tests check_f31e7a2909a0_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
