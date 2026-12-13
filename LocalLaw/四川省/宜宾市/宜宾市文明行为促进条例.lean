import Std

/- 《宜宾市文明行为促进条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市文明行为促进条例»

/- 原文
第二十四条　公民应当文明养犬，遵守下列行为规范：
（一）对饲养的犬只按照规定接种疫苗、及时进行病害诊治；
（二）携带犬只出户，应当使用牵引带等安全措施，主动避让路人，及时清理犬只粪便；
（三）不携带犬只进入明示禁止的公共场所或者公共交通工具；
（四）不在犬只限养区内饲养烈性犬或者大型犬；
（五）文明养犬的其他行为。
军警犬、盲人携带的导盲犬和肢残人士携带的互助犬的管理依照相关法律法规执行。
-/

/- 第二十四条第一款第三、四项。明示禁入地点不得携犬进入，限养区不得饲养烈性犬或者大型犬。 -/
def dogLocationCompliant (enteredWithDog signpostedBan keepsDog restrictedArea fierce large : Bool) : Bool :=
  !(enteredWithDog && signpostedBan) && !(keepsDog && restrictedArea && (fierce || large))

theorem signpostedEntryOrRestrictedKeeping (keepsDog restrictedArea fierce large : Bool) :
    dogLocationCompliant true true keepsDog restrictedArea fierce large = false ∧
    dogLocationCompliant false true true true fierce true = false := by
  simp [dogLocationCompliant]

example : dogLocationCompliant true false true true false false = true := by decide
example : dogLocationCompliant true true false false false false = false := by decide
example : dogLocationCompliant false false true true true false = false := by decide

/- 原文
第二十七条　给排水、电力、照明、电信、人民防空等公共设施的管线应当规范建设，定期维护，保持完好、整洁。已废弃的上述管线，所有权人或者使用人应当及时拆除、处置。
城市地下管线的建设、维护等，适用《宜宾市城市地下管线管理条例》的相关规定。
-/

/- 第二十七条第一款废弃管线处置。对已废弃的所列公共设施管线，所有权人或者使用人应及时拆除、处置。 -/
def abandonedLineDuty (abandoned owner user : Bool) : Bool :=
  abandoned && (owner || user)

theorem userOwesRemovalAndDisposal :
    abandonedLineDuty true false true = true ∧
    abandonedLineDuty true false false = false := by decide

example : abandonedLineDuty true true false = true := by decide
example : abandonedLineDuty false true true = false := by decide

/- 原文
第四十四条　因违反本条例规定，应当受到罚款行政处罚的，违法行为人可以向实施该行政处罚的行政主管部门申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。
-/

/- 第四十四条社会服务申请、安排与罚款处理。应受罚款者可以向实施处罚的主管部门申请相关社会服务；安排由主管部门结合违法行为和实际岗位情况决定；参加、完成且经主管部门认定后，可以依法从轻、减轻或者不予罚款。 -/
def serviceApplicationAvailable (fineDue implementingDepartment relatedService : Bool) : Bool :=
  fineDue && implementingDepartment && relatedService

def serviceMayBeArranged (applicationEligible conductAndPostSupport : Bool) : Bool :=
  applicationEligible && conductAndPostSupport

def fineOptionsAvailable (fineDue participated completed recognized : Bool) : Bool :=
  fineDue && participated && completed && recognized

theorem recognitionRequiredForFineOptions (fineDue participated completed : Bool) :
    fineOptionsAvailable fineDue participated completed false = false := by
  simp [fineOptionsAvailable]

example : serviceApplicationAvailable true true true = true := by decide
example : serviceMayBeArranged true false = false := by decide
example : fineOptionsAvailable true true true true = true := by decide
example : fineOptionsAvailable true true false true = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市文明行为促进条例»
