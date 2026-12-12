import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十七条（节选）　建设单位、物业服务企业、业主委员会和业主应当配合白蚁防治机构进行白蚁防治。
配合职责核对
-/
def check_2b54dc849111_37 : Rule := ⟨"建设单位、物业服务企业、业主委员会和业主", .assistance, "配合", "白蚁防治机构进行白蚁防治"⟩
theorem rule_2b54dc849111_37 (e : Evidence) :
    review check_2b54dc849111_37 e = .met ↔ fulfilled check_2b54dc849111_37 e :=
  met_iff check_2b54dc849111_37 e
example : tests check_2b54dc849111_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十二条（节选）　地下管线权属单位应当配合查明地下管线现状。
配合职责核对
-/
def check_d8dcdb765c55_12 : Rule := ⟨"地下管线权属单位", .assistance, "配合", "查明地下管线现状"⟩
theorem rule_d8dcdb765c55_12 (e : Evidence) :
    review check_d8dcdb765c55_12 e = .met ↔ fulfilled check_d8dcdb765c55_12 e :=
  met_iff check_d8dcdb765c55_12 e
example : tests check_d8dcdb765c55_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第九条（节选）　市人民代表大会常务委员会立法规划和年度立法计划，应当征求省人民代表大会常务委员会法制工作机构的意见，
征求职责核对
-/
def check_69034bfeb53f_9 : Rule := ⟨"市人民代表大会常务委员会立法规划和年度立法计划，", .procedure, "征求", "省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_69034bfeb53f_9 (e : Evidence) :
    review check_69034bfeb53f_9 e = .met ↔ fulfilled check_69034bfeb53f_9 e :=
  met_iff check_69034bfeb53f_9 e
example : tests check_69034bfeb53f_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_69034bfeb53f_20 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_69034bfeb53f_20 (e : Evidence) :
    review check_69034bfeb53f_20 e = .met ↔ fulfilled check_69034bfeb53f_20 e :=
  met_iff check_69034bfeb53f_20 e
example : tests check_69034bfeb53f_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_69034bfeb53f_30 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_69034bfeb53f_30 (e : Evidence) :
    review check_69034bfeb53f_30 e = .met ↔ fulfilled check_69034bfeb53f_30 e :=
  met_iff check_69034bfeb53f_30 e
example : tests check_69034bfeb53f_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
