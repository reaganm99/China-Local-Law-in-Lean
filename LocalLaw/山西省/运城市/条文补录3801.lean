import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第四条（节选）　机动车停车场的规划与建设、使用与管理应当遵循政府引导、科学规划、建管并重、集约发展、方便群众的原则。
原则适用核对
-/
def check_91f42dcfaf89_4 : Rule := ⟨"机动车停车场的规划与建设、使用与管理", none, .principle, "政府引导、科学规划、建管并重、集约发展、方便群众的原则",
    "政府引导、科学规划、建管并重、集约发展、方便群众的原则", [], none⟩
theorem rule_91f42dcfaf89_4 (e : Evidence) :
    review check_91f42dcfaf89_4 e = .unmet ↔ gap check_91f42dcfaf89_4 e :=
  gap_iff check_91f42dcfaf89_4 e
example : tests check_91f42dcfaf89_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三条（节选）　在涑水河流域内从事生产、生活、生态修复与保护以及监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_9e1b5bf1216a_3 : Rule := ⟨"在涑水河流域内从事生产、生活、生态修复与保护以及监督管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9e1b5bf1216a_3 (e : Evidence) :
    review check_9e1b5bf1216a_3 e = .unmet ↔ gap check_9e1b5bf1216a_3 e :=
  gap_iff check_9e1b5bf1216a_3 e
example : tests check_9e1b5bf1216a_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十六条（节选）　市人民政府和流域内县（市、区）人民政府环境保护行政主管部门应当根据国家和省下达的重点水污染物或者其他水污染物排放总量控制和排放浓度控制指标，实行水污染物排放总量和排放浓度双控制管理。
办理依据核对
-/
def check_9e1b5bf1216a_26 : Rule := ⟨"市人民政府和流域内县（市、区）人民政府环境保护行政主管部门", none, .basedOn, "国家和省下达的重点水污染物或者其他水污染物排放总量控制和排放浓度控制指标",
    "国家和省下达的重点水污染物或者其他水污染物排放总量控制和排放浓度控制指标", [], some "实行水污染物排放总量和排放浓度双控制管理"⟩
theorem rule_9e1b5bf1216a_26 (e : Evidence) :
    review check_9e1b5bf1216a_26 e = .unmet ↔ gap check_9e1b5bf1216a_26 e :=
  gap_iff check_9e1b5bf1216a_26 e
example : tests check_9e1b5bf1216a_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
