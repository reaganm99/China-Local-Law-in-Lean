import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第三十一条（节选）　市人民政府住房和城乡建设、自然资源和规划等主管部门应当编制村民住宅配套设施设置规范和乡村风貌导则。区县（市）住房和城乡建设主管部门应当编制符合村民生产生活需要的村民住宅建筑设计图集。
两项义务分句核对
-/
def check_3b7e8ad42dc8_31 : Rule :=
  ⟨⟨"市人民政府住房和城乡建设、自然资源和规划等主管部门", .must, "编制村民住宅配套设施设置规范和乡村风貌导则"⟩, ⟨"区县（市）住房和城乡建设主管部门", .must, "编制符合村民生产生活需要的村民住宅建筑设计图集"⟩⟩
theorem rule_3b7e8ad42dc8_31 (e : Evidence) :
    review check_3b7e8ad42dc8_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3b7e8ad42dc8_31.first = .yes ∧ e.happened true check_3b7e8ad42dc8_31.first = desired .must) ∧
      (e.applies false check_3b7e8ad42dc8_31.second = .yes ∧ e.happened false check_3b7e8ad42dc8_31.second = desired .must) :=
  both_iff check_3b7e8ad42dc8_31 e
example : tests check_3b7e8ad42dc8_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十六条（节选）　街道办事处应当自建或者依托第三方设立具备全托、日托、上门照护等综合功能的居家养老服务中心，在社区设立具备日间照料等功能的居家养老服务站。居家养老服务组织应当配备与服务项目相适应的场所、设施设备和工作人员；
两项义务分句核对
-/
def check_74641ee329ee_16 : Rule :=
  ⟨⟨"街道办事处", .must, "自建或者依托第三方设立具备全托、日托、上门照护等综合功能的居家养老服务中心，在社区设立具备日间照料等功能的居家养老服务站"⟩, ⟨"居家养老服务组织", .must, "配备与服务项目相适应的场所、设施设备和工作人员"⟩⟩
theorem rule_74641ee329ee_16 (e : Evidence) :
    review check_74641ee329ee_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_74641ee329ee_16.first = .yes ∧ e.happened true check_74641ee329ee_16.first = desired .must) ∧
      (e.applies false check_74641ee329ee_16.second = .yes ∧ e.happened false check_74641ee329ee_16.second = desired .must) :=
  both_iff check_74641ee329ee_16 e
example : tests check_74641ee329ee_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十条（节选）　长沙市人民政府、宁乡市人民政府应当建立资金补偿、实物补偿等多元化补偿机制和政策支持、技术培训等扶持机制。宁乡市人民政府应当支持和引导沩山风景名胜区内的村（居）民发展生态农业和旅游服务业。
两项义务分句核对
-/
def check_169b04385274_10 : Rule :=
  ⟨⟨"长沙市人民政府、宁乡市人民政府", .must, "建立资金补偿、实物补偿等多元化补偿机制和政策支持、技术培训等扶持机制"⟩, ⟨"宁乡市人民政府", .must, "支持和引导沩山风景名胜区内的村（居）民发展生态农业和旅游服务业"⟩⟩
theorem rule_169b04385274_10 (e : Evidence) :
    review check_169b04385274_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_169b04385274_10.first = .yes ∧ e.happened true check_169b04385274_10.first = desired .must) ∧
      (e.applies false check_169b04385274_10.second = .yes ∧ e.happened false check_169b04385274_10.second = desired .must) :=
  both_iff check_169b04385274_10 e
example : tests check_169b04385274_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第七条（节选）　单位和个人应当增强生活垃圾源头减量和分类意识，遵守生活垃圾管理规定，履行生活垃圾源头减量和分类投放义务，不得混合投放和随意丢弃、抛撒、倾倒、焚烧生活垃圾。
先义务后禁止分句核对
-/
def check_9a13eacbc090_7 : Rule :=
  ⟨⟨"单位和个人", .must, "增强生活垃圾源头减量和分类意识，遵守生活垃圾管理规定，履行生活垃圾源头减量和分类投放义务"⟩, ⟨"单位和个人", .mustNot, "混合投放和随意丢弃、抛撒、倾倒、焚烧生活垃圾"⟩⟩
theorem rule_9a13eacbc090_7 (e : Evidence) :
    review check_9a13eacbc090_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9a13eacbc090_7.first = .yes ∧ e.happened true check_9a13eacbc090_7.first = desired .must) ∧
      (e.applies false check_9a13eacbc090_7.second = .yes ∧ e.happened false check_9a13eacbc090_7.second = desired .mustNot) :=
  both_iff check_9a13eacbc090_7 e
example : tests check_9a13eacbc090_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
