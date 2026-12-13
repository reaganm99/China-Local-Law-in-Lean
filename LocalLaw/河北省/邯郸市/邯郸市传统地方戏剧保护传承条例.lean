import Std

/- 《邯郸市传统地方戏剧保护传承条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-08-02，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市传统地方戏剧保护传承条例»

/- 原文
第十一条　市人民政府文化行政主管部门应当建立传统地方戏剧资源数据库和信息共享交流网络平台，采用文字、录音、录像等多种形式，真实、系统、全面记录、展示和传播传统地方戏剧。
传统地方戏剧资源数据库资料应当向社会公开，依法应当保密的除外。
-/

/- 传统地方戏剧资源数据库资料的公开。数据库资料应当对社会公开，依法应当保密的资料除外 -/
def dramaDatabaseDisclosureRequired (inDatabase legallySecret : Bool) : Bool :=
  inDatabase && !legallySecret

theorem databaseDisclosureIffNoLegalSecrecy (legallySecret : Bool) :
    dramaDatabaseDisclosureRequired true legallySecret = true ↔ legallySecret = false := by
  cases legallySecret <;> decide

example : dramaDatabaseDisclosureRequired true false = true := rfl
example : dramaDatabaseDisclosureRequired true true = false := rfl

/- 原文
第十六条　支持国有传统地方戏剧院团按照有关规定引进专业人才，对优秀专业人员，可以按照特人特招的原则，合理确定招聘方式。
引进的高校毕业生及各类高层次人才，符合条件的可以对应享受生活补贴、购房补贴、安家补助、工作津贴以及周转住房等政策待遇。
-/

/- 引进人才对应政策待遇的享受资格。引进的高校毕业生或高层次人才，符合所申请待遇条件时可以对应享受政策待遇 -/
def introducedTalentCanReceiveBenefit
    (introduced graduate highLevel meetsBenefitConditions : Bool) : Bool :=
  introduced && (graduate || highLevel) && meetsBenefitConditions

theorem introducedHighLevelTalentCanReceiveBenefit :
    introducedTalentCanReceiveBenefit true false true true = true := rfl

example : introducedTalentCanReceiveBenefit true true false true = true := rfl
example : introducedTalentCanReceiveBenefit true false true false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市传统地方戏剧保护传承条例»
