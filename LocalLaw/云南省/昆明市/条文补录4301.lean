import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第六条（节选）　旅游行政主管部门履行下列监察职责：（一）宣传旅游法律、法规、规章，倡导文明旅游；（二）检查旅游法律、法规、规章的执行情况；（三）会同有关部门督促、检查旅游经营者的安全生产工作，指导旅游行业协会自主建立旅游安全风险金救助机制；（四）实行旅游经营诚信公告制度；（五）管理和监督旅游监察机构及其工作人员。
逐项分工核对
-/
def check_16951e37d460_6 : Rule := ⟨.responsibility, "旅游行政主管部门履行下列监察职责：", ["宣传旅游法律、法规、规章，倡导文明旅游", "检查旅游法律、法规、规章的执行情况", "会同有关部门督促、检查旅游经营者的安全生产工作，指导旅游行业协会自主建立旅游安全风险金救助机制", "实行旅游经营诚信公告制度", "管理和监督旅游监察机构及其工作人员"]⟩
theorem rule_16951e37d460_6 (e : Evidence) (k : Nat) (s : String) (h : check_16951e37d460_6.items[k]? = some s) :
    (review check_16951e37d460_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_16951e37d460_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_16951e37d460_6 e k s h, applicable check_16951e37d460_6 e k s h⟩
example : probes check_16951e37d460_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处可以招募督导员、志愿者或者委托社区工作者、物业服务人员开展下列工作：（一）生活垃圾的分类宣传、指导；（二）对违反分类投放和收集生活垃圾的行为进行劝阻。
逐项权限核对
-/
def check_8e05d4791ce3_35 : Rule := ⟨.option, "乡（镇）人民政府、街道办事处可以招募督导员、志愿者或者委托社区工作者、物业服务人员开展下列工作：", ["生活垃圾的分类宣传、指导", "对违反分类投放和收集生活垃圾的行为进行劝阻"]⟩
theorem rule_8e05d4791ce3_35 (e : Evidence) (k : Nat) (s : String) (h : check_8e05d4791ce3_35.items[k]? = some s) :
    (review check_8e05d4791ce3_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8e05d4791ce3_35 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_8e05d4791ce3_35 e k s h, applicable check_8e05d4791ce3_35 e k s h⟩
example : probes check_8e05d4791ce3_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
