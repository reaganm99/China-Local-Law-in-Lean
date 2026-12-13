import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十条（节选）　因负伤造成长期医疗费用个人负担较重的人员，医疗机构应当按照规定适当减免医疗费用，医疗保障主管部门应当按照规定给予医疗救助。
并列分句核对义务与义务
-/
def check_1de8a7f27c28_20 : Rule :=
  ⟨⟨"因负伤造成长期医疗费用个人负担较重的人员，医疗机构", .duty, "按照规定适当减免医疗费用"⟩, ⟨"医疗保障主管部门", .duty, "按照规定给予医疗救助"⟩⟩
theorem rule_1de8a7f27c28_20 (a b : Evidence) :
    review check_1de8a7f27c28_20 a b =
      (interpret check_1de8a7f27c28_20.first.mode .yes, interpret check_1de8a7f27c28_20.second.mode .yes) ↔
      (a.applies check_1de8a7f27c28_20.first = .yes ∧ a.occurrence check_1de8a7f27c28_20.first = .yes) ∧
      (b.applies check_1de8a7f27c28_20.second = .yes ∧ b.occurrence check_1de8a7f27c28_20.second = .yes) :=
  review_iff check_1de8a7f27c28_20 a b
example : tests check_1de8a7f27c28_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十九条（节选）　依照法律、法规规定，应当由文化主管部门依法实施的行政处罚，文化主管部门可以依法委托同级文化市场综合行政执法机构实施。
并列分句核对义务与可选行为
-/
def check_4d444733aee1_39 : Rule :=
  ⟨⟨"依照法律、法规规定，", .duty, "由文化主管部门依法实施的行政处罚"⟩, ⟨"文化主管部门", .option, "依法委托同级文化市场综合行政执法机构实施"⟩⟩
theorem rule_4d444733aee1_39 (a b : Evidence) :
    review check_4d444733aee1_39 a b =
      (interpret check_4d444733aee1_39.first.mode .yes, interpret check_4d444733aee1_39.second.mode .yes) ↔
      (a.applies check_4d444733aee1_39.first = .yes ∧ a.occurrence check_4d444733aee1_39.first = .yes) ∧
      (b.applies check_4d444733aee1_39.second = .yes ∧ b.occurrence check_4d444733aee1_39.second = .yes) :=
  review_iff check_4d444733aee1_39 a b
example : tests check_4d444733aee1_39 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
