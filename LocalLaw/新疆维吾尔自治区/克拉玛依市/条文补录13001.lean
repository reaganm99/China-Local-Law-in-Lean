import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十四条（节选）　提案人提出的议案应当有案由、案据和方案，提出的地方性法规案应当附法规草案文本和说明。
同句分段核对义务与义务
-/
def check_7867c84ff0fc_24 : Rule :=
  ⟨⟨"提案人提出的议案", .duty, "有案由、案据和方案"⟩, ⟨"提出的地方性法规案", .duty, "附法规草案文本和说明"⟩⟩
theorem rule_7867c84ff0fc_24 (a b : Evidence) :
    review check_7867c84ff0fc_24 a b =
      (interpret check_7867c84ff0fc_24.first.mode .yes, interpret check_7867c84ff0fc_24.second.mode .yes) ↔
      (a.applies check_7867c84ff0fc_24.first = .yes ∧ a.occurrence check_7867c84ff0fc_24.first = .yes) ∧
      (b.applies check_7867c84ff0fc_24.second = .yes ∧ b.occurrence check_7867c84ff0fc_24.second = .yes) :=
  review_iff check_7867c84ff0fc_24 a b
example : tests check_7867c84ff0fc_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当对露天焚烧、餐饮油烟超标排放、祭祀烧纸等行为组织巡查，发现违法行为的应当及时制止，并按照网格化管理要求向城市管理行政执法部门报告。
同句分段核对义务与义务
-/
def check_d3d6930a6fa9_13 : Rule :=
  ⟨⟨"乡（镇）人民政府、街道办事处", .duty, "对露天焚烧、餐饮油烟超标排放、祭祀烧纸等行为组织巡查"⟩, ⟨"发现违法行为的", .duty, "及时制止，并按照网格化管理要求向城市管理行政执法部门报告"⟩⟩
theorem rule_d3d6930a6fa9_13 (a b : Evidence) :
    review check_d3d6930a6fa9_13 a b =
      (interpret check_d3d6930a6fa9_13.first.mode .yes, interpret check_d3d6930a6fa9_13.second.mode .yes) ↔
      (a.applies check_d3d6930a6fa9_13.first = .yes ∧ a.occurrence check_d3d6930a6fa9_13.first = .yes) ∧
      (b.applies check_d3d6930a6fa9_13.second = .yes ∧ b.occurrence check_d3d6930a6fa9_13.second = .yes) :=
  review_iff check_d3d6930a6fa9_13 a b
example : tests check_d3d6930a6fa9_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
