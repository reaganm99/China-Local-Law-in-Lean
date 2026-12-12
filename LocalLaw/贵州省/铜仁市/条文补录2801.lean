import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第二十九条（节选）　市人民政府应当统筹铜仁古城资源，
统筹职责核对
-/
def check_4e55d11009e5_29 : Rule := ⟨"市人民政府", .coordination, "统筹", "铜仁古城资源"⟩
theorem rule_4e55d11009e5_29 (e : Evidence) :
    review check_4e55d11009e5_29 e = .met ↔ fulfilled check_4e55d11009e5_29 e :=
  met_iff check_4e55d11009e5_29 e
example : tests check_4e55d11009e5_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十二条（节选）　县级人民政府应当支持传统村落在延续传统生产生活方式的基础上，
支持职责核对
-/
def check_04718a3f0212_22 : Rule := ⟨"县级人民政府", .assistance, "支持", "传统村落在延续传统生产生活方式的基础上"⟩
theorem rule_04718a3f0212_22 (e : Evidence) :
    review check_04718a3f0212_22 e = .met ↔ fulfilled check_04718a3f0212_22 e :=
  met_iff check_04718a3f0212_22 e
example : tests check_04718a3f0212_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十七条（节选）　文化旅游主管部门应当支持传统村落依托现有文化资源申报非物质文化遗产代表性项目、代表性传承人，
支持职责核对
-/
def check_04718a3f0212_27 : Rule := ⟨"文化旅游主管部门", .assistance, "支持", "传统村落依托现有文化资源申报非物质文化遗产代表性项目、代表性传承人"⟩
theorem rule_04718a3f0212_27 (e : Evidence) :
    review check_04718a3f0212_27 e = .met ↔ fulfilled check_04718a3f0212_27 e :=
  met_iff check_04718a3f0212_27 e
example : tests check_04718a3f0212_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第九条（节选）　广播、电视、报刊、网络等媒体应当加强物业管理的宣传报道和舆论监督，
加强工作力度核对
-/
def check_adebd5adb14a_9 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "物业管理的宣传报道和舆论监督"⟩
theorem rule_adebd5adb14a_9 (e : Evidence) :
    review check_adebd5adb14a_9 e = .met ↔ fulfilled check_adebd5adb14a_9 e :=
  met_iff check_adebd5adb14a_9 e
example : tests check_adebd5adb14a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_dfa8fd5d6c45_20 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_dfa8fd5d6c45_20 (e : Evidence) :
    review check_dfa8fd5d6c45_20 e = .met ↔ fulfilled check_dfa8fd5d6c45_20 e :=
  met_iff check_dfa8fd5d6c45_20 e
example : tests check_dfa8fd5d6c45_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二十八条（节选）　有关专门委员会审议时，应当邀请其他有关专门委员会和法工委的人员列席会议，
邀请职责核对
-/
def check_dfa8fd5d6c45_28 : Rule := ⟨"有关专门委员会审议时，", .procedure, "邀请", "其他有关专门委员会和法工委的人员列席会议"⟩
theorem rule_dfa8fd5d6c45_28 (e : Evidence) :
    review check_dfa8fd5d6c45_28 e = .met ↔ fulfilled check_dfa8fd5d6c45_28 e :=
  met_iff check_dfa8fd5d6c45_28 e
example : tests check_dfa8fd5d6c45_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第二十二条（节选）　广播、电视、报刊、网络等新闻媒体应当加强对红色遗址遗迹保护的宣传，
加强工作力度核对
-/
def check_810167d00c5b_22 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "对红色遗址遗迹保护的宣传"⟩
theorem rule_810167d00c5b_22 (e : Evidence) :
    review check_810167d00c5b_22 e = .met ↔ fulfilled check_810167d00c5b_22 e :=
  met_iff check_810167d00c5b_22 e
example : tests check_810167d00c5b_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十条（节选）　大江沿岸村寨的改造，应当加强对古民居、古树、古井等的保护，
加强工作力度核对
-/
def check_fb2863c7aff1_10 : Rule := ⟨"大江沿岸村寨的改造，", .strengthen, "加强", "对古民居、古树、古井等的保护"⟩
theorem rule_fb2863c7aff1_10 (e : Evidence) :
    review check_fb2863c7aff1_10 e = .met ↔ fulfilled check_fb2863c7aff1_10 e :=
  met_iff check_fb2863c7aff1_10 e
example : tests check_fb2863c7aff1_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
