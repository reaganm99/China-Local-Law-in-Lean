import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文
第二条　本条例适用于本市行政区域内城市建成区市容管理。
本条例所称城市市容管理包括建（构）筑物、城市道路和公共场所、停车场地、商铺和经营场所、广告设施、施工场地、公园绿地广场容貌管理等。
地域和事项 · 「本条例适用于本市行政区域内城市建成区市容管理。」
-/
def domain_dca5e18cc380_2 : Domain := ⟨"宁夏回族自治区", "固原市", "城市建成区市容管理", false⟩
def check_dca5e18cc380_2 := route domain_dca5e18cc380_2
theorem rule_dca5e18cc380_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dca5e18cc380_2 p c fact other = .included ↔ territory domain_dca5e18cc380_2 p c ∧
    fact domain_dca5e18cc380_2.subject = .yes ∧ (domain_dca5e18cc380_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dca5e18cc380_2 p c fact other
example : check_dca5e18cc380_2 "宁夏回族自治区" "固原市" (fun _ => .yes) .no = .included := by decide
example : check_dca5e18cc380_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dca5e18cc380_2 "宁夏回族自治区" "固原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文
第二条　本条例适用于本市行政区域内的城市环境卫生监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内的城市环境卫生监督管理工作。」
-/
def domain_e7fe43f9acce_2 : Domain := ⟨"宁夏回族自治区", "固原市", "的城市环境卫生监督管理工作", false⟩
def check_e7fe43f9acce_2 := route domain_e7fe43f9acce_2
theorem rule_e7fe43f9acce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7fe43f9acce_2 p c fact other = .included ↔ territory domain_e7fe43f9acce_2 p c ∧
    fact domain_e7fe43f9acce_2.subject = .yes ∧ (domain_e7fe43f9acce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7fe43f9acce_2 p c fact other
example : check_e7fe43f9acce_2 "宁夏回族自治区" "固原市" (fun _ => .yes) .no = .included := by decide
example : check_e7fe43f9acce_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7fe43f9acce_2 "宁夏回族自治区" "固原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文
第十九条　城市内的工程施工现场应当符合下列规定：
（一）在批准的占地范围内设置硬质围档封闭作业，临街工地周围设置安全护栏和围蔽设施不低于1.8米；
（二）对垃圾、渣土、砂石、土方、灰浆等散装物体、物料等采取覆盖措施，保持施工现场及运输路段环境整洁；
（三）施工期间采取分段作业、择时施工、洒水抑尘、冲洗地面和车辆等措施，保持施工现场及运输车辆整洁；
（四）施工用水按照规定排放，不得外泄污染路面；
（五）停工场地及时整理并做必要的覆盖；
（六）工程竣工后及时清理和平整场地；
（七）有符合卫生要求的厕所和垃圾容器。
分项义务 · 「城市内的工程施工现场应当符合下列规定：」
-/
def check_e7fe43f9acce_19 := review .obligation 7
theorem rule_e7fe43f9acce_19 (xs : List Item) :
    check_e7fe43f9acce_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e7fe43f9acce_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e7fe43f9acce_19 (List.replicate 7 .yes) = .clear := by decide
example : check_e7fe43f9acce_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_e7fe43f9acce_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_17f1a77338db_2 : Domain := ⟨"宁夏回族自治区", "固原市", "的文明行为促进工作", false⟩
def check_17f1a77338db_2 := route domain_17f1a77338db_2
theorem rule_17f1a77338db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17f1a77338db_2 p c fact other = .included ↔ territory domain_17f1a77338db_2 p c ∧
    fact domain_17f1a77338db_2.subject = .yes ∧ (domain_17f1a77338db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17f1a77338db_2 p c fact other
example : check_17f1a77338db_2 "宁夏回族自治区" "固原市" (fun _ => .yes) .no = .included := by decide
example : check_17f1a77338db_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17f1a77338db_2 "宁夏回族自治区" "固原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文
第二条　本条例适用于本市行政区域内的河道（湖泊、沟道、人工水道、水库库区、行洪区）的管理保护活动。
地域和事项 · 「本条例适用于本市行政区域内的河道（湖泊、沟道、人工水道、水库库区、行洪区）的管理保护活动。」
-/
def domain_ffc351d45fd7_2 : Domain := ⟨"宁夏回族自治区", "固原市", "的河道（湖泊、沟道、人工水道、水库库区、行洪区）的管理保护活动", false⟩
def check_ffc351d45fd7_2 := route domain_ffc351d45fd7_2
theorem rule_ffc351d45fd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffc351d45fd7_2 p c fact other = .included ↔ territory domain_ffc351d45fd7_2 p c ∧
    fact domain_ffc351d45fd7_2.subject = .yes ∧ (domain_ffc351d45fd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffc351d45fd7_2 p c fact other
example : check_ffc351d45fd7_2 "宁夏回族自治区" "固原市" (fun _ => .yes) .no = .included := by decide
example : check_ffc351d45fd7_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffc351d45fd7_2 "宁夏回族自治区" "固原市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
