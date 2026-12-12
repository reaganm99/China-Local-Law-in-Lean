import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十八条（节选）　县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处应当引导村民规范使用粪污无害化处理设施，
引导职责核对
-/
def check_b649b4c03e2e_28 : Rule := ⟨"县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处", .promotion, "引导", "村民规范使用粪污无害化处理设施"⟩
theorem rule_b649b4c03e2e_28 (e : Evidence) :
    review check_b649b4c03e2e_28 e = .met ↔ fulfilled check_b649b4c03e2e_28 e :=
  met_iff check_b649b4c03e2e_28 e
example : tests check_b649b4c03e2e_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十九条（节选）　城市绿化行政主管部门应当会同相关部门和专家制定树木修剪技术规范，
会同职责核对
-/
def check_4759872cec30_19 : Rule := ⟨"城市绿化行政主管部门", .coordination, "会同", "相关部门和专家制定树木修剪技术规范"⟩
theorem rule_4759872cec30_19 (e : Evidence) :
    review check_4759872cec30_19 e = .met ↔ fulfilled check_4759872cec30_19 e :=
  met_iff check_4759872cec30_19 e
example : tests check_4759872cec30_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推进已建成住宅小区的公共出入口、坡道、电梯、楼梯、公厕等公共设施的适老化、无障碍改造。
推进职责核对
-/
def check_9cdedb8abc3d_17 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "已建成住宅小区的公共出入口、坡道、电梯、楼梯、公厕等公共设施的适老化、无障碍改造"⟩
theorem rule_9cdedb8abc3d_17 (e : Evidence) :
    review check_9cdedb8abc3d_17 e = .met ↔ fulfilled check_9cdedb8abc3d_17 e :=
  met_iff check_9cdedb8abc3d_17 e
example : tests check_9cdedb8abc3d_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹安排各类居家养老服务补助资金，
统筹职责核对
-/
def check_9cdedb8abc3d_25 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排各类居家养老服务补助资金"⟩
theorem rule_9cdedb8abc3d_25 (e : Evidence) :
    review check_9cdedb8abc3d_25 e = .met ↔ fulfilled check_9cdedb8abc3d_25 e :=
  met_iff check_9cdedb8abc3d_25 e
example : tests check_9cdedb8abc3d_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十一条（节选）　市、县（市、区）人民政府，各开发区（园区）管委会应当加强门前责任区管理的宣传教育工作，
加强工作力度核对
-/
def check_6a85c3729ed7_11 : Rule := ⟨"市、县（市、区）人民政府，各开发区（园区）管委会", .strengthen, "加强", "门前责任区管理的宣传教育工作"⟩
theorem rule_6a85c3729ed7_11 (e : Evidence) :
    review check_6a85c3729ed7_11 e = .met ↔ fulfilled check_6a85c3729ed7_11 e :=
  met_iff check_6a85c3729ed7_11 e
example : tests check_6a85c3729ed7_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
