import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十条（节选）　市、县（市、区）应当加强产业联动和分工协作，
加强工作力度核对
-/
def check_c32f4876f2f3_10 : Rule := ⟨"市、县（市、区）", .strengthen, "加强", "产业联动和分工协作"⟩
theorem rule_c32f4876f2f3_10 (e : Evidence) :
    review check_c32f4876f2f3_10 e = .met ↔ fulfilled check_c32f4876f2f3_10 e :=
  met_iff check_c32f4876f2f3_10 e
example : tests check_c32f4876f2f3_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第二十二条（节选）　市、县（市、区）人民政府和陆港经开区管委会应当加强风险防控体系建设，
加强工作力度核对
-/
def check_c32f4876f2f3_22 : Rule := ⟨"市、县（市、区）人民政府和陆港经开区管委会", .strengthen, "加强", "风险防控体系建设"⟩
theorem rule_c32f4876f2f3_22 (e : Evidence) :
    review check_c32f4876f2f3_22 e = .met ↔ fulfilled check_c32f4876f2f3_22 e :=
  met_iff check_c32f4876f2f3_22 e
example : tests check_c32f4876f2f3_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十四条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_11f709295a9f_24 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_11f709295a9f_24 (e : Evidence) :
    review check_11f709295a9f_24 e = .met ↔ fulfilled check_11f709295a9f_24 e :=
  met_iff check_11f709295a9f_24 e
example : tests check_11f709295a9f_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第三条（节选）　市、县（市、区）人民政府、乡镇人民政府、街道办事处应当推进自治、法治、德治相融合的基层治理体系建设，
推进职责核对
-/
def check_a5249065f86b_3 : Rule := ⟨"市、县（市、区）人民政府、乡镇人民政府、街道办事处", .promotion, "推进", "自治、法治、德治相融合的基层治理体系建设"⟩
theorem rule_a5249065f86b_3 (e : Evidence) :
    review check_a5249065f86b_3 e = .met ↔ fulfilled check_a5249065f86b_3 e :=
  met_iff check_a5249065f86b_3 e
example : tests check_a5249065f86b_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第七条（节选）　市、规划区域内县级人民政府（管理委员会）应当推动政务服务一体化、标准化、平台化，
推动职责核对
-/
def check_fc8c8d485acb_7 : Rule := ⟨"市、规划区域内县级人民政府（管理委员会）", .promotion, "推动", "政务服务一体化、标准化、平台化"⟩
theorem rule_fc8c8d485acb_7 (e : Evidence) :
    review check_fc8c8d485acb_7 e = .met ↔ fulfilled check_fc8c8d485acb_7 e :=
  met_iff check_fc8c8d485acb_7 e
example : tests check_fc8c8d485acb_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第九条（节选）　市、规划区域内县级人民政府（管理委员会）应当加强区域生态环境一体化建设，
加强工作力度核对
-/
def check_fc8c8d485acb_9 : Rule := ⟨"市、规划区域内县级人民政府（管理委员会）", .strengthen, "加强", "区域生态环境一体化建设"⟩
theorem rule_fc8c8d485acb_9 (e : Evidence) :
    review check_fc8c8d485acb_9 e = .met ↔ fulfilled check_fc8c8d485acb_9 e :=
  met_iff check_fc8c8d485acb_9 e
example : tests check_fc8c8d485acb_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第十一条（节选）　市、规划区域内县级人民政府（管理委员会）应当统筹安排鹤中一体化区域年度新增建设用地指标，
统筹职责核对
-/
def check_fc8c8d485acb_11 : Rule := ⟨"市、规划区域内县级人民政府（管理委员会）", .coordination, "统筹", "安排鹤中一体化区域年度新增建设用地指标"⟩
theorem rule_fc8c8d485acb_11 (e : Evidence) :
    review check_fc8c8d485acb_11 e = .met ↔ fulfilled check_fc8c8d485acb_11 e :=
  met_iff check_fc8c8d485acb_11 e
example : tests check_fc8c8d485acb_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
