import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十七条（节选）　市、县（区）人民政府应当加大各类开发园区公共配套设施建设力度，
加强工作力度核对
-/
def check_10063d1d9c6d_27 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "各类开发园区公共配套设施建设力度"⟩
theorem rule_10063d1d9c6d_27 (e : Evidence) :
    review check_10063d1d9c6d_27 e = .met ↔ fulfilled check_10063d1d9c6d_27 e :=
  met_iff check_10063d1d9c6d_27 e
example : tests check_10063d1d9c6d_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第八条（节选）　城镇排水专项规划范围内的城镇排水设施建设项目以及需要与城镇排水设施相连接的新建、改建、扩建建设工程，自然资源和规划部门在依法核发建设用地规划许可证时，应当征求城镇排水主管部门的意见。
征求职责核对
-/
def check_2a9b5e9f7e0f_8 : Rule := ⟨"城镇排水专项规划范围内的城镇排水设施建设项目以及需要与城镇排水设施相连接的新建、改建、扩建建设工程，自然资源和规划部门在依法核发建设用地规划许可证时，", .procedure, "征求", "城镇排水主管部门的意见"⟩
theorem rule_2a9b5e9f7e0f_8 (e : Evidence) :
    review check_2a9b5e9f7e0f_8 e = .met ↔ fulfilled check_2a9b5e9f7e0f_8 e :=
  met_iff check_2a9b5e9f7e0f_8 e
example : tests check_2a9b5e9f7e0f_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第九条（节选）　市、县（区）人民政府应当支持高等院校、科研机构、企业和产业园区等主体建设各类概念验证中心、中试基地等综合性研究开发公共服务平台，
支持职责核对
-/
def check_d14acd4ec34f_9 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "高等院校、科研机构、企业和产业园区等主体建设各类概念验证中心、中试基地等综合性研究开发公共服务平台"⟩
theorem rule_d14acd4ec34f_9 (e : Evidence) :
    review check_d14acd4ec34f_9 e = .met ↔ fulfilled check_d14acd4ec34f_9 e :=
  met_iff check_d14acd4ec34f_9 e
example : tests check_d14acd4ec34f_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当推进公路、铁路、河渠、堤坝等廊道绿化建设，
推进职责核对
-/
def check_846c0842bf23_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推进", "公路、铁路、河渠、堤坝等廊道绿化建设"⟩
theorem rule_846c0842bf23_14 (e : Evidence) :
    review check_846c0842bf23_14 e = .met ↔ fulfilled check_846c0842bf23_14 e :=
  met_iff check_846c0842bf23_14 e
example : tests check_846c0842bf23_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
