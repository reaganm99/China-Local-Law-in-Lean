import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第五条（节选）　市、县级人民政府应当统筹推进本行政区域内企业信用促进工作，
统筹推进职责核对
-/
def check_80f3ed62bca2_5 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "本行政区域内企业信用促进工作"⟩
theorem rule_80f3ed62bca2_5 (e : Evidence) :
    review check_80f3ed62bca2_5 e = .met ↔ fulfilled check_80f3ed62bca2_5 e :=
  met_iff check_80f3ed62bca2_5 e
example : tests check_80f3ed62bca2_5 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十六条（节选）　市、县级人民政府及其自然资源等有关部门应当强化规划统筹引领，
加强工作力度核对
-/
def check_485ca466dd1f_16 : Rule := ⟨"市、县级人民政府及其自然资源等有关部门", .strengthen, "强化", "规划统筹引领"⟩
theorem rule_485ca466dd1f_16 (e : Evidence) :
    review check_485ca466dd1f_16 e = .met ↔ fulfilled check_485ca466dd1f_16 e :=
  met_iff check_485ca466dd1f_16 e
example : tests check_485ca466dd1f_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_689b32c685c6_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_689b32c685c6_27 (e : Evidence) :
    review check_689b32c685c6_27 e = .met ↔ fulfilled check_689b32c685c6_27 e :=
  met_iff check_689b32c685c6_27 e
example : tests check_689b32c685c6_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第七条（节选）　各级人民政府、有关主管部门和单位、新闻媒体等应当加强三线安全和保护的宣传教育与知识普及工作，
加强工作力度核对
-/
def check_7ff37d4643af_7 : Rule := ⟨"各级人民政府、有关主管部门和单位、新闻媒体等", .strengthen, "加强", "三线安全和保护的宣传教育与知识普及工作"⟩
theorem rule_7ff37d4643af_7 (e : Evidence) :
    review check_7ff37d4643af_7 e = .met ↔ fulfilled check_7ff37d4643af_7 e :=
  met_iff check_7ff37d4643af_7 e
example : tests check_7ff37d4643af_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十七条（节选）　市、县级人民政府应当组织发掘汕尾多元文化内涵和旅游资源优势，
组织职责核对
-/
def check_fb670b6773b9_17 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "发掘汕尾多元文化内涵和旅游资源优势"⟩
theorem rule_fb670b6773b9_17 (e : Evidence) :
    review check_fb670b6773b9_17 e = .met ↔ fulfilled check_fb670b6773b9_17 e :=
  met_iff check_fb670b6773b9_17 e
example : tests check_fb670b6773b9_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十一条（节选）　市、县级人民政府应当鼓励和支持发展乡村旅游，
鼓励支持职责核对
-/
def check_fb670b6773b9_21 : Rule := ⟨"市、县级人民政府", .combined, "鼓励和支持", "发展乡村旅游"⟩
theorem rule_fb670b6773b9_21 (e : Evidence) :
    review check_fb670b6773b9_21 e = .met ↔ fulfilled check_fb670b6773b9_21 e :=
  met_iff check_fb670b6773b9_21 e
example : tests check_fb670b6773b9_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十二条（节选）　市、县级人民政府应当促进康养旅游产业体系发展，
促进职责核对
-/
def check_fb670b6773b9_22 : Rule := ⟨"市、县级人民政府", .promotion, "促进", "康养旅游产业体系发展"⟩
theorem rule_fb670b6773b9_22 (e : Evidence) :
    review check_fb670b6773b9_22 e = .met ↔ fulfilled check_fb670b6773b9_22 e :=
  met_iff check_fb670b6773b9_22 e
example : tests check_fb670b6773b9_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十三条（节选）　市、县级人民政府应当促进具有汕尾特色的非物质文化遗产旅游产品开发和目的地建设，
促进职责核对
-/
def check_fb670b6773b9_23 : Rule := ⟨"市、县级人民政府", .promotion, "促进", "具有汕尾特色的非物质文化遗产旅游产品开发和目的地建设"⟩
theorem rule_fb670b6773b9_23 (e : Evidence) :
    review check_fb670b6773b9_23 e = .met ↔ fulfilled check_fb670b6773b9_23 e :=
  met_iff check_fb670b6773b9_23 e
example : tests check_fb670b6773b9_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十七条（节选）　市、县级人民政府应当推动文化旅游与传统制造业、现代产业融合发展，
推动职责核对
-/
def check_fb670b6773b9_27 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "文化旅游与传统制造业、现代产业融合发展"⟩
theorem rule_fb670b6773b9_27 (e : Evidence) :
    review check_fb670b6773b9_27 e = .met ↔ fulfilled check_fb670b6773b9_27 e :=
  met_iff check_fb670b6773b9_27 e
example : tests check_fb670b6773b9_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
