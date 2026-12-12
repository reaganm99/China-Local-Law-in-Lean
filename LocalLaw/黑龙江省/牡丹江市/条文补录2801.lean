import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6a4070e826e5_19 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6a4070e826e5_19 (e : Evidence) :
    review check_6a4070e826e5_19 e = .met ↔ fulfilled check_6a4070e826e5_19 e :=
  met_iff check_6a4070e826e5_19 e
example : tests check_6a4070e826e5_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6a4070e826e5_32 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6a4070e826e5_32 (e : Evidence) :
    review check_6a4070e826e5_32 e = .met ↔ fulfilled check_6a4070e826e5_32 e :=
  met_iff check_6a4070e826e5_32 e
example : tests check_6a4070e826e5_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对住宅物业管理（以下简称物业管理）工作的领导，
加强工作力度核对
-/
def check_e0f78c6b535f_3 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加强", "对住宅物业管理（以下简称物业管理）工作的领导"⟩
theorem rule_e0f78c6b535f_3 (e : Evidence) :
    review check_e0f78c6b535f_3 e = .met ↔ fulfilled check_e0f78c6b535f_3 e :=
  met_iff check_e0f78c6b535f_3 e
example : tests check_e0f78c6b535f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十九条（节选）　物业服务人应当协助业主向建设单位提出维修要求。
协助职责核对
-/
def check_e0f78c6b535f_19 : Rule := ⟨"物业服务人", .assistance, "协助", "业主向建设单位提出维修要求"⟩
theorem rule_e0f78c6b535f_19 (e : Evidence) :
    review check_e0f78c6b535f_19 e = .met ↔ fulfilled check_e0f78c6b535f_19 e :=
  met_iff check_e0f78c6b535f_19 e
example : tests check_e0f78c6b535f_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第八条（节选）　食用菌行业协会、专业合作社等应当加强行业自律和诚信建设，
加强工作力度核对
-/
def check_afcd06292221_8 : Rule := ⟨"食用菌行业协会、专业合作社等", .strengthen, "加强", "行业自律和诚信建设"⟩
theorem rule_afcd06292221_8 (e : Evidence) :
    review check_afcd06292221_8 e = .met ↔ fulfilled check_afcd06292221_8 e :=
  met_iff check_afcd06292221_8 e
example : tests check_afcd06292221_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十一条（节选）　市、县级人民政府文化行政主管部门应当加强对修缮活动的指导和监督。
加强工作力度核对
-/
def check_a2f0d393d55a_21 : Rule := ⟨"市、县级人民政府文化行政主管部门", .strengthen, "加强", "对修缮活动的指导和监督"⟩
theorem rule_a2f0d393d55a_21 (e : Evidence) :
    review check_a2f0d393d55a_21 e = .met ↔ fulfilled check_a2f0d393d55a_21 e :=
  met_iff check_a2f0d393d55a_21 e
example : tests check_a2f0d393d55a_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第七条（节选）　镜泊湖风景名胜区管理机构、牡丹江海事管理机构和牡丹江市人民政府有关部门，应当加强风景名胜区和船舶管理相关法律、法规、规章的宣传，
加强工作力度核对
-/
def check_e1e2cd7aaa95_7 : Rule := ⟨"镜泊湖风景名胜区管理机构、牡丹江海事管理机构和牡丹江市人民政府有关部门，", .strengthen, "加强", "风景名胜区和船舶管理相关法律、法规、规章的宣传"⟩
theorem rule_e1e2cd7aaa95_7 (e : Evidence) :
    review check_e1e2cd7aaa95_7 e = .met ↔ fulfilled check_e1e2cd7aaa95_7 e :=
  met_iff check_e1e2cd7aaa95_7 e
example : tests check_e1e2cd7aaa95_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
