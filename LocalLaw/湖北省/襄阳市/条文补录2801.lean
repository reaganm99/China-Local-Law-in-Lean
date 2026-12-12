import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4fa823215d34_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4fa823215d34_15 (e : Evidence) :
    review check_4fa823215d34_15 e = .met ↔ fulfilled check_4fa823215d34_15 e :=
  met_iff check_4fa823215d34_15 e
example : tests check_4fa823215d34_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第二十七条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4fa823215d34_27 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4fa823215d34_27 (e : Evidence) :
    review check_4fa823215d34_27 e = .met ↔ fulfilled check_4fa823215d34_27 e :=
  met_iff check_4fa823215d34_27 e
example : tests check_4fa823215d34_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十四条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_4fa823215d34_34 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_4fa823215d34_34 (e : Evidence) :
    review check_4fa823215d34_34 e = .met ↔ fulfilled check_4fa823215d34_34 e :=
  met_iff check_4fa823215d34_34 e
example : tests check_4fa823215d34_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十九条（节选）　市、县（市、区）人民政府及开发区管委会应当加强生活垃圾清扫、收集、运输配套体系建设，
加强工作力度核对
-/
def check_c79171b821f6_19 : Rule := ⟨"市、县（市、区）人民政府及开发区管委会", .strengthen, "加强", "生活垃圾清扫、收集、运输配套体系建设"⟩
theorem rule_c79171b821f6_19 (e : Evidence) :
    review check_c79171b821f6_19 e = .met ↔ fulfilled check_c79171b821f6_19 e :=
  met_iff check_c79171b821f6_19 e
example : tests check_c79171b821f6_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十五条（节选）　市、县（市、区）人民政府及开发区管委会应当加强生活垃圾分类处置终端体系建设，
加强工作力度核对
-/
def check_c79171b821f6_25 : Rule := ⟨"市、县（市、区）人民政府及开发区管委会", .strengthen, "加强", "生活垃圾分类处置终端体系建设"⟩
theorem rule_c79171b821f6_25 (e : Evidence) :
    review check_c79171b821f6_25 e = .met ↔ fulfilled check_c79171b821f6_25 e :=
  met_iff check_c79171b821f6_25 e
example : tests check_c79171b821f6_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当推动文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动。
推动职责核对
-/
def check_67eb48eeb82e_21 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动"⟩
theorem rule_67eb48eeb82e_21 (e : Evidence) :
    review check_67eb48eeb82e_21 e = .met ↔ fulfilled check_67eb48eeb82e_21 e :=
  met_iff check_67eb48eeb82e_21 e
example : tests check_67eb48eeb82e_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十四条（节选）　市、县（市、区）人民政府及有关部门和单位，应当加强对执法人员的管理和培训，
加强工作力度核对
-/
def check_67eb48eeb82e_34 : Rule := ⟨"市、县（市、区）人民政府及有关部门和单位，", .strengthen, "加强", "对执法人员的管理和培训"⟩
theorem rule_67eb48eeb82e_34 (e : Evidence) :
    review check_67eb48eeb82e_34 e = .met ↔ fulfilled check_67eb48eeb82e_34 e :=
  met_iff check_67eb48eeb82e_34 e
example : tests check_67eb48eeb82e_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强汉江流域水环境保护宣传教育，
加强工作力度核对
-/
def check_2abe3c5e78cf_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "汉江流域水环境保护宣传教育"⟩
theorem rule_2abe3c5e78cf_5 (e : Evidence) :
    review check_2abe3c5e78cf_5 e = .met ↔ fulfilled check_2abe3c5e78cf_5 e :=
  met_iff check_2abe3c5e78cf_5 e
example : tests check_2abe3c5e78cf_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第七条（节选）　市、相关县（市）人民政府及其有关部门应当加强长渠遗产保护的宣传教育，
加强工作力度核对
-/
def check_43be02072cd9_7 : Rule := ⟨"市、相关县（市）人民政府及其有关部门", .strengthen, "加强", "长渠遗产保护的宣传教育"⟩
theorem rule_43be02072cd9_7 (e : Evidence) :
    review check_43be02072cd9_7 e = .met ↔ fulfilled check_43be02072cd9_7 e :=
  met_iff check_43be02072cd9_7 e
example : tests check_43be02072cd9_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
