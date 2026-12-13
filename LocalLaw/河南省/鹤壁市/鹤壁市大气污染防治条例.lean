import Std

/- 《鹤壁市大气污染防治条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市大气污染防治条例»

/- 原文
第十六条　实行大气污染违法行为有奖举报制度。相关部门应当对举报人信息保密，对举报查证属实的按照有关规定给予奖励。
市生态环境主管部门和其他负有监督管理职责的部门应当公布举报电话、信箱、网址等，方便群众举报。
-/

/- 大气污染违法行为举报保密和奖励。相关部门应对举报人信息保密，举报经查证属实的按规定给予奖励。 -/
def reportCompliant (verified confidentiality rewardUnderRules : Bool) : Bool :=
  confidentiality && (!verified || rewardUnderRules)

theorem confidentialBeforeVerification (reward : Bool) :
    reportCompliant false false reward = false := by
  cases reward <;> decide

example : reportCompliant false true false = true := by decide
example : reportCompliant true true false = false := by decide

/- 原文
第二十四条　有机化工、制药、电子设备制造、包装印刷、门窗家具制造等产生含挥发性有机物废气的生产和服务活动，应当按照国家规定在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。
-/

/- 涉挥发性有机物废气生产和服务活动的防治。按照国家规定在密闭空间、设备中开展活动并安装、使用污染防治设施，或者采取有效措施减少废气排放。 -/
def vocControlCompliant (emitsVoc enclosedUnderRules installed used effectiveReduction : Bool) : Bool :=
  !emitsVoc || ((enclosedUnderRules && installed && used) || effectiveReduction)

theorem enclosureAloneInsufficient (installed : Bool) :
    vocControlCompliant true true installed false false = false := by
  cases installed <;> decide

example : vocControlCompliant true true true true false = true := by decide
example : vocControlCompliant true false false false true = true := by decide
example : vocControlCompliant true false false false false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市大气污染防治条例»
