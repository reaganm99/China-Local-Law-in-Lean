import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十三条（节选）　审议结果报告应当包括议案的主要内容，听取和采纳有关机关、组织和提议案人意见的情况，审议意见等内容，必要时可以以附件作详细说明。
相邻行为分别核对义务与可选行为
-/
def check_fc288d91b5cd_33 : Rule :=
  ⟨⟨"审议结果报告", .duty, "包括议案的主要内容，听取和采纳有关机关、组织和提议案人意见的情况，审议意见等内容"⟩, ⟨"必要时", .option, "以附件作详细说明"⟩⟩
theorem rule_fc288d91b5cd_33 (a b : Evidence) :
    review check_fc288d91b5cd_33 a b =
      (interpret check_fc288d91b5cd_33.first.mode .yes, interpret check_fc288d91b5cd_33.second.mode .yes) ↔
      (a.applies check_fc288d91b5cd_33.first = .yes ∧ a.occurrence check_fc288d91b5cd_33.first = .yes) ∧
      (b.applies check_fc288d91b5cd_33.second = .yes ∧ b.occurrence check_fc288d91b5cd_33.second = .yes) :=
  review_iff check_fc288d91b5cd_33 a b
example : tests check_fc288d91b5cd_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十六条（节选）　建设单位不得在海绵城市建设过程中，违反相关强制性标准降低工程质量，不得擅自变更经施工图审查机构审查通过的海绵城市设施设计内容。
相邻行为分别核对禁止与禁止
-/
def check_f4b7430b8971_16 : Rule :=
  ⟨⟨"建设单位", .ban, "在海绵城市建设过程中，违反相关强制性标准降低工程质量"⟩, ⟨"", .ban, "擅自变更经施工图审查机构审查通过的海绵城市设施设计内容"⟩⟩
theorem rule_f4b7430b8971_16 (a b : Evidence) :
    review check_f4b7430b8971_16 a b =
      (interpret check_f4b7430b8971_16.first.mode .yes, interpret check_f4b7430b8971_16.second.mode .yes) ↔
      (a.applies check_f4b7430b8971_16.first = .yes ∧ a.occurrence check_f4b7430b8971_16.first = .yes) ∧
      (b.applies check_f4b7430b8971_16.second = .yes ∧ b.occurrence check_f4b7430b8971_16.second = .yes) :=
  review_iff check_f4b7430b8971_16 a b
example : tests check_f4b7430b8971_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
