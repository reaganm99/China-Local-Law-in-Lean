import Std

/- 《惠州市扬尘污染防治条例》
惠州市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市扬尘污染防治条例»

/- 原文
第七条　建（构）筑物拆除施工时，除应当符合本条例第五条第二、三、六、七、八、九项的规定外，施工单位还应当在作业过程中采取洒水、喷雾等防尘措施，洒水、喷雾可能危及施工安全的除外。轻度以上污染天气预警期间，中心城区范围内停止房屋拆除、爆破作业。
-/

/- 第一句，拆除施工的防尘措施。抽象第五条指定各项为前置要求，对作业防尘义务保留危及施工安全的例外。 -/
def DemolitionDustControl (specifiedRequirements safetyRisk dustControl : Prop) : Prop :=
  specifiedRequirements ∧ (¬ safetyRisk → dustControl)

theorem dust_safety_exception_preserves_other_requirements {r s d : Prop}
    (h : DemolitionDustControl r s d) : r :=
  h.1

example : DemolitionDustControl True True False := by
  unfold DemolitionDustControl
  decide

example : ¬ DemolitionDustControl True False False := by
  unfold DemolitionDustControl
  decide

/- 原文
第八条　运输砂石、渣土、垃圾、土方、煤炭、灰浆等散装、流体物料的车辆应当密闭运输或者采取其他有效措施防止物料遗撒造成扬尘污染，配备接入本地网络监测系统的卫星定位装置，并按照规定的路线、区域和通行时间行驶。
-/

/- 散装及流体物料运输车辆的通行要求。密闭或其他有效防遗撒措施任选其一，规定路线、区域和通行时间须同时满足。 -/
def MaterialTransportCompliance (sealed otherEffective route area travelTime : Prop) : Prop :=
  (sealed ∨ otherEffective) ∧ route ∧ area ∧ travelTime

theorem alternative_containment_preserves_time_requirement {s e r a t : Prop}
    (h : MaterialTransportCompliance s e r a t) : t :=
  h.2.2.2

example : MaterialTransportCompliance False True True True True := by
  unfold MaterialTransportCompliance
  decide

example : ¬ MaterialTransportCompliance True False True True False := by
  unfold MaterialTransportCompliance
  decide

/- 原文
第十条　道路保洁推行高压清洗、洗扫一体等机械化低尘清扫作业方式；在干燥气候及污染天气等条件下，应当增加洒水、喷雾次数。
-/

/- 特殊天气下道路保洁措施。干燥气候或污染天气触发增加洒水和喷雾次数的要求。 -/
def RoadDustCleaning (dry polluted moreWatering moreMisting : Prop) : Prop :=
  (dry ∨ polluted) → moreWatering ∧ moreMisting

theorem pollution_weather_requires_more_spraying {d p w m : Prop}
    (rule : RoadDustCleaning d p w m) (hp : p) : w ∧ m :=
  rule (Or.inr hp)

example : RoadDustCleaning False True True True := by
  unfold RoadDustCleaning
  decide

example : ¬ RoadDustCleaning True False True False := by
  unfold RoadDustCleaning
  decide

/- 原文
第二十二条　违反本条例规定，建设工程施工、建（构）筑物拆除、易产生扬尘污染的企业、贮存易产生扬尘的物料以及物料堆场未按照要求采取扬尘污染防治措施，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
-/

/- 扬尘违法按日连续处罚的条件、首日和基准。抽象列明的扬尘违法行为，核查已罚款、已责令改正和拒不改正，首日为责令改正次日，每日按原罚款额。 -/
def DailyDustPenalty (coveredViolation previouslyFined ordered refused : Prop)
    (orderDay firstDay originalFine dailyFine : Nat) : Prop :=
  coveredViolation ∧ previouslyFined ∧ ordered ∧ refused ∧
    firstDay = orderDay + 1 ∧ dailyFine = originalFine

theorem daily_penalty_start_and_amount {v f o r : Prop} {day start original daily : Nat}
    (h : DailyDustPenalty v f o r day start original daily) :
    start = day + 1 ∧ daily = original :=
  h.2.2.2.2

example : DailyDustPenalty True True True True 4 5 800 800 := by
  unfold DailyDustPenalty
  decide

example : ¬ DailyDustPenalty True True True True 4 4 800 800 := by
  unfold DailyDustPenalty
  decide

end LocalLaw.«广东省».«惠州市».«惠州市扬尘污染防治条例»
