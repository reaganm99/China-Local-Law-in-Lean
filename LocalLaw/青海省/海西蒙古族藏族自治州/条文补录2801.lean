import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十九条（节选）　各代表团审议自治条例、单行条例、地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8d757626c2e2_19 : Rule := ⟨"各代表团审议自治条例、单行条例、地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8d757626c2e2_19 (e : Evidence) :
    review check_8d757626c2e2_19 e = .met ↔ fulfilled check_8d757626c2e2_19 e :=
  met_iff check_8d757626c2e2_19 e
example : tests check_8d757626c2e2_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第二十九条（节选）　列入常务委员会会议议程的地方性法规案，在常务委员会会议初次审议三十日前，应当征求省人民代表大会有关专门委员会的意见。
征求职责核对
-/
def check_8d757626c2e2_29 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在常务委员会会议初次审议三十日前，", .procedure, "征求", "省人民代表大会有关专门委员会的意见"⟩
theorem rule_8d757626c2e2_29 (e : Evidence) :
    review check_8d757626c2e2_29 e = .met ↔ fulfilled check_8d757626c2e2_29 e :=
  met_iff check_8d757626c2e2_29 e
example : tests check_8d757626c2e2_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十四条（节选）　法制委员会审议地方性法规案时，应当邀请有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_8d757626c2e2_34 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关专门委员会的成员列席会议"⟩
theorem rule_8d757626c2e2_34 (e : Evidence) :
    review check_8d757626c2e2_34 e = .met ↔ fulfilled check_8d757626c2e2_34 e :=
  met_iff check_8d757626c2e2_34 e
example : tests check_8d757626c2e2_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第七条（节选）　州、市（县）、乡（镇）人民政府、行委应当加强基本水情、水资源节约、保护知识的宣传和普及工作，
加强工作力度核对
-/
def check_0c97cf09bbbb_7 : Rule := ⟨"州、市（县）、乡（镇）人民政府、行委", .strengthen, "加强", "基本水情、水资源节约、保护知识的宣传和普及工作"⟩
theorem rule_0c97cf09bbbb_7 (e : Evidence) :
    review check_0c97cf09bbbb_7 e = .met ↔ fulfilled check_0c97cf09bbbb_7 e :=
  met_iff check_0c97cf09bbbb_7 e
example : tests check_0c97cf09bbbb_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第五条（节选）　州、县（市）人民政府、大柴旦行委应当加强对生态旅游高质量发展促进工作的领导，
加强工作力度核对
-/
def check_4c63a627c2ee_5 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .strengthen, "加强", "对生态旅游高质量发展促进工作的领导"⟩
theorem rule_4c63a627c2ee_5 (e : Evidence) :
    review check_4c63a627c2ee_5 e = .met ↔ fulfilled check_4c63a627c2ee_5 e :=
  met_iff check_4c63a627c2ee_5 e
example : tests check_4c63a627c2ee_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十二条（节选）　州、县（市）人民政府、大柴旦行委应当加大生态旅游区域内生态系统容量和环境承载力的动态监控，
加强工作力度核对
-/
def check_4c63a627c2ee_12 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .strengthen, "加大", "生态旅游区域内生态系统容量和环境承载力的动态监控"⟩
theorem rule_4c63a627c2ee_12 (e : Evidence) :
    review check_4c63a627c2ee_12 e = .met ↔ fulfilled check_4c63a627c2ee_12 e :=
  met_iff check_4c63a627c2ee_12 e
example : tests check_4c63a627c2ee_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十九条（节选）　州、县（市）人民政府、大柴旦行委应当鼓励旅游经营者以精品旅游路线、新兴旅游产品、优质旅游服务为依托，
鼓励职责核对
-/
def check_4c63a627c2ee_19 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .promotion, "鼓励", "旅游经营者以精品旅游路线、新兴旅游产品、优质旅游服务为依托"⟩
theorem rule_4c63a627c2ee_19 (e : Evidence) :
    review check_4c63a627c2ee_19 e = .met ↔ fulfilled check_4c63a627c2ee_19 e :=
  met_iff check_4c63a627c2ee_19 e
example : tests check_4c63a627c2ee_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十二条（节选）　州、县（市）人民政府、大柴旦行委应当引导设立生态旅游产业投资发展基金，
引导职责核对
-/
def check_4c63a627c2ee_22 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .promotion, "引导", "设立生态旅游产业投资发展基金"⟩
theorem rule_4c63a627c2ee_22 (e : Evidence) :
    review check_4c63a627c2ee_22 e = .met ↔ fulfilled check_4c63a627c2ee_22 e :=
  met_iff check_4c63a627c2ee_22 e
example : tests check_4c63a627c2ee_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十四条（节选）　州、县（市）人民政府、大柴旦行委应当引导社会资本加大生态旅游产业投资，
引导职责核对
-/
def check_4c63a627c2ee_24 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .promotion, "引导", "社会资本加大生态旅游产业投资"⟩
theorem rule_4c63a627c2ee_24 (e : Evidence) :
    review check_4c63a627c2ee_24 e = .met ↔ fulfilled check_4c63a627c2ee_24 e :=
  met_iff check_4c63a627c2ee_24 e
example : tests check_4c63a627c2ee_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十五条（节选）　州、县（市）人民政府、大柴旦行委应当加强旅游智慧化建设，
加强工作力度核对
-/
def check_4c63a627c2ee_25 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .strengthen, "加强", "旅游智慧化建设"⟩
theorem rule_4c63a627c2ee_25 (e : Evidence) :
    review check_4c63a627c2ee_25 e = .met ↔ fulfilled check_4c63a627c2ee_25 e :=
  met_iff check_4c63a627c2ee_25 e
example : tests check_4c63a627c2ee_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十八条（节选）　州、县（市）人民政府、大柴旦行委应当推动生态旅游与红色革命遗址、新型工业化、城镇特色化、农牧业现代化深度融合，
推动职责核对
-/
def check_4c63a627c2ee_28 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .promotion, "推动", "生态旅游与红色革命遗址、新型工业化、城镇特色化、农牧业现代化深度融合"⟩
theorem rule_4c63a627c2ee_28 (e : Evidence) :
    review check_4c63a627c2ee_28 e = .met ↔ fulfilled check_4c63a627c2ee_28 e :=
  met_iff check_4c63a627c2ee_28 e
example : tests check_4c63a627c2ee_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十二条（节选）　州、县（市）人民政府、大柴旦行委应当推动发展冬季旅游，
推动职责核对
-/
def check_4c63a627c2ee_32 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .promotion, "推动", "发展冬季旅游"⟩
theorem rule_4c63a627c2ee_32 (e : Evidence) :
    review check_4c63a627c2ee_32 e = .met ↔ fulfilled check_4c63a627c2ee_32 e :=
  met_iff check_4c63a627c2ee_32 e
example : tests check_4c63a627c2ee_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四十条（节选）　州、县（市）人民政府、大柴旦行委应当加强城镇、交通沿线、景区（点）等的旅游厕所建设，
加强工作力度核对
-/
def check_4c63a627c2ee_40 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .strengthen, "加强", "城镇、交通沿线、景区（点）等的旅游厕所建设"⟩
theorem rule_4c63a627c2ee_40 (e : Evidence) :
    review check_4c63a627c2ee_40 e = .met ↔ fulfilled check_4c63a627c2ee_40 e :=
  met_iff check_4c63a627c2ee_40 e
example : tests check_4c63a627c2ee_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会把移风易俗相关内容写入村规民约、居民公约，
指导职责核对
-/
def check_23e49bfa13ee_4 : Rule := ⟨"乡（镇）人民政府、街道办事处", .assistance, "指导", "村（居）民委员会把移风易俗相关内容写入村规民约、居民公约"⟩
theorem rule_23e49bfa13ee_4 (e : Evidence) :
    review check_23e49bfa13ee_4 e = .met ↔ fulfilled check_23e49bfa13ee_4 e :=
  met_iff check_23e49bfa13ee_4 e
example : tests check_23e49bfa13ee_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
