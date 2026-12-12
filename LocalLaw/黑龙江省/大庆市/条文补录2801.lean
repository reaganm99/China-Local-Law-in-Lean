import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_11d725c005da_38 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_11d725c005da_38 (e : Evidence) :
    review check_11d725c005da_38 e = .met ↔ fulfilled check_11d725c005da_38 e :=
  met_iff check_11d725c005da_38 e
example : tests check_11d725c005da_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十七条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_11d725c005da_57 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_11d725c005da_57 (e : Evidence) :
    review check_11d725c005da_57 e = .met ↔ fulfilled check_11d725c005da_57 e :=
  met_iff check_11d725c005da_57 e
example : tests check_11d725c005da_57 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门、乡（镇）人民政府和街道办事处应当加强水污染防治有关法律、法规的宣传教育，
加强工作力度核对
-/
def check_f29a83a2fd30_6 : Rule := ⟨"市、县（区）人民政府及其有关部门、乡（镇）人民政府和街道办事处", .strengthen, "加强", "水污染防治有关法律、法规的宣传教育"⟩
theorem rule_f29a83a2fd30_6 (e : Evidence) :
    review check_f29a83a2fd30_6 e = .met ↔ fulfilled check_f29a83a2fd30_6 e :=
  met_iff check_f29a83a2fd30_6 e
example : tests check_f29a83a2fd30_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关主管部门应当推进初期雨水收集与处理，
推进职责核对
-/
def check_f29a83a2fd30_24 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", .promotion, "推进", "初期雨水收集与处理"⟩
theorem rule_f29a83a2fd30_24 (e : Evidence) :
    review check_f29a83a2fd30_24 e = .met ↔ fulfilled check_f29a83a2fd30_24 e :=
  met_iff check_f29a83a2fd30_24 e
example : tests check_f29a83a2fd30_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第九条（节选）　市数据行政主管部门应当会同有关部门推动建立数据合作机制，
会同职责核对
-/
def check_b7eb3b047e78_9 : Rule := ⟨"市数据行政主管部门", .coordination, "会同有关部门", "推动建立数据合作机制"⟩
theorem rule_b7eb3b047e78_9 (e : Evidence) :
    review check_b7eb3b047e78_9 e = .met ↔ fulfilled check_b7eb3b047e78_9 e :=
  met_iff check_b7eb3b047e78_9 e
example : tests check_b7eb3b047e78_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第四十一条（节选）　报纸、广播、电视、网络等公共媒体应当加强文明行为宣传，
加强工作力度核对
-/
def check_7db97db6278d_41 : Rule := ⟨"报纸、广播、电视、网络等公共媒体", .strengthen, "加强", "文明行为宣传"⟩
theorem rule_7db97db6278d_41 (e : Evidence) :
    review check_7db97db6278d_41 e = .met ↔ fulfilled check_7db97db6278d_41 e :=
  met_iff check_7db97db6278d_41 e
example : tests check_7db97db6278d_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十九条（节选）　制定、修改地方性法规、地方政府规章和地方公共政策，涉及残疾人权益的，应当征求残疾人、残疾人组织和残疾人联合会的意见建议。
征求职责核对
-/
def check_4df25df5a7c3_29 : Rule := ⟨"制定、修改地方性法规、地方政府规章和地方公共政策，涉及残疾人权益的，", .procedure, "征求", "残疾人、残疾人组织和残疾人联合会的意见建议"⟩
theorem rule_4df25df5a7c3_29 (e : Evidence) :
    review check_4df25df5a7c3_29 e = .met ↔ fulfilled check_4df25df5a7c3_29 e :=
  met_iff check_4df25df5a7c3_29 e
example : tests check_4df25df5a7c3_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第六条（节选）　市、县（区）人民政府应当加大海绵城市建设管理的资金投入，
加强工作力度核对
-/
def check_bf5663d9e07e_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "海绵城市建设管理的资金投入"⟩
theorem rule_bf5663d9e07e_6 (e : Evidence) :
    review check_bf5663d9e07e_6 e = .met ↔ fulfilled check_bf5663d9e07e_6 e :=
  met_iff check_bf5663d9e07e_6 e
example : tests check_bf5663d9e07e_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十条（节选）　海绵城市设施建设过程中，建设单位、施工单位应当组织对相关区域的城市供水、排水、燃气、热力、电力、通信、广播电视、道路交通、工业、消防等地下管线及其附属设施进行调查摸底，
组织职责核对
-/
def check_bf5663d9e07e_20 : Rule := ⟨"海绵城市设施建设过程中，建设单位、施工单位", .coordination, "组织", "对相关区域的城市供水、排水、燃气、热力、电力、通信、广播电视、道路交通、工业、消防等地下管线及其附属设施进行调查摸底"⟩
theorem rule_bf5663d9e07e_20 (e : Evidence) :
    review check_bf5663d9e07e_20 e = .met ↔ fulfilled check_bf5663d9e07e_20 e :=
  met_iff check_bf5663d9e07e_20 e
example : tests check_bf5663d9e07e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第三十条（节选）　市、县（区）住房和城乡建设主管部门及其他有关部门，应当加强对海绵城市设施运行维护情况的监督检查。
加强工作力度核对
-/
def check_bf5663d9e07e_30 : Rule := ⟨"市、县（区）住房和城乡建设主管部门及其他有关部门，", .strengthen, "加强", "对海绵城市设施运行维护情况的监督检查"⟩
theorem rule_bf5663d9e07e_30 (e : Evidence) :
    review check_bf5663d9e07e_30 e = .met ↔ fulfilled check_bf5663d9e07e_30 e :=
  met_iff check_bf5663d9e07e_30 e
example : tests check_bf5663d9e07e_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十五条（节选）　物业服务人应当配合业主及其委托的施工单位，
配合职责核对
-/
def check_cbae8a51b995_55 : Rule := ⟨"物业服务人", .assistance, "配合", "业主及其委托的施工单位"⟩
theorem rule_cbae8a51b995_55 (e : Evidence) :
    review check_cbae8a51b995_55 e = .met ↔ fulfilled check_cbae8a51b995_55 e :=
  met_iff check_cbae8a51b995_55 e
example : tests check_cbae8a51b995_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
