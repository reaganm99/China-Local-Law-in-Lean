import Std

/- 《鄂尔多斯市大气污染防治条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例»

/- 原文
第十三条　市人民政府生态环境主管部门在收到建设项目生态环境影响报告书后，除国家规定不予公开的情形外，应当全文公开；发现建设项目未充分征求公众意见的，应当责成建设单位征求公众意见。
-/

/- 报告书公开与公众意见。收到报告书后分别判断公开例外和征求意见是否充分 -/
def discloseReport (received withheld : Bool) : Bool :=
  received && !withheld

def orderConsultation (received foundInsufficient : Bool) : Bool :=
  received && foundInsufficient

theorem exceptionDoesNotRemoveConsultationOrder (withheld : Bool) :
    orderConsultation true true = true ∧ discloseReport true withheld = !withheld := by
  cases withheld <;> decide

example : discloseReport true false = true := by decide
example : discloseReport true true = false := by decide
example : orderConsultation true false = false := by decide
example : orderConsultation true true = true := by decide

/- 原文
第四十六条　市、旗区人民政府应当采取下列措施加强散煤污染治理：
（一）推广使用太阳能、风能、电能、生物能、天然气等清洁能源；
（二）推广使用洁净型煤、优质煤炭，限制销售、使用高灰分、高硫分散煤；
（三）推广使用清洁燃烧炉具，淘汰低效直燃式高污染炉具；
（四）法律、法规规定的其他措施。
-/

/- 散煤销售和使用限制。市、旗区人民政府对高灰分或高硫分散煤限制销售和使用 -/
def restrictSaleAndUse (looseCoal highAsh highSulfur : Bool) : Bool :=
  looseCoal && (highAsh || highSulfur)

theorem eitherPollutionAttributeRequiresRestriction (ash sulfur : Bool) :
    restrictSaleAndUse true ash sulfur = true ↔ ash = true ∨ sulfur = true := by
  cases ash <;> cases sulfur <;> decide

example : restrictSaleAndUse true false true = true := by decide
example : restrictSaleAndUse true false false = false := by decide
example : restrictSaleAndUse false true true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例»
