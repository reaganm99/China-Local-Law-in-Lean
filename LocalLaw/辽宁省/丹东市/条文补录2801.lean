import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ceb1fe453721_28 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ceb1fe453721_28 (e : Evidence) :
    review check_ceb1fe453721_28 e = .met ↔ fulfilled check_ceb1fe453721_28 e :=
  met_iff check_ceb1fe453721_28 e
example : tests check_ceb1fe453721_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ceb1fe453721_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ceb1fe453721_43 (e : Evidence) :
    review check_ceb1fe453721_43 e = .met ↔ fulfilled check_ceb1fe453721_43 e :=
  met_iff check_ceb1fe453721_43 e
example : tests check_ceb1fe453721_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和法制工作委员会应当听取各方面的意见。
听取职责核对
-/
def check_ceb1fe453721_47 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和法制工作委员会", .procedure, "听取", "各方面的意见"⟩
theorem rule_ceb1fe453721_47 (e : Evidence) :
    review check_ceb1fe453721_47 e = .met ↔ fulfilled check_ceb1fe453721_47 e :=
  met_iff check_ceb1fe453721_47 e
example : tests check_ceb1fe453721_47 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十八条（节选）　行政执法部门对列入重点治理清单的违法不文明行为应当加强监督管理，
加强工作力度核对
-/
def check_2de90f02b8fc_28 : Rule := ⟨"行政执法部门对列入重点治理清单的违法不文明行为", .strengthen, "加强", "监督管理"⟩
theorem rule_2de90f02b8fc_28 (e : Evidence) :
    review check_2de90f02b8fc_28 e = .met ↔ fulfilled check_2de90f02b8fc_28 e :=
  met_iff check_2de90f02b8fc_28 e
example : tests check_2de90f02b8fc_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当推进社会信用体系建设，
推进职责核对
-/
def check_2de90f02b8fc_38 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "社会信用体系建设"⟩
theorem rule_2de90f02b8fc_38 (e : Evidence) :
    review check_2de90f02b8fc_38 e = .met ↔ fulfilled check_2de90f02b8fc_38 e :=
  met_iff check_2de90f02b8fc_38 e
example : tests check_2de90f02b8fc_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对气象灾害防御和气候资源开发利用保护工作的组织领导和协调，
加强工作力度核对
-/
def check_a57559c58517_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "对气象灾害防御和气候资源开发利用保护工作的组织领导和协调"⟩
theorem rule_a57559c58517_5 (e : Evidence) :
    review check_a57559c58517_5 e = .met ↔ fulfilled check_a57559c58517_5 e :=
  met_iff check_a57559c58517_5 e
example : tests check_a57559c58517_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十八条（节选）　台风预警信号生效期间，各级渔业主管部门应当协助当地政府做好渔业防台风避险工作，
协助职责核对
-/
def check_a57559c58517_18 : Rule := ⟨"台风预警信号生效期间，各级渔业主管部门", .assistance, "协助", "当地政府做好渔业防台风避险工作"⟩
theorem rule_a57559c58517_18 (e : Evidence) :
    review check_a57559c58517_18 e = .met ↔ fulfilled check_a57559c58517_18 e :=
  met_iff check_a57559c58517_18 e
example : tests check_a57559c58517_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十七条（节选）　编制气候资源保护开发利用规划，应当听取有关部门、专家和社会公众的意见。
听取职责核对
-/
def check_a57559c58517_27 : Rule := ⟨"编制气候资源保护开发利用规划，", .procedure, "听取", "有关部门、专家和社会公众的意见"⟩
theorem rule_a57559c58517_27 (e : Evidence) :
    review check_a57559c58517_27 e = .met ↔ fulfilled check_a57559c58517_27 e :=
  met_iff check_a57559c58517_27 e
example : tests check_a57559c58517_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第四条（节选）　市、县（含县级市、区，下同）人民政府应当加强河道管理工作，
加强工作力度核对
-/
def check_094012389146_4 : Rule := ⟨"市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "河道管理工作"⟩
theorem rule_094012389146_4 (e : Evidence) :
    review check_094012389146_4 e = .met ↔ fulfilled check_094012389146_4 e :=
  met_iff check_094012389146_4 e
example : tests check_094012389146_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十条（节选）　市、县（市、区）人民政府有关部门应当加强不可移动红色资源周边环境的综合整治工作。
加强工作力度核对
-/
def check_c4f8dae6f95c_20 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "加强", "不可移动红色资源周边环境的综合整治工作"⟩
theorem rule_c4f8dae6f95c_20 (e : Evidence) :
    review check_c4f8dae6f95c_20 e = .met ↔ fulfilled check_c4f8dae6f95c_20 e :=
  met_iff check_c4f8dae6f95c_20 e
example : tests check_c4f8dae6f95c_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当鼓励企业、其他社会组织和个人通过各种方式投资、参与草莓流通、加工及相关服务活动，
鼓励职责核对
-/
def check_b7136f5f1f43_27 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "企业、其他社会组织和个人通过各种方式投资、参与草莓流通、加工及相关服务活动"⟩
theorem rule_b7136f5f1f43_27 (e : Evidence) :
    review check_b7136f5f1f43_27 e = .met ↔ fulfilled check_b7136f5f1f43_27 e :=
  met_iff check_b7136f5f1f43_27 e
example : tests check_b7136f5f1f43_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
