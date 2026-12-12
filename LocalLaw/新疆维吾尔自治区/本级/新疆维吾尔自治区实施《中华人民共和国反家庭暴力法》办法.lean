import Std

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法»

/- 原文
第八条　民政部门应当指导婚姻登记机关将家庭美德、婚姻法律知识和反家庭暴力纳入婚姻家庭辅导的内容，告知婚姻当事人反家庭暴力的权利义务和救济途径。
司法行政部门应当针对家庭暴力加强法治宣传、法律咨询、公证、司法鉴定、人民调解等公共法律服务，健全婚姻家庭纠纷人民调解机制。
人民法院、人民检察院、公安机关应当结合家庭暴力典型案例向当事人和公众释法说理，普及、宣传反家庭暴力法律知识。
-/

/- 第一款，婚姻家庭辅导及权利告知。民政部门指导婚姻登记机关将家庭美德、婚姻法律知识和反家庭暴力纳入辅导，并向当事人告知反家庭暴力的权利义务和救济途径。 -/
def marriageGuidanceReady
    (familyVirtues marriageLaw prevention rightsDuties remedies : Bool) : Bool :=
  familyVirtues && marriageLaw && prevention && rightsDuties && remedies

theorem remediesNoticeRequired (virtues law prevention rights : Bool) :
    marriageGuidanceReady virtues law prevention rights false = false := by
  cases virtues <;> cases law <;> cases prevention <;> cases rights <;> rfl

example : marriageGuidanceReady true true true true true = true := rfl
example : marriageGuidanceReady true true false true true = false := rfl

/- 原文
第二十五条　申请人身安全保护令应当以书面方式提出；书面申请确有困难的，可以口头申请，由人民法院记入笔录。
人民法院受理人身安全保护令案件不收取诉讼费用，申请人也不需要提供担保。
-/

/- 两款，申请形式及费用与担保。一般以书面提出，书面申请确有困难的可以口头提出，由法院记入笔录。法院受理时不收取诉讼费用，申请人无需提供担保。 -/
def protectionApplicationRequirements
    (written writingDifficult oralRecorded litigationFee securityRequired : Bool) : Bool :=
  (written || (writingDifficult && oralRecorded)) &&
    !litigationFee && !securityRequired

theorem oralApplicationNeedsRecord (difficult fee security : Bool) :
    protectionApplicationRequirements false difficult false fee security = false := by
  cases difficult <;> cases fee <;> cases security <;> rfl

example : protectionApplicationRequirements false true true false false = true := rfl
example : protectionApplicationRequirements true false false false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法»
