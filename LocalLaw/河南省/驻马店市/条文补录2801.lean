import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当推进土地、劳动力、资本、技术等要素市场化改革，
推进职责核对
-/
def check_d031c4f9c2b2_7 : Rule := ⟨"市、县（区）人民政府及有关部门", .promotion, "推进", "土地、劳动力、资本、技术等要素市场化改革"⟩
theorem rule_d031c4f9c2b2_7 (e : Evidence) :
    review check_d031c4f9c2b2_7 e = .met ↔ fulfilled check_d031c4f9c2b2_7 e :=
  met_iff check_d031c4f9c2b2_7 e
example : tests check_d031c4f9c2b2_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十三条（节选）　市、县（区）人民政府应当统筹规划城市建成区供热站和供热管网建设，
统筹职责核对
-/
def check_814908832c88_13 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "规划城市建成区供热站和供热管网建设"⟩
theorem rule_814908832c88_13 (e : Evidence) :
    review check_814908832c88_13 e = .met ↔ fulfilled check_814908832c88_13 e :=
  met_iff check_814908832c88_13 e
example : tests check_814908832c88_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织机关、企事业单位、乡（镇）、街道办事处、社区、居民小区定期开展城市清洁行动，
组织职责核对
-/
def check_814908832c88_23 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "机关、企事业单位、乡（镇）、街道办事处、社区、居民小区定期开展城市清洁行动"⟩
theorem rule_814908832c88_23 (e : Evidence) :
    review check_814908832c88_23 e = .met ↔ fulfilled check_814908832c88_23 e :=
  met_iff check_814908832c88_23 e
example : tests check_814908832c88_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十三条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案，
会同职责核对
-/
def check_7a125f218c58_33 : Rule := ⟨"建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位", .coordination, "会同", "施工单位与管道燃气经营者共同制定燃气设施保护方案"⟩
theorem rule_7a125f218c58_33 (e : Evidence) :
    review check_7a125f218c58_33 e = .met ↔ fulfilled check_7a125f218c58_33 e :=
  met_iff check_7a125f218c58_33 e
example : tests check_7a125f218c58_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
