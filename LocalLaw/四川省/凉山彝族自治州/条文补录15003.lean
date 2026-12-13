import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十五条（节选）　安宁河流域县级以上地方人民政府应当加强森林草原资源保护和修复，
加强工作力度核对
-/
def check_25d18bb74d44_35 : Rule := ⟨"安宁河流域县级以上地方人民政府", .strengthen, "加强", "森林草原资源保护和修复"⟩
theorem rule_25d18bb74d44_35 (e : Evidence) :
    review check_25d18bb74d44_35 e = .met ↔ fulfilled check_25d18bb74d44_35 e :=
  met_iff check_25d18bb74d44_35 e
example : tests check_25d18bb74d44_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
