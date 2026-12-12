import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十条（节选）　绿化行政主管部门、城管执法部门应当根据本条例工作职责向社会公布受理投诉、举报的方式、途径和受理范围。
办理依据核对
-/
def check_8abb29f24d27_10 : Rule := ⟨"绿化行政主管部门、城管执法部门", none, .basedOn, "本条例工作职责",
    "本条例工作职责", [], some "向社会公布受理投诉、举报的方式、途径和受理范围"⟩
theorem rule_8abb29f24d27_10 (e : Evidence) :
    review check_8abb29f24d27_10 e = .unmet ↔ gap check_8abb29f24d27_10 e :=
  gap_iff check_8abb29f24d27_10 e
example : tests check_8abb29f24d27_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十六条（节选）　镇人民政府和绿化、自然资源、农业农村、水务等有关行政主管部门应当结合林业草原生态保护修复、全域土地综合整治、高标准农田建设等项目，统筹开展农田防护林建设。
结合因素核对
-/
def check_8abb29f24d27_26 : Rule := ⟨"镇人民政府和绿化、自然资源、农业农村、水务等有关行政主管部门", none, .consider, "林业草原生态保护修复、全域土地综合整治、高标准农田建设等项目",
    "林业草原生态保护修复、全域土地综合整治、高标准农田建设等项目", [], some "统筹开展农田防护林建设"⟩
theorem rule_8abb29f24d27_26 (e : Evidence) :
    review check_8abb29f24d27_26 e = .unmet ↔ gap check_8abb29f24d27_26 e :=
  gap_iff check_8abb29f24d27_26 e
example : tests check_8abb29f24d27_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
