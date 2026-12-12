import Std

/- 《浙江省华侨捐赠条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省华侨捐赠条例»

/- 原文
第六条　捐赠人有权自行决定捐赠的种类、数额、用途、方式和受赠人。禁止强行摊派或者变相摊派，禁止以捐赠名义从事营利活动。受赠人不得擅自改变捐赠财产的性质、用途。
向华侨公开募捐应当依法取得公开募捐资格并出示公开募捐资格证书。
-/

/- 向华侨公开募捐的资格与证书。已进入向华侨公开募捐的情形时，检查依法取得资格和出示资格证书两项要求。 -/
def meetsPublicFundraisingRequirements (qualified certificateShown : Bool) : Bool :=
  qualified && certificateShown

theorem qualificationWithoutCertificateInsufficient (qualified : Bool) :
    meetsPublicFundraisingRequirements qualified false = false := by
  cases qualified <;> rfl

example : meetsPublicFundraisingRequirements true true = true := by decide
example : meetsPublicFundraisingRequirements true false = false := by decide
example : meetsPublicFundraisingRequirements false true = false := by decide

/- 原文
第二十条　发生自然灾害时或者捐赠人要求县级以上人民政府及其部门作为受赠人时，县级以上人民政府及其部门可以接受捐赠。
县级以上人民政府及其部门可以将受赠财产转交慈善组织和其他公益性社会组织、公益性非营利的事业单位，也可以按照捐赠人的意愿分发或者兴办公益事业，但是不得以本机关为受益对象。
-/

/- 县级以上人民政府及其部门可接受捐赠的情形。以县级以上人民政府及其部门为主体，检查发生自然灾害或捐赠人要求该机关作为受赠人。 -/
def governmentMayAccept (naturalDisaster donorDesignatesAgency : Bool) : Bool :=
  naturalDisaster || donorDesignatesAgency

theorem disasterPermitsAcceptanceWithoutDesignation :
    governmentMayAccept true false = true := by
  rfl

example : governmentMayAccept false true = true := by decide
example : governmentMayAccept false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省华侨捐赠条例»
