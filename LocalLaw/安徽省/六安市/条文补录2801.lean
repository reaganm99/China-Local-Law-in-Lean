import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第二十七条（节选）　市、县（区）精神文明建设指导机构应当组织开展宣传、表彰、文明单位评选等活动，
组织开展职责核对
-/
def check_31e7b31fb763_27 : Rule := ⟨"市、县（区）精神文明建设指导机构", .combined, "组织开展", "宣传、表彰、文明单位评选等活动"⟩
theorem rule_31e7b31fb763_27 (e : Evidence) :
    review check_31e7b31fb763_27 e = .met ↔ fulfilled check_31e7b31fb763_27 e :=
  met_iff check_31e7b31fb763_27 e
example : tests check_31e7b31fb763_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第九条（节选）　市、县（区）人民政府应当会同人民法院、人民检察院构建人民调解、商事调解、行政调解和司法调解等有机衔接、协调联动的多元调解工作格局，
会同职责核对
-/
def check_9f4c4a6d8c16_9 : Rule := ⟨"市、县（区）人民政府", .coordination, "会同", "人民法院、人民检察院构建人民调解、商事调解、行政调解和司法调解等有机衔接、协调联动的多元调解工作格局"⟩
theorem rule_9f4c4a6d8c16_9 (e : Evidence) :
    review check_9f4c4a6d8c16_9 e = .met ↔ fulfilled check_9f4c4a6d8c16_9 e :=
  met_iff check_9f4c4a6d8c16_9 e
example : tests check_9f4c4a6d8c16_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织相关部门对革命遗址遗迹的主体结构安全、用水、用电、用气等管理情况开展定期检查。
组织职责核对
-/
def check_11cf1ac2f1c6_23 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "相关部门对革命遗址遗迹的主体结构安全、用水、用电、用气等管理情况开展定期检查"⟩
theorem rule_11cf1ac2f1c6_23 (e : Evidence) :
    review check_11cf1ac2f1c6_23 e = .met ↔ fulfilled check_11cf1ac2f1c6_23 e :=
  met_iff check_11cf1ac2f1c6_23 e
example : tests check_11cf1ac2f1c6_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
