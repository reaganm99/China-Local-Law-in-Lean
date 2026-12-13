import Std

/- 《长沙市湿地保护条例》
长沙市人民代表大会常务委员会 · 索引公布日 2019-12-12，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市湿地保护条例»

/- 原文
第一条　为了加强湿地保护，改善湿地生态环境，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
-/

/- 立法目的。取加强湿地保护以及改善湿地生态环境两个目的。 -/
def wetlandPurposes (strengthenProtection improveEcology : Bool) : Bool :=
  strengthenProtection && improveEcology

theorem wetlandPurposes_rule (strengthenProtection improveEcology : Bool) (ha : strengthenProtection = true) (hb : improveEcology = true) : wetlandPurposes strengthenProtection improveEcology = true := by
  simp [wetlandPurposes, *]

example : wetlandPurposes true true = true := by decide
example : wetlandPurposes true false = false := by decide

/- 原文
第二十条　除法律法规有特别规定的以外，在目录范围内的湿地禁止从事下列活动：
（一）开（围）垦、占用、填埋或者排干湿地；
（二）挖沙、采矿；
（三）倾倒有毒有害物质、废弃物、垃圾；
（四）引进外来物种；
（五）擅自放牧、捕捞、取土、取水、排污、放生；
（六）损毁、涂改、移动湿地保护标志，涂改、移动、掩埋、损毁、破坏湿地保护相关设施及监测设施设备；
（七）其他破坏湿地及其生态功能的活动。
-/

/- 目录内湿地挖沙。在目录范围内湿地，无法律法规特别规定时禁止挖沙。 -/
def sandMiningProhibited (listed specialRule : Bool) : Bool :=
  listed && !specialRule

theorem sandMiningProhibited_rule (listed : Bool) (h : listed = true) : sandMiningProhibited listed false = true := by
  simp [sandMiningProhibited, *]

example : sandMiningProhibited true false = true := by decide
example : sandMiningProhibited true true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市湿地保护条例»
