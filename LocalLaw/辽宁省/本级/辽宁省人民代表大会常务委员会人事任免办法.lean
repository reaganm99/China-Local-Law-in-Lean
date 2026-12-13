import Std

/- 《辽宁省人民代表大会常务委员会人事任免办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会人事任免办法»

/- 原文
第五条　在省人民代表大会闭会期间，根据省长的提名，常务委员会决定副省长的个别任免。
根据省长的提名，常务委员会决定省人民政府秘书长、厅长、委员会（办公室）主任等政府组成人员的任免，由省人民政府报国务院备案。
-/

/- 个别副省长任免。省人大闭会期间，省长提名后由常委会决定 -/
def individualViceGovernorDecision (inRecess governorNominated : Bool) : Bool :=
  inRecess && governorNominated

theorem inSessionBarsIndividualDecision (nominated : Bool) :
    individualViceGovernorDecision false nominated = false := rfl

example : individualViceGovernorDecision true true = true := rfl
example : individualViceGovernorDecision true false = false := rfl

/- 原文
第二十三条　常务委员会会议表决后，推选的常务委员会代理主任，决定的代理省长、省监察委员会代理主任、省高级人民法院代理院长、省人民检察院代理检察长，决定任命的副省长，应当到会并作发言。
-/

/- 会议表决后的副省长。常委会决定任命的副省长应到会并发言 -/
def viceGovernorPostVoteCompliance (appointed attended spoke : Bool) : Bool :=
  !appointed || (attended && spoke)

theorem attendanceAloneInsufficient :
    viceGovernorPostVoteCompliance true true false = false := rfl

example : viceGovernorPostVoteCompliance true true true = true := rfl
example : viceGovernorPostVoteCompliance true false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会人事任免办法»
