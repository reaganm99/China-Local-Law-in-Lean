import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十七条（节选）　市、县（区）人民政府应当推动农村集体经济组织整合资源、资金、人力等要素，
推动职责核对
-/
def check_63da0db82e1a_17 : Rule := ⟨"市、县（区）人民政府", .promotion, "推动", "农村集体经济组织整合资源、资金、人力等要素"⟩
theorem rule_63da0db82e1a_17 (e : Evidence) :
    review check_63da0db82e1a_17 e = .met ↔ fulfilled check_63da0db82e1a_17 e :=
  met_iff check_63da0db82e1a_17 e
example : tests check_63da0db82e1a_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强地质灾害预防和治理宣传，
加强工作力度核对
-/
def check_90613f378254_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "地质灾害预防和治理宣传"⟩
theorem rule_90613f378254_8 (e : Evidence) :
    review check_90613f378254_8 e = .met ↔ fulfilled check_90613f378254_8 e :=
  met_iff check_90613f378254_8 e
example : tests check_90613f378254_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十八条（节选）　县（区）、乡镇人民政府、街道办事处应当加强社区环境综合治理，
加强工作力度核对
-/
def check_f0e6ee2ddbb1_18 : Rule := ⟨"县（区）、乡镇人民政府、街道办事处", .strengthen, "加强", "社区环境综合治理"⟩
theorem rule_f0e6ee2ddbb1_18 (e : Evidence) :
    review check_f0e6ee2ddbb1_18 e = .met ↔ fulfilled check_f0e6ee2ddbb1_18 e :=
  met_iff check_f0e6ee2ddbb1_18 e
example : tests check_f0e6ee2ddbb1_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十七条（节选）　村（居）民委员会、社区应当组织村（居）民充分协商，
组织职责核对
-/
def check_f0e6ee2ddbb1_27 : Rule := ⟨"村（居）民委员会、社区", .coordination, "组织", "村（居）民充分协商"⟩
theorem rule_f0e6ee2ddbb1_27 (e : Evidence) :
    review check_f0e6ee2ddbb1_27 e = .met ↔ fulfilled check_f0e6ee2ddbb1_27 e :=
  met_iff check_f0e6ee2ddbb1_27 e
example : tests check_f0e6ee2ddbb1_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十三条（节选）　市、县（区）、乡镇（街道）应当加强社会治理综合服务中心建设，
加强工作力度核对
-/
def check_f044ec505346_13 : Rule := ⟨"市、县（区）、乡镇（街道）", .strengthen, "加强", "社会治理综合服务中心建设"⟩
theorem rule_f044ec505346_13 (e : Evidence) :
    review check_f044ec505346_13 e = .met ↔ fulfilled check_f044ec505346_13 e :=
  met_iff check_f044ec505346_13 e
example : tests check_f044ec505346_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第六条（节选）　人民团体、企事业单位等应当配合相关部门做好河湟文化的保护工作。
配合职责核对
-/
def check_1d37096abfea_6 : Rule := ⟨"人民团体、企事业单位等", .assistance, "配合", "相关部门做好河湟文化的保护工作"⟩
theorem rule_1d37096abfea_6 (e : Evidence) :
    review check_1d37096abfea_6 e = .met ↔ fulfilled check_1d37096abfea_6 e :=
  met_iff check_1d37096abfea_6 e
example : tests check_1d37096abfea_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十三条（节选）　爱卫会应当组织开展控制吸烟宣传教育，
组织开展职责核对
-/
def check_872408d1a3ee_23 : Rule := ⟨"爱卫会", .combined, "组织开展", "控制吸烟宣传教育"⟩
theorem rule_872408d1a3ee_23 (e : Evidence) :
    review check_872408d1a3ee_23 e = .met ↔ fulfilled check_872408d1a3ee_23 e :=
  met_iff check_872408d1a3ee_23 e
example : tests check_872408d1a3ee_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十七条（节选）　政府各部门、社会各界等应当加强基层诚信教育，
加强工作力度核对
-/
def check_80f7b6d93112_27 : Rule := ⟨"政府各部门、社会各界等", .strengthen, "加强", "基层诚信教育"⟩
theorem rule_80f7b6d93112_27 (e : Evidence) :
    review check_80f7b6d93112_27 e = .met ↔ fulfilled check_80f7b6d93112_27 e :=
  met_iff check_80f7b6d93112_27 e
example : tests check_80f7b6d93112_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十七条（节选）　市、县（区）、乡（镇）人民政府应当引导拉面产业、青稞酒产业、青绣、有机富硒农产品、沿河湟特色农产品等进行商标注册和地理标志保护产品申报，
引导职责核对
-/
def check_8935f8495fab_37 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .promotion, "引导", "拉面产业、青稞酒产业、青绣、有机富硒农产品、沿河湟特色农产品等进行商标注册和地理标志保护产品申报"⟩
theorem rule_8935f8495fab_37 (e : Evidence) :
    review check_8935f8495fab_37 e = .met ↔ fulfilled check_8935f8495fab_37 e :=
  met_iff check_8935f8495fab_37 e
example : tests check_8935f8495fab_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第九条（节选）　市、县（区）人民政府农业农村主管部门和有关科学研究部门，应当加强农作物种质资源保护的技术指导和培训，
加强工作力度核对
-/
def check_edde271e7cee_9 : Rule := ⟨"市、县（区）人民政府农业农村主管部门和有关科学研究部门，", .strengthen, "加强", "农作物种质资源保护的技术指导和培训"⟩
theorem rule_edde271e7cee_9 (e : Evidence) :
    review check_edde271e7cee_9 e = .met ↔ fulfilled check_edde271e7cee_9 e :=
  met_iff check_edde271e7cee_9 e
example : tests check_edde271e7cee_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
