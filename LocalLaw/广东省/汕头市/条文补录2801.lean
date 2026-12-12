import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第八条（节选）　有关机关、组织应当派人到会听取意见，
派员职责核对
-/
def check_a3f05af6d4be_8 : Rule := ⟨"有关机关、组织", .delegation, "派人", "到会听取意见"⟩
theorem rule_a3f05af6d4be_8 (e : Evidence) :
    review check_a3f05af6d4be_8 e = .met ↔ fulfilled check_a3f05af6d4be_8 e :=
  met_iff check_a3f05af6d4be_8 e
example : tests check_a3f05af6d4be_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十四条（节选）　市、区（县）人民政府教育行政管理部门应当鼓励和支持学校将普及潮剧基础知识纳入教育教学内容，
鼓励支持职责核对
-/
def check_9eb90714e863_14 : Rule := ⟨"市、区（县）人民政府教育行政管理部门", .combined, "鼓励和支持", "学校将普及潮剧基础知识纳入教育教学内容"⟩
theorem rule_9eb90714e863_14 (e : Evidence) :
    review check_9eb90714e863_14 e = .met ↔ fulfilled check_9eb90714e863_14 e :=
  met_iff check_9eb90714e863_14 e
example : tests check_9eb90714e863_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十一条（节选）　农业农村、工业和信息化、商务、市场监管、人力资源和社会保障等部门应当鼓励和支持潮汕菜经营者开发以本地区农副产品为主要原辅材料的预制菜。
鼓励支持职责核对
-/
def check_ec445cf7a004_11 : Rule := ⟨"农业农村、工业和信息化、商务、市场监管、人力资源和社会保障等部门", .combined, "鼓励和支持", "潮汕菜经营者开发以本地区农副产品为主要原辅材料的预制菜"⟩
theorem rule_ec445cf7a004_11 (e : Evidence) :
    review check_ec445cf7a004_11 e = .met ↔ fulfilled check_ec445cf7a004_11 e :=
  met_iff check_ec445cf7a004_11 e
example : tests check_ec445cf7a004_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十三条（节选）　市、区（县）人民政府应当组织制定再生资源回收站建设相关规划，
组织职责核对
-/
def check_35bcfddca7e8_13 : Rule := ⟨"市、区（县）人民政府", .coordination, "组织", "制定再生资源回收站建设相关规划"⟩
theorem rule_35bcfddca7e8_13 (e : Evidence) :
    review check_35bcfddca7e8_13 e = .met ↔ fulfilled check_35bcfddca7e8_13 e :=
  met_iff check_35bcfddca7e8_13 e
example : tests check_35bcfddca7e8_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十九条（节选）　市、区（县）人民政府应当组织开展健康教育工作，
组织开展职责核对
-/
def check_35bcfddca7e8_19 : Rule := ⟨"市、区（县）人民政府", .combined, "组织开展", "健康教育工作"⟩
theorem rule_35bcfddca7e8_19 (e : Evidence) :
    review check_35bcfddca7e8_19 e = .met ↔ fulfilled check_35bcfddca7e8_19 e :=
  met_iff check_35bcfddca7e8_19 e
example : tests check_35bcfddca7e8_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_93fd6904b1ab_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_93fd6904b1ab_23 (e : Evidence) :
    review check_93fd6904b1ab_23 e = .met ↔ fulfilled check_93fd6904b1ab_23 e :=
  met_iff check_93fd6904b1ab_23 e
example : tests check_93fd6904b1ab_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_93fd6904b1ab_40 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_93fd6904b1ab_40 (e : Evidence) :
    review check_93fd6904b1ab_40 e = .met ↔ fulfilled check_93fd6904b1ab_40 e :=
  met_iff check_93fd6904b1ab_40 e
example : tests check_93fd6904b1ab_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
