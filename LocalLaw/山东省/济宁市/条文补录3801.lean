import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第九条（节选）　市人民政府应当按照省人民政府分解落实的重点大气污染物总量控制指标，控制或者削减本行政区域的重点大气污染物排放总量。
依规办理核对
-/
def check_66b0fbec1776_9 : Rule := ⟨"市人民政府", none, .applyRule, "省人民政府分解落实的重点大气污染物总量控制指标",
    "省人民政府分解落实的重点大气污染物总量控制指标", [], some "控制或者削减本行政区域的重点大气污染物排放总量"⟩
theorem rule_66b0fbec1776_9 (e : Evidence) :
    review check_66b0fbec1776_9 e = .unmet ↔ gap check_66b0fbec1776_9 e :=
  gap_iff check_66b0fbec1776_9 e
example : tests check_66b0fbec1776_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十五条（节选）　国家机关、企事业单位、人民团体、社会团体、其他组织应当根据本条例和有关法律、法规的规定，将文明行为规范与行业规范、职业规则纳入本单位入职培训、岗位培训内容。
办理依据核对
-/
def check_cc49fe915bac_35 : Rule := ⟨"国家机关、企事业单位、人民团体、社会团体、其他组织", none, .basedOn, "本条例和有关法律、法规的规定",
    "本条例和有关法律、法规的规定", [], some "将文明行为规范与行业规范、职业规则纳入本单位入职培训、岗位培训内容"⟩
theorem rule_cc49fe915bac_35 (e : Evidence) :
    review check_cc49fe915bac_35 e = .unmet ↔ gap check_cc49fe915bac_35 e :=
  gap_iff check_cc49fe915bac_35 e
example : tests check_cc49fe915bac_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十八条（节选）　市防汛抗旱指挥机构组织制定泗河防洪预案，沿河县（市、区）防汛抗旱指挥机构和有防汛任务的部门和单位，应当根据泗河防洪预案制定具体方案。
办理依据核对
-/
def check_e4bb4907277a_28 : Rule := ⟨"市防汛抗旱指挥机构组织制定泗河防洪预案，沿河县（市、区）防汛抗旱指挥机构和有防汛任务的部门和单位，", none, .basedOn, "泗河防洪预案",
    "泗河防洪预案", [], some "制定具体方案"⟩
theorem rule_e4bb4907277a_28 (e : Evidence) :
    review check_e4bb4907277a_28 e = .unmet ↔ gap check_e4bb4907277a_28 e :=
  gap_iff check_e4bb4907277a_28 e
example : tests check_e4bb4907277a_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第三条（节选）　物业管理活动应当坚持党建引领、业主自治、专业服务、多方参与、政府监管、权责一致、公开透明的原则。
原则适用核对
-/
def check_c8b7975faa86_3 : Rule := ⟨"物业管理活动", none, .principle, "党建引领、业主自治、专业服务、多方参与、政府监管、权责一致、公开透明的原则",
    "党建引领、业主自治、专业服务、多方参与、政府监管、权责一致、公开透明的原则", [], none⟩
theorem rule_c8b7975faa86_3 (e : Evidence) :
    review check_c8b7975faa86_3 e = .unmet ↔ gap check_c8b7975faa86_3 e :=
  gap_iff check_c8b7975faa86_3 e
example : tests check_c8b7975faa86_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
