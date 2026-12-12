import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第三条（节选）　中小学校、幼儿园规划建设应当坚持政府主导、科学规划、统筹建设、方便入学（园）的原则。
原则适用核对
-/
def check_937947e8bcaf_3 : Rule := ⟨"中小学校、幼儿园规划建设", none, .principle, "政府主导、科学规划、统筹建设、方便入学（园）的原则",
    "政府主导、科学规划、统筹建设、方便入学（园）的原则", [], none⟩
theorem rule_937947e8bcaf_3 (e : Evidence) :
    review check_937947e8bcaf_3 e = .unmet ↔ gap check_937947e8bcaf_3 e :=
  gap_iff check_937947e8bcaf_3 e
example : tests check_937947e8bcaf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三条（节选）　城市绿化应当坚持生态优先、科学规划、政府主导、全民参与、因地制宜、建管并重的原则。
原则适用核对
-/
def check_a7dab256e405_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、科学规划、政府主导、全民参与、因地制宜、建管并重的原则",
    "生态优先、科学规划、政府主导、全民参与、因地制宜、建管并重的原则", [], none⟩
theorem rule_a7dab256e405_3 (e : Evidence) :
    review check_a7dab256e405_3 e = .unmet ↔ gap check_a7dab256e405_3 e :=
  gap_iff check_a7dab256e405_3 e
example : tests check_a7dab256e405_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第三条（节选）　工业固体废物利用应当遵循政府推动、市场运作、社会参与、科技支撑的原则。
原则适用核对
-/
def check_f4bb120028fc_3 : Rule := ⟨"工业固体废物利用", none, .principle, "政府推动、市场运作、社会参与、科技支撑的原则",
    "政府推动、市场运作、社会参与、科技支撑的原则", [], none⟩
theorem rule_f4bb120028fc_3 (e : Evidence) :
    review check_f4bb120028fc_3 e = .unmet ↔ gap check_f4bb120028fc_3 e :=
  gap_iff check_f4bb120028fc_3 e
example : tests check_f4bb120028fc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十四条（节选）　新建、改建或者扩建工业固体废物利用项目，应当符合国家基本建设程序和生态环境保护、水土保持、文物保护、应急管理等规定。
符合要求核对
-/
def check_f4bb120028fc_14 : Rule := ⟨"新建、改建或者扩建工业固体废物利用项目，", none, .matchRule, "国家基本建设程序和生态环境保护、水土保持、文物保护、应急管理等规定",
    "国家基本建设程序和生态环境保护、水土保持、文物保护、应急管理等规定", [], none⟩
theorem rule_f4bb120028fc_14 (e : Evidence) :
    review check_f4bb120028fc_14 e = .unmet ↔ gap check_f4bb120028fc_14 e :=
  gap_iff check_f4bb120028fc_14 e
example : tests check_f4bb120028fc_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第三条（节选）　扬尘污染防治应当遵循政府主导、部门监管、公众参与、排污担责的原则。
原则适用核对
-/
def check_c3575f281dbf_3 : Rule := ⟨"扬尘污染防治", none, .principle, "政府主导、部门监管、公众参与、排污担责的原则",
    "政府主导、部门监管、公众参与、排污担责的原则", [], none⟩
theorem rule_c3575f281dbf_3 (e : Evidence) :
    review check_c3575f281dbf_3 e = .unmet ↔ gap check_c3575f281dbf_3 e :=
  gap_iff check_c3575f281dbf_3 e
example : tests check_c3575f281dbf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第三条（节选）　电梯使用安全应当遵循安全第一、预防为主、权责明确、综合治理的原则。
原则适用核对
-/
def check_b33ce7ed29b7_3 : Rule := ⟨"电梯使用安全", none, .principle, "安全第一、预防为主、权责明确、综合治理的原则",
    "安全第一、预防为主、权责明确、综合治理的原则", [], none⟩
theorem rule_b33ce7ed29b7_3 (e : Evidence) :
    review check_b33ce7ed29b7_3 e = .unmet ↔ gap check_b33ce7ed29b7_3 e :=
  gap_iff check_b33ce7ed29b7_3 e
example : tests check_b33ce7ed29b7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三条（节选）　集中供热应当遵循政府主导、统一规划、保障安全、权责对等的原则。
原则适用核对
-/
def check_a3c4bd92e616_3 : Rule := ⟨"集中供热", none, .principle, "政府主导、统一规划、保障安全、权责对等的原则",
    "政府主导、统一规划、保障安全、权责对等的原则", [], none⟩
theorem rule_a3c4bd92e616_3 (e : Evidence) :
    review check_a3c4bd92e616_3 e = .unmet ↔ gap check_a3c4bd92e616_3 e :=
  gap_iff check_a3c4bd92e616_3 e
example : tests check_a3c4bd92e616_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
