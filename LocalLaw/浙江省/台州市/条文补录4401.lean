import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第六条（节选）　各县（市、区）共富工坊主管部门应当会同相关单位，按照省、市有关标准规范，结合辖区实际情况，制定具体的共富工坊认定条件。
会同办理义务核对
-/
def check_b7a5371a28f7_6 : Rule := ⟨"", "各县（市、区）共富工坊主管部门", .duty, .joint, "相关单位", "按照省、市有关标准规范，结合辖区实际情况，制定具体的共富工坊认定条件"⟩
theorem rule_b7a5371a28f7_6 (e : Evidence) :
    review check_b7a5371a28f7_6 e = outcome .duty (e check_b7a5371a28f7_6).performed ∧
      outcome .duty (e check_b7a5371a28f7_6).performed ≠ .pending ↔
    corresponds check_b7a5371a28f7_6 e ∧ outcome .duty (e check_b7a5371a28f7_6).performed ≠ .pending :=
  review_iff check_b7a5371a28f7_6 e
example : tests check_b7a5371a28f7_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第四十七条（节选）　发生城市轨道交通建设或者运营安全事故，城市轨道交通建设单位或者运营单位应当配合相关部门进行现场勘查、检验及事故处理。
配合办理义务核对
-/
def check_b709531ec42e_47 : Rule := ⟨"发生城市轨道交通建设或者运营安全事故，", "城市轨道交通建设单位或者运营单位", .duty, .cooperate, "相关部门", "进行现场勘查、检验及事故处理"⟩
theorem rule_b709531ec42e_47 (e : Evidence) :
    review check_b709531ec42e_47 e = outcome .duty (e check_b709531ec42e_47).performed ∧
      outcome .duty (e check_b709531ec42e_47).performed ≠ .pending ↔
    corresponds check_b709531ec42e_47 e ∧ outcome .duty (e check_b709531ec42e_47).performed ≠ .pending :=
  review_iff check_b709531ec42e_47 e
example : tests check_b709531ec42e_47 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十五条（节选）　市、县（市、区）设立不文明行为曝光平台，由市、县（市、区）精神文明建设工作机构会同相关部门组织实施。
会同分工核对
-/
def check_25db63ff0069_25 : Rule := ⟨"市、县（市、区）设立不文明行为曝光平台，", "市、县（市、区）精神文明建设工作机构", .assignment, .joint, "相关部门", "组织实施"⟩
theorem rule_25db63ff0069_25 (e : Evidence) :
    review check_25db63ff0069_25 e = outcome .assignment (e check_25db63ff0069_25).performed ∧
      outcome .assignment (e check_25db63ff0069_25).performed ≠ .pending ↔
    corresponds check_25db63ff0069_25 e ∧ outcome .assignment (e check_25db63ff0069_25).performed ≠ .pending :=
  review_iff check_25db63ff0069_25 e
example : tests check_25db63ff0069_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十七条（节选）　具体标准由市、县（市）物业主管部门会同建设、财政等部门根据当地实际和房屋结构类型确定，并报经市、县（市）人民政府批准后公布。
会同分工核对
-/
def check_2a6797460486_47 : Rule := ⟨"具体标准", "市、县（市）物业主管部门", .assignment, .joint, "建设、财政等部门", "根据当地实际和房屋结构类型确定，并报经市、县（市）人民政府批准后公布"⟩
theorem rule_2a6797460486_47 (e : Evidence) :
    review check_2a6797460486_47 e = outcome .assignment (e check_2a6797460486_47).performed ∧
      outcome .assignment (e check_2a6797460486_47).performed ≠ .pending ↔
    corresponds check_2a6797460486_47 e ∧ outcome .assignment (e check_2a6797460486_47).performed ≠ .pending :=
  review_iff check_2a6797460486_47 e
example : tests check_2a6797460486_47 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
