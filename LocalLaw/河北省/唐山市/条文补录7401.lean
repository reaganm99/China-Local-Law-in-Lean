import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十二条（节选）　农村公路的命名和编号依照国务院交通运输主管部门的规定执行。
明列依据与办理记录核对
-/
def check_ac3e881e7463_12 : Rule :=
  ⟨"农村公路的命名和编号", .record, .rule, "依照国务院交通运输主管部门的规定", "执行"⟩
theorem rule_ac3e881e7463_12 (e : Evidence) :
    review check_ac3e881e7463_12 e = .matched ↔ confirmed check_ac3e881e7463_12 e :=
  matched_iff check_ac3e881e7463_12 e
example : tests check_ac3e881e7463_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二条（节选）　市人民政府（以下简称市政府）规章的制定、修改、废止和备案审查，依照有关法律、法规及本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_f42f8f9dbd44_2 : Rule :=
  ⟨"市人民政府（以下简称市政府）规章的制定、修改、废止和备案审查，", .record, .rule, "依照有关法律、法规及本条例的有关规定", "执行"⟩
theorem rule_f42f8f9dbd44_2 (e : Evidence) :
    review check_f42f8f9dbd44_2 e = .matched ↔ confirmed check_f42f8f9dbd44_2 e :=
  matched_iff check_f42f8f9dbd44_2 e
example : tests check_f42f8f9dbd44_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十七条（节选）　提案人、起草责任单位应当根据立法计划，制定起草工作方案，
明列依据与办理记录核对
-/
def check_f42f8f9dbd44_17 : Rule :=
  ⟨"提案人、起草责任单位", .duty, .plan, "根据立法计划", "制定起草工作方案"⟩
theorem rule_f42f8f9dbd44_17 (e : Evidence) :
    review check_f42f8f9dbd44_17 e = .matched ↔ confirmed check_f42f8f9dbd44_17 e :=
  matched_iff check_f42f8f9dbd44_17 e
example : tests check_f42f8f9dbd44_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十九条（节选）　风景名胜区规划分为总体规划和详细规划，其编制和修改、审批依照《风景名胜区条例》和有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_67ab0d795a1d_19 : Rule :=
  ⟨"风景名胜区规划分为总体规划和详细规划，其编制和修改、审批", .record, .rule, "依照《风景名胜区条例》和有关法律、法规的规定", "执行"⟩
theorem rule_67ab0d795a1d_19 (e : Evidence) :
    review check_67ab0d795a1d_19 e = .matched ↔ confirmed check_67ab0d795a1d_19 e :=
  matched_iff check_67ab0d795a1d_19 e
example : tests check_67ab0d795a1d_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第三十四条（节选）　由业主大会决定的事项，依照《中华人民共和国民法典》关于业主人数、专有部分面积比例的规定进行表决。
明列依据与办理记录核对
-/
def check_25c00395baee_34 : Rule :=
  ⟨"由业主大会决定的事项，", .record, .rule, "依照《中华人民共和国民法典》关于业主人数、专有部分面积比例的规定", "进行表决"⟩
theorem rule_25c00395baee_34 (e : Evidence) :
    review check_25c00395baee_34 e = .matched ↔ confirmed check_25c00395baee_34 e :=
  matched_iff check_25c00395baee_34 e
example : tests check_25c00395baee_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十三条（节选）　新建、改建和扩建项目按照相关规定实行减量置换或者等量置换。
明列依据与办理记录核对
-/
def check_f9474c35c808_13 : Rule :=
  ⟨"新建、改建和扩建项目", .record, .rule, "按照相关规定", "实行减量置换或者等量置换"⟩
theorem rule_f9474c35c808_13 (e : Evidence) :
    review check_f9474c35c808_13 e = .matched ↔ confirmed check_f9474c35c808_13 e :=
  matched_iff check_f9474c35c808_13 e
example : tests check_f9474c35c808_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
