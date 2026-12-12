import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当支持科技企业孵化器、众创空间和大学生创业园等各类创新创业载体建设，
支持职责核对
-/
def check_99ca78556179_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "科技企业孵化器、众创空间和大学生创业园等各类创新创业载体建设"⟩
theorem rule_99ca78556179_17 (e : Evidence) :
    review check_99ca78556179_17 e = .met ↔ fulfilled check_99ca78556179_17 e :=
  met_iff check_99ca78556179_17 e
example : tests check_99ca78556179_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第九条（节选）　新闻媒体应当加大养犬管理法律法规和狂犬病防治的宣传力度，
加强工作力度核对
-/
def check_19c6fb9332c4_9 : Rule := ⟨"新闻媒体", .strengthen, "加大", "养犬管理法律法规和狂犬病防治的宣传力度"⟩
theorem rule_19c6fb9332c4_9 (e : Evidence) :
    review check_19c6fb9332c4_9 e = .met ↔ fulfilled check_19c6fb9332c4_9 e :=
  met_iff check_19c6fb9332c4_9 e
example : tests check_19c6fb9332c4_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十八条（节选）　村民委员会应当协助乡（镇）人民政府、街道办事处对农村住房建设进行日常巡查，
协助职责核对
-/
def check_b7005fb61a04_38 : Rule := ⟨"村民委员会", .assistance, "协助", "乡（镇）人民政府、街道办事处对农村住房建设进行日常巡查"⟩
theorem rule_b7005fb61a04_38 (e : Evidence) :
    review check_b7005fb61a04_38 e = .met ↔ fulfilled check_b7005fb61a04_38 e :=
  met_iff check_b7005fb61a04_38 e
example : tests check_b7005fb61a04_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_d830d133f043_12 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_d830d133f043_12 (e : Evidence) :
    review check_d830d133f043_12 e = .met ↔ fulfilled check_d830d133f043_12 e :=
  met_iff check_d830d133f043_12 e
example : tests check_d830d133f043_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d830d133f043_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d830d133f043_14 (e : Evidence) :
    review check_d830d133f043_14 e = .met ↔ fulfilled check_d830d133f043_14 e :=
  met_iff check_d830d133f043_14 e
example : tests check_d830d133f043_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d830d133f043_32 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d830d133f043_32 (e : Evidence) :
    review check_d830d133f043_32 e = .met ↔ fulfilled check_d830d133f043_32 e :=
  met_iff check_d830d133f043_32 e
example : tests check_d830d133f043_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织有关部门收集、挖掘、整理历史文化街区保护的相关历史资料信息，
组织职责核对
-/
def check_4b0f51f78fb4_35 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门收集、挖掘、整理历史文化街区保护的相关历史资料信息"⟩
theorem rule_4b0f51f78fb4_35 (e : Evidence) :
    review check_4b0f51f78fb4_35 e = .met ↔ fulfilled check_4b0f51f78fb4_35 e :=
  met_iff check_4b0f51f78fb4_35 e
example : tests check_4b0f51f78fb4_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第四条（节选）　电动自行车的管理应当加强综合治理，
加强工作力度核对
-/
def check_1fa2ea23285b_4 : Rule := ⟨"电动自行车的管理", .strengthen, "加强", "综合治理"⟩
theorem rule_1fa2ea23285b_4 (e : Evidence) :
    review check_1fa2ea23285b_4 e = .met ↔ fulfilled check_1fa2ea23285b_4 e :=
  met_iff check_1fa2ea23285b_4 e
example : tests check_1fa2ea23285b_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十条（节选）　市、县（市、区）教育主管部门应当推进文明校园建设，
推进职责核对
-/
def check_96feec3a0e45_30 : Rule := ⟨"市、县（市、区）教育主管部门", .promotion, "推进", "文明校园建设"⟩
theorem rule_96feec3a0e45_30 (e : Evidence) :
    review check_96feec3a0e45_30 e = .met ↔ fulfilled check_96feec3a0e45_30 e :=
  met_iff check_96feec3a0e45_30 e
example : tests check_96feec3a0e45_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十二条（节选）　国家机关、企业事业单位应当支持调解组织依法开展调解工作。
支持职责核对
-/
def check_f84fb5fab109_22 : Rule := ⟨"国家机关、企业事业单位", .assistance, "支持", "调解组织依法开展调解工作"⟩
theorem rule_f84fb5fab109_22 (e : Evidence) :
    review check_f84fb5fab109_22 e = .met ↔ fulfilled check_f84fb5fab109_22 e :=
  met_iff check_f84fb5fab109_22 e
example : tests check_f84fb5fab109_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第三条（节选）　科创平台高质量发展应当统筹推进教育科技人才体制机制一体改革，
统筹推进职责核对
-/
def check_0cd8da420cc0_3 : Rule := ⟨"科创平台高质量发展", .combined, "统筹推进", "教育科技人才体制机制一体改革"⟩
theorem rule_0cd8da420cc0_3 (e : Evidence) :
    review check_0cd8da420cc0_3 e = .met ↔ fulfilled check_0cd8da420cc0_3 e :=
  met_iff check_0cd8da420cc0_3 e
example : tests check_0cd8da420cc0_3 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当推动建立科技创新投资基金体系，
推动职责核对
-/
def check_0cd8da420cc0_27 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "建立科技创新投资基金体系"⟩
theorem rule_0cd8da420cc0_27 (e : Evidence) :
    review check_0cd8da420cc0_27 e = .met ↔ fulfilled check_0cd8da420cc0_27 e :=
  met_iff check_0cd8da420cc0_27 e
example : tests check_0cd8da420cc0_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
