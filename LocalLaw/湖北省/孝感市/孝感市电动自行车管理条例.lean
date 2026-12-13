import Std

/- 《孝感市电动自行车管理条例》
孝感市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市电动自行车管理条例»

/- 原文
第十四条　公安机关交通管理部门应当将电动自行车登记的条件、程序、示范文本和需要提供的材料等向社会公布，并可以采取设立登记代办点、推行带牌销售等方式，为办理电动自行车登记提供便利。
办理电动自行车登记时，应当通过发放安全驾驶宣传资料、播放安全宣传视频等方式，对驾驶人进行相关法律、法规和安全常识教育。
-/

/- 电动自行车登记信息。登记条件、程序、示范文本和所需材料须向社会公布 -/
def registrationDisclosureComplete (conditions procedure templates materials : Bool) : Bool :=
  conditions && procedure && templates && materials

theorem missingTemplatesIncomplete (conditions procedure materials : Bool) :
    registrationDisclosureComplete conditions procedure false materials = false := by
  simp [registrationDisclosureComplete]

example : registrationDisclosureComplete true true true true = true := by decide
example : registrationDisclosureComplete true false true true = false := by decide

/- 原文
第二十七条　违反本条例第十五条第一款规定，驾驶过渡期满后不符合强制性国家标准的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处二百元罚款。
-/

/- 过渡期满后的电动自行车。在道路上驾驶过渡期已满且不符合强制性国家标准的电动自行车，责令改正并罚款二百元 -/
def transitionViolation (onRoad expired meetsStandard : Bool) : Bool :=
  onRoad && expired && !meetsStandard

def transitionPenalty (onRoad expired meetsStandard : Bool) : Option (Bool × Nat) :=
  if transitionViolation onRoad expired meetsStandard then some (true, 200) else none

theorem transitionExpiredRoadUse (meetsStandard : Bool) :
    transitionViolation true true meetsStandard = !meetsStandard := rfl

example : transitionPenalty true true false = some (true, 200) := by decide
example : transitionPenalty true false false = none := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市电动自行车管理条例»
