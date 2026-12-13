import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十八条（节选）　有关部门、单位及其工作人员在反餐饮浪费工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4bab1cb1801d_28 : Rule :=
  ⟨"有关部门、单位及其工作人员在反餐饮浪费工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_4bab1cb1801d_28 (e : Evidence) :
    (review check_4bab1cb1801d_28 e = .supervisorBranch ∨ review check_4bab1cb1801d_28 e = .otherBranch) ↔
      identified check_4bab1cb1801d_28 e :=
  identified_iff check_4bab1cb1801d_28 e
example : tests check_4bab1cb1801d_28 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十九条（节选）　有关部门、单位及其工作人员在文明行为促进工作中不履行职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_b6d9d8eb846f_39 : Rule :=
  ⟨"有关部门、单位及其工作人员在文明行为促进工作中不履行职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_b6d9d8eb846f_39 (e : Evidence) :
    (review check_b6d9d8eb846f_39 e = .supervisorBranch ∨ review check_b6d9d8eb846f_39 e = .otherBranch) ↔
      identified check_b6d9d8eb846f_39 e :=
  identified_iff check_b6d9d8eb846f_39 e
example : tests check_b6d9d8eb846f_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十六条（节选）　有关部门、单位及其工作人员在饮用水水源保护工作中不履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_a86f8e2c5bfa_26 : Rule :=
  ⟨"有关部门、单位及其工作人员在饮用水水源保护工作中不履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_a86f8e2c5bfa_26 (e : Evidence) :
    (review check_a86f8e2c5bfa_26 e = .supervisorBranch ∨ review check_a86f8e2c5bfa_26 e = .otherBranch) ↔
      identified check_a86f8e2c5bfa_26 e :=
  identified_iff check_a86f8e2c5bfa_26 e
example : tests check_a86f8e2c5bfa_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
