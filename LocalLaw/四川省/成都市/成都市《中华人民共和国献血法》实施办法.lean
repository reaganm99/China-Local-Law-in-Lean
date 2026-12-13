import Std

/- 《成都市《中华人民共和国献血法》实施办法》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288700963e7e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
-/

namespace LocalLaw.«四川省».«成都市».«成都市《中华人民共和国献血法》实施办法»

/- 原文
第一条　为保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会文明进步，根据《中华人民共和国献血法》等法律、法规，结合成都市实际，制定本实施办法。
-/

/- 立法目的。依条文列举目的 -/
/- 目的编号：0 保障临床用血需要和安全、1 保障献血者和用血者健康、2 弘扬人道主义、3 促进文明进步。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3

theorem statutoryPurposeRule : ∀ objective : Fin 4, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 4 = false := by decide

/- 原文
第二条　本市行政区域内的献血、采血、供血、临床用血等活动，应当遵守本实施办法。
-/

/- 地域及活动范围。本市发生的列明活动适用本办法 -/
def coveredActivity (inCity bloodService : Bool) : Bool := inCity && bloodService

theorem coveredActivityRule   : coveredActivity true true = true := by simp [coveredActivity, *]

example : coveredActivity true true = true := by decide
example : coveredActivity false true = false := by decide

/- 原文
第五条　市和区（市）县卫生行政管理部门主管本行政区域内的无偿献血工作。对本行政区域内的采供血、临床用血和采供血机构进行监督管理。
市卫生行政管理部门应当按照全市采供血统一规划要求，在区（市）县人民医院设置储血点。
区（市）县卫生行政管理部门应当对本行政区域内的储血点工作运行给予经费保障。
财政、规划、建设、公安、交通、城管、教育等有关部门应当在各自的职权范围内，配合卫生行政管理部门做好献血工作。
-/

/- 储血点经费保障。区（市）县卫生行政管理部门对本区内储血点的工作运行提供经费保障 -/
def localFundingDuty (districtHealthOffice localStorageOperation : Bool) : Bool := districtHealthOffice && localStorageOperation

theorem localFundingDutyRule   : localFundingDuty true true = true := by simp [localFundingDuty, *]

example : localFundingDuty true true = true := by decide
example : localFundingDuty true false = false := by decide

/- 原文
第九条　健康适龄公民可凭本人居民身份证等有效证件，参加无偿献血。
公民无偿献血后，由市血液中心发给国务院卫生行政管理部门统一制作的《无偿献血证》。
任何单位和个人不得非法组织他人出卖血液，不得雇用他人或者冒名献血，不得伪造、转让、租借、涂改《无偿献血证》。
-/

/- 献血证发放。公民完成无偿献血后，由市血液中心发放统一制作的无偿献血证 -/
def certificateDuty (center completedDonation : Bool) : Bool := center && completedDonation

theorem certificateDutyRule   : certificateDuty true true = true := by simp [certificateDuty, *]

example : certificateDuty true true = true := by decide
example : certificateDuty true false = false := by decide

/- 原文
第十二条　临床用血按照国家和省有关规定缴纳血液采集、分离、检验和储存等费用。
-/

/- 临床用血收费。临床用血依国家和省相关规定缴纳规定费用 -/
def clinicalCharge (clinicalUse prescribedCharge : Bool) : Bool := clinicalUse && prescribedCharge

theorem clinicalChargeRule   : clinicalCharge true true = true := by simp [clinicalCharge, *]

example : clinicalCharge true true = true := by decide
example : clinicalCharge false true = false := by decide

/- 原文
第十四条　公民在本市临床用血实行先收费再按本实施办法规定退费的办法。符合本实施办法第十三条规定条件的公民在医院用血出院后，凭《无偿献血证》和《居民身份证》或者能证明与献血者有家庭成员关系的有效证件或者证明，以及医院用血申请表的原件、医院住院（含门诊）费用结算票据的有效凭证办理优惠待遇。
-/

/- 退费材料。先收费，符合第十三条条件且出院后，提交献血证、身份证明或关系证明、申请表原件、有效结算票据 -/
def refundMaterialsComplete (eligible discharged certificate identityOrKinship originalApplication receipt : Bool) : Bool := eligible && discharged && certificate && identityOrKinship && originalApplication && receipt

theorem refundMaterialsCompleteRule   : refundMaterialsComplete true true true true true true = true := by simp [refundMaterialsComplete, *]

example : refundMaterialsComplete true true true true true true = true := by decide
example : refundMaterialsComplete true true true true false true = false := by decide

/- 原文
第十六条　无偿献血的血液应当用于临床救治病人，不得买卖和转让。科研用血和特殊需要用血，应当报省级卫生行政管理部门批准。
-/

/- 科研及特殊需要审批。科研或特殊需要用血应报省级卫生行政管理部门批准 -/
def provincialApprovalRequired (research specialNeed : Bool) : Bool := research || specialNeed

theorem provincialApprovalRequiredRule (specialNeed : Bool)  : provincialApprovalRequired true specialNeed = true := by simp [provincialApprovalRequired, *]

example : provincialApprovalRequired false true = true := by decide
example : provincialApprovalRequired false false = false := by decide

/- 原文
第十七条　医疗机构违反本实施办法第十五条规定，由市或者区（市）县卫生行政管理部门责令改正;给患者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。
-/

/- 医疗机构责令改正。医疗机构违反第十五条时由有管辖权的卫生行政管理部门责令改正 -/
def correctionRequired (medicalInstitution violatedArticle15 : Bool) : Bool := medicalInstitution && violatedArticle15

theorem correctionRequiredRule   : correctionRequired true true = true := by simp [correctionRequired, *]

example : correctionRequired true true = true := by decide
example : correctionRequired true false = false := by decide

/- 原文
第二十条　市血液中心违反国家有关操作规程和制度采集血液，由市或者区（市）县卫生行政管理部门责令改正，依法给予行政处罚;给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。
-/

/- 血液中心行政处理。市血液中心存在违反国家规定的采集行为时，由卫生行政管理部门责令改正并依法给予行政处罚 -/
def centerSanctionRequired (cityBloodCenter violatedCollectionRules : Bool) : Bool := cityBloodCenter && violatedCollectionRules

theorem centerSanctionRequiredRule   : centerSanctionRequired true true = true := by simp [centerSanctionRequired, *]

example : centerSanctionRequired true true = true := by decide
example : centerSanctionRequired true false = false := by decide

/- 原文
第二十一条　市血液中心违反本实施办法规定，向医疗机构提供的血液不符合国家规定标准的，由市或者区（市）县卫生行政管理部门责令改正;情节严重，造成经血液途径的疾病传播或者有传播严重危险的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。
-/

/- 不合规供血责令改正。市血液中心向医疗机构提供不符合国家规定标准的血液时，由卫生行政管理部门责令改正 -/
def supplyCorrectionRequired (cityBloodCenter suppliedMedicalInstitution noncompliant : Bool) : Bool := cityBloodCenter && suppliedMedicalInstitution && noncompliant

theorem supplyCorrectionRequiredRule   : supplyCorrectionRequired true true true = true := by simp [supplyCorrectionRequired, *]

example : supplyCorrectionRequired true true true = true := by decide
example : supplyCorrectionRequired true false true = false := by decide

/- 原文
第二十三条　非本市户籍的居民及港、澳、台同胞，归国华侨，外籍人员在本市参加无偿献血和医疗用血的，参照本实施办法相关条款执行。
-/

/- 参照执行。所列非本市户籍等人员在本市参加所列活动时参照相关条款 -/
def appliesByReference (listedPerson inCity listedActivity : Bool) : Bool := listedPerson && inCity && listedActivity

theorem appliesByReferenceRule   : appliesByReference true true true = true := by simp [appliesByReference, *]

example : appliesByReference true true true = true := by decide
example : appliesByReference true false true = false := by decide

/- 原文
第二十四条　本实施办法自2011年6月14日起施行。
-/

/- 施行日期。2011年6月14日起施行，以八位年月日整数比较日期下界 -/
def archiveStart (yyyymmdd : Nat) : Bool := 20110614 ≤ yyyymmdd

theorem archiveStartRule : archiveStart 20110614 = true := by decide

example : archiveStart 20110615 = true := by decide
example : archiveStart 20110613 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市《中华人民共和国献血法》实施办法»


/- 《成都市《中华人民共和国献血法》实施办法》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288700963e7e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
-/

namespace LocalLaw.«四川省».«成都市».«成都市《中华人民共和国献血法》实施办法».Extra10

/- 原文
第十条　按国家现行规定，公民一次献血量为二百毫升至四百毫升。公民可自愿多次献血，两次献血间隔时间不得少于六个月。
-/

/- 第二句法定条件。重复献血出于自愿，两次的法定间隔不少于六个月。 -/
def voluntaryRepeatDonationEligible10 (voluntary : Bool) (monthsSinceLastDonation : Nat) : Bool :=
  voluntary && decide (6 ≤ monthsSinceLastDonation)
theorem repeatDonationInterval10 : voluntaryRepeatDonationEligible10 true 6 = true := by decide
example : voluntaryRepeatDonationEligible10 true 5 = false := by decide
example : voluntaryRepeatDonationEligible10 false 6 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市《中华人民共和国献血法》实施办法».Extra10
