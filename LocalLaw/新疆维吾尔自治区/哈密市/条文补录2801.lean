import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取市人民代表大会代表、区县人民代表大会常务委员会和其他有关方面的意见。
听取职责核对
-/
def check_0e16491dc8bb_39 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "市人民代表大会代表、区县人民代表大会常务委员会和其他有关方面的意见"⟩
theorem rule_0e16491dc8bb_39 (e : Evidence) :
    review check_0e16491dc8bb_39 e = .met ↔ fulfilled check_0e16491dc8bb_39 e :=
  met_iff check_0e16491dc8bb_39 e
example : tests check_0e16491dc8bb_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十九条（节选）　国有土地使用权划拨、出让、转让涉及地下文物、文物保护单位和历史建筑的，自然资源行政部门在办理相关审批手续前，应当征求文旅、住房和城乡建设行政部门的意见，
征求职责核对
-/
def check_982e49a788dd_19 : Rule := ⟨"国有土地使用权划拨、出让、转让涉及地下文物、文物保护单位和历史建筑的，自然资源行政部门在办理相关审批手续前，", .procedure, "征求", "文旅、住房和城乡建设行政部门的意见"⟩
theorem rule_982e49a788dd_19 (e : Evidence) :
    review check_982e49a788dd_19 e = .met ↔ fulfilled check_982e49a788dd_19 e :=
  met_iff check_982e49a788dd_19 e
example : tests check_982e49a788dd_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十一条（节选）　市、区（县）人民政府，应当加强非物质文化遗产保护传承，
加强工作力度核对
-/
def check_982e49a788dd_21 : Rule := ⟨"市、区（县）人民政府，", .strengthen, "加强", "非物质文化遗产保护传承"⟩
theorem rule_982e49a788dd_21 (e : Evidence) :
    review check_982e49a788dd_21 e = .met ↔ fulfilled check_982e49a788dd_21 e :=
  met_iff check_982e49a788dd_21 e
example : tests check_982e49a788dd_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十二条（节选）　实施老旧街区更新改造，应当促进街区服务升级、配套设施完善、环境改善、活力提升，
促进职责核对
-/
def check_cf8fad24ff9a_22 : Rule := ⟨"实施老旧街区更新改造，", .promotion, "促进", "街区服务升级、配套设施完善、环境改善、活力提升"⟩
theorem rule_cf8fad24ff9a_22 (e : Evidence) :
    review check_cf8fad24ff9a_22 e = .met ↔ fulfilled check_cf8fad24ff9a_22 e :=
  met_iff check_cf8fad24ff9a_22 e
example : tests check_cf8fad24ff9a_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十三条（节选）　实施老旧公共安全设施更新改造，应当加强城市安全保障，
加强工作力度核对
-/
def check_cf8fad24ff9a_23 : Rule := ⟨"实施老旧公共安全设施更新改造，", .strengthen, "加强", "城市安全保障"⟩
theorem rule_cf8fad24ff9a_23 (e : Evidence) :
    review check_cf8fad24ff9a_23 e = .met ↔ fulfilled check_cf8fad24ff9a_23 e :=
  met_iff check_cf8fad24ff9a_23 e
example : tests check_cf8fad24ff9a_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第六条（节选）　市、区（县）人民政府及其相关部门、新闻媒体应当加强水资源保护的宣传教育，
加强工作力度核对
-/
def check_e74a124d20f1_6 : Rule := ⟨"市、区（县）人民政府及其相关部门、新闻媒体", .strengthen, "加强", "水资源保护的宣传教育"⟩
theorem rule_e74a124d20f1_6 (e : Evidence) :
    review check_e74a124d20f1_6 e = .met ↔ fulfilled check_e74a124d20f1_6 e :=
  met_iff check_e74a124d20f1_6 e
example : tests check_e74a124d20f1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第十四条（节选）　百里风区公路极端天气引发重大灾害时，哈密市人民政府、吐鲁番市人民政府应当统筹消防救援、专业应急救援、社会应急救援队伍等力量，
统筹职责核对
-/
def check_e9ba955037ec_14 : Rule := ⟨"百里风区公路极端天气引发重大灾害时，哈密市人民政府、吐鲁番市人民政府", .coordination, "统筹", "消防救援、专业应急救援、社会应急救援队伍等力量"⟩
theorem rule_e9ba955037ec_14 (e : Evidence) :
    review check_e9ba955037ec_14 e = .met ↔ fulfilled check_e9ba955037ec_14 e :=
  met_iff check_e9ba955037ec_14 e
example : tests check_e9ba955037ec_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
