import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十四条（节选）　民政部门应当督促养老机构实施安置方案，
督促职责核对
-/
def check_9fdd23174186_34 : Rule := ⟨"民政部门", .procedure, "督促", "养老机构实施安置方案"⟩
theorem rule_9fdd23174186_34 (e : Evidence) :
    review check_9fdd23174186_34 e = .met ↔ fulfilled check_9fdd23174186_34 e :=
  met_iff check_9fdd23174186_34 e
example : tests check_9fdd23174186_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十条（节选）　市、县（区）人民政府应当统筹做好新建区域和已建区域海绵城市规划工作，
统筹职责核对
-/
def check_b3a2da714978_10 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "做好新建区域和已建区域海绵城市规划工作"⟩
theorem rule_b3a2da714978_10 (e : Evidence) :
    review check_b3a2da714978_10 e = .met ↔ fulfilled check_b3a2da714978_10 e :=
  met_iff check_b3a2da714978_10 e
example : tests check_b3a2da714978_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第八条（节选）　社区居委会、村民委员会应当协助做好生活垃圾源头减量和分类投放的宣传教育工作，
协助职责核对
-/
def check_4bf8addc7eae_8 : Rule := ⟨"社区居委会、村民委员会", .assistance, "协助", "做好生活垃圾源头减量和分类投放的宣传教育工作"⟩
theorem rule_4bf8addc7eae_8 (e : Evidence) :
    review check_4bf8addc7eae_8 e = .met ↔ fulfilled check_4bf8addc7eae_8 e :=
  met_iff check_4bf8addc7eae_8 e
example : tests check_4bf8addc7eae_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十一条（节选）　市人民政府和风景名胜区所在地的县、区人民政府应当鼓励基层群众性自治组织、社会组织、公民等参与风景名胜资源的保护。
鼓励职责核对
-/
def check_0d0b2a2ed124_21 : Rule := ⟨"市人民政府和风景名胜区所在地的县、区人民政府", .promotion, "鼓励", "基层群众性自治组织、社会组织、公民等参与风景名胜资源的保护"⟩
theorem rule_0d0b2a2ed124_21 (e : Evidence) :
    review check_0d0b2a2ed124_21 e = .met ↔ fulfilled check_0d0b2a2ed124_21 e :=
  met_iff check_0d0b2a2ed124_21 e
example : tests check_0d0b2a2ed124_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
