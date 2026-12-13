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
