import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b6c931c2d55c_26 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b6c931c2d55c_26 (e : Evidence) :
    review check_b6c931c2d55c_26 e = .met ↔ fulfilled check_b6c931c2d55c_26 e :=
  met_iff check_b6c931c2d55c_26 e
example : tests check_b6c931c2d55c_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十一条（节选）　市、县（区）人民政府应当统筹配置土地要素资源，
统筹职责核对
-/
def check_d8e580e6f49d_11 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "配置土地要素资源"⟩
theorem rule_d8e580e6f49d_11 (e : Evidence) :
    review check_d8e580e6f49d_11 e = .met ↔ fulfilled check_d8e580e6f49d_11 e :=
  met_iff check_d8e580e6f49d_11 e
example : tests check_d8e580e6f49d_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十七条（节选）　政务服务事项审批部门应当强化系统对接、优化审批流程、压缩审批时限，
加强工作力度核对
-/
def check_d8e580e6f49d_27 : Rule := ⟨"政务服务事项审批部门", .strengthen, "强化", "系统对接、优化审批流程、压缩审批时限"⟩
theorem rule_d8e580e6f49d_27 (e : Evidence) :
    review check_d8e580e6f49d_27 e = .met ↔ fulfilled check_d8e580e6f49d_27 e :=
  met_iff check_d8e580e6f49d_27 e
example : tests check_d8e580e6f49d_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十四条（节选）　市、县（区）人民政府应当强化数字化能力建设，
加强工作力度核对
-/
def check_d8e580e6f49d_34 : Rule := ⟨"市、县（区）人民政府", .strengthen, "强化", "数字化能力建设"⟩
theorem rule_d8e580e6f49d_34 (e : Evidence) :
    review check_d8e580e6f49d_34 e = .met ↔ fulfilled check_d8e580e6f49d_34 e :=
  met_iff check_d8e580e6f49d_34 e
example : tests check_d8e580e6f49d_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十二条（节选）　发布并适时修订城市园林绿化植物品种指导名录，指导名录应当征求社会公众意见。
征求职责核对
-/
def check_861956b7227f_12 : Rule := ⟨"发布并适时修订城市园林绿化植物品种指导名录，指导名录", .procedure, "征求", "社会公众意见"⟩
theorem rule_861956b7227f_12 (e : Evidence) :
    review check_861956b7227f_12 e = .met ↔ fulfilled check_861956b7227f_12 e :=
  met_iff check_861956b7227f_12 e
example : tests check_861956b7227f_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十五条（节选）　行道树栽植应当统筹考虑与路灯、架空线、地下管线管廊的安全距离，
统筹职责核对
-/
def check_861956b7227f_15 : Rule := ⟨"行道树栽植", .coordination, "统筹", "考虑与路灯、架空线、地下管线管廊的安全距离"⟩
theorem rule_861956b7227f_15 (e : Evidence) :
    review check_861956b7227f_15 e = .met ↔ fulfilled check_861956b7227f_15 e :=
  met_iff check_861956b7227f_15 e
example : tests check_861956b7227f_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十四条（节选）　有关部门和管理单位应当加强对相关公共设施设备的日常维护和管理，
加强工作力度核对
-/
def check_b4f5e94db980_24 : Rule := ⟨"有关部门和管理单位", .strengthen, "加强", "对相关公共设施设备的日常维护和管理"⟩
theorem rule_b4f5e94db980_24 (e : Evidence) :
    review check_b4f5e94db980_24 e = .met ↔ fulfilled check_b4f5e94db980_24 e :=
  met_iff check_b4f5e94db980_24 e
example : tests check_b4f5e94db980_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当加强海绵城市建设管理的宣传、教育和舆论监督，
加强工作力度核对
-/
def check_f0810309e45a_8 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "海绵城市建设管理的宣传、教育和舆论监督"⟩
theorem rule_f0810309e45a_8 (e : Evidence) :
    review check_f0810309e45a_8 e = .met ↔ fulfilled check_f0810309e45a_8 e :=
  met_iff check_f0810309e45a_8 e
example : tests check_f0810309e45a_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十八条（节选）　市、县（区）人民政府住房城乡建设等相关主管部门应当督促海绵城市设施运营维护责任人做好设施的维护和管理，
督促职责核对
-/
def check_f0810309e45a_28 : Rule := ⟨"市、县（区）人民政府住房城乡建设等相关主管部门", .procedure, "督促", "海绵城市设施运营维护责任人做好设施的维护和管理"⟩
theorem rule_f0810309e45a_28 (e : Evidence) :
    review check_f0810309e45a_28 e = .met ↔ fulfilled check_f0810309e45a_28 e :=
  met_iff check_f0810309e45a_28 e
example : tests check_f0810309e45a_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
