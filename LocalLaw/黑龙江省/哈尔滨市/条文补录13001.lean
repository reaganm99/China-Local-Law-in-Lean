import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十四条（节选）　房地产经纪从业人员应当由其执业的房地产经纪机构通过房地产经纪网上管理和服务平台办理实名登记，未实名登记的不得承接房地产经纪业务。
同句分段核对义务与禁止
-/
def check_149080b38a14_14 : Rule :=
  ⟨⟨"房地产经纪从业人员", .duty, "由其执业的房地产经纪机构通过房地产经纪网上管理和服务平台办理实名登记"⟩, ⟨"未实名登记的", .ban, "承接房地产经纪业务"⟩⟩
theorem rule_149080b38a14_14 (a b : Evidence) :
    review check_149080b38a14_14 a b =
      (interpret check_149080b38a14_14.first.mode .yes, interpret check_149080b38a14_14.second.mode .yes) ↔
      (a.applies check_149080b38a14_14.first = .yes ∧ a.occurrence check_149080b38a14_14.first = .yes) ∧
      (b.applies check_149080b38a14_14.second = .yes ∧ b.occurrence check_149080b38a14_14.second = .yes) :=
  review_iff check_149080b38a14_14 a b
example : tests check_149080b38a14_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十二条（节选）　国有企业事业单位终止，其单位档案应当向同级综合档案馆移交，人事档案应当移交给人力资源和社会保障部门保管。
同句分段核对义务与义务
-/
def check_0dff670eab84_12 : Rule :=
  ⟨⟨"国有企业事业单位终止，其单位档案", .duty, "向同级综合档案馆移交"⟩, ⟨"人事档案", .duty, "移交给人力资源和社会保障部门保管"⟩⟩
theorem rule_0dff670eab84_12 (a b : Evidence) :
    review check_0dff670eab84_12 a b =
      (interpret check_0dff670eab84_12.first.mode .yes, interpret check_0dff670eab84_12.second.mode .yes) ↔
      (a.applies check_0dff670eab84_12.first = .yes ∧ a.occurrence check_0dff670eab84_12.first = .yes) ∧
      (b.applies check_0dff670eab84_12.second = .yes ∧ b.occurrence check_0dff670eab84_12.second = .yes) :=
  review_iff check_0dff670eab84_12 a b
example : tests check_0dff670eab84_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十三条（节选）　公益性墓地，不得安葬本乡（镇）村民以外其他人员的骨灰，不得收取经营性费用。
同句分段核对禁止与禁止
-/
def check_1b7ca53c8619_23 : Rule :=
  ⟨⟨"公益性墓地，", .ban, "安葬本乡（镇）村民以外其他人员的骨灰"⟩, ⟨"", .ban, "收取经营性费用"⟩⟩
theorem rule_1b7ca53c8619_23 (a b : Evidence) :
    review check_1b7ca53c8619_23 a b =
      (interpret check_1b7ca53c8619_23.first.mode .yes, interpret check_1b7ca53c8619_23.second.mode .yes) ↔
      (a.applies check_1b7ca53c8619_23.first = .yes ∧ a.occurrence check_1b7ca53c8619_23.first = .yes) ∧
      (b.applies check_1b7ca53c8619_23.second = .yes ∧ b.occurrence check_1b7ca53c8619_23.second = .yes) :=
  review_iff check_1b7ca53c8619_23 a b
example : tests check_1b7ca53c8619_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
