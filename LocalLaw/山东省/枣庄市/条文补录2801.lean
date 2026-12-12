import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十一条（节选）　自然资源和规划、城乡水务、农业农村、城市管理等部门以及镇人民政府、街道办事处应当加强责任范围内学校周边水域的安全隐患排查整治，
加强工作力度核对
-/
def check_97450335b7fc_21 : Rule := ⟨"自然资源和规划、城乡水务、农业农村、城市管理等部门以及镇人民政府、街道办事处", .strengthen, "加强", "责任范围内学校周边水域的安全隐患排查整治"⟩
theorem rule_97450335b7fc_21 (e : Evidence) :
    review check_97450335b7fc_21 e = .met ↔ fulfilled check_97450335b7fc_21 e :=
  met_iff check_97450335b7fc_21 e
example : tests check_97450335b7fc_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十一条（节选）　市、区（市）人民政府应当支持建材、造纸、纺织、机械、煤化工等传统产业在技术改造中实现转型升级和产业结构调整，
支持职责核对
-/
def check_0d83127593f6_11 : Rule := ⟨"市、区（市）人民政府", .assistance, "支持", "建材、造纸、纺织、机械、煤化工等传统产业在技术改造中实现转型升级和产业结构调整"⟩
theorem rule_0d83127593f6_11 (e : Evidence) :
    review check_0d83127593f6_11 e = .met ↔ fulfilled check_0d83127593f6_11 e :=
  met_iff check_0d83127593f6_11 e
example : tests check_0d83127593f6_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四条（节选）　市、区（市）应当加强对优化营商环境工作的组织领导，
加强工作力度核对
-/
def check_41a42e14d482_4 : Rule := ⟨"市、区（市）", .strengthen, "加强", "对优化营商环境工作的组织领导"⟩
theorem rule_41a42e14d482_4 (e : Evidence) :
    review check_41a42e14d482_4 e = .met ↔ fulfilled check_41a42e14d482_4 e :=
  met_iff check_41a42e14d482_4 e
example : tests check_41a42e14d482_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十二条（节选）　行业协会商会应当加强行业自律，
加强工作力度核对
-/
def check_41a42e14d482_22 : Rule := ⟨"行业协会商会", .strengthen, "加强", "行业自律"⟩
theorem rule_41a42e14d482_22 (e : Evidence) :
    review check_41a42e14d482_22 e = .met ↔ fulfilled check_41a42e14d482_22 e :=
  met_iff check_41a42e14d482_22 e
example : tests check_41a42e14d482_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十二条（节选）　市、区（市）人民政府及其有关部门应当推进工程建设项目审批制度改革，
推进职责核对
-/
def check_41a42e14d482_32 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "推进", "工程建设项目审批制度改革"⟩
theorem rule_41a42e14d482_32 (e : Evidence) :
    review check_41a42e14d482_32 e = .met ↔ fulfilled check_41a42e14d482_32 e :=
  met_iff check_41a42e14d482_32 e
example : tests check_41a42e14d482_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十八条（节选）　实施老旧住宅小区改造等城市更新活动，应当统筹考虑停车设施的建设、改造，
统筹职责核对
-/
def check_69a74300a38c_18 : Rule := ⟨"实施老旧住宅小区改造等城市更新活动，", .coordination, "统筹", "考虑停车设施的建设、改造"⟩
theorem rule_69a74300a38c_18 (e : Evidence) :
    review check_69a74300a38c_18 e = .met ↔ fulfilled check_69a74300a38c_18 e :=
  met_iff check_69a74300a38c_18 e
example : tests check_69a74300a38c_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十条（节选）　编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，应当征求同级交通运输主管部门的意见。
征求职责核对
-/
def check_896bd4a8338d_10 : Rule := ⟨"编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，", .procedure, "征求", "同级交通运输主管部门的意见"⟩
theorem rule_896bd4a8338d_10 (e : Evidence) :
    review check_896bd4a8338d_10 e = .met ↔ fulfilled check_896bd4a8338d_10 e :=
  met_iff check_896bd4a8338d_10 e
example : tests check_896bd4a8338d_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1a1ff0c24bb8_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1a1ff0c24bb8_15 (e : Evidence) :
    review check_1a1ff0c24bb8_15 e = .met ↔ fulfilled check_1a1ff0c24bb8_15 e :=
  met_iff check_1a1ff0c24bb8_15 e
example : tests check_1a1ff0c24bb8_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1a1ff0c24bb8_30 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1a1ff0c24bb8_30 (e : Evidence) :
    review check_1a1ff0c24bb8_30 e = .met ↔ fulfilled check_1a1ff0c24bb8_30 e :=
  met_iff check_1a1ff0c24bb8_30 e
example : tests check_1a1ff0c24bb8_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强大运河文化遗产保护、传承和利用的宣传，
加强工作力度核对
-/
def check_fbddfb168f8a_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "大运河文化遗产保护、传承和利用的宣传"⟩
theorem rule_fbddfb168f8a_9 (e : Evidence) :
    review check_fbddfb168f8a_9 e = .met ↔ fulfilled check_fbddfb168f8a_9 e :=
  met_iff check_fbddfb168f8a_9 e
example : tests check_fbddfb168f8a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十一条（节选）　制定大运河文化遗产相关政策、编制和调整保护名录，以及决定涉及大运河文化遗产的其他重要事项，应当征求专家意见，
征求职责核对
-/
def check_fbddfb168f8a_11 : Rule := ⟨"制定大运河文化遗产相关政策、编制和调整保护名录，以及决定涉及大运河文化遗产的其他重要事项，", .procedure, "征求", "专家意见"⟩
theorem rule_fbddfb168f8a_11 (e : Evidence) :
    review check_fbddfb168f8a_11 e = .met ↔ fulfilled check_fbddfb168f8a_11 e :=
  met_iff check_fbddfb168f8a_11 e
example : tests check_fbddfb168f8a_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十七条（节选）　教育行政部门和教育机构应当推进文明校园建设，
推进职责核对
-/
def check_47f0f1481999_27 : Rule := ⟨"教育行政部门和教育机构", .promotion, "推进", "文明校园建设"⟩
theorem rule_47f0f1481999_27 (e : Evidence) :
    review check_47f0f1481999_27 e = .met ↔ fulfilled check_47f0f1481999_27 e :=
  met_iff check_47f0f1481999_27 e
example : tests check_47f0f1481999_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十二条（节选）　市、区（市）人民政府应当支持石榴产业与文化、旅游、研学、康养、医药等产业融合，
支持职责核对
-/
def check_48e95e2d42da_32 : Rule := ⟨"市、区（市）人民政府", .assistance, "支持", "石榴产业与文化、旅游、研学、康养、医药等产业融合"⟩
theorem rule_48e95e2d42da_32 (e : Evidence) :
    review check_48e95e2d42da_32 e = .met ↔ fulfilled check_48e95e2d42da_32 e :=
  met_iff check_48e95e2d42da_32 e
example : tests check_48e95e2d42da_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第五条（节选）　市、区（市）人民政府应当统筹产业发展资金，
统筹职责核对
-/
def check_b0b9e1d36b95_5 : Rule := ⟨"市、区（市）人民政府", .coordination, "统筹", "产业发展资金"⟩
theorem rule_b0b9e1d36b95_5 (e : Evidence) :
    review check_b0b9e1d36b95_5 e = .met ↔ fulfilled check_b0b9e1d36b95_5 e :=
  met_iff check_b0b9e1d36b95_5 e
example : tests check_b0b9e1d36b95_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
