import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第六条（节选）　县（区）人民政府所在地的乡（镇）人民政府、街道办事处应当加强网格化管理，
加强工作力度核对
-/
def check_1dd3474418d0_6 : Rule := ⟨"县（区）人民政府所在地的乡（镇）人民政府、街道办事处", .strengthen, "加强", "网格化管理"⟩
theorem rule_1dd3474418d0_6 (e : Evidence) :
    review check_1dd3474418d0_6 e = .met ↔ fulfilled check_1dd3474418d0_6 e :=
  met_iff check_1dd3474418d0_6 e
example : tests check_1dd3474418d0_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第九条（节选）　市、县（区）住房和城乡建设部门应当会同城市管理、自然资源、生态环境、水利等部门依法编制城镇排水与污水处理规划。
会同职责核对
-/
def check_923ae85274b8_9 : Rule := ⟨"市、县（区）住房和城乡建设部门", .coordination, "会同", "城市管理、自然资源、生态环境、水利等部门依法编制城镇排水与污水处理规划"⟩
theorem rule_923ae85274b8_9 (e : Evidence) :
    review check_923ae85274b8_9 e = .met ↔ fulfilled check_923ae85274b8_9 e :=
  met_iff check_923ae85274b8_9 e
example : tests check_923ae85274b8_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十三条（节选）　市、县（区）人民政府应当鼓励污水处理再生利用，
鼓励职责核对
-/
def check_923ae85274b8_23 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "污水处理再生利用"⟩
theorem rule_923ae85274b8_23 (e : Evidence) :
    review check_923ae85274b8_23 e = .met ↔ fulfilled check_923ae85274b8_23 e :=
  met_iff check_923ae85274b8_23 e
example : tests check_923ae85274b8_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三条（节选）　雅鲁藏布江流域生态保护应当统筹山水林田湖草沙冰一体化治理，
统筹职责核对
-/
def check_9b3688ca4533_3 : Rule := ⟨"雅鲁藏布江流域生态保护", .coordination, "统筹", "山水林田湖草沙冰一体化治理"⟩
theorem rule_9b3688ca4533_3 (e : Evidence) :
    review check_9b3688ca4533_3 e = .met ↔ fulfilled check_9b3688ca4533_3 e :=
  met_iff check_9b3688ca4533_3 e
example : tests check_9b3688ca4533_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
