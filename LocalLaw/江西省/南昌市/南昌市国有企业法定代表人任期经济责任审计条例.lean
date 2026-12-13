import Std

/- 《南昌市国有企业法定代表人任期经济责任审计条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128094dc14b36
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市国有企业法定代表人任期经济责任审计条例»

/- 原文
第一条　为了加强对国有企业法定代表人任职期间经济责任的审计监督，客观、公正评价其法定代表人经营业绩，保障国有资产的安全与增值，依据《中华人民共和国审计法》和其他有关法律、法规，结合本市实际，制定本条例。
-/

/- 审计立法目的。加强任期监督，客观公正评价经营业绩，保障国有资产安全和增值。 -/
def article1Rule (auditSupervision fairEvaluation assetProtection : Bool) : Bool :=
  auditSupervision && fairEvaluation && assetProtection

theorem assetPreservationPurpose (auditSupervision fairEvaluation assetProtection : Bool) : article1Rule auditSupervision fairEvaluation assetProtection = true → assetProtection = true := by
  cases assetProtection <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true = true := by decide
example : article1Rule true true false = false := by decide

/- 原文
第二条　市、县、区所属国有企业（包括国有资产控股企业）法定代表人任职期间的经济责任审计，适用本条例。
-/

/- 适用范围。适用于市县区所属国有企业及国有资产控股企业法定代表人的任期经济责任审计。 -/
def article2Rule (localEnterprise stateOwnedOrControlled representativeTenureAudit : Bool) : Bool :=
  localEnterprise && stateOwnedOrControlled && representativeTenureAudit

theorem tenureAuditScope (localEnterprise stateOwnedOrControlled representativeTenureAudit : Bool) : article2Rule localEnterprise stateOwnedOrControlled representativeTenureAudit = true → representativeTenureAudit = true := by
  cases representativeTenureAudit <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true true = true := by decide
example : article2Rule true true false = false := by decide

/- 原文
第三条　国有企业法定代表人任职期满，或者因辞职、辞聘、调动、退休、撤职、解聘等原因不再担任本职务的，应当对其任职期间内的经济责任（以下简称任期经济责任）进行审计。
-/

/- 审计触发。法定代表人任期届满或因其他列明原因离任时进行任期经济责任审计。 -/
def article3Rule (expired otherDeparture : Bool) : Bool :=
  expired || otherDeparture

theorem expiryTriggersAudit (otherDeparture : Bool) : article3Rule true otherDeparture = true := by
  simp [article3Rule]

example : article3Rule true false = true := by decide
example : article3Rule false false = false := by decide

/- 原文
第四条　市、县、区人民政府审计机关负责对国有企业法定代表人任期经济责任的审计工作。
-/

/- 负责机关。市、县、区人民政府审计机关负责审计。 -/
def article4Rule (governmentAuditOffice listedLevel : Bool) : Bool :=
  governmentAuditOffice && listedLevel

theorem districtAuditAuthority : article4Rule true true = true := by
  decide

example : article4Rule true true = true := by decide
example : article4Rule false true = false := by decide

/- 原文
第五条　审计机关依法独立行使对国有企业法定代表人任期经济责任审计监督权。
国有企业法定代表人任期经济责任审计应当客观公正、实事求是。
审计人员应当保守实施国有企业法定代表人任期经济责任审计中知悉的商业秘密。
-/

/- 审计职责。审计依法独立，客观公正实事求是，审计人员保守知悉的商业秘密。 -/
def article5Rule (independent objectiveAndFair keepsSecrets : Bool) : Bool :=
  independent && objectiveAndFair && keepsSecrets

theorem auditCommercialSecrecy (independent objectiveAndFair keepsSecrets : Bool) : article5Rule independent objectiveAndFair keepsSecrets = true → keepsSecrets = true := by
  cases keepsSecrets <;> simp [article5Rule, Bool.and_false]

example : article5Rule true true true = true := by decide
example : article5Rule true true false = false := by decide

/- 原文
第七条　审计机关和审计人员依法实施国有企业法定代表人任期经济责任审计受法律保护。任何单位和个人不得拒绝、阻碍和干扰审计机关和审计人员依法实施审计工作，不得打击陷害审计人员。
-/

/- 审计工作保护。依法审计受法律保护，禁止拒绝、阻碍、干扰以及打击陷害。 -/
def article7Rule (noObstruction noRetaliation : Bool) : Bool :=
  noObstruction && noRetaliation

theorem auditNoRetaliation (noObstruction noRetaliation : Bool) : article7Rule noObstruction noRetaliation = true → noRetaliation = true := by
  cases noRetaliation <;> simp [article7Rule, Bool.and_false]

example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide

/- 原文
第九条　人民政府委派的国有企业法定代表人任期经济责任审计，由同级审计机关实施。其他国有企业法定代表人任期经济责任审计，可以由审计机关实施，也可以由审计机关指定的国有企业主管部门的内部审计机构或者社会审计机构实施。
被指定的内部审计机构或者社会审计机构（以下简称审计机构）必须具有相应的审计资格。
-/

/- 实施与资格。政府委派由同级审计机关实施；其他审计可由审计机关或其指定且合资格的机构实施。 -/
def article9Rule (governmentAppointed sameLevel auditOffice designated qualified : Bool) : Bool :=
  if governmentAppointed then sameLevel else auditOffice || (designated && qualified)

theorem delegatedAuditNeedsQualification : article9Rule false false false true false = false := by
  decide

example : article9Rule false false false true true = true := by decide
example : article9Rule false false false true false = false := by decide

/- 原文
第十条　对国有企业法定代表人任期经济责任实施审计所必需的经费，应当列入本级人民政府专项财政预算，由本级人民政府予以保证。
-/

/- 经费保障。所需经费列入本级专项财政预算并由本级政府保证。 -/
def article10Rule (specialBudget guaranteed : Bool) : Bool :=
  specialBudget && guaranteed

theorem auditFundingGuaranteed (specialBudget guaranteed : Bool) : article10Rule specialBudget guaranteed = true → guaranteed = true := by
  cases guaranteed <;> simp [article10Rule, Bool.and_false]

example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide

/- 原文
第十一条　实施国有企业法定代表人任期经济责任审计的审计机关和审计机构，具有下列职权：
（一）检查被审计的国有企业法定代表人所在国有企业的会计凭证、会计账簿、会计报表以及与法定代表人任期经济责任有关的其他证明资料、文件；
（二）就审计事项涉及的有关问题向有关单位和个人进行调查，并取得证明材料；
（三）法律、法规规定的其他职权。
-/

/- 会计资料检查。实施审计的机关或机构可检查被审计代表所在企业的会计凭证等资料。 -/
def article11Rule (auditBody enterpriseOfAuditee listedAccountingMaterial : Bool) : Bool :=
  auditBody && enterpriseOfAuditee && listedAccountingMaterial

theorem accountingInspectionScope (auditBody enterpriseOfAuditee listedAccountingMaterial : Bool) : article11Rule auditBody enterpriseOfAuditee listedAccountingMaterial = true → listedAccountingMaterial = true := by
  cases listedAccountingMaterial <;> simp [article11Rule, Bool.and_false]

example : article11Rule true true true = true := by decide
example : article11Rule true true false = false := by decide

/- 原文
第十三条　国有企业法定代表人任期经济责任审计的内容包括：
（一）执行财经法律、法规的情况；
（二）国有资产保值、增值及其他经营目标完成情况；
（三）企业资产、负债、损益情况；
（四）有关生产、经营、投资方面重大决策及其效益情况；
（五）其他需要审计的事项。
上款第（二）项应当以人民政府或者人民政府国有资产管理部门、国有企业主管部门或者国有资产经营公司下达的国有资产保值、增值及其他经营目标为依据。
实施国有企业法定代表人任期经济责任审计的审计机关和审计机构在审计中，为查明有关事项，有权追溯到该国有企业法定代表人任职以前的年度，但应当分清阶段和责任人。
-/

/- 追溯要求。为查明事项可追溯至任职以前年度，并应分清阶段和责任人。 -/
def article13Rule (clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson : Bool) : Bool :=
  clarifiesAuditMatter && distinguishesStage && distinguishesResponsiblePerson

theorem lookbackDistinguishesResponsibility (clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson : Bool) : article13Rule clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson = true → distinguishesResponsiblePerson = true := by
  cases distinguishesResponsiblePerson <;> simp [article13Rule, Bool.and_false]

example : article13Rule true true true = true := by decide
example : article13Rule true true false = false := by decide

/- 原文
第十四条　国有企业法定代表人任职期满的，提请部门应当在其任职期满30日前提请审计。
国有企业法定代表人因辞职、辞聘、调动、退休、撤职、解聘等原因不再担任本职务的，提请部门应当自决定或者批准之日起5日内提请审计。
-/

/- 提请时限。期满至少提前30日提请，其他列明原因自决定或批准之日起5日内提请。 -/
def article14Rule (expiry : Bool) (days : Nat) : Bool :=
  if expiry then 30 ≤ days else days ≤ 5

theorem departureRequestLate : article14Rule false 6 = false := by
  decide

example : article14Rule true 30 = true := by decide
example : article14Rule true 29 = false := by decide

/- 原文
第十五条　国有企业法定代表人任职期满，或者辞职、辞聘、调动、退休的，应当先审计后离任；被撤职、解聘的，可以先撤职、解聘后审计。
国有企业法定代表人任期经济责任未经审计，不得解除其经济责任。
-/

/- 解除经济责任。未完成任期经济责任审计，不得解除经济责任。 -/
def article15Rule (audited releasesResponsibility : Bool) : Bool :=
  !releasesResponsibility || audited

theorem releaseNeedsAudit : article15Rule false true = false := by
  decide

example : article15Rule true true = true := by decide
example : article15Rule false true = false := by decide

/- 原文
第十六条　审计机关或者审计机构应当在受理审计后3日内，通知被审计的国有企业法定代表人及其所在国有企业。被审计的国有企业法定代表人及其所在国有企业应当准备下列资料：
（一）国有企业法定代表人任职期间的述职报告或者工作总结；
（二）国有企业法定代表人任职期间的经济责任文件及其有关资料；
（三）会计凭证、会计账簿、会计报表等有关资料；
（四）资产、负债、损益的有关资料（含有形资产盘点清册、债权债务函证和双方确认后的详细资料）；
（五）企业章程、合同或者协议、生产经营计划及重大决策的有关资料；
（六）与审计事项有关的其他资料。
被审计的国有企业法定代表人及其所在国有企业提供的资料必须真实、完整；不得转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财务收支有关的资料。
-/

/- 受理后通知。受理审计后应在3日内通知法定代表人与所在企业。 -/
def article16Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem acceptanceNoticeLimit : article16Rule 4 = false := by
  decide

example : article16Rule 3 = true := by decide
example : article16Rule 4 = false := by decide

/- 原文
第十七条　实施审计的审计机关或者审计机构应当在实施审计3日前，以书面形式通知被审计的国有企业法定代表人及其所在国有企业。
-/

/- 实施前书面通知。书面通知应在实施审计3日前发出。 -/
def article17Rule (lead : Nat) : Bool :=
  3 ≤ lead

theorem writtenNoticeLead : article17Rule 2 = false := by
  decide

example : article17Rule 3 = true := by decide
example : article17Rule 2 = false := by decide

/- 原文
第十八条　实施审计的审计机关或者审计机构应当在发出审计通知书之日起60日内，完成审计工作。审计事项复杂，在规定期限内不能审结的，经审计机关主要负责人批准后可以适当延长，但延长时间不得超过30日。
-/

/- 审结时限。通知发出后60日内审结，复杂且不能按期审结经批准可延长，延长不得超过30日。 -/
def article18Rule (elapsed extension : Nat) (complex unableToFinish approved : Bool) : Bool :=
  (elapsed ≤ 60) || (complex && unableToFinish && approved && extension ≤ 30 && elapsed ≤ 60 + extension)

theorem auditMaximumDuration : article18Rule 91 30 true true true = false := by
  decide

example : article18Rule 90 30 true true true = true := by decide
example : article18Rule 61 1 true true false = false := by decide

/- 原文
第十九条　实施国有企业法定代表人任期经济责任审计，应当出具审计报告。
审计报告应当征求被审计的国有企业法定代表人及其所在国有企业的意见。被审计的国有企业法定代表人及其所在国有企业应当自收到审计报告之日起10日内，提出书面意见；逾期未提出的，视为无异议。
-/

/- 书面意见期限。法定代表人及所在企业应自收到报告起10日内提出书面意见。 -/
def article19Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 10

theorem auditCommentLimit : article19Rule 11 = false := by
  decide

example : article19Rule 10 = true := by decide
example : article19Rule 11 = false := by decide

/- 原文
第二十条　审计机关和内部审计机构实施国有企业法定代表人任期经济责任审计，应当出具审计意见书。审计机关和内部审计机构出具的审计意见书，应当自出具之日起15日内，抄送国有资产管理部门和国有企业法定代表人管理部门，并送达被审计的国有企业法定代表人及其所在国有企业。
内部审计机构出具的审计意见书应当同时报送指定其实施审计的审计机关。
社会审计机构出具的审计报告应当自出具之日起15日内，报送指定其实施审计的审计机关和国有资产管理部门、国有企业法定代表人管理部门，并送达被审计的国有企业法定代表人及其所在国有企业。
-/

/- 意见书及报告的送达时限。相应审计文书自出具起15日内完成条文要求的送达。 -/
def article20Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem opinionDeliveryLimit : article20Rule 16 = false := by
  decide

example : article20Rule 15 = true := by decide
example : article20Rule 16 = false := by decide

/- 原文
第二十一条　实施审计的审计机关、指定审计机构实施审计的审计机关或者上级审计机关发现审计意见书、社会审计机构出具的审计报告存在重大问题的，可以决定复审。
被审计的国有企业法定代表人及其所在国有企业对审计意见书有异议的，可以自收到审计意见书之日起15日内向实施审计的审计机关、指定审计机构实施审计的审计机关申请复审。
-/

/- 异议复审申请。对意见书有异议的当事人自收到起15日内可向规定的审计机关申请复审。 -/
def article21Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem auditReviewRequestLimit : article21Rule 16 = false := by
  decide

example : article21Rule 15 = true := by decide
example : article21Rule 16 = false := by decide

/- 原文
第二十二条　审计机关对违反国家规定的财务收支的行为，应当依法作出处理、处罚的审计决定或者向有关部门、单位提出处理、处罚意见。
审计机构对违反国家规定的财务收支行为，认为需要处理、处罚的，应当提出处理、处罚建议书，报请指定其实施审计的审计机关决定。
审计决定应当自作出之日起15日内，抄送国有资产管理部门、国有企业法定代表人管理部门和有关管理部门。
-/

/- 审计决定抄送期限。审计决定自作出之日起15日内抄送所列管理部门。 -/
def article22Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem decisionCopyLimit : article22Rule 16 = false := by
  decide

example : article22Rule 15 = true := by decide
example : article22Rule 16 = false := by decide

/- 原文
第二十三条　审计机关向有关部门、单位提出对被审计国有企业法定代表人的处理、处罚意见，有关部门、单位应当及时作出决定，并将决定书面通知审计机关。
-/

/- 其他部门处理审计意见。收到处理处罚意见的有关部门、单位应及时作决定并书面通知审计机关。 -/
def article23Rule (timelyDecision writtenNotice : Bool) : Bool :=
  timelyDecision && writtenNotice

theorem decisionNoticeInWriting (timelyDecision writtenNotice : Bool) : article23Rule timelyDecision writtenNotice = true → writtenNotice = true := by
  cases writtenNotice <;> simp [article23Rule, Bool.and_false]

example : article23Rule true true = true := by decide
example : article23Rule true false = false := by decide

/- 原文
第二十四条　国有企业法定代表人管理部门未按照本条例规定提请任期经济责任审计的，由国有资产管理部门责令其按照本条例规定提请审计；拒不提请的，对直接负责的主管人员和其他直接责任人员由有关行政主管部门或者所在单位依法给予行政处分。
-/

/- 拒不提请的处分条件。管理部门未依法提请，国资管理部门责令提请后仍拒不提请的，直接责任人员依法受处分。 -/
def article24Rule (failedToRequest orderedToRequest refused : Bool) : Bool :=
  failedToRequest && orderedToRequest && refused

theorem failureToRequestAfterOrder (failedToRequest orderedToRequest refused : Bool) : article24Rule failedToRequest orderedToRequest refused = true → refused = true := by
  cases refused <;> simp [article24Rule, Bool.and_false]

example : article24Rule true true true = true := by decide
example : article24Rule true true false = false := by decide

/- 原文
第二十五条　被审计的国有企业法定代表人及有关责任人员违反本条例的规定，拒绝提供与审计事项有关资料的，或者拒绝、阻碍检查的，由审计机关责令改正，可以通报批评；拒不改正的，对被审计的国有企业法定代表人处5000元以上2万元以下罚款，对负有直接责任的主管人员和其他直接责任人员处500元以上5000元以下的罚款；审计机关认为应当给予行政处分的，可以向有关部门、单位提出处分的建议；构成犯罪的，依法追究刑事责任。
依照前款规定，追究责任后，国有企业法定代表人及其所在国有企业仍然应当接受任期经济责任审计。
-/

/- 法定代表人罚款。在列明情形下拒不改正的，被审计法定代表人罚款区间为5000至20000元。 -/
def article25Rule (amount : Nat) : Bool :=
  5000 ≤ amount && amount ≤ 20000

theorem representativeFineCeiling : article25Rule 20001 = false := by
  decide

example : article25Rule 5000 = true := by decide
example : article25Rule 4999 = false := by decide

/- 原文
第二十六条　被审计的国有企业法定代表人及有关责任人员违反本条例规定，转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财务收支有关资料的，由审计机关予以制止，责令交出有关资料或者采取措施予以补救；必要时，经审计机关负责人批准，暂时封存国有企业法定代表人所在国有企业与违反国家规定的财务收支有关的账册资料。
-/

/- 暂时封存条件。必要时经审计机关负责人批准，可暂时封存与所涉财务收支有关的账册资料。 -/
def article26Rule (necessary approved relatedRecords : Bool) : Bool :=
  necessary && approved && relatedRecords

theorem temporarySealingRequiresRelatedRecords (necessary approved relatedRecords : Bool) : article26Rule necessary approved relatedRecords = true → relatedRecords = true := by
  cases relatedRecords <;> simp [article26Rule, Bool.and_false]

example : article26Rule true true true = true := by decide
example : article26Rule true true false = false := by decide

/- 原文
第二十七条　审计机构出具不实或者虚假审计报告，或者对审计中发现的重大问题在审计报告中不予说明的，由审计机关责令改正；情节严重的，依法取消其审计资格，并予以通报批评。
审计人员违反本条例第五条规定，侵犯商业秘密，造成被审计单位经济损失的，依法承担赔偿责任。
-/

/- 取消审计资格。审计机构出具不实虚假报告或不说明重大问题，情节严重依法取消资格并通报。 -/
def article27Rule (reportViolation serious : Bool) : Bool :=
  reportViolation && serious

theorem qualificationCancellationSeverity (reportViolation serious : Bool) : article27Rule reportViolation serious = true → serious = true := by
  cases serious <;> simp [article27Rule, Bool.and_false]

example : article27Rule true true = true := by decide
example : article27Rule true false = false := by decide

/- 原文
第二十八条　审计人员滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分。
-/

/- 审计人员行政处分。审计人员滥用职权、徇私舞弊或玩忽职守，尚不构成犯罪的依法行政处分。 -/
def article28Rule (misconduct crime : Bool) : Bool :=
  misconduct && !crime

theorem administrativeDisciplineBranch (misconduct : Bool) : article28Rule misconduct true = false := by
  simp [article28Rule]

example : article28Rule true false = true := by decide
example : article28Rule true true = false := by decide

/- 原文
第二十九条　打击陷害审计人员，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分。
-/

/- 打击陷害的行政处分分支。打击陷害审计人员且尚未构成犯罪时依法行政处分。 -/
def article29Rule (retaliation crime : Bool) : Bool :=
  retaliation && !crime

theorem retaliationRequired (crime : Bool) : article29Rule false crime = false := by
  simp [article29Rule]

example : article29Rule true false = true := by decide
example : article29Rule false false = false := by decide

/- 原文
第三十条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
-/

/- 处罚救济途径。当事人对行政处罚决定不服可依法申请行政复议或向人民法院起诉。 -/
def article30Rule (disputes reconsideration lawsuit : Bool) : Bool :=
  disputes && (reconsideration || lawsuit)

theorem reconsiderationAvailable : article30Rule true true false = true := by
  decide

example : article30Rule true true false = true := by decide
example : article30Rule true false false = false := by decide

/- 原文
第三十一条　本条例具体应用中的问题由市人民政府负责解释。
-/

/- 具体应用解释。本条例具体应用问题由南昌市人民政府负责解释。 -/
def article31Rule (applicationQuestion cityGovernment : Bool) : Bool :=
  applicationQuestion && cityGovernment

theorem interpretationByCityGovernment (applicationQuestion cityGovernment : Bool) : article31Rule applicationQuestion cityGovernment = true → cityGovernment = true := by
  cases cityGovernment <;> simp [article31Rule, Bool.and_false]

example : article31Rule true true = true := by decide
example : article31Rule true false = false := by decide

/- 原文
第三十二条　本条例自公布之日起施行。
-/

/- 施行日。条例从公布之日起施行，公布日作为参数。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article32Rule (publication day : Nat) : Bool :=
  publication ≤ day

theorem auditRegulationPublicationDay (publication : Nat) : article32Rule publication publication = true := by
  simp [article32Rule]

example : article32Rule 100 100 = true := by decide
example : article32Rule 100 99 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市国有企业法定代表人任期经济责任审计条例»
