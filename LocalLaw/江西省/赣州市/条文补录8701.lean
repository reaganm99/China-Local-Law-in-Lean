import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第五十八条（节选）　县级以上人民政府城市管理部门及其工作人员违反本条例规定，有下列情形之一的，由县级以上人民政府责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_cbe634df6daf_58 : Rule :=
  ⟨"县级以上人民政府城市管理部门及其工作人员违反本条例规定，有下列情形之一的，由县级以上人民政府责令限期改正，并", none, "依法给予处分"⟩
theorem rule_cbe634df6daf_58 (e : Evidence) :
    (review check_cbe634df6daf_58 e = .supervisorBranch ∨ review check_cbe634df6daf_58 e = .otherBranch) ↔
      identified check_cbe634df6daf_58 e :=
  identified_iff check_cbe634df6daf_58 e
example : tests check_cbe634df6daf_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第三十一条（节选）　各级人民政府和负有扬尘污染防治监督管理职责的部门，在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7c48223a669e_31 : Rule :=
  ⟨"各级人民政府和负有扬尘污染防治监督管理职责的部门，在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，由其上级主管部门或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_7c48223a669e_31 (e : Evidence) :
    (review check_7c48223a669e_31 e = .supervisorBranch ∨ review check_7c48223a669e_31 e = .otherBranch) ↔
      identified check_7c48223a669e_31 e :=
  identified_iff check_7c48223a669e_31 e
example : tests check_7c48223a669e_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四十三条（节选）　违反本条例规定，机关及其工作人员在文明行为促进活动中玩忽职守、滥用职权、徇私舞弊的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f0eecf66679a_43 : Rule :=
  ⟨"违反本条例规定，机关及其工作人员在文明行为促进活动中玩忽职守、滥用职权、徇私舞弊的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_f0eecf66679a_43 (e : Evidence) :
    (review check_f0eecf66679a_43 e = .supervisorBranch ∨ review check_f0eecf66679a_43 e = .otherBranch) ↔
      identified check_f0eecf66679a_43 e :=
  identified_iff check_f0eecf66679a_43 e
example : tests check_f0eecf66679a_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
