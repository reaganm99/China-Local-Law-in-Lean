import Std

/- 《杭州城西科创大走廊条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州城西科创大走廊条例»

/- 原文
第十一条　鼓励大走廊内的高等院校、研究开发机构等单位深化科技成果使用权、处置权、收益权改革。高等院校、研究开发机构等单位可以依法赋予科学技术人员职务科技成果所有权或者长期使用权，完善职务科技成果转化激励机制。
鼓励大走廊内的企业建立健全科技成果转化激励机制，充分利用股权奖励、股票期权、项目收益分红、岗位分红等方式激励科学技术人员开展科技成果转化。
-/

/- 职务科技成果授予。在大走廊内高等院校、研发机构等单位向科技人员授予职务科技成果权益的情形下，建模所有权及长期使用权两种明列权益，并以符合法律规定为前提 -/
inductive AchievementRight where
  | ownership
  | longTermUse
  | shortTermUse

def mayGrantEnumeratedRight (lawful : Bool) (right : AchievementRight) : Bool :=
  match right with
  | .ownership | .longTermUse => lawful
  | .shortTermUse => false

theorem shortTermUseNotEnumerated (lawful : Bool) :
    mayGrantEnumeratedRight lawful .shortTermUse = false := rfl

example : mayGrantEnumeratedRight true .ownership = true := by decide
example : mayGrantEnumeratedRight true .longTermUse = true := by decide
example : mayGrantEnumeratedRight false .ownership = false := by decide
example : mayGrantEnumeratedRight true .shortTermUse = false := by decide

/- 原文
第三十条　市人民政府和西湖区、余杭区、临安区人民政府应当按照规定对大走廊创新发展专项资金予以保障。大走廊管委会按照规定负责大走廊创新发展专项资金的管理工作，发挥专项资金的创新引导和产业带动作用。
-/

/- 创新发展专项资金职责。市政府与西湖、余杭、临安区政府承担资金保障职责，大走廊管委会承担资金管理职责 -/
inductive FundAuthority where
  | municipalGovernment
  | xihuGovernment
  | yuhangGovernment
  | linanGovernment
  | corridorCommittee
  | other

def responsibleForFundSupport : FundAuthority → Bool
  | .municipalGovernment | .xihuGovernment | .yuhangGovernment | .linanGovernment => true
  | _ => false

def responsibleForFundManagement : FundAuthority → Bool
  | .corridorCommittee => true
  | _ => false

theorem fundSupportAndManagementDistinct (authority : FundAuthority)
    (h : responsibleForFundSupport authority = true) :
    responsibleForFundManagement authority = false := by
  cases authority <;> simp_all [responsibleForFundSupport, responsibleForFundManagement]

example : responsibleForFundSupport .xihuGovernment = true := by decide
example : responsibleForFundSupport .corridorCommittee = false := by decide
example : responsibleForFundManagement .corridorCommittee = true := by decide
example : responsibleForFundManagement .linanGovernment = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州城西科创大走廊条例»
