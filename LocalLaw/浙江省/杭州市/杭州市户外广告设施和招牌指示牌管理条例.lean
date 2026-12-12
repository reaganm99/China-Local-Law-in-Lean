import Std

/- 《杭州市户外广告设施和招牌指示牌管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市户外广告设施和招牌指示牌管理条例»

/- 原文
第五条　市容环卫主管部门和其他负有户外广告设施和招牌、指示牌管理职责的部门应当建立户外广告设施和招牌、指示牌管理举报投诉受理制度。
任何单位和个人都有权对违反户外广告设施和招牌、指示牌管理规定的行为进行举报和投诉，有关部门接到举报和投诉后，应当及时处理。
-/

/- 举报投诉处理。有关部门收到针对违反相关管理规定行为的举报或投诉后，应及时处理 -/
def timelyHandlingRequired (competentDepartment concernsViolation reportReceived complaintReceived : Bool) : Bool :=
  competentDepartment && concernsViolation && (reportReceived || complaintReceived)

theorem complaintTriggersTimelyHandling (reportReceived : Bool) :
    timelyHandlingRequired true true reportReceived true = true := by
  cases reportReceived <;> decide

example : timelyHandlingRequired true true true false = true := by decide
example : timelyHandlingRequired true false false true = false := by decide
example : timelyHandlingRequired false true true true = false := by decide

/- 原文
第十条　编制户外广告设施和招牌、指示牌相关规划以及设置技术规范，应当向社会公示，并采取听证会、论证会或者座谈会等形式听取相关行业协会、有关专家和其他相关社会公众的意见和建议。
-/

/- 规划和规范编制程序。编制相关规划或设置技术规范时，应公示并听取相关行业协会、专家及社会公众的意见建议 -/
def draftingProcedureSatisfied
    (publicNotice consultationHeld industryHeard expertsHeard publicHeard : Bool) : Bool :=
  publicNotice && consultationHeld && industryHeard && expertsHeard && publicHeard

theorem publicNoticeRequired (consultationHeld industryHeard expertsHeard publicHeard : Bool) :
    draftingProcedureSatisfied false consultationHeld industryHeard expertsHeard publicHeard = false := by
  rfl

example : draftingProcedureSatisfied true true true true true = true := by decide
example : draftingProcedureSatisfied true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市户外广告设施和招牌指示牌管理条例»
