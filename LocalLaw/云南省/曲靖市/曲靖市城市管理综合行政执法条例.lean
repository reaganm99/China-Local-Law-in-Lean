import Std

/- 《曲靖市城市管理综合行政执法条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2021-04-01，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市城市管理综合行政执法条例»

/- 原文
第一条　为了规范城市管理综合行政执法行为，提高城市管理和服务水平，维护城市管理秩序，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范执法、提高管理和服务水平、维护秩序、促进依法行政并保护相关主体权益 -/
def enforcementPurposes (standardize improve order lawful rights : Bool) : Bool :=
  standardize && improve && order && lawful && rights

theorem enforcementPurposesRule (rights : Bool) : enforcementPurposes true true true true rights = rights := by
  simp [enforcementPurposes, *]

example : enforcementPurposes true true true true true = true := by decide
example : enforcementPurposes true true true true false = false := by decide

/- 原文
第七条　公民、法人和其他组织应当配合、支持城市管理综合行政执法工作，有权劝导、投诉和举报违反城市管理法律、法规的行为。
-/

/- 公众支持与法定参与。公民、法人和其他组织应配合、支持综合执法；对违反城市管理法律法规的行为有权劝导、投诉和举报 -/
def publicParticipation (cooperate support violation dissuasion complaint report : Bool) : Bool :=
  cooperate && support && (!violation || (dissuasion && complaint && report))

theorem publicParticipationRule (dissuasion complaint report : Bool) : publicParticipation true true true dissuasion complaint report = (dissuasion && complaint && report) := by
  simp [publicParticipation, *]

example : publicParticipation true true true true true true = true := by decide
example : publicParticipation true true true true true false = false := by decide

/- 原文
第三十八条　市、县（市、区）人民政府应当建立健全城市管理综合行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度，定期对城市综合管理部门进行评议考核，并向社会公布评议考核的标准、过程和结果，完善[行政执法监督](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=8289217&ss_c=ssc.citiao.link)机制。
-/

/- 政府对综合执法的监督。市县政府建立公示、全过程记录和重大决定法制审核制度，定期评议考核并公开标准、过程、结果，完善监督机制 -/
def enforcementOversight (disclosure record legalReview periodic criteria process results oversight : Bool) : Bool :=
  disclosure && record && legalReview && periodic && criteria && process && results && oversight

theorem enforcementOversightRule (results : Bool) : enforcementOversight true true true true true true results true = results := by
  simp [enforcementOversight, *]

example : enforcementOversight true true true true true true true true = true := by decide
example : enforcementOversight true true true true true true false true = false := by decide

/- 原文
第四十二条　公民、法人和其他组织对城市综合管理部门及其工作人员的执法行为有权提出批评和建议；对其违法或者不当行为，有权投诉、控告或者检举。
-/

/- 公众对执法行为的监督权。公众可以批评和建议；有违法或不当行为时，可投诉、控告或检举 -/
def enforcementRemedies (unlawful improper criticism suggestion complaint accusation report : Bool) : Bool :=
  criticism && suggestion && (!(unlawful || improper) || (complaint && accusation && report))

theorem enforcementRemediesRule (complaint accusation report : Bool) : enforcementRemedies false true true true complaint accusation report = (complaint && accusation && report) := by
  simp [enforcementRemedies, *]

example : enforcementRemedies false true true true true true true = true := by decide
example : enforcementRemedies false true true true false true true = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市城市管理综合行政执法条例»
