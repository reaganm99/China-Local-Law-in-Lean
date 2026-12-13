import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十三条（节选）　用地性质为兼容用地的建设项目，按照各类性质建筑面积比例核定绿地率。
明示办理依据和办理记录
-/
def check_9068056a7dfd_13 : Rule :=
  ⟨"用地性质为兼容用地的建设项目，", .standard, "按照各类性质建筑面积比例", "核定绿地率"⟩
theorem rule_9068056a7dfd_13 (e : Evidence) :
    review check_9068056a7dfd_13 e = .recorded ↔ e.scope check_9068056a7dfd_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9068056a7dfd_13 e = .yes ∧ e.record check_9068056a7dfd_13.action = .yes ∧
      e.follows check_9068056a7dfd_13.basis check_9068056a7dfd_13.action = .yes :=
  recorded_iff check_9068056a7dfd_13 e
example : tests check_9068056a7dfd_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第十条（节选）　水源保护区水质按照国家《地表水环境质量标准》执行。
明示办理依据和办理记录
-/
def check_846d07661d62_10 : Rule :=
  ⟨"水源保护区水质", .standard, "按照国家《地表水环境质量标准》", "执行"⟩
theorem rule_846d07661d62_10 (e : Evidence) :
    review check_846d07661d62_10 e = .recorded ↔ e.scope check_846d07661d62_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_846d07661d62_10 e = .yes ∧ e.record check_846d07661d62_10.action = .yes ∧
      e.follows check_846d07661d62_10.basis check_846d07661d62_10.action = .yes :=
  recorded_iff check_846d07661d62_10 e
example : tests check_846d07661d62_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第二十八条（节选）　环境保护行政主管部门对造成或者可能造成水源保护区水体污染的单位和个人，按照谁污染谁治理的原则，监督其治理。
明示办理依据和办理记录
-/
def check_846d07661d62_28 : Rule :=
  ⟨"环境保护行政主管部门对造成或者可能造成水源保护区水体污染的单位和个人，", .standard, "按照谁污染谁治理的原则", "监督其治理"⟩
theorem rule_846d07661d62_28 (e : Evidence) :
    review check_846d07661d62_28 e = .recorded ↔ e.scope check_846d07661d62_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_846d07661d62_28 e = .yes ∧ e.record check_846d07661d62_28.action = .yes ∧
      e.follows check_846d07661d62_28.basis check_846d07661d62_28.action = .yes :=
  recorded_iff check_846d07661d62_28 e
example : tests check_846d07661d62_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第十条（节选）　一级保护区水体水质，按照国家《地表水环境质量标准》Ⅱ类水标准进行保护。
明示办理依据和办理记录
-/
def check_09c65fb6cccb_10 : Rule :=
  ⟨"一级保护区水体水质，", .standard, "按照国家《地表水环境质量标准》Ⅱ类水标准", "进行保护"⟩
theorem rule_09c65fb6cccb_10 (e : Evidence) :
    review check_09c65fb6cccb_10 e = .recorded ↔ e.scope check_09c65fb6cccb_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_09c65fb6cccb_10 e = .yes ∧ e.record check_09c65fb6cccb_10.action = .yes ∧
      e.follows check_09c65fb6cccb_10.basis check_09c65fb6cccb_10.action = .yes :=
  recorded_iff check_09c65fb6cccb_10 e
example : tests check_09c65fb6cccb_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第十一条（节选）　二级保护区入库河流水质，按照国家《地表水环境质量标准》Ⅲ类水标准进行保护。
明示办理依据和办理记录
-/
def check_09c65fb6cccb_11 : Rule :=
  ⟨"二级保护区入库河流水质，", .standard, "按照国家《地表水环境质量标准》Ⅲ类水标准", "进行保护"⟩
theorem rule_09c65fb6cccb_11 (e : Evidence) :
    review check_09c65fb6cccb_11 e = .recorded ↔ e.scope check_09c65fb6cccb_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_09c65fb6cccb_11 e = .yes ∧ e.record check_09c65fb6cccb_11.action = .yes ∧
      e.follows check_09c65fb6cccb_11.basis check_09c65fb6cccb_11.action = .yes :=
  recorded_iff check_09c65fb6cccb_11 e
example : tests check_09c65fb6cccb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十七条（节选）　按照包容审慎原则，支持科技创新所需的应用场景建设和开放，推动开展新技术、新产品、新服务、新模式应用试验，促进相关科技创新成果向技术标准转化。
明示办理依据和办理记录
-/
def check_9a320f1e1525_17 : Rule :=
  ⟨"", .standard, "按照包容审慎原则", "支持科技创新所需的应用场景建设和开放，推动开展新技术、新产品、新服务、新模式应用试验，促进相关科技创新成果向技术标准转化"⟩
theorem rule_9a320f1e1525_17 (e : Evidence) :
    review check_9a320f1e1525_17 e = .recorded ↔ e.scope check_9a320f1e1525_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a320f1e1525_17 e = .yes ∧ e.record check_9a320f1e1525_17.action = .yes ∧
      e.follows check_9a320f1e1525_17.basis check_9a320f1e1525_17.action = .yes :=
  recorded_iff check_9a320f1e1525_17 e
example : tests check_9a320f1e1525_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
