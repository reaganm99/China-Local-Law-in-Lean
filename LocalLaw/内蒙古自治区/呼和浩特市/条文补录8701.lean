import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十七条（节选）　城市绿化主管部门以及其他行政主管部门违反本条例规定，有下列行为之一的，由本级人民政府、上级人民政府主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_e4c762e9c138_57 : Rule :=
  ⟨"城市绿化主管部门以及其他行政主管部门违反本条例规定，有下列行为之一的，由本级人民政府、上级人民政府主管部门或者监察机关", none, "依法给予处分"⟩
theorem rule_e4c762e9c138_57 (e : Evidence) :
    (review check_e4c762e9c138_57 e = .supervisorBranch ∨ review check_e4c762e9c138_57 e = .otherBranch) ↔
      identified check_e4c762e9c138_57 e :=
  identified_iff check_e4c762e9c138_57 e
example : tests check_e4c762e9c138_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十五条（节选）　违反本条例规定，国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行职责行为的，由其上级主管部门、监察机关或者所在单位责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_693b3424b1c4_35 : Rule :=
  ⟨"违反本条例规定，国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行职责行为的，由其上级主管部门、监察机关或者所在单位责令改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_693b3424b1c4_35 (e : Evidence) :
    (review check_693b3424b1c4_35 e = .supervisorBranch ∨ review check_693b3424b1c4_35 e = .otherBranch) ↔
      identified check_693b3424b1c4_35 e :=
  identified_iff check_693b3424b1c4_35 e
example : tests check_693b3424b1c4_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十七条（节选）　违反本条例规定，没有健全火化遗体档案并进行长期保存的，由民政部门对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8804e5c6d0ff_47 : Rule :=
  ⟨"违反本条例规定，没有健全火化遗体档案并进行长期保存的，由民政部门", none, "依法给予处分"⟩
theorem rule_8804e5c6d0ff_47 (e : Evidence) :
    (review check_8804e5c6d0ff_47 e = .supervisorBranch ∨ review check_8804e5c6d0ff_47 e = .otherBranch) ↔
      identified check_8804e5c6d0ff_47 e :=
  identified_iff check_8804e5c6d0ff_47 e
example : tests check_8804e5c6d0ff_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
