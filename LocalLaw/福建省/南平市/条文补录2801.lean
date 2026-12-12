import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当支持科技特派员开展现代农业、食品产业、健康产业等优势特色产业创业，
支持职责核对
-/
def check_1337f75b0e61_27 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "科技特派员开展现代农业、食品产业、健康产业等优势特色产业创业"⟩
theorem rule_1337f75b0e61_27 (e : Evidence) :
    review check_1337f75b0e61_27 e = .met ↔ fulfilled check_1337f75b0e61_27 e :=
  met_iff check_1337f75b0e61_27 e
example : tests check_1337f75b0e61_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处和各类新闻媒体应当加强廊桥保护工作的宣传，
加强工作力度核对
-/
def check_9abaa1212eef_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处和各类新闻媒体", .strengthen, "加强", "廊桥保护工作的宣传"⟩
theorem rule_9abaa1212eef_7 (e : Evidence) :
    review check_9abaa1212eef_7 e = .met ↔ fulfilled check_9abaa1212eef_7 e :=
  met_iff check_9abaa1212eef_7 e
example : tests check_9abaa1212eef_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十九条（节选）　市、县级人民政府应当引导社会力量依法合理利用革命旧址资源，
引导职责核对
-/
def check_d39b0398f916_29 : Rule := ⟨"市、县级人民政府", .promotion, "引导", "社会力量依法合理利用革命旧址资源"⟩
theorem rule_d39b0398f916_29 (e : Evidence) :
    review check_d39b0398f916_29 e = .met ↔ fulfilled check_d39b0398f916_29 e :=
  met_iff check_d39b0398f916_29 e
example : tests check_d39b0398f916_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
