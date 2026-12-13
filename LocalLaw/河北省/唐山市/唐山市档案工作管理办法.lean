import Std

/- 《唐山市档案工作管理办法》
唐山市人民代表大会常务委员会 · 索引公布日 1998-11-18
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市档案工作管理办法»

/- 原文
第十一条　国家机关、社会团体、国有企业、事业单位和国有控股企业形成的档案归国家所有。
非国家所有组织的档案归该组织所有，国家另有规定的除外。
公民在非职务活动中形成的档案或者通过继承、受赠等合法方式获得的档案归个人所有。
-/

/- 非国家所有组织形成的档案。非国家所有组织形成的档案原则上归该组织所有，国家另有规定时适用例外 -/
def organizationOwnershipDefault (nonStateOrganization formedArchive specialRule : Bool) : Bool :=
  nonStateOrganization && formedArchive && !specialRule

theorem specialRuleDefeatsOrganizationDefault :
    organizationOwnershipDefault true true true = false := rfl

example : organizationOwnershipDefault true true false = true := rfl
example : organizationOwnershipDefault true false false = false := rfl

/- 原文
第十四条　集体所有和个人所有的对国家和社会具有保存价值或者应当保密的档案，因档案所有者保管条件恶劣，可能导致损毁的，经档案行政管理部门批准，可以由综合档案馆代为保存。
-/

/- 综合档案馆代保存集体或个人档案。档案须具有保存价值或应当保密，并因保管条件恶劣可能损毁，且经档案行政管理部门批准，综合档案馆才可代为保存 -/
def substituteCustody (collectiveOrPrivate valuable confidential poorStorage damageRisk approved : Bool) : Bool :=
  collectiveOrPrivate && (valuable || confidential) && poorStorage && damageRisk && approved

theorem confidentialArchiveMayBeDeposited :
    substituteCustody true false true true true true = true := rfl

example : substituteCustody true true false true true true = true := rfl
example : substituteCustody true true true true true false = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市档案工作管理办法»


/- 《唐山市档案工作管理办法》
唐山市人民代表大会常务委员会 · 索引公布日 1998-11-18
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市档案工作管理办法».Extra3

/- 原文
第三条　本办法所称档案，是指单位和个人在政治、军事、经济、科学、技术、教育、文化、宗教等活动中直接形成的对国家和社会具有保存价值的各种文字、数字、符号、图表、声像等形式的历史记录。
-/

/- 档案定义。档案须为单位或个人活动中直接形成且对国家和社会具有保存价值的历史记录 -/
def archiveRecord (unit individual direct valuable historical : Bool) : Bool :=
  (unit || individual) && direct && valuable && historical

theorem valuablePersonalRecordQualifies : archiveRecord false true true true true = true := by decide

example : archiveRecord false true true true true = true := by decide
example : archiveRecord true false false true true = false := by decide

/- 原文
第二十三条　中外合资企业、中外合作企业对中方原有档案的利用，由双方在协议（合同）中约定。
-/

/- 中方原有档案利用。中外合资或中外合作企业利用中方原有档案时，由双方在协议或合同中约定 -/
def bilateralAgreementRequired (joint cooperative existingChineseArchives : Bool) : Bool :=
  (joint || cooperative) && existingChineseArchives

theorem cooperativeUseByAgreement : bilateralAgreementRequired false true true = true := by decide

example : bilateralAgreementRequired false true true = true := by decide
example : bilateralAgreementRequired true false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市档案工作管理办法».Extra3
