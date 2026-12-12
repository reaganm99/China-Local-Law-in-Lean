import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十一条（节选）　举办犬只展览、展示、表演比赛等大型活动的，举办者应当依法办理相关手续。
行动合法性核对
-/
def check_771c48d5516c_31 : Rule := ⟨"举办犬只展览、展示、表演比赛等大型活动的，举办者", .lawful, "依法", "办理相关手续"⟩
theorem rule_771c48d5516c_31 (e : Evidence) :
    review check_771c48d5516c_31 e = .met ↔ fulfilled check_771c48d5516c_31 e :=
  met_iff check_771c48d5516c_31 e
example : tests check_771c48d5516c_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_f406f8e72cc4_9 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_f406f8e72cc4_9 (e : Evidence) :
    review check_f406f8e72cc4_9 e = .met ↔ fulfilled check_f406f8e72cc4_9 e :=
  met_iff check_f406f8e72cc4_9 e
example : tests check_f406f8e72cc4_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第二十七条（节选）　作业人员应当优先安排当地生计渔民。
行动优先性核对
-/
def check_8ea69aa23dd1_27 : Rule := ⟨"作业人员", .priority, "优先", "安排当地生计渔民"⟩
theorem rule_8ea69aa23dd1_27 (e : Evidence) :
    review check_8ea69aa23dd1_27 e = .met ↔ fulfilled check_8ea69aa23dd1_27 e :=
  met_iff check_8ea69aa23dd1_27 e
example : tests check_8ea69aa23dd1_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十三条（节选）　从事海钓活动应当依法缴纳渔业资源增殖保护费。
行动合法性核对
-/
def check_8ea69aa23dd1_33 : Rule := ⟨"从事海钓活动", .lawful, "依法", "缴纳渔业资源增殖保护费"⟩
theorem rule_8ea69aa23dd1_33 (e : Evidence) :
    review check_8ea69aa23dd1_33 e = .met ↔ fulfilled check_8ea69aa23dd1_33 e :=
  met_iff check_8ea69aa23dd1_33 e
example : tests check_8ea69aa23dd1_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第七条（节选）　发展和改革、经信、教育、司法行政、财政、人力资源和社会保障、自然资源和规划、住建、文广旅体、应急管理、市场监管、综合行政执法、数据资源管理、税务、消防救援等部门,应当按照各自职责做好居家养老服务相关工作。
行动与明示依据核对
-/
def check_85b183fcd6e9_7 : Rule := ⟨"发展和改革、经信、教育、司法行政、财政、人力资源和社会保障、自然资源和规划、住建、文广旅体、应急管理、市场监管、综合行政执法、数据资源管理、税务、消防救援等部门,", .reference, "按照各自职责", "做好居家养老服务相关工作"⟩
theorem rule_85b183fcd6e9_7 (e : Evidence) :
    review check_85b183fcd6e9_7 e = .met ↔ fulfilled check_85b183fcd6e9_7 e :=
  met_iff check_85b183fcd6e9_7 e
example : tests check_85b183fcd6e9_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第十六条（节选）　对紧急现场救助中做出突出贡献的公民，市、县（区）人民政府及其有关行政主管部门应当按照规定给予表彰、奖励。
行动与明示依据核对
-/
def check_93f0a4f444e3_16 : Rule := ⟨"对紧急现场救助中做出突出贡献的公民，市、县（区）人民政府及其有关行政主管部门", .reference, "按照规定", "给予表彰、奖励"⟩
theorem rule_93f0a4f444e3_16 (e : Evidence) :
    review check_93f0a4f444e3_16 e = .met ↔ fulfilled check_93f0a4f444e3_16 e :=
  met_iff check_93f0a4f444e3_16 e
example : tests check_93f0a4f444e3_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第三十二条（节选）　经营者应当按照规定缴纳风景名胜资源有偿使用费。
行动与明示依据核对
-/
def check_c9b5e131215f_32 : Rule := ⟨"经营者", .reference, "按照规定", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_c9b5e131215f_32 (e : Evidence) :
    review check_c9b5e131215f_32 e = .met ↔ fulfilled check_c9b5e131215f_32 e :=
  met_iff check_c9b5e131215f_32 e
example : tests check_c9b5e131215f_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第五条（节选）　新建、改建、扩建排放陆源污水的建设项目时，应当充分考虑当地污水集中处理设施规划与建设情况，
办理程度核对
-/
def check_46095584ded9_5 : Rule := ⟨"新建、改建、扩建排放陆源污水的建设项目时，", .quality, "充分", "考虑当地污水集中处理设施规划与建设情况"⟩
theorem rule_46095584ded9_5 (e : Evidence) :
    review check_46095584ded9_5 e = .met ↔ fulfilled check_46095584ded9_5 e :=
  met_iff check_46095584ded9_5 e
example : tests check_46095584ded9_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
