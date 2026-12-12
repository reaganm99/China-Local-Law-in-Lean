import Std

/- 《龙港市社区治理条例》
温州市人民代表大会常务委员会 · 索引公布日 2023-08-18，施行日 2023-09-25
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
-/

namespace LocalLaw.«浙江省».«温州市».«龙港市社区治理条例»

/- 原文
第七条　龙港市人民政府及其有关部门依法履行职责过程中，与公民、法人和其他组织日常生产、生活密切相关或者方便公民、法人和其他组织办事的下列事项，可以通过向社区派驻工作人员、委托社区自治组织或者向社会力量购买服务等方式办理：
（一）接收行政许可、行政裁决、行政给付等申请材料；
（二）开展居家养老服务需求等评估，定期巡访有特殊困难的居家老年人，提供居家养老指导服务，做好其他居家养老服务日常事务；
（三）依法兴办母婴室、婴幼儿照护服务机构、幼儿园，培养和培训保教人员，开展家庭教育指导服务，为未成年人提供专业服务；
（四）协助落实对个体工商户、中小微企业的分类培育和扶持政策；
（五）协助落实农民、返乡入乡人员创业创新的扶持政策；
（六）协助做好安全生产的指导服务和生产安全事故的应急救援工作；
（七）协助开展消防安全隐患排查；
（八）协助、配合做好危险房屋治理与应急处置等工作；
（九）协助做好畜禽养殖污染防治工作；
（十）收集、运输生活垃圾；
（十一）宣传普及环境保护、急救、食品药品安全、消防安全和房屋使用安全等知识；
（十二）其他事项。
-/

/- 第七条第四、五、十项及其办理方式。政府部门依法履职时，三项列举事项如密切关联日常生产生活或方便办事，可采用本条列举的社区办理方式 -/
inductive SelectedCommunityMatter where
  | smallBusinessSupport | ruralEntrepreneurSupport | householdWaste | other

inductive CommunityHandlingMethod where
  | postedStaff | communityDelegation | purchasedServices | other

def article7SelectedPermission
    (lawfulDuty closeToDailyLife convenient : Bool)
    (matter : SelectedCommunityMatter) (method : CommunityHandlingMethod) : Bool :=
  let selectedMatter := match matter with
    | .smallBusinessSupport | .ruralEntrepreneurSupport | .householdWaste => true
    | .other => false
  let selectedMethod := match method with
    | .postedStaff | .communityDelegation | .purchasedServices => true
    | .other => false
  lawfulDuty && (closeToDailyLife || convenient) && selectedMatter && selectedMethod

theorem article7_entrepreneurSupportMayBeDelegated :
    article7SelectedPermission true false true .ruralEntrepreneurSupport .communityDelegation =
      true := by decide

example : article7SelectedPermission true true false .householdWaste .purchasedServices =
    true := by decide
example : article7SelectedPermission true false false .smallBusinessSupport .postedStaff =
    false := by decide

/- 原文
第八条　龙港市人民政府应当按照国家和省有关规定，拟定下列社区工作事项清单：
（一）社区自治组织依法承担的工作事项清单；
（二）社区自治组织依法协助政府工作事项清单；
（三）龙港市人民政府及其有关部门委托社区自治组织办理的事项清单。
前款规定的社区工作事项清单，应当及时向社会公布并动态调整。龙港市人民政府及其部门不得在社区工作事项清单外，将其职责范围内的事项交由社区自治组织承担或者直接给社区自治组织安排工作任务。
-/

/- 第八条第二款清单外安排禁令。市政府及其部门不得将职责范围内的清单外事项交由社区自治组织承担或直接安排给该组织 -/
inductive CommunityAssignment where
  | transferResponsibility | directTask | other

def article8AssignmentBarred (governmentActor ownResponsibility listed : Bool)
    (assignment : CommunityAssignment) : Bool :=
  let coveredAssignment := match assignment with
    | .transferResponsibility | .directTask => true
    | .other => false
  governmentActor && ownResponsibility && !listed && coveredAssignment

theorem article8_bothUnlistedAssignmentsBarred :
    article8AssignmentBarred true true false .transferResponsibility = true ∧
      article8AssignmentBarred true true false .directTask = true := by decide

example : article8AssignmentBarred true true false .directTask = true := by decide
example : article8AssignmentBarred true true true .directTask = false := by decide

end LocalLaw.«浙江省».«温州市».«龙港市社区治理条例»
