import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十四条（节选）　乐山大佛保护范围内应当强化新建农房规划管控和村容村貌整治，
加强工作力度核对
-/
def check_97f6520b1cbd_24 : Rule := ⟨"乐山大佛保护范围内", .strengthen, "强化", "新建农房规划管控和村容村貌整治"⟩
theorem rule_97f6520b1cbd_24 (e : Evidence) :
    review check_97f6520b1cbd_24 e = .met ↔ fulfilled check_97f6520b1cbd_24 e :=
  met_iff check_97f6520b1cbd_24 e
example : tests check_97f6520b1cbd_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十一条（节选）　完善门票价格形成机制，制定和调整门票价格，应当征求公众和利害关系人的意见，
征求职责核对
-/
def check_97f6520b1cbd_31 : Rule := ⟨"完善门票价格形成机制，制定和调整门票价格，", .procedure, "征求", "公众和利害关系人的意见"⟩
theorem rule_97f6520b1cbd_31 (e : Evidence) :
    review check_97f6520b1cbd_31 e = .met ↔ fulfilled check_97f6520b1cbd_31 e :=
  met_iff check_97f6520b1cbd_31 e
example : tests check_97f6520b1cbd_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第八条（节选）　市人民代表大会常务委员会法制工作机构研究讨论立法规划草案和年度立法计划草案，应当征求市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府法制工作机构、有关部门、相关领域的专家学者和市人民代表大会代表的意见。
征求职责核对
-/
def check_30daabc5cd8f_8 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究讨论立法规划草案和年度立法计划草案，", .procedure, "征求", "市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府法制工作机构、有关部门、相关领域的专家学者和市人民代表大会代表的意见"⟩
theorem rule_30daabc5cd8f_8 (e : Evidence) :
    review check_30daabc5cd8f_8 e = .met ↔ fulfilled check_30daabc5cd8f_8 e :=
  met_iff check_30daabc5cd8f_8 e
example : tests check_30daabc5cd8f_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_30daabc5cd8f_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_30daabc5cd8f_23 (e : Evidence) :
    review check_30daabc5cd8f_23 e = .met ↔ fulfilled check_30daabc5cd8f_23 e :=
  met_iff check_30daabc5cd8f_23 e
example : tests check_30daabc5cd8f_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十七条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_30daabc5cd8f_37 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_30daabc5cd8f_37 (e : Evidence) :
    review check_30daabc5cd8f_37 e = .met ↔ fulfilled check_30daabc5cd8f_37 e :=
  met_iff check_30daabc5cd8f_37 e
example : tests check_30daabc5cd8f_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关部门应当加强宣传教育，
加强工作力度核对
-/
def check_2aaf9b5d74ea_6 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "加强", "宣传教育"⟩
theorem rule_2aaf9b5d74ea_6 (e : Evidence) :
    review check_2aaf9b5d74ea_6 e = .met ↔ fulfilled check_2aaf9b5d74ea_6 e :=
  met_iff check_2aaf9b5d74ea_6 e
example : tests check_2aaf9b5d74ea_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者、公民应当配合政府及其有关部门采取的重污染天气应急响应措施。
配合职责核对
-/
def check_cedce146adaa_23 : Rule := ⟨"企业事业单位和其他生产经营者、公民", .assistance, "配合", "政府及其有关部门采取的重污染天气应急响应措施"⟩
theorem rule_cedce146adaa_23 (e : Evidence) :
    review check_cedce146adaa_23 e = .met ↔ fulfilled check_cedce146adaa_23 e :=
  met_iff check_cedce146adaa_23 e
example : tests check_cedce146adaa_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十三条（节选）　市、县级精神文明建设工作机构应当会同有关部门依法建立文明行为和不文明行为记录制度，
会同职责核对
-/
def check_c7e8ba34d264_33 : Rule := ⟨"市、县级精神文明建设工作机构", .coordination, "会同有关部门", "依法建立文明行为和不文明行为记录制度"⟩
theorem rule_c7e8ba34d264_33 (e : Evidence) :
    review check_c7e8ba34d264_33 e = .met ↔ fulfilled check_c7e8ba34d264_33 e :=
  met_iff check_c7e8ba34d264_33 e
example : tests check_c7e8ba34d264_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第三条（节选）　畜禽、水产养殖污染防治，应当统筹考虑生态环境保护与养殖业发展的需要，
统筹职责核对
-/
def check_5e7772b01814_3 : Rule := ⟨"畜禽、水产养殖污染防治，", .coordination, "统筹", "考虑生态环境保护与养殖业发展的需要"⟩
theorem rule_5e7772b01814_3 (e : Evidence) :
    review check_5e7772b01814_3 e = .met ↔ fulfilled check_5e7772b01814_3 e :=
  met_iff check_5e7772b01814_3 e
example : tests check_5e7772b01814_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十五条（节选）　完善门票价格形成机制，制定和调整门票价格，应当征求公众和利害关系人的意见，
征求职责核对
-/
def check_6ddf28d3f5e0_35 : Rule := ⟨"完善门票价格形成机制，制定和调整门票价格，", .procedure, "征求", "公众和利害关系人的意见"⟩
theorem rule_6ddf28d3f5e0_35 (e : Evidence) :
    review check_6ddf28d3f5e0_35 e = .met ↔ fulfilled check_6ddf28d3f5e0_35 e :=
  met_iff check_6ddf28d3f5e0_35 e
example : tests check_6ddf28d3f5e0_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
