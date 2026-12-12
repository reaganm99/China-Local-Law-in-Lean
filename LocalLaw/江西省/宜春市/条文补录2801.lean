import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第八条（节选）　四方井水库饮用水水源保护范围内的各级河长、湖长、林长应当加强对水源保护的巡查。
加强工作力度核对
-/
def check_8c1344660cc4_8 : Rule := ⟨"四方井水库饮用水水源保护范围内的各级河长、湖长、林长", .strengthen, "加强", "对水源保护的巡查"⟩
theorem rule_8c1344660cc4_8 (e : Evidence) :
    review check_8c1344660cc4_8 e = .met ↔ fulfilled check_8c1344660cc4_8 e :=
  met_iff check_8c1344660cc4_8 e
example : tests check_8c1344660cc4_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第十五条（节选）　明月山管委会应当加强对温汤温泉古井、古井碑文等温泉特色文化的挖掘与保护。
加强工作力度核对
-/
def check_5d64c4002b64_15 : Rule := ⟨"明月山管委会", .strengthen, "加强", "对温汤温泉古井、古井碑文等温泉特色文化的挖掘与保护"⟩
theorem rule_5d64c4002b64_15 (e : Evidence) :
    review check_5d64c4002b64_15 e = .met ↔ fulfilled check_5d64c4002b64_15 e :=
  met_iff check_5d64c4002b64_15 e
example : tests check_5d64c4002b64_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十四条（节选）　公民是自己健康的第一责任人，应当加强健康自我管理，
加强工作力度核对
-/
def check_1657d9fc1d42_14 : Rule := ⟨"公民是自己健康的第一责任人，", .strengthen, "加强", "健康自我管理"⟩
theorem rule_1657d9fc1d42_14 (e : Evidence) :
    review check_1657d9fc1d42_14 e = .met ↔ fulfilled check_1657d9fc1d42_14 e :=
  met_iff check_1657d9fc1d42_14 e
example : tests check_1657d9fc1d42_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十七条（节选）　市、县（市、区）人民政府爱卫会应当督促有关部门落实爱国卫生相关工作任务，
督促职责核对
-/
def check_1657d9fc1d42_27 : Rule := ⟨"市、县（市、区）人民政府爱卫会", .procedure, "督促", "有关部门落实爱国卫生相关工作任务"⟩
theorem rule_1657d9fc1d42_27 (e : Evidence) :
    review check_1657d9fc1d42_27 e = .met ↔ fulfilled check_1657d9fc1d42_27 e :=
  met_iff check_1657d9fc1d42_27 e
example : tests check_1657d9fc1d42_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第十七条（节选）　各代表团审议时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_c51bdda93d44_17 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_c51bdda93d44_17 (e : Evidence) :
    review check_c51bdda93d44_17 e = .met ↔ fulfilled check_c51bdda93d44_17 e :=
  met_iff check_c51bdda93d44_17 e
example : tests check_c51bdda93d44_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第二十七条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_c51bdda93d44_27 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_c51bdda93d44_27 (e : Evidence) :
    review check_c51bdda93d44_27 e = .met ↔ fulfilled check_c51bdda93d44_27 e :=
  met_iff check_c51bdda93d44_27 e
example : tests check_c51bdda93d44_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十四条（节选）　宜春明月山管委会应当加强对宜春明月山景区安全生产状况的监督检查，
加强工作力度核对
-/
def check_18a097ee3813_14 : Rule := ⟨"宜春明月山管委会", .strengthen, "加强", "对宜春明月山景区安全生产状况的监督检查"⟩
theorem rule_18a097ee3813_14 (e : Evidence) :
    review check_18a097ee3813_14 e = .met ↔ fulfilled check_18a097ee3813_14 e :=
  met_iff check_18a097ee3813_14 e
example : tests check_18a097ee3813_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十六条（节选）　宜春明月山管委会应当加强对宜春明月山景区生态保护、文明旅游、月亮文化等方面的宣传，
加强工作力度核对
-/
def check_18a097ee3813_26 : Rule := ⟨"宜春明月山管委会", .strengthen, "加强", "对宜春明月山景区生态保护、文明旅游、月亮文化等方面的宣传"⟩
theorem rule_18a097ee3813_26 (e : Evidence) :
    review check_18a097ee3813_26 e = .met ↔ fulfilled check_18a097ee3813_26 e :=
  met_iff check_18a097ee3813_26 e
example : tests check_18a097ee3813_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
