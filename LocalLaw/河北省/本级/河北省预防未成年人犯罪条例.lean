import Std

/- 《河北省预防未成年人犯罪条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
-/

namespace LocalLaw.«河北省».«本级».«河北省预防未成年人犯罪条例»

/- 原文
第四十九条　有关部门、人民团体、居民委员会、村民委员会、学校和有关社会组织应当加强与不在学、未就业的未成年人联系，进行针对性的教育帮扶。
各级主管机关、教育行政、人力资源和社会保障等部门，应当为已经完成义务教育、有就学就业意愿的未成年人提供便利。对有就学意愿的，鼓励和支持其接受职业教育或者继续教育；对符合就业条件的，提供就业创业指导服务。
-/

/- 第一款联系及教育帮扶。对同时不在学、未就业的未成年人加强联系并开展针对性教育帮扶 -/
def targetedOutreach (minor enrolled employed : Bool) : Bool :=
  minor && !enrolled && !employed

theorem outreach_excludes_employed (minor enrolled : Bool) :
    targetedOutreach minor enrolled true = false := by
  simp [targetedOutreach]

example : targetedOutreach true false false = true := by decide
example : targetedOutreach true true false = false := by decide

/- 原文
第五十六条　未成年人的犯罪记录依法被封存的，公安机关、人民检察院、人民法院和司法行政部门不得向任何单位或者个人提供，但司法机关因办案需要或者有关单位根据国家有关规定进行查询的除外。依法进行查询的单位和个人应当对相关记录信息予以保密。保密的信息包括办案过程中形成的案卷材料和电子档案信息。
未成年人接受专门矫治教育、专门教育的记录，以及被行政处罚、采取刑事强制措施和不起诉的记录，适用前款规定。
-/

/- 第一款所列机关的封存记录查询例外。办案需要须属于司法机关，或者有关单位须按国家有关规定查询 -/
def sealedRecordQueryException
    (judicialAuthority caseNeed relevantUnit queryUnderNationalRules : Bool) : Bool :=
  (judicialAuthority && caseNeed) || (relevantUnit && queryUnderNationalRules)

theorem case_need_without_judicial_status (relevantUnit : Bool) :
    sealedRecordQueryException false true relevantUnit false = false := by
  simp [sealedRecordQueryException]

example : sealedRecordQueryException true true false false = true := by decide
example : sealedRecordQueryException false false true true = true := by decide
example : sealedRecordQueryException true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省预防未成年人犯罪条例»
