import Std

/- 《绍兴市知识产权保护和促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市知识产权保护和促进条例»

/- 原文
第八条　本市坚持和发展新时代“枫桥经验”，构建知识产权严格保护、协同保护、快速保护、同等保护、智慧保护的工作机制，推动建立行政保护、司法保护、社会保护、自我保护相结合的知识产权保护体系。
-/

/- 知识产权保护体系的建设方向。核对行政、司法、社会和自我保护是否均已纳入；这里只表达条文的体系覆盖目标 -/
def coversProtectionTypes (administrative judicial social selfProtection : Bool) : Bool :=
  administrative && judicial && social && selfProtection

theorem missingSocialProtectionLeavesGap (administrative judicial selfProtection : Bool) :
    coversProtectionTypes administrative judicial false selfProtection = false := by
  simp [coversProtectionTypes]

example : coversProtectionTypes true true true true = true := rfl
example : coversProtectionTypes true true true false = false := rfl

/- 原文
第十四条　市场主体、高等院校、科研机构等应当加强知识产权创造、运用和保护，依法明确知识产权归属，落实知识产权管理规范。
支持市场主体、高等院校、科研机构、行业协会等围绕本市重点产业领域成立产业知识产权联盟，开展专利池构建、技术标准制定、侵权协同防御等工作，提高知识产权保护能力。
鼓励和支持市场主体、高等院校、科研机构根据自身行业和技术特点依法对其具有商业价值的技术信息、经营信息等建立商业秘密管理制度，明确保密内容、保密范围、涉密人员、保密要求和泄密责任，采取约定保密义务、签订竞业限制协议和加强秘密载体管控等方式，保护商业秘密。
市场主体向行政机关、依法具有管理公共事务职能的组织提供的资料、信息中涉及商业秘密的，应当予以显著标识或者书面说明，并可以提出明确的保密要求；商业秘密不属于必须提供内容的，可以采取隐藏或者删除涉密信息、对涉密信息进行模糊化处理等隐密措施。
-/

/- 向行政机关等主体提交商业秘密的标识与说明。就市场主体向行政机关或依法具有管理公共事务职能的组织提交涉密信息的情形，核对显著标识或书面说明；仅对非必交的涉密内容核对隐密措施的许可 -/
def disclosureNoticeSatisfied (containsTradeSecret conspicuousMark writtenNotice : Bool) : Bool :=
  !containsTradeSecret || conspicuousMark || writtenNotice

def mayConcealSecret (containsTradeSecret mandatory : Bool) : Bool :=
  containsTradeSecret && !mandatory

theorem mandatorySecretCannotUseConcealmentPermission (containsTradeSecret : Bool) :
    mayConcealSecret containsTradeSecret true = false := by
  simp [mayConcealSecret]

example : disclosureNoticeSatisfied true false true = true := rfl
example : disclosureNoticeSatisfied true false false = false := rfl
example : mayConcealSecret true false = true := rfl
example : mayConcealSecret true true = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市知识产权保护和促进条例»


/- 《绍兴市知识产权保护和促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市知识产权保护和促进条例».Extra23

/- 原文
第二十三条　鼓励和支持植物新品种选育、种质资源保育和育种材料创新。支持育种单位和个人申请植物新品种权，探索实质性派生品种保护制度，促进植物新品种转化与推广，提升植物新品种创新和保护水平。
-/

/- 第二句申请支持。支持育种单位和个人申请植物新品种权。 -/
def plantRightApplicationSupported23 (breedingOrganization individualBreeder plantVarietyRight : Bool) : Bool :=
  (breedingOrganization || individualBreeder) && plantVarietyRight
theorem individualPlantRightSupport23 : plantRightApplicationSupported23 false true true = true := rfl
example : plantRightApplicationSupported23 true false true = true := rfl
example : plantRightApplicationSupported23 true false false = false := rfl
example : plantRightApplicationSupported23 false false true = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市知识产权保护和促进条例».Extra23
