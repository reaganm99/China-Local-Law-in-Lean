import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第八条（节选）　市、县（区）人民政府应当按照国家和省有关规定，对养老服务工作中作出显著成绩的单位、组织、家庭和个人给予表彰或者奖励。
依规办理核对
-/
def check_9fdd23174186_8 : Rule := ⟨"市、县（区）人民政府", none, .applyRule, "国家和省有关规定",
    "国家和省有关规定", [], some "对养老服务工作中作出显著成绩的单位、组织、家庭和个人给予表彰或者奖励"⟩
theorem rule_9fdd23174186_8 (e : Evidence) :
    review check_9fdd23174186_8 e = .unmet ↔ gap check_9fdd23174186_8 e :=
  gap_iff check_9fdd23174186_8 e
example : tests check_9fdd23174186_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_b3a2da714978_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、自然循环、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态优先、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_b3a2da714978_3 (e : Evidence) :
    review check_b3a2da714978_3 e = .unmet ↔ gap check_b3a2da714978_3 e :=
  gap_iff check_b3a2da714978_3 e
example : tests check_b3a2da714978_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十三条（节选）　因运行维护不当造成海绵设施损坏或者无法发挥正常功能的，运行维护责任主体应当按照相关标准予以恢复。
依规办理核对
-/
def check_b3a2da714978_23 : Rule := ⟨"因运行维护不当造成海绵设施损坏或者无法发挥正常功能的，运行维护责任主体", none, .applyRule, "相关标准",
    "相关标准", [], some "予以恢复"⟩
theorem rule_b3a2da714978_23 (e : Evidence) :
    review check_b3a2da714978_23 e = .unmet ↔ gap check_b3a2da714978_23 e :=
  gap_iff check_b3a2da714978_23 e
example : tests check_b3a2da714978_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第四条（节选）　生活垃圾分类管理工作应当坚持政府推动、全民参与、城乡统筹、因地制宜、社会协同、市场运作的原则。
原则适用核对
-/
def check_4bf8addc7eae_4 : Rule := ⟨"生活垃圾分类管理工作", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜、社会协同、市场运作的原则",
    "政府推动、全民参与、城乡统筹、因地制宜、社会协同、市场运作的原则", [], none⟩
theorem rule_4bf8addc7eae_4 (e : Evidence) :
    review check_4bf8addc7eae_4 e = .unmet ↔ gap check_4bf8addc7eae_4 e :=
  gap_iff check_4bf8addc7eae_4 e
example : tests check_4bf8addc7eae_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、预防为主、综合治理、权责明确、便民高效的原则。
原则适用核对
-/
def check_65c545c4f346_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、综合治理、权责明确、便民高效的原则",
    "安全第一、预防为主、综合治理、权责明确、便民高效的原则", [], none⟩
theorem rule_65c545c4f346_3 (e : Evidence) :
    review check_65c545c4f346_3 e = .unmet ↔ gap check_65c545c4f346_3 e :=
  gap_iff check_65c545c4f346_3 e
example : tests check_65c545c4f346_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
