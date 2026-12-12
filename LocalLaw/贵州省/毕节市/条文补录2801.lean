import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十二条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_637dda4ef60e_22 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_637dda4ef60e_22 (e : Evidence) :
    review check_637dda4ef60e_22 e = .met ↔ fulfilled check_637dda4ef60e_22 e :=
  met_iff check_637dda4ef60e_22 e
example : tests check_637dda4ef60e_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十三条（节选）　市人民代表大会有关专门委员会审议时，应当邀请其他有关专门委员会和法工委的人员列席会议，
邀请职责核对
-/
def check_637dda4ef60e_33 : Rule := ⟨"市人民代表大会有关专门委员会审议时，", .procedure, "邀请", "其他有关专门委员会和法工委的人员列席会议"⟩
theorem rule_637dda4ef60e_33 (e : Evidence) :
    review check_637dda4ef60e_33 e = .met ↔ fulfilled check_637dda4ef60e_33 e :=
  met_iff check_637dda4ef60e_33 e
example : tests check_637dda4ef60e_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十八条（节选）　镇、乡人民政府应当指导村（居）民委员会做好村寨规划实施、农村居民住宅建设管理和各类公共设施的建设维护工作，
指导职责核对
-/
def check_2022ca70e534_28 : Rule := ⟨"镇、乡人民政府", .assistance, "指导", "村（居）民委员会做好村寨规划实施、农村居民住宅建设管理和各类公共设施的建设维护工作"⟩
theorem rule_2022ca70e534_28 (e : Evidence) :
    review check_2022ca70e534_28 e = .met ↔ fulfilled check_2022ca70e534_28 e :=
  met_iff check_2022ca70e534_28 e
example : tests check_2022ca70e534_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十六条（节选）　县级以上人民政府及有关部门、人民法院、人民检察院等应当加强多元化解纠纷综合性一站式服务平台建设，
加强工作力度核对
-/
def check_8818c79ee13a_26 : Rule := ⟨"县级以上人民政府及有关部门、人民法院、人民检察院等", .strengthen, "加强", "多元化解纠纷综合性一站式服务平台建设"⟩
theorem rule_8818c79ee13a_26 (e : Evidence) :
    review check_8818c79ee13a_26 e = .met ↔ fulfilled check_8818c79ee13a_26 e :=
  met_iff check_8818c79ee13a_26 e
example : tests check_8818c79ee13a_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第三十二条（节选）　管委会应当加强风景名胜资源普查登记，
加强工作力度核对
-/
def check_8682d7e20e7c_32 : Rule := ⟨"管委会", .strengthen, "加强", "风景名胜资源普查登记"⟩
theorem rule_8682d7e20e7c_32 (e : Evidence) :
    review check_8682d7e20e7c_32 e = .met ↔ fulfilled check_8682d7e20e7c_32 e :=
  met_iff check_8682d7e20e7c_32 e
example : tests check_8682d7e20e7c_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第八条（节选）　确需修改的，应当组织论证并广泛征求意见，
组织职责核对
-/
def check_3ce9f09745cc_8 : Rule := ⟨"确需修改的，", .coordination, "组织", "论证并广泛征求意见"⟩
theorem rule_3ce9f09745cc_8 (e : Evidence) :
    review check_3ce9f09745cc_8 e = .met ↔ fulfilled check_3ce9f09745cc_8 e :=
  met_iff check_3ce9f09745cc_8 e
example : tests check_3ce9f09745cc_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第二十九条（节选）　本市与六盘水市应当加强韭菜坪景区司法协作，
加强工作力度核对
-/
def check_cf28c853c3ef_29 : Rule := ⟨"本市与六盘水市", .strengthen, "加强", "韭菜坪景区司法协作"⟩
theorem rule_cf28c853c3ef_29 (e : Evidence) :
    review check_cf28c853c3ef_29 e = .met ↔ fulfilled check_cf28c853c3ef_29 e :=
  met_iff check_cf28c853c3ef_29 e
example : tests check_cf28c853c3ef_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
