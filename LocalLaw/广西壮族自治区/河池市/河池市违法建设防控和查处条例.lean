import Std

/- 《河池市违法建设防控和查处条例》
河池市人民代表大会常务委员会 · 索引公布日 2025-06-13，施行日 2025-06-13
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市违法建设防控和查处条例»

/- 原文
第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
（一）未取得建设工程规划许可证或者乡村建设规划许可证进行建设的；
（二）未按照建设工程规划许可证或者乡村建设规划许可证的内容进行建设的；
（三）未经批准或者未按照批准内容进行临时建设的；
（四）临时建筑物、构筑物超过批准期限不拆除的；
（五）其他违反国土空间规划或者城乡规划管理规定的。
违法建筑物、构筑物持续存在的，属于违法建设。
依照建设规划管理规定无需取得相关许可证的建筑物、构筑物不属于违法建设。
-/

/- 违法建设认定。合并规划许可、临时建设及其他违法情形；原文规定无需许可建筑物构筑物的排除项 -/
def unlawfulConstruction (exempt noPermit breachesPermit unauthorizedTemporary deviatesTemporary expiredNotRemoved otherViolation remainsUnlawful : Bool) : Bool :=
  !exempt && (noPermit || breachesPermit || unauthorizedTemporary || deviatesTemporary ||
    expiredNotRemoved || otherViolation || remainsUnlawful)
theorem statutory_permit_exception_excludes_illegality (a b c d e f g : Bool) : unlawfulConstruction true a b c d e f g = false := by rfl
example : unlawfulConstruction false false false false false true false false = true := by decide
example : unlawfulConstruction true true false false false false false false = false := by decide

/- 原文
第四条　依法拆除违法建设的建筑物、构筑物，不予补偿。
-/

/- 补偿排除。依法拆除违法建筑物构筑物时适用本条不予补偿规定 -/
def demolitionCompensationBar (lawfullyDemolished unlawfulStructure : Bool) : Bool :=
  lawfullyDemolished && unlawfulStructure
theorem compensation_bar_needs_both_conditions (x y : Bool) : demolitionCompensationBar x y = true ↔ x = true ∧ y = true := by simp [demolitionCompensationBar]
example : demolitionCompensationBar true true = true := by decide
example : demolitionCompensationBar false true = false := by decide

/- 原文
第十五条　相关政府部门应当履行下列违法建设防控和查处职责：
（一）城乡规划、建设行政主管部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
（二）建设行政主管部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
（三）城市管理主管部门依据职权，对市、县（区）城镇规划区内的违法建设进行防控和查处；
（四）水行政主管部门依据职权，查处在河道管理范围内建设妨碍行洪的建筑物、构筑物；
（五）市场监督管理、工信、公安、自然资源、生态环境、应急、人防、气象、文化广电体育和旅游等行政主管部门，发现申请人注册的住所和经营场所属于违法建设的，不得核发有关证照；
（六）发展改革、教育、水利、农业农村、卫生健康、林业、交通运输等行政主管部门在审批建设项目专项扶持资金时，发现项目建设所在地地块未取得城乡规划许可的，不得批准核发扶持资金；
（七）不动产登记行政主管部门不得为违法建设办理不动产所有权初始登记、变更登记、转移登记及抵押登记等各类不动产登记；
（八）公安机关依照法定职责协助查处违法建设，及时制止以暴力、威胁或者其他方法阻碍执行公务的违法犯罪行为，必要时依法实行交通管制、现场管制。对破坏治安秩序、阻碍执行公务的违法行为人，依照《中华人民共和国治安管理处罚法》的规定实施处罚；构成犯罪的依法追究刑事责任。
相关政府部门在履行职责过程中，发现违法建设的，应当立即通报城市管理主管部门。城市管理主管部门需要查阅或调取与违法建设查处工作有关材料、档案的，相关部门应当配合并及时提供相关材料。
-/

/- 建设许可、登记与通报。建主管部门对未取得规划许可证的项目不得核发施工许可证，对违法建设不得竣工验收备案；有关部门发现违法建设立即通报城市管理主管部门，不动产登记部门不得为违法建设办理登记 -/
structure ConstructionAdministrativeDuties where
  constructionPermitBar : Bool
  completionFilingBar : Bool
  propertyRegistrationBar : Bool
  notifyCityManagementImmediately : Bool
  deriving DecidableEq
def constructionAdministrativeDuties (hasPlanningPermit unlawful discovered : Bool) :
    ConstructionAdministrativeDuties :=
  ⟨!hasPlanningPermit, unlawful, unlawful, unlawful && discovered⟩
theorem discovery_requires_notice_and_registration_bar (permit : Bool) :
    (constructionAdministrativeDuties permit true true).notifyCityManagementImmediately = true ∧
    (constructionAdministrativeDuties permit true true).propertyRegistrationBar = true := by
  exact ⟨rfl, rfl⟩
example : constructionAdministrativeDuties false false false = ⟨true, false, false, false⟩ := by decide
example : constructionAdministrativeDuties true true false = ⟨false, true, true, false⟩ := by decide

/- 原文
第二十条　对正在进行的违法建设，违法建设处置部门或者乡（镇）人民政府应当责令违法建设当事人立即停止建设、限期自行拆除，当事人拒不停止建设或逾期不拆除的，违法建设处置部门或者乡（镇）人民政府可以采取查封违法建设施工现场、强制拆除等强制措施。
-/

/- 责令停止及行政措施的条件。正在进行的违法建设触发责令停止并限期自拆，拒不停建或逾期不拆时主管机关可以采取法定措施 -/
def ongoingConstructionResponse (ongoingUnlawful refusesToStop overdueNotRemoved : Bool) : Bool × Bool :=
  (ongoingUnlawful, ongoingUnlawful && (refusesToStop || overdueNotRemoved))
theorem either_disobedience_triggers_follow_up : ongoingConstructionResponse true true false = (true, true) ∧ ongoingConstructionResponse true false true = (true, true) := by decide
example : ongoingConstructionResponse true false false = (true, false) := by decide
example : ongoingConstructionResponse false true true ≠ (false, true) := by decide

/- 原文
第三十六条　本条例自2021年1月1日起施行。
-/

/- 正文所载施行起日。以第三十六条所载日期表示起日，题录另有施行日字段 -/
def constructionCommencedByText (date : Nat) : Bool := 20210101 ≤ date
theorem construction_original_commencement_boundary : constructionCommencedByText 20201231 = false ∧ constructionCommencedByText 20210101 = true := by decide
example : constructionCommencedByText 20210102 = true := by decide
example : constructionCommencedByText 20201230 = false := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市违法建设防控和查处条例»
