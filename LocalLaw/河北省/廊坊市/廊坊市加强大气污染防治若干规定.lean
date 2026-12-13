import Std

/- 《廊坊市加强大气污染防治若干规定》
廊坊市人民代表大会常务委员会 · 索引公布日 2020-04-10，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市加强大气污染防治若干规定»

/- 原文
第四条　市、县（市、区）人民政府对本行政区域内的大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，建立大气污染防治工作协调机制，统筹研究解决大气污染防治重大问题。
乡（镇）人民政府、街道办事处在县（市、区）人民政府的指导下，根据本辖区的实际，组织开展大气污染防治工作。
村（居）民委员会积极配合人民政府及有关部门做好大气污染防治工作。
-/

/- 第二款。乡镇人民政府和街道办事处在县级人民政府指导下，根据辖区实际组织防治 -/
inductive LocalBody where
  | township | subdistrict | residentsCommittee

def organizesAirControl (body : LocalBody) (countyGuidance localCircumstances : Bool) : Bool :=
  match body with
  | .township | .subdistrict => countyGuidance && localCircumstances
  | .residentsCommittee => false

theorem guidedSubdistrictOrganizes :
    organizesAirControl .subdistrict true true = true := rfl

example : organizesAirControl .township true true = true := rfl
example : organizesAirControl .subdistrict false true = false := rfl
example : organizesAirControl .township true false = false := rfl

/- 原文
第十九条　违反本规定第十一条规定，在用机动车所有人或者使用人擅自拆除、闲置、改装污染控制装置的，由生态环境主管部门责令改正，处五千元罚款。
违反本规定第十一条规定，在用重型柴油车未按照规定加装、更换污染控制装置的，由生态环境主管部门责令改正，处五千元罚款。
违反本规定第十一条规定，使用排放不合格的非道路移动机械，或者非道路移动机械未按照规定加装、更换污染控制装置的，或者擅自拆除、闲置、改装非道路移动机械污染控制装置的，由生态环境等主管部门按照职责责令改正，处五千元罚款。
违反本规定第十一条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
-/

/- 第一款。违反第十一条的在用机动车所有人或使用人，擅自拆除、闲置或改装污染控制装置时，由生态环境主管部门责令改正并处五千元罚款 -/
inductive DeviceAction where
  | removal | idling | modification | other

inductive VehicleRole where
  | owner | user | other

def firstParagraphDisposition (role : VehicleRole) (action : DeviceAction)
    (inUse violatesArticle11 unauthorized : Bool) : Option (Bool × Nat) :=
  match role, action with
  | .other, _ | _, .other => none
  | _, _ =>
    if inUse && violatesArticle11 && unauthorized then some (true, 5000) else none

theorem unauthorizedIdlingTriggersCorrectionAndFine :
    firstParagraphDisposition .user .idling true true true = some (true, 5000) := rfl

example : firstParagraphDisposition .owner .removal true true true = some (true, 5000) := rfl
example : firstParagraphDisposition .user .modification true true false = none := rfl
example : firstParagraphDisposition .other .removal true true true = none := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市加强大气污染防治若干规定»
