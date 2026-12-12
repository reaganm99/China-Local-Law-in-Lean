import Std

/- 《浙江省精神卫生条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
-/

namespace LocalLaw.«浙江省».«本级».«浙江省精神卫生条例»

/- 原文
第五条　残疾人联合会依照法律、法规或者接受政府委托，动员社会力量，开展精神卫生工作。
村（居）民委员会依照《中华人民共和国精神卫生法》和本条例规定开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助。
工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，以及社会工作服务机构、慈善组织和志愿服务组织等社会组织，根据职责或者章程，依法开展精神卫生相关工作。
-/

/- 残疾人联合会动员社会力量所依凭的权限来源。法律法规依据和政府委托为并列来源 -/
def hasFederationBasis (legalBasis entrusted : Bool) : Bool :=
  legalBasis || entrusted

theorem governmentEntrustmentSuffices (legalBasis : Bool) :
    hasFederationBasis legalBasis true = true := by
  cases legalBasis <;> decide

example : hasFederationBasis true false = true := by decide
example : hasFederationBasis false false = false := by decide

/- 原文
第十三条　机关、团体、企业事业单位和其他组织应当创造有益于职工身心健康的工作环境，重视本单位职工的心理健康，加强心理健康教育和服务；对处于职业发展特定时期、在特殊岗位工作或者经历突发事件的职工，应当有针对性地开展心理援助。
有条件的地方可以将心理健康评估纳入居民健康体检项目范围。城乡居民参加常规健康体检，可以自愿选择进行心理健康评估。
-/

/- 单位职工定向援助的适用情形。职业发展特定时期、特殊岗位、经历突发事件是并列触发情形 -/
def targetedAssistanceDue (specificStage specialPost experiencedEmergency : Bool) : Bool :=
  specificStage || specialPost || experiencedEmergency

theorem specialPostSuffices (specificStage experiencedEmergency : Bool) :
    targetedAssistanceDue specificStage true experiencedEmergency = true := by
  cases specificStage <;> cases experiencedEmergency <;> decide

example : targetedAssistanceDue false false true = true := by decide
example : targetedAssistanceDue false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省精神卫生条例»
