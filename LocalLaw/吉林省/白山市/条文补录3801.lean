import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第十七条（节选）　城市管理行政执法部门依法实施查封、扣押措施，应当遵守法律法规规定的条件、程序和期限。
遵守执行核对
-/
def check_081176c8c6fd_17 : Rule := ⟨"城市管理行政执法部门依法实施查封、扣押措施，", none, .observe, "法律法规规定的条件、程序和期限",
    "法律法规规定的条件、程序和期限", [], none⟩
theorem rule_081176c8c6fd_17 (e : Evidence) :
    review check_081176c8c6fd_17 e = .unmet ↔ gap check_081176c8c6fd_17 e :=
  gap_iff check_081176c8c6fd_17 e
example : tests check_081176c8c6fd_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第三条（节选）　城市绿化应当遵循政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则。
原则适用核对
-/
def check_a3f9aa505df8_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则",
    "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则", [], none⟩
theorem rule_a3f9aa505df8_3 (e : Evidence) :
    review check_a3f9aa505df8_3 e = .unmet ↔ gap check_a3f9aa505df8_3 e :=
  gap_iff check_a3f9aa505df8_3 e
example : tests check_a3f9aa505df8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十五条（节选）　挖掘城市道路应当遵循精心组织、保证安全、注重环保、文明施工的原则。
原则适用核对
-/
def check_d42ab9f75bbe_25 : Rule := ⟨"挖掘城市道路", none, .principle, "精心组织、保证安全、注重环保、文明施工的原则",
    "精心组织", ["保证安全", "注重环保", "文明施工"], none⟩
theorem rule_d42ab9f75bbe_25 (e : Evidence) :
    review check_d42ab9f75bbe_25 e = .unmet ↔ gap check_d42ab9f75bbe_25 e :=
  gap_iff check_d42ab9f75bbe_25 e
example : tests check_d42ab9f75bbe_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第三条（节选）　杨靖宇将军殉国地的保护，应当遵循统筹规划、保护为主、合理利用的原则。
原则适用核对
-/
def check_a37af1cb31b6_3 : Rule := ⟨"杨靖宇将军殉国地的保护，", none, .principle, "统筹规划、保护为主、合理利用的原则",
    "统筹规划、保护为主、合理利用的原则", [], none⟩
theorem rule_a37af1cb31b6_3 (e : Evidence) :
    review check_a37af1cb31b6_3 e = .unmet ↔ gap check_a37af1cb31b6_3 e :=
  gap_iff check_a37af1cb31b6_3 e
example : tests check_a37af1cb31b6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环、规划引领、统筹推进、因地制宜、政府引导、社会参与的原则。
原则适用核对
-/
def check_521d6bdf6a3e_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、统筹推进、因地制宜、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、因地制宜、政府引导、社会参与的原则", [], none⟩
theorem rule_521d6bdf6a3e_3 (e : Evidence) :
    review check_521d6bdf6a3e_3 e = .unmet ↔ gap check_521d6bdf6a3e_3 e :=
  gap_iff check_521d6bdf6a3e_3 e
example : tests check_521d6bdf6a3e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第九条（节选）　编制详细规划应当依据国土空间总体规划，将海绵城市控制指标及相关要求纳入其中。
依规办理核对
-/
def check_521d6bdf6a3e_9 : Rule := ⟨"编制详细规划", none, .applyRule, "国土空间总体规划",
    "国土空间总体规划", [], some "将海绵城市控制指标及相关要求纳入其中"⟩
theorem rule_521d6bdf6a3e_9 (e : Evidence) :
    review check_521d6bdf6a3e_9 e = .unmet ↔ gap check_521d6bdf6a3e_9 e :=
  gap_iff check_521d6bdf6a3e_9 e
example : tests check_521d6bdf6a3e_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十五条（节选）　市、县（市、区）人民政府、企业事业单位和其他组织应当按照国家有关规定优先采购和使用节能环保产品、设备和设施。
依规办理核对
-/
def check_5aec7c0eed10_15 : Rule := ⟨"市、县（市、区）人民政府、企业事业单位和其他组织", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "优先采购和使用节能环保产品、设备和设施"⟩
theorem rule_5aec7c0eed10_15 (e : Evidence) :
    review check_5aec7c0eed10_15 e = .unmet ↔ gap check_5aec7c0eed10_15 e :=
  gap_iff check_5aec7c0eed10_15 e
example : tests check_5aec7c0eed10_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第三条（节选）　石人血泪山的保护，应当遵循统筹规划、保护为主、合理利用、加强管理的原则。
原则适用核对
-/
def check_97fb5d52596e_3 : Rule := ⟨"石人血泪山的保护，", none, .principle, "统筹规划、保护为主、合理利用、加强管理的原则",
    "统筹规划、保护为主、合理利用、加强管理的原则", [], none⟩
theorem rule_97fb5d52596e_3 (e : Evidence) :
    review check_97fb5d52596e_3 e = .unmet ↔ gap check_97fb5d52596e_3 e :=
  gap_iff check_97fb5d52596e_3 e
example : tests check_97fb5d52596e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
