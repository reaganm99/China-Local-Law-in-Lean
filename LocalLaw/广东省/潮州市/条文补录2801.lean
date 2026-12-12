import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十四条（节选）　市、县（区）人民政府市场监督管理、农业农村、气象等主管部门应当鼓励茶叶生产经营主体申请国家有关良好生产规范、危害分析与关键控制点体系等食品安全管理认证以及绿色、有机、气候品质等认证。
鼓励职责核对
-/
def check_11821b26a3c3_34 : Rule := ⟨"市、县（区）人民政府市场监督管理、农业农村、气象等主管部门", .promotion, "鼓励", "茶叶生产经营主体申请国家有关良好生产规范、危害分析与关键控制点体系等食品安全管理认证以及绿色、有机、气候品质等认证"⟩
theorem rule_11821b26a3c3_34 (e : Evidence) :
    review check_11821b26a3c3_34 e = .met ↔ fulfilled check_11821b26a3c3_34 e :=
  met_iff check_11821b26a3c3_34 e
example : tests check_11821b26a3c3_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_03071e0ac407_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_03071e0ac407_30 (e : Evidence) :
    review check_03071e0ac407_30 e = .met ↔ fulfilled check_03071e0ac407_30 e :=
  met_iff check_03071e0ac407_30 e
example : tests check_03071e0ac407_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十三条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_03071e0ac407_53 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_03071e0ac407_53 (e : Evidence) :
    review check_03071e0ac407_53 e = .met ↔ fulfilled check_03071e0ac407_53 e :=
  met_iff check_03071e0ac407_53 e
example : tests check_03071e0ac407_53 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十五条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_03071e0ac407_55 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_03071e0ac407_55 (e : Evidence) :
    review check_03071e0ac407_55 e = .met ↔ fulfilled check_03071e0ac407_55 e :=
  met_iff check_03071e0ac407_55 e
example : tests check_03071e0ac407_55 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第六条（节选）　市、县（区）工艺美术相关的协会、学会、科研机构及其它中介组织应当协助工艺美术主管部门做好工艺美术保护、促进工作。
协助职责核对
-/
def check_bf899bf67042_6 : Rule := ⟨"市、县（区）工艺美术相关的协会、学会、科研机构及其它中介组织", .assistance, "协助", "工艺美术主管部门做好工艺美术保护、促进工作"⟩
theorem rule_bf899bf67042_6 (e : Evidence) :
    review check_bf899bf67042_6 e = .met ↔ fulfilled check_bf899bf67042_6 e :=
  met_iff check_bf899bf67042_6 e
example : tests check_bf899bf67042_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十四条（节选）　市、县（区）文化主管部门应当鼓励以弘扬优秀畲族文化为目的的各类文化创作、表演、展览等活动。
鼓励职责核对
-/
def check_87f4c2b0d161_24 : Rule := ⟨"市、县（区）文化主管部门", .promotion, "鼓励", "以弘扬优秀畲族文化为目的的各类文化创作、表演、展览等活动"⟩
theorem rule_87f4c2b0d161_24 (e : Evidence) :
    review check_87f4c2b0d161_24 e = .met ↔ fulfilled check_87f4c2b0d161_24 e :=
  met_iff check_87f4c2b0d161_24 e
example : tests check_87f4c2b0d161_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第七条（节选）　市、县（区）人民政府文化、住房和城乡建设、退役军人工作主管部门应当会同本级党史工作部门及时做好红色文化资源保护利用的调查、认定、记录、建档等工作。
会同职责核对
-/
def check_c27a8ab3f674_7 : Rule := ⟨"市、县（区）人民政府文化、住房和城乡建设、退役军人工作主管部门", .coordination, "会同", "本级党史工作部门及时做好红色文化资源保护利用的调查、认定、记录、建档等工作"⟩
theorem rule_c27a8ab3f674_7 (e : Evidence) :
    review check_c27a8ab3f674_7 e = .met ↔ fulfilled check_c27a8ab3f674_7 e :=
  met_iff check_c27a8ab3f674_7 e
example : tests check_c27a8ab3f674_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
