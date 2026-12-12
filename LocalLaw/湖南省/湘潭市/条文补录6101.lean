import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第三条（节选）　学校应当履行以下职责：（一）建立并落实校园餐岗位责任制度，配备专（兼）职食品安全管理人员和营养健康管理人员，明确食品安全与营养健康管理相关责任，并定期组织相关人员开展专业知识培训；（二）对校园餐膳食经费施行专账专户管理，通过学校公共信息平台每月向家长公示收支明细；
列举前两项分别核对
-/
def check_c987b08b0e09_3 : Rule :=
  ⟨"学校应当履行以下职责", .must, "建立并落实校园餐岗位责任制度，配备专（兼）职食品安全管理人员和营养健康管理人员，明确食品安全与营养健康管理相关责任，并定期组织相关人员开展专业知识培训", "对校园餐膳食经费施行专账专户管理，通过学校公共信息平台每月向家长公示收支明细"⟩
theorem rule_c987b08b0e09_3 (e : Evidence) (i : Position) :
    review check_c987b08b0e09_3 e i = .fulfilled ↔
    e.applies check_c987b08b0e09_3 i (words check_c987b08b0e09_3 i) = .yes ∧
    e.fact check_c987b08b0e09_3 i (words check_c987b08b0e09_3 i) = .yes :=
  positive_iff check_c987b08b0e09_3 e i
example : tests check_c987b08b0e09_3 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第十三条（节选）　对下列电梯，电梯使用管理责任人、维护保养单位应当增加日常巡查和维护保养频次，特种设备安全监督管理部门应当实施重点安全监督检查：（一）公众聚集场所以及重大活动场所的电梯；（二）多次发生故障或者困人事故的电梯；
列举前两项分别核对
-/
def check_8e4e9413bee0_13 : Rule :=
  ⟨"对下列电梯，电梯使用管理责任人、维护保养单位应当增加日常巡查和维护保养频次，特种设备安全监督管理部门应当实施重点安全监督检查", .must, "公众聚集场所以及重大活动场所的电梯", "多次发生故障或者困人事故的电梯"⟩
theorem rule_8e4e9413bee0_13 (e : Evidence) (i : Position) :
    review check_8e4e9413bee0_13 e i = .fulfilled ↔
    e.applies check_8e4e9413bee0_13 i (words check_8e4e9413bee0_13 i) = .yes ∧
    e.fact check_8e4e9413bee0_13 i (words check_8e4e9413bee0_13 i) = .yes :=
  positive_iff check_8e4e9413bee0_13 e i
example : tests check_8e4e9413bee0_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
