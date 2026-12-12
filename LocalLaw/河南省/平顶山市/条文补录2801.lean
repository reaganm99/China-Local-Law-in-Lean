import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十二条（节选）　市、县（市）、区人民政府及有关部门应当鼓励和支持金融机构提高对民营企业、中小微企业的信贷规模和比重，
鼓励支持职责核对
-/
def check_06d138934ef5_12 : Rule := ⟨"市、县（市）、区人民政府及有关部门", .combined, "鼓励和支持", "金融机构提高对民营企业、中小微企业的信贷规模和比重"⟩
theorem rule_06d138934ef5_12 (e : Evidence) :
    review check_06d138934ef5_12 e = .met ↔ fulfilled check_06d138934ef5_12 e :=
  met_iff check_06d138934ef5_12 e
example : tests check_06d138934ef5_12 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第二十条（节选）　市、县（市）、区人民政府应当组织制定电梯事故应急预案，
组织职责核对
-/
def check_9e69ad47517e_20 : Rule := ⟨"市、县（市）、区人民政府", .coordination, "组织", "制定电梯事故应急预案"⟩
theorem rule_9e69ad47517e_20 (e : Evidence) :
    review check_9e69ad47517e_20 e = .met ↔ fulfilled check_9e69ad47517e_20 e :=
  met_iff check_9e69ad47517e_20 e
example : tests check_9e69ad47517e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第五条（节选）　各级人民政府及其有关部门、新闻媒体应当加强对城乡规划建设管理工作的宣传，
加强工作力度核对
-/
def check_fc9e81568cf3_5 : Rule := ⟨"各级人民政府及其有关部门、新闻媒体", .strengthen, "加强", "对城乡规划建设管理工作的宣传"⟩
theorem rule_fc9e81568cf3_5 (e : Evidence) :
    review check_fc9e81568cf3_5 e = .met ↔ fulfilled check_fc9e81568cf3_5 e :=
  met_iff check_fc9e81568cf3_5 e
example : tests check_fc9e81568cf3_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第三十一条（节选）　制定、调整城市公共汽车客运票价，应当统筹考虑社会承受能力、企业运营成本、鼓励公交出行等因素，
统筹职责核对
-/
def check_010104d99d63_31 : Rule := ⟨"制定、调整城市公共汽车客运票价，", .coordination, "统筹", "考虑社会承受能力、企业运营成本、鼓励公交出行等因素"⟩
theorem rule_010104d99d63_31 (e : Evidence) :
    review check_010104d99d63_31 e = .met ↔ fulfilled check_010104d99d63_31 e :=
  met_iff check_010104d99d63_31 e
example : tests check_010104d99d63_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第六条（节选）　政府及有关部门、新闻媒体应当加强绿化法律、法规、绿化科学知识和建设生态宜居城市的宣传，
加强工作力度核对
-/
def check_64d87ce544c6_6 : Rule := ⟨"政府及有关部门、新闻媒体", .strengthen, "加强", "绿化法律、法规、绿化科学知识和建设生态宜居城市的宣传"⟩
theorem rule_64d87ce544c6_6 (e : Evidence) :
    review check_64d87ce544c6_6 e = .met ↔ fulfilled check_64d87ce544c6_6 e :=
  met_iff check_64d87ce544c6_6 e
example : tests check_64d87ce544c6_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十七条（节选）　市、县（市）、石龙区水行政主管部门应当会同统计、住房和城乡建设、城市管理等部门落实用水统计制度，
会同职责核对
-/
def check_e66fd5f03f7b_17 : Rule := ⟨"市、县（市）、石龙区水行政主管部门", .coordination, "会同", "统计、住房和城乡建设、城市管理等部门落实用水统计制度"⟩
theorem rule_e66fd5f03f7b_17 (e : Evidence) :
    review check_e66fd5f03f7b_17 e = .met ↔ fulfilled check_e66fd5f03f7b_17 e :=
  met_iff check_e66fd5f03f7b_17 e
example : tests check_e66fd5f03f7b_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
