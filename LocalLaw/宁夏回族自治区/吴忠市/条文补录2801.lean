import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_de56739a2c3a_12 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_de56739a2c3a_12 (e : Evidence) :
    review check_de56739a2c3a_12 e = .met ↔ fulfilled check_de56739a2c3a_12 e :=
  met_iff check_de56739a2c3a_12 e
example : tests check_de56739a2c3a_12 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二十二条（节选）　法制委员会审议法规案时，应当邀请有关专门委员会成员、常务委员会工作机构负责人员列席会议，
邀请职责核对
-/
def check_de56739a2c3a_22 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关专门委员会成员、常务委员会工作机构负责人员列席会议"⟩
theorem rule_de56739a2c3a_22 (e : Evidence) :
    review check_de56739a2c3a_22 e = .met ↔ fulfilled check_de56739a2c3a_22 e :=
  met_iff check_de56739a2c3a_22 e
example : tests check_de56739a2c3a_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二十五条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_de56739a2c3a_25 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_de56739a2c3a_25 (e : Evidence) :
    review check_de56739a2c3a_25 e = .met ↔ fulfilled check_de56739a2c3a_25 e :=
  met_iff check_de56739a2c3a_25 e
example : tests check_de56739a2c3a_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十条（节选）　常务委员会工作机构应当督促立法规划、年度立法计划和专项立法计划的落实。
督促职责核对
-/
def check_de56739a2c3a_40 : Rule := ⟨"常务委员会工作机构", .procedure, "督促", "立法规划、年度立法计划和专项立法计划的落实"⟩
theorem rule_de56739a2c3a_40 (e : Evidence) :
    review check_de56739a2c3a_40 e = .met ↔ fulfilled check_de56739a2c3a_40 e :=
  met_iff check_de56739a2c3a_40 e
example : tests check_de56739a2c3a_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十三条（节选）　遇有雨雪、风沙等特殊天气，国家机关、社会团体、企事业单位和其他组织应当组织开展沙尘、积水、冰雪及其他淤积物的清理活动。
组织开展职责核对
-/
def check_0ed34c737008_13 : Rule := ⟨"遇有雨雪、风沙等特殊天气，国家机关、社会团体、企事业单位和其他组织", .combined, "组织开展", "沙尘、积水、冰雪及其他淤积物的清理活动"⟩
theorem rule_0ed34c737008_13 (e : Evidence) :
    review check_0ed34c737008_13 e = .met ↔ fulfilled check_0ed34c737008_13 e :=
  met_iff check_0ed34c737008_13 e
example : tests check_0ed34c737008_13 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十一条（节选）　市、县级人民政府应当统筹村庄规划编制经费，
统筹职责核对
-/
def check_d03d68c0bed9_11 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "村庄规划编制经费"⟩
theorem rule_d03d68c0bed9_11 (e : Evidence) :
    review check_d03d68c0bed9_11 e = .met ↔ fulfilled check_d03d68c0bed9_11 e :=
  met_iff check_d03d68c0bed9_11 e
example : tests check_d03d68c0bed9_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第九条（节选）　海绵城市建设设计专篇应当征求所在地住房和城乡建设部门意见。
征求职责核对
-/
def check_437c84a13893_9 : Rule := ⟨"海绵城市建设设计专篇", .procedure, "征求", "所在地住房和城乡建设部门意见"⟩
theorem rule_437c84a13893_9 (e : Evidence) :
    review check_437c84a13893_9 e = .met ↔ fulfilled check_437c84a13893_9 e :=
  met_iff check_437c84a13893_9 e
example : tests check_437c84a13893_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十五条（节选）　红色文化遗址所在地的乡镇人民政府、街道办事处应当配合县级人民政府文化行政主管部门开展红色文化遗址巡查及险情处置工作。
配合职责核对
-/
def check_7dbe70dc532a_25 : Rule := ⟨"红色文化遗址所在地的乡镇人民政府、街道办事处", .assistance, "配合", "县级人民政府文化行政主管部门开展红色文化遗址巡查及险情处置工作"⟩
theorem rule_7dbe70dc532a_25 (e : Evidence) :
    review check_7dbe70dc532a_25 e = .met ↔ fulfilled check_7dbe70dc532a_25 e :=
  met_iff check_7dbe70dc532a_25 e
example : tests check_7dbe70dc532a_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
