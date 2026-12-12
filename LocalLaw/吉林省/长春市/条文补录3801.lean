import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第二条（节选）　凡在本市行政区域内的部门、单位和个人应当遵守本条例。
遵守执行核对
-/
def check_b9d7096a1780_2 : Rule := ⟨"凡在本市行政区域内的部门、单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b9d7096a1780_2 (e : Evidence) :
    review check_b9d7096a1780_2 e = .unmet ↔ gap check_b9d7096a1780_2 e :=
  gap_iff check_b9d7096a1780_2 e
example : tests check_b9d7096a1780_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第四条（节选）　全民健身活动应当坚持政府主导、社会支持、全民参与、依法管理、科学文明的原则。
原则适用核对
-/
def check_a12901c45cbf_4 : Rule := ⟨"全民健身活动", none, .principle, "政府主导、社会支持、全民参与、依法管理、科学文明的原则",
    "政府主导、社会支持、全民参与、依法管理、科学文明的原则", [], none⟩
theorem rule_a12901c45cbf_4 (e : Evidence) :
    review check_a12901c45cbf_4 e = .unmet ↔ gap check_a12901c45cbf_4 e :=
  gap_iff check_a12901c45cbf_4 e
example : tests check_a12901c45cbf_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十三条（节选）　新建住宅项目应当按照人均用地不低于0.12平方米标准配套建设养老服务设施。
依规办理核对
-/
def check_1f7058b70cb9_13 : Rule := ⟨"新建住宅项目", none, .applyRule, "人均用地不低于0.12平方米标准",
    "人均用地不低于0.12平方米标准", [], some "配套建设养老服务设施"⟩
theorem rule_1f7058b70cb9_13 (e : Evidence) :
    review check_1f7058b70cb9_13 e = .unmet ↔ gap check_1f7058b70cb9_13 e :=
  gap_iff check_1f7058b70cb9_13 e
example : tests check_1f7058b70cb9_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第二条（节选）　在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_50454684dd2d_2 : Rule := ⟨"在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_50454684dd2d_2 (e : Evidence) :
    review check_50454684dd2d_2 e = .unmet ↔ gap check_50454684dd2d_2 e :=
  gap_iff check_50454684dd2d_2 e
example : tests check_50454684dd2d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三条（节选）　房地产交易应当遵循合法、平等、自愿和诚信的原则。
原则适用核对
-/
def check_264a0976f5e9_3 : Rule := ⟨"房地产交易", none, .principle, "合法、平等、自愿和诚信的原则",
    "合法、平等、自愿和诚信的原则", [], none⟩
theorem rule_264a0976f5e9_3 (e : Evidence) :
    review check_264a0976f5e9_3 e = .unmet ↔ gap check_264a0976f5e9_3 e :=
  gap_iff check_264a0976f5e9_3 e
example : tests check_264a0976f5e9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第三条（节选）　房屋安全管理应当遵循防治结合、预防为主、确保安全的原则。
原则适用核对
-/
def check_f9676546c285_3 : Rule := ⟨"房屋安全管理", none, .principle, "防治结合、预防为主、确保安全的原则",
    "防治结合、预防为主、确保安全的原则", [], none⟩
theorem rule_f9676546c285_3 (e : Evidence) :
    review check_f9676546c285_3 e = .unmet ↔ gap check_f9676546c285_3 e :=
  gap_iff check_f9676546c285_3 e
example : tests check_f9676546c285_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三条（节选）　市行政区域内居住的公民、法人和其他组织均应当遵守本条例。
遵守执行核对
-/
def check_0f14257b68c7_3 : Rule := ⟨"市行政区域内居住的公民、法人和其他组织均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0f14257b68c7_3 (e : Evidence) :
    review check_0f14257b68c7_3 e = .unmet ↔ gap check_0f14257b68c7_3 e :=
  gap_iff check_0f14257b68c7_3 e
example : tests check_0f14257b68c7_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二条（节选）　在本市行政区域内从事气象灾害防御活动，应当遵守本条例。
遵守执行核对
-/
def check_496f77c7568f_2 : Rule := ⟨"在本市行政区域内从事气象灾害防御活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_496f77c7568f_2 (e : Evidence) :
    review check_496f77c7568f_2 e = .unmet ↔ gap check_496f77c7568f_2 e :=
  gap_iff check_496f77c7568f_2 e
example : tests check_496f77c7568f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二条（节选）　在本市行政区域内从事与水土保持有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1bdda1a1df97_2 : Rule := ⟨"在本市行政区域内从事与水土保持有关活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1bdda1a1df97_2 (e : Evidence) :
    review check_1bdda1a1df97_2 e = .unmet ↔ gap check_1bdda1a1df97_2 e :=
  gap_iff check_1bdda1a1df97_2 e
example : tests check_1bdda1a1df97_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环、规划引领、因地制宜、全域谋划、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_8538a111b5d9_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、因地制宜、全域谋划、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、因地制宜、全域谋划、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_8538a111b5d9_3 (e : Evidence) :
    review check_8538a111b5d9_3 e = .unmet ↔ gap check_8538a111b5d9_3 e :=
  gap_iff check_8538a111b5d9_3 e
example : tests check_8538a111b5d9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十三条（节选）　畜禽屠宰厂(场)排放废水、废气、废物和噪声，应当符合环境保护的相关规定。
符合要求核对
-/
def check_d77b6c85b624_13 : Rule := ⟨"畜禽屠宰厂(场)排放废水、废气、废物和噪声，", none, .matchRule, "环境保护的相关规定",
    "环境保护的相关规定", [], none⟩
theorem rule_d77b6c85b624_13 (e : Evidence) :
    review check_d77b6c85b624_13 e = .unmet ↔ gap check_d77b6c85b624_13 e :=
  gap_iff check_d77b6c85b624_13 e
example : tests check_d77b6c85b624_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
