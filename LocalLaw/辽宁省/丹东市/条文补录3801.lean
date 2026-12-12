import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、修改、实施、监督检查以及规划区内的建设活动，应当遵守本条例。
遵守执行核对
-/
def check_afed4ad3c930_2 : Rule := ⟨"本市行政区域内城乡规划的制定、修改、实施、监督检查以及规划区内的建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_afed4ad3c930_2 (e : Evidence) :
    review check_afed4ad3c930_2 e = .unmet ↔ gap check_afed4ad3c930_2 e :=
  gap_iff check_afed4ad3c930_2 e
example : tests check_afed4ad3c930_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十四条（节选）　新建、改建、扩建城市主次干道，应当根据需要同步规划建设行人与非机动车过街设施、公交停靠站及附属设施或者预留相应的规划空间。
办理依据核对
-/
def check_afed4ad3c930_34 : Rule := ⟨"新建、改建、扩建城市主次干道，", none, .basedOn, "需要同步规划",
    "需要同步规划", [], some "建设行人与非机动车过街设施、公交停靠站及附属设施或者预留相应的规划空间"⟩
theorem rule_afed4ad3c930_34 (e : Evidence) :
    review check_afed4ad3c930_34 e = .unmet ↔ gap check_afed4ad3c930_34 e :=
  gap_iff check_afed4ad3c930_34 e
example : tests check_afed4ad3c930_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二条（节选）　在本市城市规划区及其他实行城市化管理的地区从事供热规划、建设、经营、管理和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_428261599381_2 : Rule := ⟨"在本市城市规划区及其他实行城市化管理的地区从事供热规划、建设、经营、管理和用热活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_428261599381_2 (e : Evidence) :
    review check_428261599381_2 e = .unmet ↔ gap check_428261599381_2 e :=
  gap_iff check_428261599381_2 e
example : tests check_428261599381_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三条（节选）　供热管理应当遵循统一规划、权责统一、公众利益优先、保障安全和质量、规范服务和管理、促进节能环保和优化资源配置的原则。
原则适用核对
-/
def check_428261599381_3 : Rule := ⟨"供热管理", none, .principle, "统一规划、权责统一、公众利益优先、保障安全和质量、规范服务和管理、促进节能环保和优化资源配置的原则",
    "统一规划、权责统一、公众利益优先、保障安全和质量、规范服务和管理、促进节能环保和优化资源配置的原则", [], none⟩
theorem rule_428261599381_3 (e : Evidence) :
    review check_428261599381_3 e = .unmet ↔ gap check_428261599381_3 e :=
  gap_iff check_428261599381_3 e
example : tests check_428261599381_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第二条（节选）　凡在自然保护区范围内从事生产、生活、建设、管理和保护等活动的单位和个人应当遵守本条例。
遵守执行核对
-/
def check_402e035083e1_2 : Rule := ⟨"凡在自然保护区范围内从事生产、生活、建设、管理和保护等活动的单位和个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_402e035083e1_2 (e : Evidence) :
    review check_402e035083e1_2 e = .unmet ↔ gap check_402e035083e1_2 e :=
  gap_iff check_402e035083e1_2 e
example : tests check_402e035083e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
