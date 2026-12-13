import Std

/- 《达州市文明行为促进条例》
达州市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
-/

namespace LocalLaw.«四川省».«达州市».«达州市文明行为促进条例»

/- 原文
第八条　倡导下列文明行为：
（一）参与志愿服务和扶贫济困、敬老、助残、助学、赈灾、无偿献血、捐献造血干细胞等公益活动。
（二）实施与自身能力相符的见义勇为行为。
（三）热爱劳动，尊重劳动，尊崇职业道德，弘扬工匠精神。
（四）遵循诚实守信原则，秉持诚实，恪守承诺。
（五）开展家庭、家教、家风建设，促进家人、亲友、邻里团结友爱和睦。 
（六）践行简约适度、绿色生活方式，文明就餐，实行分餐制，使用公勺公筷，适量点餐，践行"光盘行动"，低碳出行，节约能源，循环利用。 
-/

/- 志愿服务及诚信倡导。参与志愿服务、秉持诚实和恪守承诺属于倡导事项。 -/
def supportedCivicConduct (volunteers honest keepsPromises : Bool) : Bool :=
  volunteers || (honest && keepsPromises)
theorem honesty_independent_of_volunteering (volunteers : Bool) :
    supportedCivicConduct volunteers true true = true := by
  cases volunteers <;> rfl
example : supportedCivicConduct true false false = true := rfl
example : supportedCivicConduct false true false = false := rfl

/- 原文
第十一条　公民应当自觉遵守下列公共交通行为规范：
（一）乘坐公共交通工具排队有序上下，主动为老、弱、病、残、孕或者携婴幼儿的乘客让座。
（二）穿越道路时走人行横道，不闯红灯，不跨越道路隔离设施。
（三）爱护公共交通工具和设施，不干扰驾驶员安全驾驶。
（四）文明驾驶车辆，不随意变道，通过路口减速行驶，经过人行横道礼让行人；驾驶摩托车、非机动车靠道路右侧行驶，在路口遵照交通信号指示通行。
（五）主动避让执行紧急任务的警车、救护车、消防车、工程救险车等特种车辆。
（六）有序停放车辆，不妨碍其他车辆和行人正常通行。
（七）法律、法规的其他规定。
-/

/- 穿越道路规范。穿越道路应走人行横道，不闯红灯，不跨越道路隔离设施。 -/
def crossingComplies (crosswalk redLight crossesBarrier : Bool) : Bool :=
  crosswalk && !redLight && !crossesBarrier
theorem red_light_defeats_crossing_compliance (crosswalk barrier : Bool) :
    crossingComplies crosswalk true barrier = false := by
  cases crosswalk <;> rfl
example : crossingComplies true false false = true := rfl
example : crossingComplies true false true = false := rfl

/- 原文
第十二条　公民应当自觉遵守下列乡风文明行为规范：
（一）勤劳致富，发展生态农业，保护绿水青山。
（二）遵守村规民约，杜绝黄赌毒，破除大操大办、人情攀比、封建迷信、厚葬薄养等陈规陋习。
（三）增强卫生意识，整治居住环境，规范畜禽养殖，防治传染性疾病。
（四）法律、法规的其他规定。
-/

/- 乡风文明第一项。该项包括勤劳致富、发展生态农业与保护绿水青山。 -/
def firstRuralClause (diligence ecologicalFarming environmentalProtection : Bool) : Bool :=
  diligence && ecologicalFarming && environmentalProtection
theorem rural_clause_requires_ecological_farming (diligence protection : Bool) :
    firstRuralClause diligence false protection = false := by
  cases diligence <;> rfl
example : firstRuralClause true true true = true := rfl
example : firstRuralClause true true false = false := rfl

end LocalLaw.«四川省».«达州市».«达州市文明行为促进条例»
