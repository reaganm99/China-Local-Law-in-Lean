import Std

/- 《聊城市养犬管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2020-06-15，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例»

/- 原文
第八条　任何单位和个人有权劝阻、监督、向有关部门举报违反本条例的行为，可以通过12345市民热线举报。
受理举报的部门应当及时核实处理，并将处理情况告知举报人。
受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
2.  养犬区划管理、免疫与登记
-/

/- 第二款。受理部门及时核实处理并告知举报人处理情况。 -/
def acceptedReportHandled (timelyVerifiedAndHandled resultNotified : Bool) : Bool :=
  timelyVerifiedAndHandled && resultNotified

theorem acceptedReportDuties (verified notified : Bool) :
    acceptedReportHandled verified notified = true ↔ verified = true ∧ notified = true := by
  cases verified <;> cases notified <;> decide

example : acceptedReportHandled true true = true := by decide
example : acceptedReportHandled true false = false := by decide

/- 原文
第十一条　重点管理区内禁止饲养烈性犬和大型犬。
禁养犬的品种和标准由市级农业农村部门会同公安机关、城市管理部门确定，报市人民政府批准后向社会公布。
导盲犬、搜救犬的饲养和科研机构、动物园、专业表演团队等单位特殊需要犬只的饲养，不受第一款规定限制。
-/

/- 第一款及第三款。重点管理区的烈性犬及大型犬原则上禁养，导盲犬、搜救犬及单位特殊需要犬只适用例外。 -/
def keepingProhibited (keyArea fierce large guide rescue specialUnitNeed : Bool) : Bool :=
  keyArea && (fierce || large) && !(guide || rescue || specialUnitNeed)

theorem largeDogProhibition (fierce guide rescue specialUnitNeed : Bool) :
    keepingProhibited true fierce true guide rescue specialUnitNeed =
      !(guide || rescue || specialUnitNeed) := by
  cases fierce <;> rfl

example : keepingProhibited true false true false false false = true := by decide
example : keepingProhibited true false true true false false = false := by decide
example : keepingProhibited false true true false false false = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例»
