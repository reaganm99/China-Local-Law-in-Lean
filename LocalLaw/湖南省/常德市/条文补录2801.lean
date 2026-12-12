import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5754e60f6ea6_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5754e60f6ea6_10 (e : Evidence) :
    review check_5754e60f6ea6_10 e = .met ↔ fulfilled check_5754e60f6ea6_10 e :=
  met_iff check_5754e60f6ea6_10 e
example : tests check_5754e60f6ea6_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十一条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人到会听取审议意见，
派员职责核对
-/
def check_5754e60f6ea6_21 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "到会听取审议意见"⟩
theorem rule_5754e60f6ea6_21 (e : Evidence) :
    review check_5754e60f6ea6_21 e = .met ↔ fulfilled check_5754e60f6ea6_21 e :=
  met_iff check_5754e60f6ea6_21 e
example : tests check_5754e60f6ea6_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第七条（节选）　市、区人民政府（管理委员会）及有关部门（机构）和新闻媒体应当加强河湖环境保护的宣传教育，
加强工作力度核对
-/
def check_9be2a5f6bec0_7 : Rule := ⟨"市、区人民政府（管理委员会）及有关部门（机构）和新闻媒体", .strengthen, "加强", "河湖环境保护的宣传教育"⟩
theorem rule_9be2a5f6bec0_7 (e : Evidence) :
    review check_9be2a5f6bec0_7 e = .met ↔ fulfilled check_9be2a5f6bec0_7 e :=
  met_iff check_9be2a5f6bec0_7 e
example : tests check_9be2a5f6bec0_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十八条（节选）　县（市、区）人民政府应当统筹设置符合技术规范的有害垃圾临时贮存场所。
统筹职责核对
-/
def check_b9067eec8956_18 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹", "设置符合技术规范的有害垃圾临时贮存场所"⟩
theorem rule_b9067eec8956_18 (e : Evidence) :
    review check_b9067eec8956_18 e = .met ↔ fulfilled check_b9067eec8956_18 e :=
  met_iff check_b9067eec8956_18 e
example : tests check_b9067eec8956_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第九条（节选）　各级人民政府及其相关部门和教育机构、新闻媒体应当加强湿地保护知识的宣传教育，
加强工作力度核对
-/
def check_721238442bfd_9 : Rule := ⟨"各级人民政府及其相关部门和教育机构、新闻媒体", .strengthen, "加强", "湿地保护知识的宣传教育"⟩
theorem rule_721238442bfd_9 (e : Evidence) :
    review check_721238442bfd_9 e = .met ↔ fulfilled check_721238442bfd_9 e :=
  met_iff check_721238442bfd_9 e
example : tests check_721238442bfd_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
