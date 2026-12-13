import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门在地下管线管理工作中未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_cb9c55c4cc90_56 : Rule :=
  ⟨"县级以上人民政府及其有关部门在地下管线管理工作中未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_cb9c55c4cc90_56 (e : Evidence) :
    (review check_cb9c55c4cc90_56 e = .supervisorBranch ∨ review check_cb9c55c4cc90_56 e = .otherBranch) ↔
      identified check_cb9c55c4cc90_56 e :=
  identified_iff check_cb9c55c4cc90_56 e
example : tests check_cb9c55c4cc90_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十六条（节选）　各级人民政府和有关部门在城市山体保护工作中未依照本条例规定履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_01a0ac92ed24_26 : Rule :=
  ⟨"各级人民政府和有关部门在城市山体保护工作中未依照本条例规定履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_01a0ac92ed24_26 (e : Evidence) :
    (review check_01a0ac92ed24_26 e = .supervisorBranch ∨ review check_01a0ac92ed24_26 e = .otherBranch) ↔
      identified check_01a0ac92ed24_26 e :=
  identified_iff check_01a0ac92ed24_26 e
example : tests check_01a0ac92ed24_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十七条（节选）　各级人民政府和有关部门在文明行为促进工作中未依照本条例规定履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_1a007cf594d0_27 : Rule :=
  ⟨"各级人民政府和有关部门在文明行为促进工作中未依照本条例规定履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_1a007cf594d0_27 (e : Evidence) :
    (review check_1a007cf594d0_27 e = .supervisorBranch ∨ review check_1a007cf594d0_27 e = .otherBranch) ↔
      identified check_1a007cf594d0_27 e :=
  identified_iff check_1a007cf594d0_27 e
example : tests check_1a007cf594d0_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
