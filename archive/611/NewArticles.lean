import Std

/-
《保山市乡村清洁条例》 · 2021年11月29日公布，2022年1月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
-/

namespace LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»

/- 原文 · 第十八条
第十八条　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。
-/

structure Conduct where
  occupiesFacility : Bool
  damagesFacility : Bool
  stopsConstruction : Bool
  obstructsConstruction : Bool
  stopsOperation : Bool
  obstructsOperation : Bool

/-- 输入对象是本条例适用范围内的乡村清洁设施。 -/
def prohibited (conduct : Conduct) : Bool :=
  conduct.occupiesFacility || conduct.damagesFacility ||
  conduct.stopsConstruction || conduct.obstructsConstruction ||
  conduct.stopsOperation || conduct.obstructsOperation

theorem obstructingConstructionAloneIsProhibited (conduct : Conduct)
    (h : conduct.obstructsConstruction = true) : prohibited conduct = true := by
  simp [prohibited, h]

example : prohibited ⟨false, false, false, true, false, false⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, true⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
国家库镜像公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
本级代表性传承人每人每年传承经费补助不低于上一级代表性传承人补助经费的 50%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«传承经费补助比例»

/- 原文 · 第三十条（全文）
第三十条　自治州、县（市）人民政府应当补助本级非物质文化遗产代表性传承人传承经费每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
非物质文化遗产代表性传承人因年老、疾病等丧失传承能力，难以履行传承义务者，经文化和旅游行政主管部门核实后，继续保留相关待遇。
-/

/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«传承经费补助比例»

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
国家库镜像公布日 2020-10-29，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
州级代表性传承人每人每年传承经费补助不低于省级代表性传承人补助经费的 60%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«传承经费补助比例»

/- 原文 · 第三十七条（全文）
第三十七条　州、县（市）人民政府要履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责。
州人民政府应当补助州级非物质文化遗产代表性项目的代表性传承人传承经费每人每年不低于省级代表性传承人补助经费的60%。对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
县（市）级代表性传承人的传承补助标准由本级人民政府参照执行。
非物质文化遗产代表性项目的代表性传承人因年老、疾病等而丧失传承能力，难以履行传承义务者，经文化行政主管部门核实后，重新认定该项目的代表性传承人，原代表性传承人继续保留有关待遇。
-/

/-- reference 为省级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 60 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 60 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 60 := by unfold meetsShare; decide
example : ¬ meetsShare 101 60 := by unfold meetsShare; decide
example : meetsShare 101 61 := by unfold meetsShare; decide

end LocalLaw.«云南省».«怒江傈僳族自治州».«传承经费补助比例»

/-
《普洱市古茶树资源保护条例》 · 2018年4月3日公布，2018年7月1日施行
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市古茶树资源保护条例»

/- 原文 · 第十五条
第十五条　单位或者个人在古茶树资源保护范围内依法建设建筑物、构筑物或者其他工程，在进行项目规划、设计、施工时，应当对古茶树资源采取避让或者保护措施。
-/

structure Measures where
  avoidance : Bool
  protection : Bool

def takesMeasure (measures : Measures) : Bool :=
  measures.avoidance || measures.protection

/-- 输入为在保护范围内依法建设的项目，各阶段分别判断。 -/
def meetsArticleFifteen (planning design construction : Measures) : Bool :=
  takesMeasure planning && takesMeasure design && takesMeasure construction

theorem missingDesignMeasuresFails (planning construction : Measures) :
    meetsArticleFifteen planning ⟨false, false⟩ construction = false := by
  simp [meetsArticleFifteen, takesMeasure]

example : meetsArticleFifteen ⟨true, false⟩ ⟨false, true⟩ ⟨true, true⟩ = true := by decide
example : meetsArticleFifteen ⟨true, true⟩ ⟨false, false⟩ ⟨true, true⟩ = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市古茶树资源保护条例»

/-
《玉溪市易门铜矿国家工业遗产保护和利用条例》 · 2024年11月29日公布，2025年5月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市易门铜矿国家工业遗产保护和利用条例»

/- 原文 · 第十条（节选，含引导语及第一项）
第十条　禁止下列破坏或者损害工业遗产的行为：
（一）损坏或者擅自移动、拆除工业遗产标志和其他工业遗产保护设施；
-/

inductive Action where
  | damage | move | remove

/-- 输入对象已确定为工业遗产标志或其他工业遗产保护设施。 -/
def prohibitedUnderItemOne (action : Action) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .remove => !authorized

theorem movementOrRemovalRequiresAuthorization (authorized : Bool) :
    (prohibitedUnderItemOne .move authorized = true ↔ authorized = false) ∧
    (prohibitedUnderItemOne .remove authorized = true ↔ authorized = false) ∧
    prohibitedUnderItemOne .damage authorized = true := by
  cases authorized <;> decide

example : prohibitedUnderItemOne .move true = false := by decide
example : prohibitedUnderItemOne .remove false = true := by decide
example : prohibitedUnderItemOne .damage true = true := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市易门铜矿国家工业遗产保护和利用条例»

/- 《迪庆藏族自治州非物质文化遗产保护条例》
国家库镜像公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
本级代表性传承人每人每年传承经费补助不低于上一级代表性传承人补助经费的 50%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«传承经费补助比例»

/- 原文 · 第三十三条（全文）
第三十三条　自治州、县（市）人民政府补助本级代表性传承人传承经费应当每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
-/

/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide

end LocalLaw.«云南省».«迪庆藏族自治州».«传承经费补助比例»

/- 《四平市市区住宅小区物业管理监督规定》
国家库镜像公布日 2021-11-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
物业管理机构、街道办事处及居民委员会每半年至少进行一次物业服务巡查。
-/

namespace LocalLaw.«吉林省».«四平市».«物业服务巡查»

/- 原文 · 第十三条（全文）
第十三条　建立健全物业管理监督机制：
（一）实行物业服务备案制度。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报送街道办事处备案；街道办事处发现合同违反法律法规规定的，应当告知物业服务人和业主委员会；
（二）实行物业服务巡查制度。物业管理机构、街道办事处及居民委员会每半年至少进行一次巡查，发现物业服务不及时、不到位等问题的及时通知物业服务人，并督促其整改；
（三）实行物业违法投诉举报制度。相关主管部门应当在物业管理区域内显著位置公布联系单位、投诉举报电话，按照规定受理、调查投诉举报，并将处理结果答复投诉人、举报人；
（四）实行物业服务满意度测评制度。市、区住房和城乡建设主管部门应当定期开展物业服务人满意度调查和测评，将结果向社会公示并纳入物业服务信用档案。
-/

/-- 以半年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«吉林省».«四平市».«物业服务巡查»

/- 《安庆市住宅小区物业管理条例》
国家库镜像公布日 2024-01-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。
-/

namespace LocalLaw.«安徽省».«安庆市».«物业收支公示»

/- 原文 · 第二十三条（全文）
第二十三条　物业服务企业应当在物业管理区域内显著位置公开并及时更新下列事项：
（一）物业服务企业的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
（二）物业服务内容和标准、收费标准和方式等；
（三）物业管理区域内车位、车库的出售和出租情况；
（四）电梯、消防等设施设备技术服务机构名称、资质、联系方式、维护方案和应急处置方案等；
（五）法律、法规规定应当公开的其他事项。
物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。业主对公示内容有异议的，物业服务企业应当及时答复，经核查确认有误的，应当及时纠正。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«安徽省».«安庆市».«物业收支公示»

/- 《宿州市非物质文化遗产保护规定》
国家库镜像公布日 2021-10-20，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
评估合格的市级、县级代表性传承人每年传习补助下限分别为三千元和二千元。
-/

namespace LocalLaw.«安徽省».«宿州市».«传习补助下限»

/- 原文 · 第六条（全文）
第六条　代表性项目保护单位、代表性传承人依照法律、法规规定享有权利、履行保护职责或者义务；未按照规定履行保护职责或者义务的，由文化和旅游部门责令改正，对拒不改正的依法取消其资格，并重新认定该项目保护单位、代表性传承人。
市、县（区）人民政府文化和旅游部门应当定期对代表性项目保护单位和代表性传承人履行保护职责或者义务情况进行评估，并向社会公开评估结果。
市级代表性传承人传承情况经评估合格的，由市人民政府每年给予不低于三千元的传习补助；县级代表性传承人传承情况经评估合格的，由县（区）人民政府每年给予不低于二千元的传习补助。传习补助的具体标准由市、县（区）人民政府确定，并适时调整。
-/

/-- 未评估合格时本项不返回法定下限。具体补助标准另定。 -/
def minimum (qualified municipal : Bool) : Option Nat :=
  if qualified then some (if municipal then 3000 else 2000) else none

def reaches (municipal : Bool) (yuan : Nat) : Prop :=
  ∃ n, minimum true municipal = some n ∧ n ≤ yuan

theorem level_difference (yuan : Nat) :
    (reaches false yuan ∧ ¬ reaches true yuan) ↔ 2000 ≤ yuan ∧ yuan ≤ 2999 := by
  simp [reaches, minimum]
  omega

example : minimum false true = none := by decide
example : minimum true false = some 2000 := by decide
example : minimum true true = some 3000 := by decide

end LocalLaw.«安徽省».«宿州市».«传习补助下限»

/- 《滁州市住宅小区物业管理条例》
国家库镜像公布日 2024-06-20，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
物业服务人对第一款第四项至第六项所列信息每年至少公示一次，公示期不得少于 30 天。
-/

namespace LocalLaw.«安徽省».«滁州市».«年度公示期限»

/- 原文 · 第二十一条（全文）
第二十一条　物业服务人应当在物业管理区域内显著位置公开下列信息：
（一）物业服务人的营业执照、服务咨询投诉电话，项目负责人基本信息、联系方式；
（二）物业服务内容和标准，收费项目、标准和方式；
（三）电梯、消防、二次供水、监控安防等专业设施设备日常维修保养单位的名称、资质、联系方式、维修保养记录和应急处置措施等；
（四）公共能耗总量、明细及分摊费用情况；
（五）物业共用部位、共用设施设备、公共车位、共用车库经营所得收益和支出情况；
（六）专项维修资金使用情况；
（七）法律、法规规定和物业服务合同约定应当公示的其他信息。
前款第一项至第三项应当常年公示并及时更新；第四项至第六项应当每年至少公示一次，公示期不得少于三十天。业主对公示内容有异议的，物业服务人应当予以答复。
-/

/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (30 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 30 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 29) = false := by decide
example : meetsRequirement (some 30) = true := by decide

end LocalLaw.«安徽省».«滁州市».«年度公示期限»

/- 《阜阳市城镇燃气管理条例》
国家库镜像公布日 2020-11-02，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
管道燃气经营企业对燃气用户设施每年至少检查两次。
-/

namespace LocalLaw.«安徽省».«阜阳市».«用户设施检查»

/- 原文 · 第十九条（全文）
第十九条　管道燃气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）按照燃气发展规划和燃气用户需求，制定并实施中长期发展规划和年度经营计划；
（二）履行普遍服务的义务，向社会公布管道燃气安装、改装条件；
（三）对燃气用户设施每年至少检查两次，发现安全隐患的，应当及时处理；发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向燃气管理、应急管理等有关部门报告；
（四）因施工、检修等原因确需对用户进行降压或者暂停供气的，应当提前四十八小时通知燃气用户并公告；因突发事故降压或者暂停供气的，应当及时采取紧急措施，通知燃气用户并报告燃气管理部门。引起停止供气的原因消除后，应当尽快恢复供气，恢复供气前应当及时通知燃气用户，恢复供气应当在八时至二十时之间进行。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 2 ≤ count

def shortfall (count : Nat) : Nat := 2 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 2 := by decide
example : ¬ meetsMinimum 1 := by unfold meetsMinimum; decide
example : meetsMinimum 2 := by unfold meetsMinimum; decide
example : shortfall 3 = 0 := by decide

end LocalLaw.«安徽省».«阜阳市».«用户设施检查»

/- 《济宁市古树名木保护条例》
国家库镜像公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
古树名木主管部门每年至少组织一次古树名木检查。
-/

namespace LocalLaw.«山东省».«济宁市».«古树名木检查»

/- 原文 · 第十六条（全文）
第十六条　古树名木主管部门应当加强对古树名木养护技术规范的宣传和培训，指导养护人按照养护技术规范对古树名木进行养护，无偿提供技术服务。
古树名木主管部门应当加强对日常养护工作的巡查和监督检查，实行定期监测，组织对古树名木的专业养护和管理，对古树名木每年至少组织一次检查，发现病虫害或者其他生长异常情况时，应当及时救治和复壮。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«山东省».«济宁市».«古树名木检查»

/- 《吕梁市住宅物业管理条例》
国家库镜像公布日 2024-11-27，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
物业服务人对第一款第四项、第五项所列信息每年至少公示一次，公示期不得少于 60 天。
-/

namespace LocalLaw.«山西省».«吕梁市».«年度公示期限»

/- 原文 · 第三十八条（全文）
第三十八条　物业服务人应当在物业服务区域的显著位置公示下列信息：
（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
（四）由物业服务人经营、管理的物业共有部分、共用设施设备的经营与收益情况；
（五）住宅专项维修资金的使用情况；
（六）其他依照法律、法规和物业服务合同、管理规约应当公布的信息。
前款第一项至第三项信息应当长期公示并及时更新；第四项、第五项信息应当每年至少公示一次，公示时间不得少于六十日。
-/

/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (60 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 60 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 59) = false := by decide
example : meetsRequirement (some 60) = true := by decide

end LocalLaw.«山西省».«吕梁市».«年度公示期限»

/- 《深圳市停车场规划建设和机动车停放管理条例》
国家库镜像公布日 2019-08-22，施行日 2019-08-22
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
市公安交管部门对临时停放路段每年至少评估一次。
-/

namespace LocalLaw.«广东省».«深圳市».«临时停放路段评估»

/- 原文 · 第三十条（全文）
第三十条　市公安交管部门应当根据道路临时停放方案，设置机动车道路临时停放路段。
为保障道路机动车正常行驶，市公安交管部门应当对临时停放路段每年至少评估一次，并根据道路交通状况、周边停车场增设情况，减少已有的道路临时停车位或者提出增加道路临时停车位的建议。
道路临时停放路段在交通繁忙时应当禁止停放机动车。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«广东省».«深圳市».«临时停放路段评估»

/-
《宜春市城区农贸市场管理条例》
制定机关：宜春市人民代表大会常务委员会
版本：2022年10月28日通过，2022年11月25日江西省人大常委会批准，2022年12月7日公布，2023年1月1日施行
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
-/

namespace LocalLaw.«江西省».«宜春市».«农贸市场管理»

/- 原文 · 第九条 · 第（三）项（节录）
第九条（节录）
（三）按照步行十五分钟便民生活圈、服务半径一千至一千五百米的标准规划建设，新建农贸市场经营面积不少于一千平方米。
-/

/- 只核对本项中的经营面积门槛。用有理数记录平方米，可表示不足整平方米的面积。
步行生活圈、服务半径及其他选址条件另行核对。 -/
def MeetsOperatingAreaRequirement (isNew : Bool) (squareMetres : Rat) : Prop :=
  isNew = true → 1000 ≤ squareMetres

theorem new_market_meets_area_requirement (squareMetres : Rat) :
    MeetsOperatingAreaRequirement true squareMetres ↔ 1000 ≤ squareMetres := by
  simp [MeetsOperatingAreaRequirement]

example : MeetsOperatingAreaRequirement true 1000 := by
  rw [new_market_meets_area_requirement]
  decide
example : ¬ MeetsOperatingAreaRequirement true (1999 / 2) := by
  rw [new_market_meets_area_requirement]
  decide +kernel
example : MeetsOperatingAreaRequirement false (1999 / 2) := by
  simp [MeetsOperatingAreaRequirement]

end LocalLaw.«江西省».«宜春市».«农贸市场管理»

/-
《新余市颐养之家条例》
制定机关：新余市人民代表大会常务委员会
版本：2021年5月7日通过，2021年6月2日江西省人大常委会批准，2021年6月15日公布，2021年7月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
-/

namespace LocalLaw.«江西省».«新余市».«颐养之家»

/- 原文 · 第十二条 · 第二句（节录）
第十二条（节录）
没有配置电梯的，所在楼层不能高于二层。
-/

/- 输入是设施所在的楼层编号。这里只核对未配置电梯时的楼层上限，
条文第一句的出入、活动、通风、采光和消防安全条件仍需另行审查。 -/
def MeetsFloorRequirement (hasElevator : Bool) (floor : Int) : Prop :=
  hasElevator = false → floor ≤ 2

theorem without_elevator_meets_floor_requirement (floor : Int) :
    MeetsFloorRequirement false floor ↔ floor ≤ 2 := by
  simp [MeetsFloorRequirement]

example : MeetsFloorRequirement false 2 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : ¬ MeetsFloorRequirement false 3 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : MeetsFloorRequirement true 3 := by simp [MeetsFloorRequirement]

end LocalLaw.«江西省».«新余市».«颐养之家»

/-
《“景德镇制”陶瓷保护条例》
制定机关：景德镇市人民代表大会常务委员会
版本：2023年11月23日通过，2024年3月26日江西省人大常委会批准，2024年4月3日公布，2024年5月1日施行
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇制陶瓷保护»

/- 原文 · 第十五条 · 第三款（节录）
第十五条（节录）
陶瓷生产主体申请使用“景德镇制”地理标志证明商标的，应当同时申请使用“景德镇制”陶瓷专用标识。
-/

/- 假定申请人为本条例所涉陶瓷生产主体。记录同一次提交是否包含两项使用申请。
只核对是否同时申请，申请资格、手续及许可结果另行审查。 -/
structure Filing where
  requestsCertificationMark : Bool
  requestsSpecialLabel : Bool

def MeetsConcurrentApplicationRequirement (filing : Filing) : Prop :=
  filing.requestsCertificationMark = true → filing.requestsSpecialLabel = true

theorem trademark_application_requires_concurrent_label_application
    (filing : Filing) (h : filing.requestsCertificationMark = true) :
    MeetsConcurrentApplicationRequirement filing ↔ filing.requestsSpecialLabel = true := by
  simp [MeetsConcurrentApplicationRequirement, h]

example : MeetsConcurrentApplicationRequirement ⟨true, true⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : ¬ MeetsConcurrentApplicationRequirement ⟨true, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : MeetsConcurrentApplicationRequirement ⟨false, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]

end LocalLaw.«江西省».«景德镇市».«景德镇制陶瓷保护»

/-
《三门峡市古树名木保护条例》 · 2025-12-25公布，自2026-03-01施行
制定机关　三门峡市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市古树名木保护条例»

/- 原文 · 第九条（全文）
第九条　对古树按照下列标准实行分级保护：
（一）树龄五百年以上的，实行一级保护；
（二）树龄三百年以上不满五百年的，实行二级保护；
（三）树龄一百年以上不满三百年的，实行三级保护。
对名木均实行一级保护，不受树龄限制。
-/

inductive ProtectionLevel where
  | first
  | second
  | third
  deriving DecidableEq

-- 适用于已认定的名木，以及评定树龄等级的非名木树木。
-- excludedForestTree 表示属于第三条所排除的人工培育、以生产木材为主要目的的
-- 商品林中的树木；该排除条件仅用于判断古树，不用于判断名木。
def protectionLevel (age : Nat) (notable excludedForestTree : Bool) :
    Option ProtectionLevel :=
  if notable then some .first
  else if excludedForestTree then none
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem notableTreeAlwaysFirstLevel (age : Nat) (excludedForestTree : Bool) :
    protectionLevel age true excludedForestTree = some .first := by
  simp [protectionLevel]

example : protectionLevel 99 false false = none := by decide
example : protectionLevel 100 false false = some .third := by decide
example : protectionLevel 299 false false = some .third := by decide
example : protectionLevel 300 false false = some .second := by decide
example : protectionLevel 499 false false = some .second := by decide
example : protectionLevel 500 false false = some .first := by decide
example : protectionLevel 500 false true = none := by decide
example : protectionLevel 25 true false = some .first := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市古树名木保护条例»

/-
《开封市中小学校幼儿园规划建设条例》 · 2019-10-28公布，自2020-01-01施行
制定机关　开封市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
-/

namespace LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例»

/- 原文 · 第二十六条（全文）
第二十六条　配建中小学校、幼儿园应当与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用。分期建设的住宅建设项目，配建中小学校、幼儿园应当与首期住宅建设项目同步设计、同步施工、同步验收、同步交付使用。
-/

-- 已确定条例适用且项目须配建。布尔值表示对应审批或建设环节是否同步。
structure Alignment where
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def aligned (phase : Alignment) : Prop :=
  phase.design = true ∧ phase.construction = true ∧
    phase.acceptance = true ∧ phase.delivery = true

-- wholeOrFirst 在分期项目中取首期，在其余项目中取住宅建设项目整体。
def meetsSyncRule (approvalsTogether : Bool) (wholeOrFirst : Alignment) : Prop :=
  approvalsTogether = true ∧ aligned wholeOrFirst

theorem laterPhaseCannotReplaceFirst (approvalsTogether : Bool)
    (first later : Alignment) (h : ¬ aligned first) (_ : aligned later) :
    ¬ meetsSyncRule approvalsTogether first :=
  fun compliant => h compliant.2

example : meetsSyncRule true ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule, aligned]

example : ¬ meetsSyncRule false ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule]

example : ¬ meetsSyncRule true ⟨true, true, true, false⟩ := by
  apply laterPhaseCannotReplaceFirst true _ ⟨true, true, true, true⟩ <;>
    simp [aligned]

end LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例»

/-
《许昌市政务服务条例》 · 2025-10-20公布，自2026-01-01施行
制定机关　许昌市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市政务服务条例»

/- 原文 · 第三十一条（全文）
第三十一条　除法律、法规另有规定外，政务服务部门办理政务服务事项不得收取任何费用。依法需要收取费用的，政务服务部门应当公开收费依据和标准，提供现金、银行卡、电子支付等多元化支付方式，并出具合法收费凭证。
-/

-- 对适用本条的政务服务，charge 表示实际收费。
-- 其余命题分别表示法律或法规规定需要收费、收费依据和标准均已公开、
-- 已提供多元支付方式、已出具合法收费凭证。
def meetsFeeRule (charge legalBasis published multiplePayments lawfulReceipt : Prop) : Prop :=
  charge → legalBasis ∧ published ∧ multiplePayments ∧ lawfulReceipt

theorem chargeRequiresLegalBasis
    {charge legalBasis published multiplePayments lawfulReceipt : Prop}
    (compliant : meetsFeeRule charge legalBasis published multiplePayments lawfulReceipt)
    (charged : charge) : legalBasis :=
  (compliant charged).1

example : meetsFeeRule False False False False False := by simp [meetsFeeRule]
example : meetsFeeRule True True True True True := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True True True True False := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True False True True True :=
  fun compliant => chargeRequiresLegalBasis compliant True.intro

end LocalLaw.«河南省».«许昌市».«许昌市政务服务条例»

/-
《荆州市中心城区机动车停车条例》 · 2021年10月27日荆州市人大常委会通过，2021年11月26日湖北省人大常委会批准，2022年1月1日公布，2022年3月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
-/

/- 原文 · 第二十五条
第二十五条　有下列情形之一的，应当免收机动车停车服务费：
（一）停车时间不足三十分钟的车辆；
（二）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
（三）在市人民政府批准的免费时段和场所停放的车辆；
（四）根据有关法律、法规规定，应当免收停车服务费的车辆。
-/

namespace LocalLaw.«湖北省».«荆州市».«机动车停车»

/- 假定停车位于中心城区且属于本条例适用范围。时长按秒比较，
   避免将不足三十分钟与恰满三十分钟混同。其余免收事由由事实输入给出。 -/
def mustWaiveFee (durationSeconds : Nat) (qualifyingVehicleOnDuty
    governmentApprovedFreeTimeAndPlace otherwiseExemptByLaw : Bool) : Bool :=
  decide (durationSeconds < 30 * 60) || qualifyingVehicleOnDuty ||
    governmentApprovedFreeTimeAndPlace || otherwiseExemptByLaw

theorem exemptionWithoutOtherGrounds (durationSeconds : Nat) :
    mustWaiveFee durationSeconds false false false = true ↔
      durationSeconds < 30 * 60 := by
  simp [mustWaiveFee]

example : mustWaiveFee 1799 false false false = true := by decide
example : mustWaiveFee 1800 false false false = false := by decide
example : mustWaiveFee 1800 true false false = true := by decide

end LocalLaw.«湖北省».«荆州市».«机动车停车»

/-
《襄阳市非物质文化遗产保护条例》 · 2021年10月21日襄阳市人大常委会通过，2021年11月26日湖北省人大常委会批准，2021年12月20日公布，2022年5月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
-/

/- 原文 · 第九条
第九条　对列入国家、省、市、县级非物质文化遗产代表性项目名录的项目，制定并落实项目保护专项规划，实行分级保护：
（一）对国家级、省级非物质文化遗产代表性项目实行重点保护，设立专题展示场所或者博物馆，为代表性传承人设立工作室，并对其授徒传艺给予补贴。
（二）对市级、县级非物质文化遗产代表性项目，设立综合性或专题类展示场馆，为代表性传承人开展传承、展示活动提供便利条件。
-/

namespace LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»

/- 输入为已经列入代表性项目名录的项目级别。展示场所、博物馆与场馆
   分别按条文第（一）项和第（二）项的要求表示。 -/
inductive Level where
  | national | provincial | municipal | county

structure Measures where
  formulateAndImplementProjectPlan : Bool
  provideSpecialVenueOrMuseum : Bool
  establishStudio : Bool
  subsidizeApprenticeTraining : Bool
  provideGeneralOrSpecialVenue : Bool
  facilitateTransmissionAndDisplay : Bool

def requiredMeasures : Level → Measures
  | .national | .provincial => ⟨true, true, true, true, false, false⟩
  | .municipal | .county => ⟨true, false, false, false, true, true⟩

theorem protectionByLevel (level : Level) :
    (requiredMeasures level).formulateAndImplementProjectPlan = true ∧
      (match level with
      | .national | .provincial =>
        (requiredMeasures level).provideSpecialVenueOrMuseum = true ∧
        (requiredMeasures level).establishStudio = true ∧
        (requiredMeasures level).subsidizeApprenticeTraining = true
      | .municipal | .county =>
        (requiredMeasures level).provideGeneralOrSpecialVenue = true ∧
        (requiredMeasures level).facilitateTransmissionAndDisplay = true) := by
  cases level <;> decide

example : (requiredMeasures .provincial).establishStudio = true := by decide
example : (requiredMeasures .municipal).establishStudio = false := by decide
example : (requiredMeasures .county).facilitateTransmissionAndDisplay = true := by decide

end LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»

/-
《黄石市养犬管理条例》 · 2022年10月26日黄石市人大常委会通过，2022年11月25日湖北省人大常委会批准，2022年12月28日公布，2023年3月1日施行
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
-/

/- 原文 · 第二十一条（节选）
第二十一条　携犬出户，应当遵守下列规定：
（一）由完全民事行为能力人牵领，为犬只佩戴犬只识别牌，束长度不超过1.5米的犬链（绳）；遇到行人、车辆，提前收紧犬链（绳），主动避让；
-/

namespace LocalLaw.«湖北省».«黄石市».«养犬管理»

/- 假定属于条例适用范围的一般携犬出户。以毫米表示犬链（绳）长度，
   输入为实际使用的犬链（绳）。本模型只检验第二十一条第一款第（一）项。 -/
def meetsFirstItem (lengthMillimeters : Nat)
    (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) : Bool :=
  handlerHasFullCivilCapacity && wearingTag && decide (lengthMillimeters ≤ 1500) &&
    meetsEncounterDuties

/- meetsEncounterDuties 表示未遇行人、车辆，或已提前收紧犬链（绳）并主动避让。 -/
theorem leashAtLimit (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) :
    meetsFirstItem 1500 handlerHasFullCivilCapacity wearingTag meetsEncounterDuties =
      (handlerHasFullCivilCapacity && wearingTag && meetsEncounterDuties) := by
  simp [meetsFirstItem]

example : meetsFirstItem 1501 true true true = false := by decide
example : meetsFirstItem 1500 true true true = true := by decide
example : meetsFirstItem 1500 true true false = false := by decide

end LocalLaw.«湖北省».«黄石市».«养犬管理»

/-
《岳阳市养犬管理条例》 · 2024-09-30公布，自2024-12-01施行
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市养犬管理条例»

/- 原文 · 节选
第九条　重点管理区内的养犬人携犬只外出时，应当遵守下列规定：
（三）不得携犬只乘坐大型公共交通工具，乘坐出租类汽车等小型公共交通工具时，应当经驾驶人、同乘人员同意；
-/

-- 前提是该犬只及携犬活动适用本项。此处只判断本项的乘车约束。
inductive Transit where
  | largePublic
  | smallPublic

def meetsTransitRule (vehicle : Transit) (driverConsents allOtherPassengersConsent : Bool) :
    Prop :=
  match vehicle with
  | .largePublic => False
  | .smallPublic => driverConsents = true ∧ allOtherPassengersConsent = true

theorem smallTransitRequiresConsent (driverConsents allOtherPassengersConsent : Bool) :
    meetsTransitRule .smallPublic driverConsents allOtherPassengersConsent ↔
      driverConsents = true ∧ allOtherPassengersConsent = true := by
  rfl

example : meetsTransitRule .smallPublic true true := ⟨rfl, rfl⟩
example : ¬ meetsTransitRule .smallPublic true false := by
  simp [meetsTransitRule]
example : ¬ meetsTransitRule .largePublic true true := by
  simp [meetsTransitRule]

end LocalLaw.«湖南省».«岳阳市».«岳阳市养犬管理条例»

/-
《株洲市城市养犬管理条例》 · 2020-12-08公布，自2021-05-01施行
https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市城市养犬管理条例»

/- 原文 · 节选
第七条 养犬人或者犬只管理人携犬出户后应当遵守下列规范：
（一）用两米以下的犬绳牵领犬只。不得以犬只不咬人等为由放任犬只近距离接触他人。在楼道、电梯以及其他拥挤场合收紧犬绳贴身携犬或者怀抱犬只。
-/

-- 按毫米计量。仅形式化第一项的犬绳长度要求，“以下”含本数。
def meetsLeashLength (lengthMm : Nat) : Prop := lengthMm ≤ 2000

theorem leashOverLimit (lengthMm : Nat) (h : 2000 < lengthMm) :
    ¬ meetsLeashLength lengthMm := by
  exact Nat.not_le_of_gt h

example : meetsLeashLength 1999 := by
  unfold meetsLeashLength
  decide
example : meetsLeashLength 2000 := by
  unfold meetsLeashLength
  decide
example : ¬ meetsLeashLength 2001 := by
  exact leashOverLimit 2001 (by decide)

end LocalLaw.«湖南省».«株洲市».«株洲市城市养犬管理条例»

/-
《衡阳市养犬管理若干规定》 · 2026-06-25公布，自2026-11-01施行
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市养犬管理若干规定»

/- 原文 · 节选
第五条　重点管理区实行养犬登记制度。重点管理区内居民养犬，每户限养一只。本规定施行前已经依法办理登记，超过限养数量的犬只，可以继续饲养。
-/

-- 在重点管理区内，仅判断拟继续饲养犬只的数量限制。
-- isExcess 表示该犬只属于超额犬只，priorRegistration 表示施行前依法登记。
def mayKeepUnderLimit (isExcess priorRegistration : Bool) : Prop :=
  isExcess = false ∨ priorRegistration = true

theorem excessDogRequiresPriorRegistration (priorRegistration : Bool) :
    mayKeepUnderLimit true priorRegistration ↔ priorRegistration = true := by
  simp [mayKeepUnderLimit]

example : mayKeepUnderLimit false false := Or.inl rfl
example : mayKeepUnderLimit true true := Or.inr rfl
example : ¬ mayKeepUnderLimit true false := by
  simp [mayKeepUnderLimit]

end LocalLaw.«湖南省».«衡阳市».«衡阳市养犬管理若干规定»

/- 《甘肃省临夏回族自治州物业管理条例》
国家库镜像公布日 2025-04-10，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
利用业主共有部分产生的收入每年至少向业主公开一次。
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«共有收入公开»

/- 原文 · 第三十五条（全文）
第三十五条　建设单位或者物业服务人利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。业主所得收益应当主要用于补充专项维修资金，也可以按照业主大会的决定使用。
利用业主共有部分产生的收入，应当向业主公开，且每年不得少于一次。
任何单位和个人不得挪用、侵占利用业主共有部分产生的收入。利用业主共有部分产生的收入由建设单位或者物业服务人代管的，应当单独列账，接受业主、业主委员会的监督。由业主委员会自行管理的，应当接受业主、居（村）民委员会的监督。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«共有收入公开»

/-
《抚顺市噪声污染防治条例》 · 2024年12月13日公布，2025年3月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
-/

namespace LocalLaw.«辽宁省».«抚顺市».«噪声污染防治»

/- 原文 · 第二十二条（全条）
第二十二条　禁止在噪声敏感建筑物集中区域从事采用机械方式切割、加工金属、石材、木材等产生噪声严重干扰他人正常生活、工作和学习的经营活动。
-/

/- 输入已经认定为条文所列机械切割、加工的经营活动。
是否位于集中区域、噪声是否严重干扰他人，由事实认定提供。 -/
def prohibited (inSensitiveArea seriouslyDisruptiveNoise : Bool) : Bool :=
  inSensitiveArea && seriouslyDisruptiveNoise

theorem prohibition_iff (inSensitiveArea seriouslyDisruptiveNoise : Bool) :
    prohibited inSensitiveArea seriouslyDisruptiveNoise = true ↔
      inSensitiveArea = true ∧ seriouslyDisruptiveNoise = true := by
  cases inSensitiveArea <;> simp [prohibited]

example : prohibited true true = true := by decide
example : prohibited false true = false := by decide
example : prohibited true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«噪声污染防治»

/- 《朝阳市气象灾害防御条例》
国家库镜像公布日 2025-12-09，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
市、县（市）区人民政府、有关部门每年至少组织一次有针对性的气象灾害隐患专项排查。
-/

namespace LocalLaw.«辽宁省».«朝阳市».«气象灾害专项排查»

/- 原文 · 第十四条（全文）
第十四条　本市建立气象灾害隐患定期排查制度。
市、县（市）区人民政府、有关部门应当结合本行政区域的气象灾害种类和特点，每年至少组织开展一次有针对性的气象灾害隐患专项排查，并采取科学有效措施进行隐患治理，避免和减轻气象灾害的影响。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«辽宁省».«朝阳市».«气象灾害专项排查»

/- 《辽阳市学前教育条例》
国家库镜像公布日 2019-05-15，施行日 2019-05-15
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
幼儿园教职工每年至少进行一次健康检查。
-/

namespace LocalLaw.«辽宁省».«辽阳市».«教职工年度健康检查»

/- 原文 · 第十七条（全文）
第十七条　幼儿园应当按照幼儿园教职工配备标准配备保育教育人员。
幼儿园教职工应当具备国家和省、市规定的任职条件或者取得相应的职业资格。
幼儿园教职工应当经具备资质的医疗卫生机构健康检查，取得健康合格证后，方可上岗。
幼儿园教职工每年应当至少进行一次健康检查。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«辽宁省».«辽阳市».«教职工年度健康检查»

/- 《铁岭市物业管理条例》
国家库镜像公布日 2024-06-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
业主委员会每年至少召开一次会议，不涉及提议触发的另行开会要求。
-/

namespace LocalLaw.«辽宁省».«铁岭市».«业主委员会会议»

/- 原文 · 第三十八条（全文）
第三十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
业主委员会委员不能委托代理人参加会议。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«辽宁省».«铁岭市».«业主委员会会议»

/-
《锦州市电动自行车管理条例》 · 2024年第二次修正，2024年10月29日公布，2025年2月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
-/

namespace LocalLaw.«辽宁省».«锦州市».«电动自行车管理»

/- 原文 · 第十八条（全条）
第十八条　违反本条例第十二条第二项规定，在道路上行驶的电动自行车的驾驶人、乘车人不规范佩戴安全头盔的，由公安机关交通管理部门责令改正，给予教育；拒不改正的，处二十元罚款。
违反第十二条第九项规定，在道路上驾驶电动自行车以手持方式使用电话的，由公安机关交通管理部门处三十元罚款。
-/

/- 对象为电动自行车驾驶人或乘车人。这里只判断第一款的处理分支。 -/
inductive HelmetOutcome where
  | noHelmetMeasure
  | correctionAndEducation
  | fine (yuan : Nat)
  deriving DecidableEq

def helmetOutcome (onRoad properlyWorn refusedCorrection : Bool) : HelmetOutcome :=
  if onRoad && !properlyWorn then
    if refusedCorrection then .fine 20 else .correctionAndEducation
  else
    .noHelmetMeasure

theorem fine_twenty_iff (onRoad properlyWorn refusedCorrection : Bool) :
    helmetOutcome onRoad properlyWorn refusedCorrection = .fine 20 ↔
      onRoad = true ∧ properlyWorn = false ∧ refusedCorrection = true := by
  cases onRoad <;> cases properlyWorn <;> cases refusedCorrection <;> decide

example : helmetOutcome true false false = .correctionAndEducation := by decide
example : helmetOutcome true false true = .fine 20 := by decide
example : helmetOutcome true true false = .noHelmetMeasure := by decide
example : helmetOutcome false false true = .noHelmetMeasure := by decide

end LocalLaw.«辽宁省».«锦州市».«电动自行车管理»

/-
《鞍山市城市供热条例》 · 2024年5月20日公布，2024年7月1日施行
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
-/

namespace LocalLaw.«辽宁省».«鞍山市».«城市供热»

/- 原文 · 第十二条（全条）
第十二条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）昼夜温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。
非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
-/

/- 只考察住宅的卧室和起居室。室温以十分之一摄氏度为单位。
单次读数达到最低温度并不能证明昼夜达标。 -/
def belowMinimum (heatingSeason forceMajeure userCause : Bool) (temperature : Int) : Prop :=
  heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ ¬ (180 ≤ temperature)

theorem below_minimum_iff (heatingSeason forceMajeure userCause : Bool) (temperature : Int) :
    belowMinimum heatingSeason forceMajeure userCause temperature ↔
      heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ temperature < 180 := by
  simp [belowMinimum]

example : belowMinimum true false false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false false 180 := by simp [belowMinimum]
example : ¬ belowMinimum true true false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false true 179 := by simp [belowMinimum]
example : ¬ belowMinimum false false false 179 := by simp [belowMinimum]

end LocalLaw.«辽宁省».«鞍山市».«城市供热»

/- 《海东市爱国卫生工作条例》
国家库镜像公布日 2023-10-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
本条所列组织每月至少开展一次周末卫生活动。
-/

namespace LocalLaw.«青海省».«海东市».«周末卫生活动»

/- 原文 · 第十五条（全文）
第十五条　本市行政区域内的机关、团体、驻军部队、学校、企事业单位和其他组织每月至少开展一次周末卫生活动。
-/

/-- 以一个自然月为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«青海省».«海东市».«周末卫生活动»

/- 《七台河市文明行为促进条例》
国家库镜像公布日 2020-12-29，施行日 2021-03-05
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
全市各类学校每年至少开展一次条文所列主题教育活动。
-/

namespace LocalLaw.«黑龙江省».«七台河市».«学校主题教育»

/- 原文 · 第十条（全文）
第十条　全市各类学校每年至少开展一次"抗联精神、矿工精神、冠军精神"主题教育活动。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«七台河市».«学校主题教育»

/- 《佳木斯市城市机动车停车条例》
国家库镜像公布日 2024-11-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
公安机关交通管理部门和城市管理综合执法部门每年至少开展一次道路停车泊位评估。
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«道路停车泊位评估»

/- 原文 · 第十九条（全文）
第十九条　道路停车泊位位置和数量的设置规划应当由公安机关交通管理部门和城市管理综合执法部门依照各自管理权限，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，依法履行相关法定程序后公布实施。
公安机关交通管理部门和城市管理综合执法部门应当对道路停车泊位每年开展至少一次的评估工作，根据道路交通条件和道路停车需求变化等情况及时对道路停车泊位进行调整，并向社会公示。
有下列情形之一的，应当撤除或者调整道路停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人正常通行的；
（二）道路周边的公共停车场已能满足机动车停车需要的；
（三）道路状态发生变化不适合停放车辆的；
（四）应当撤除或者调整道路停车泊位的其他情形。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«道路停车泊位评估»

/- 《绥化市机动车停车管理条例》
国家库镜像公布日 2023-11-15，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
依法取得居民住宅小区规划外停车位经营管理资格的人每年至少向业主大会、业主委员会报告一次。
-/

namespace LocalLaw.«黑龙江省».«绥化市».«停车经营报告»

/- 原文 · 第十六条（全文）
第十六条　居民住宅小区内，在不影响消防安全、道路通行的前提下，依照《中华人民共和国民法典》第二百七十八条规定，经业主大会同意后，可以在业主共有的道路或者其他场地上施划停车位，供业主有偿或者无偿使用。收取费用的，计费方式、收费标准、收益分配和管理等事项由业主大会决定。利用业主共有部分产生的停车服务收入，在扣除合理成本后，属于业主共有。
依法取得居民住宅小区规划外停车位经营管理资格的人应当以合理的方式向业主公开停车位经营、收益以及收益分配等情况，且每年不少于一次向业主大会、业主委员会报告，并及时答复业主提出的询问。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«绥化市».«停车经营报告»

/-!
《丽江市旅游条例》 · 2021年12月28日通过，2022年1月17日云南省人大常委会批准，2022年1月25日公布
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3

第24条　旅行社组织、接待旅游者不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排自愿购物。

适用于旅行社组织、接待旅游者。是否协商一致、由旅游者提出要求、影响其他旅游者行程，均由外部核定。
-/

namespace LocalLaw.«云南省».«丽江市».«旅游»

/- 原文 · 第二十四条（全文）
第二十四条
旅行社组织、接待旅游者，不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排旅游者自愿购物。
-/
def compliesWithVenueRule (designatesSpecificVenue : Bool) : Prop :=
  designatesSpecificVenue = false

def mayArrangeVoluntaryShopping (agreed requested affectsOtherItineraries : Bool) : Prop :=
  (agreed = true ∨ requested = true) ∧ affectsOtherItineraries = false

theorem itinerary_impact_precludes_voluntary_shopping (agreed requested : Bool) :
    ¬ mayArrangeVoluntaryShopping agreed requested true := by
  intro permitted
  cases permitted.2

example : compliesWithVenueRule false := by unfold compliesWithVenueRule; decide
example : ¬ compliesWithVenueRule true := by unfold compliesWithVenueRule; decide
example : mayArrangeVoluntaryShopping true false false := by unfold mayArrangeVoluntaryShopping; decide
example : mayArrangeVoluntaryShopping false true false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false false false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false true true := by unfold mayArrangeVoluntaryShopping; decide

end LocalLaw.«云南省».«丽江市».«旅游»

/-
《昆明市学校食品安全管理条例》第二十九条首句中的留样时长（2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准）
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270
建模范围　学校食堂、供餐单位每餐次按品种留样，须在专用冷藏设备中存放至少 48 小时。
只比较同一餐次两个品种的留样时长。假设分别存放在符合要求的设备中，时间连续且以整数秒准确计量。
未检查品种是否齐全、容器、留样量、检验需要等其他条件，也不判断何时应当处置留样。
-/

namespace LocalLaw.«昆明市».«学校留样»

/- 原文 · 第二十九条（全条）
第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。
-/
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega

end LocalLaw.«昆明市».«学校留样»

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
按索引 2025-03-31 公布版本，2025-03-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«云南省».«曲靖市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入市人大常委会会议议程的地方性法规案，应当由法制工作委员会或者有关委员会通过多种形式征求市人民代表大会代表，各县（市、区）人民代表大会常务委员会，基层立法联系点，有关部门、组织和专家的意见。
法制工作委员会或者有关委员会应当通过曲靖人大网、市级主要媒体将地方性法规草案及起草、修改的说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于30日。征求意见的情况，由法制工作委员会或者有关委员会向主任会议报告后，向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«云南省».«曲靖市».«草案征求意见»

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«草案征求意见»

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«草案征求意见»

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
按索引 2024-06-06 公布版本，2024-06-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
地方性法规案在常务委员会第一次会议审议前，由市人民代表大会有关专门委员会或者常务委员会有关工作机构书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。在拟审议通过一个月前，由市人民代表大会法制委员会书面征求自治区人民代表大会常务委员会法制工作机构的意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«包头市».«草案征求意见»

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其修改的说明向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»

/-!
《呼和浩特市养犬管理规定》 · 2020年7月23日内蒙古自治区人大常委会批准修正
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2

第16条　重点养犬管理区内每户最多一只犬，且不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

以重点养犬管理区内的住户为对象。是否饲养了禁止品种由外部依据市公安机关公布的名录认定。
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»

/- 原文 · 第十六条（全文）
第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。
-/
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«草案征求意见»

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
按索引 2024-06-12 公布版本，2024-06-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«草案征求意见»

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
按索引 2024-06-06 公布版本，2024-06-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«草案征求意见»

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
按索引 2024-06-12 公布版本，2024-06-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«草案征求意见»

/-!
《吉林市电梯安全管理条例》 · 2025年11月18日通过，2026年3月24日吉林省人大常委会批准，2026年3月27日公布
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2

第12条　电梯及其部件应符合安全技术规范及相关标准，相关技术资料和文件应齐全。

模型适用于电梯销售单位销售的电梯和电梯部件。是否符合规范及标准、相关资料与文件是否齐全由外部核定。
-/

namespace LocalLaw.«吉林省».«吉林市».«电梯安全管理»

/- 原文 · 第十二条（全文）
第十二条　电梯销售单位销售的电梯和电梯部件，应当符合安全技术规范及相关标准的要求；其设计文件、产品质量合格证明、安装及使用维护保养说明等相关技术资料和文件应当齐全。
-/
def meetsSaleRequirements (safetyStandardsMet documentsComplete : Bool) : Prop :=
  safetyStandardsMet = true ∧ documentsComplete = true

theorem incomplete_documents_preclude_compliance (safetyStandardsMet : Bool) :
    ¬ meetsSaleRequirements safetyStandardsMet false := by
  intro meets
  cases meets.2

example : meetsSaleRequirements true true := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements true false := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements false true := by unfold meetsSaleRequirements; decide

end LocalLaw.«吉林省».«吉林市».«电梯安全管理»

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
按索引 2018-04-09 公布版本，2018-04-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«吉林省».«松原市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，并向社会通报征求意见情况，但是经主任会议决定不公布的除外。向社会征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«吉林省».«松原市».«草案征求意见»

/-!
《长春市公园条例》 · 2013年6月28日通过，2013年9月27日批准，2021年10月29日修正，2021年11月25日批准，国家库索引公布日2021年12月3日
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8

第32条　公园应当每日开放；因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前公示。

模型仅形式化闭园提前公示要求。闭园原因是否属于条文情形由外部核定，时长以整秒计。
-/

namespace LocalLaw.«吉林省».«长春市».«公园»

/- 原文 · 第三十二条（全文）
第三十二条　公园应当每日开放。因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前予以公示。
-/
def meetsNoticeRequirement (qualifyingClosure : Bool)
    (seconds : Nat) (noticeGivenInAdvance : Bool) : Prop :=
  (qualifyingClosure = true ∧ 86400 < seconds) → noticeGivenInAdvance = true

theorem long_closure_requires_advance_notice (seconds : Nat) (h : 86400 < seconds)
    (noticeGivenInAdvance : Bool)
    (meets : meetsNoticeRequirement true seconds noticeGivenInAdvance) :
    noticeGivenInAdvance = true :=
  meets ⟨rfl, h⟩

example : meetsNoticeRequirement true 86400 false := by unfold meetsNoticeRequirement; decide
example : ¬ meetsNoticeRequirement true 86401 false := by unfold meetsNoticeRequirement; decide
example : meetsNoticeRequirement true 86401 true := by unfold meetsNoticeRequirement; decide

end LocalLaw.«吉林省».«长春市».«公园»

/-!
《乐山市海绵城市建设管理条例》 · 2025年4月28日通过，2025年5月28日四川省人大常委会批准，2025年5月30日公布
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212

第16条　海绵城市建设内容纳入建设工程竣工验收范围，未验收或验收不合格的不得交付使用。工程竣工验收合格后，建设单位应向城市建设档案管理机构移交符合规定的档案资料。

验收状态由外部核定。档案移交义务以工程竣工验收合格为触发条件。
-/

namespace LocalLaw.«四川省».«乐山市».«海绵城市建设管理»

/- 原文 · 第十六条（全文）
第十六条　海绵城市建设内容纳入建设工程竣工验收范围，未经验收或者验收不合格的，不得交付使用。
建设单位应当在工程竣工验收合格后，向城市建设档案管理机构移交符合规定的海绵城市建设工程档案资料。
-/
inductive Acceptance where
  | pending
  | failed
  | passed
  deriving DecidableEq

def meetsArticleDeliveryCondition (includedInAcceptance : Bool) (result : Acceptance) : Prop :=
  includedInAcceptance = true ∧ result = .passed

def mustTransferArchives (completionAcceptance : Acceptance) : Prop :=
  completionAcceptance = .passed

theorem delivery_requires_inclusion_and_passed_acceptance (includedInAcceptance : Bool)
    (result : Acceptance) (h : meetsArticleDeliveryCondition includedInAcceptance result) :
    includedInAcceptance = true ∧ result = .passed := h

example : meetsArticleDeliveryCondition true .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition false .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .pending := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .failed := by unfold meetsArticleDeliveryCondition; decide
example : mustTransferArchives .passed := by unfold mustTransferArchives; decide
example : ¬ mustTransferArchives .pending := by unfold mustTransferArchives; decide

end LocalLaw.«四川省».«乐山市».«海绵城市建设管理»

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
按索引 2025-04-03 公布版本，2025-04-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«内江市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«内江市».«草案征求意见»

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
按索引 2017-06-16 公布版本，2017-06-16 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«草案征求意见»

/- 原文 · 第三十五条
第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作委员会应当将法规草案发送相关领域的人大代表、县市人民代表大会常务委员会以及有关部门、组织和专家征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«草案征求意见»

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
按索引 2025-04-07 公布版本，2025-04-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«南充市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«南充市».«草案征求意见»

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«宜宾市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«宜宾市».«草案征求意见»

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«巴中市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«巴中市».«草案征求意见»

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
按索引 2025-04-09 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«广安市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表和市人民政府、市监察委员会、市中级人民法院、市人民检察院、各县（市、区）人民代表大会常务委员会、有关部门、组织、基层立法联系点、专家等征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«广安市».«草案征求意见»

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
按索引 2025-04-22 公布版本，2025-04-22 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«德阳市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«德阳市».«草案征求意见»

/-
《成都市供水管理条例》第三十三条第三款第二句（2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
建模范围　在本款临时停水情形下，连续停水超过 24 小时，供水单位应采取应急供水措施保障基本生活用水。
立法资料 https://www.scspc.gov.cn/chengdu/202506/156351.html
假设两次均属第三款的临时停水。a、b 分别为两次连续停水的准确秒数，之间已实际恢复供水。
是否属于两次独立停水应另行核实。本例不处理单纯降压、其他应急依据，以及及时抢修、通知、报告义务。
-/

namespace LocalLaw.«成都市».«临时停水»

/- 原文 · 第三十三条（全条）
第三十三条　供水单位不得擅自停止供水。
因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。
-/
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega

end LocalLaw.«成都市».«临时停水»

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
按索引 2016-10-11 公布版本，2016-10-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«攀枝花市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«攀枝花市».«草案征求意见»

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
按索引 2025-04-04 公布版本，2025-04-04 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«泸州市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«泸州市».«草案征求意见»

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«草案征求意见»

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«绵阳市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据实际需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«绵阳市».«草案征求意见»

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«自贡市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«自贡市».«草案征求意见»

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
按索引 2025-04-08 公布版本，2025-04-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«资阳市».«草案征求意见»

/- 原文 · 第六十条
第六十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及起草、修改说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«资阳市».«草案征求意见»

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
按索引 2025-04-03 公布版本，2025-04-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«达州市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«达州市».«草案征求意见»

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
按索引 2024-08-05 公布版本，2024-08-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«遂宁市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«遂宁市».«草案征求意见»

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
按索引 2024-12-10 公布版本，2024-12-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«雅安市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«雅安市».«草案征求意见»

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
按索引 2026-08-06 公布版本，2026-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后将法规草案及有关起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«中卫市».«草案征求意见»

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
按索引 2025-08-05 公布版本，2025-08-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«草案征求意见»

/- 原文 · 第二十七条
第二十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«草案征求意见»

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
按索引 2017-04-01 公布版本，2017-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要，印发给常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
按索引 2025-06-03 公布版本，2025-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后向社会公布法规草案及其起草、修改的说明等，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«草案征求意见»

/-!
《银川市电梯使用安全条例》 · 2018年6月27日通过，2018年9月14日宁夏回族自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1

第24条　市场监督管理部门应在二十四小时内处理电梯使用安全投诉举报，并在四十八小时内告知处理结果。

以已受理的电梯使用安全投诉举报为对象，输入为自受理起至处理、告知结果分别经过的小时数。
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»

/- 原文 · 第二十四条（全文）
第二十四条  市场监督管理部门应当建立电梯使用安全投诉举报制度，公布投诉举报电话、信箱或者电子邮件地址，受理投诉举报，并在二十四小时内予以处理，在四十八小时内将处理结果告知投诉举报人。
-/
def meetsDeadlines (handlingHours noticeHours : Nat) : Prop :=
  handlingHours ≤ 24 ∧ noticeHours ≤ 48

theorem notice_at_deadline_iff (handlingHours : Nat) :
    meetsDeadlines handlingHours 48 ↔ handlingHours ≤ 24 := by
  simp [meetsDeadlines]

example : meetsDeadlines 24 48 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 24 49 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 25 48 := by unfold meetsDeadlines; decide

end LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»

/- 《亳州市住宅电梯安全管理条例》
国家库镜像公布日 2025-07-22，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
从接到电梯困人报告或者调度指令起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«安徽省».«亳州市».«电梯到场时间»

/- 原文 · 第九条（全文）
第九条　住宅电梯维护保养单位应当对其维护保养电梯的安全性能负责，遵守下列规定：
（一）按照法律法规和电梯安全技术规范规定的相关要求制定住宅电梯维护保养方案，实施住宅电梯维护保养，真实填写维护保养记录；
（二）进行现场作业时，持证作业人员不得少于一人，并采取必要的安全防护措施；
（三）发现住宅电梯存在安全隐患且不能当场排除的，应当及时告知电梯使用单位暂停使用电梯，并提出处理建议；发现严重事故隐患的，及时向市场监督管理部门报告；
（四）制定应急救援预案，应急救援电话保持二十四小时实时有效应答，接到电梯困人报告或者调度指令后，应当立即派出维护保养人员赶赴现场实施救援，除不可抗力外，城市建成区抵达时间不得超过三十分钟，其他区域不得超过一小时；
（五）法律、法规和安全技术规范规定的其他规定。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide

end LocalLaw.«安徽省».«亳州市».«电梯到场时间»

/-!
《合肥市全民健身场地设施条例》 · 2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14

第13条　公共全民健身场地设施重建、改建应依国家规定办理报批手续，配置标准、建筑面积等不得降低。

模型适用于公共全民健身场地设施的重建、改建。报批手续和配置标准由外部核定，
建筑面积以同一单位输入。模型覆盖条文列明的报批、配置标准和建筑面积。
-/

namespace LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/- 原文 · 第十三条（全文）
第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。
-/
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide

end LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/- 《宣城市电梯安全管理条例》
国家库镜像公布日 2025-12-10，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
从接到电梯困人故障或者事故通知起计，城市建成区的到场时限为三十分钟，其他区域一般不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。其他区域仅核对通常标准，特殊情形返回 none。
-/

namespace LocalLaw.«安徽省».«宣城市».«电梯到场时间»

/- 原文 · 第十五条（全文）
第十五条　电梯维护保养单位应当履行下列义务：
（一）按照安全技术规范以及电梯产品安装使用维护说明书的要求编制电梯维护保养方案；
（二）按照安全技术规范的要求，指派具有相应资格的人员定期对电梯进行维护保养，落实安全防护措施，保证作业安全；
（三）制定应急措施和救援预案，每半年至少针对本单位维保的不同类别（类型）电梯进行一次应急演练；
（四）定期组织对电梯维护保养人员进行安全教育和技能培训，培训记录存档备查；
（五）对电梯故障等情况及时详细记录；
（六）及时排除故障，暂时难以排除的，告知电梯使用单位在故障排除前停用电梯，将解决方案书面告知电梯使用单位；
（七）建立二十四小时应急救援制度，保证应急救援电话畅通，接到电梯困人故障或者事故通知后，维护保养人员应当立即赶赴现场实施救援，城市建成区抵达时间不超过三十分钟，其他区域一般不超过一小时；
（八）依托统一的电梯应急救援平台，将维护保养记录实时录入电梯安全信息化监管系统；
（九）法律法规和安全技术规范规定的其他义务。
电梯维护保养单位不得通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行、修理、维护保养、检验、检测。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide

end LocalLaw.«安徽省».«宣城市».«电梯到场时间»

/- 《淮北市电梯安全条例》
国家库镜像公布日 2018-12-07，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
从接到电梯困人故障报告或者事故通知起计，市区的到场时限为三十分钟，其他区域一般不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。其他区域仅核对通常标准，特殊情形返回 none。
-/

namespace LocalLaw.«安徽省».«淮北市».«电梯到场时间»

/- 原文 · 第四十四条（全文）
第四十四条　维护保养单位接到电梯困人故障报告或者事故通知后，维护保养人员应当及时抵达现场实施救援，市区抵达时间不超过三十分钟，其他地区一般不超过一小时。
现场救援完成后，维护保养单位应当对电梯进行检修，排除故障。
-/
/-- inner 表示位于条文所指的市区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide

end LocalLaw.«安徽省».«淮北市».«电梯到场时间»

/- 《淮南市电梯安全管理条例》
国家库镜像公布日 2022-08-09，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
从接到电梯困人故障报告起计，城区范围内的到场时限为三十分钟，其他区域一般不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。其他区域仅核对通常标准，特殊情形返回 none。
-/

namespace LocalLaw.«安徽省».«淮南市».«电梯到场时间»

/- 原文 · 第二十一条（全文）
第二十一条　除不可抗力外，维护保养单位接到电梯困人故障报告后，城区范围内不超过三十分钟，其他区域一般不超过一小时到达现场实施救援。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) (ordinary : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false true = some 1800 := by decide
example : deadline false false true = some 3600 := by decide
example : deadline true true true = none := by decide
example : deadline false false false = none := by decide

end LocalLaw.«安徽省».«淮南市».«电梯到场时间»

/-!
《芜湖市电梯安全管理条例》 · 2018年10月31日通过，2018年11月23日安徽省人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
对照文本 https://law.vlaws.cn/15443/

第22条到场救援时限　电梯维保单位接到乘客被困报告后，市区应在三十分钟内到达，其他区域应在一小时内到达。

输入为从接报到到场的时长，以秒计。市区归属由外部核定。
-/

namespace LocalLaw.«安徽省».«芜湖市».«电梯安全»

/- 原文 · 第二十二条（全文）
第二十二条  电梯维护保养单位应当建立二十四小时值班制度，接到乘客被困电梯报告后，应当在规定时间内到达现场实施救援。电梯位于市区的，应当在三十分钟内到达现场；电梯位于其他区域的，应当在一小时内到达现场。
-/
def arrivesOnTime (elapsedSeconds : Nat) (inUrbanArea : Bool) : Prop :=
  elapsedSeconds ≤ (if inUrbanArea then 1800 else 3600)

theorem between_deadlines_iff_outside_urban_area (elapsedSeconds : Nat) (inUrbanArea : Bool)
    (afterUrbanDeadline : 1800 < elapsedSeconds) (withinOutsideDeadline : elapsedSeconds ≤ 3600) :
    arrivesOnTime elapsedSeconds inUrbanArea ↔ inUrbanArea = false := by
  cases inUrbanArea <;> simp [arrivesOnTime, withinOutsideDeadline] <;> omega

example : arrivesOnTime 1800 true := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 1801 true := by unfold arrivesOnTime; decide
example : arrivesOnTime 3600 false := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 3601 false := by unfold arrivesOnTime; decide

end LocalLaw.«安徽省».«芜湖市».«电梯安全»

/-!
《蚌埠市电动自行车管理规定》 · 2023年8月31日通过，2023年9月22日安徽省人大常委会批准，2023年10月9日公布
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7

第14条　集中充电综合服务费应明码标价，设施用电依场所执行规定电价，物业服务企业或者其他管理人不得额外加价收取电费。

模型适用于电动自行车集中充电设施。电价执行情况及是否额外加价由外部核定。
模型覆盖明码标价、电价及加价禁令，第三款规定鼓励措施。
-/

namespace LocalLaw.«安徽省».«蚌埠市».«电动自行车管理»

/- 原文 · 第十四条（全文）
第十四条　电动自行车集中充电设施经营者收取充电综合服务费应当明码标价。
住宅小区内电动自行车集中充电设施用电，执行居民生活合表电价并实行峰谷分时电价；住宅小区以外电动自行车集中充电设施用电，按其所在场所执行相应分类电价。物业服务企业或者其他管理人不得额外向电动自行车集中充电设施经营者加价收取电费。
鼓励电动自行车集中充电设施经营者降低充电服务费，或者在充电综合服务费不变的情况下延长充电时间，引导居民使用集中充电设施。鼓励物业服务企业或者其他管理人不向电动自行车集中充电设施经营者收取管理费用或者少收管理费用。
-/
def meetsMandatoryChargingRequirements (inResidentialCommunity chargesServiceFee priceDisclosed
    residentialTariff timeOfUseTariff siteTariff managerAddsElectricityMarkup : Bool) : Prop :=
  (chargesServiceFee = true → priceDisclosed = true) ∧
    (if inResidentialCommunity then residentialTariff = true ∧ timeOfUseTariff = true
     else siteTariff = true) ∧
    managerAddsElectricityMarkup = false

theorem manager_electricity_markup_precludes_compliance (inResidentialCommunity chargesServiceFee
    priceDisclosed residentialTariff timeOfUseTariff siteTariff : Bool) :
    ¬ meetsMandatoryChargingRequirements inResidentialCommunity chargesServiceFee priceDisclosed
      residentialTariff timeOfUseTariff siteTariff true := by
  intro meets
  cases meets.2.2

example : meetsMandatoryChargingRequirements true true true true true false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements true true true true false false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : meetsMandatoryChargingRequirements false false false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true true false false true true := by
  unfold meetsMandatoryChargingRequirements
  decide

end LocalLaw.«安徽省».«蚌埠市».«电动自行车管理»

/- 《铜陵市住宅电梯安全管理条例》
国家库镜像公布日 2021-10-25，施行日 2021-10-25
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
从接到乘客被困电梯报告起计，城市建成区或枞阳县枞阳镇的到场时限为三十分钟。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。所列两区域以外不从该项推导到场期限。
-/

namespace LocalLaw.«安徽省».«铜陵市».«电梯到场时间»

/- 原文 · 第二十条（全文）
第二十条　维护保养单位应当遵守下列规定:
（一）应当建立区域住宅电梯救援网络，实现快速专业救援；
（二）维护保养现场作业人员应当至少有一人具有相应资格；
（三）对住宅电梯应当至少每十五日进行一次清洁、润滑、调整和检查，建立每部住宅电梯的维护保养记录，维护保养记录应当经住宅电梯使用单位安全管理人员签字确认，并归入电梯技术档案，档案至少保存四年；
（四）发现事故隐患的应当及时采取措施予以消除，难以消除的，应当及时书面通知住宅电梯使用单位暂停使用电梯；发现严重事故隐患的应当同时向特种设备安全监督管理部门报告；
（五）不得转包、分包或者变相转包、分包维护保养业务；
（六）接到乘客被困电梯报告后，电梯维护保养单位的作业人员应当迅速赶赴现场实施救援，城市建成区和枞阳县枞阳镇范围内抵达时间不得超过三十分钟；
（七）法律、法规、安全技术规范的其他规定。
-/
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def namedArea (builtUp zongyangTown : Bool) : Bool := builtUp || zongyangTown
example : namedArea false true = true ∧ namedArea false false = false := by decide

end LocalLaw.«安徽省».«铜陵市».«电梯到场时间»

/- 《马鞍山市电梯安全管理条例》
国家库镜像公布日 2023-04-12，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
从接到电梯困人报告起计，城区范围内的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。
-/

namespace LocalLaw.«安徽省».«马鞍山市».«电梯到场时间»

/- 原文 · 第二十八条（全文）
第二十八条　电梯维护保养单位接到电梯困人报告应当及时到达现场实施救援，城区范围内到达时间不得超过三十分钟，其他区域不得超过一小时。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«安徽省».«马鞍山市».«电梯到场时间»

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
按索引 2025-03-21 公布版本，2025-03-21 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«东营市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«东营市».«草案征求意见»

/- 《临沂市电梯安全条例》
国家库镜像公布日 2025-07-31，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
从接到电梯安全应急处置平台调度指令起计，城区范围内的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«山东省».«临沂市».«电梯到场时间»

/- 原文 · 第三十条（全文）
第三十条　电梯维护保养单位应当服从电梯安全应急处置平台的指挥调度。除不可抗力外，电梯维护保养单位接到电梯安全应急处置平台调度指令后，城区范围内应当在三十分钟内、其他区域在一小时内到达现场。
现场救援完成后，电梯维护保养单位应当及时向电梯安全应急处置平台报告救援情况。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide

end LocalLaw.«山东省».«临沂市».«电梯到场时间»

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
按索引 2024-11-25 公布版本，2024-11-25 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«威海市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«威海市».«草案征求意见»

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
按索引 2026-09-29 公布版本，2026-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«德州市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等通过德州人大官方网站等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«德州市».«草案征求意见»

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
按索引 2017-03-29 公布版本，2017-03-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«日照市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«日照市».«草案征求意见»

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
按索引 2026-05-28 公布版本，2026-05-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«枣庄市».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其起草、修改的说明等通过枣庄日报、枣庄市人大门户网站等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
征求意见可以采取实地调研，委托社情民意调查机构调查等多种形式进行。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«枣庄市».«草案征求意见»

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«泰安市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«泰安市».«草案征求意见»

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
按索引 2025-03-24 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«济南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«济南市».«草案征求意见»

/-!
《淄博市居家养老服务条例》 · 2024年12月20日通过，2025年1月18日山东省人大常委会批准，2025年1月21日公布
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f

第13条　区县人民政府应按镇、街道分别配置至少一处综合性养老服务设施，带动周边村（社区）居家养老服务发展。

输入列表逐项记录同一区县各镇、街道的综合性养老服务设施数量，每个镇、街道各对应一项。
模型覆盖逐单位配置的最低数量，设施资格及对周边村（社区）的带动作用由外部核定。
-/

namespace LocalLaw.«山东省».«淄博市».«居家养老服务»

/- 原文 · 第十三条（全文）
第十三条　区县人民政府应当以镇、街道为单位，至少配置一处综合性养老服务设施，辐射带动周边村（社区）居家养老服务发展。
-/
def meetsMinimumFacilityCoverage (unitFacilityCounts : List Nat) : Prop :=
  ∀ count ∈ unitFacilityCounts, 1 ≤ count

theorem unserved_unit_precludes_minimum_coverage (unitFacilityCounts : List Nat)
    (unserved : 0 ∈ unitFacilityCounts) : ¬ meetsMinimumFacilityCoverage unitFacilityCounts := by
  intro meets
  exact (by decide : ¬ (1 ≤ 0)) (meets 0 unserved)

example : meetsMinimumFacilityCoverage [1, 2] := by
  intro count member
  simp at member
  rcases member with rfl | rfl <;> decide

example : ¬ meetsMinimumFacilityCoverage [5, 0, 2] := by
  apply unserved_unit_precludes_minimum_coverage
  simp

end LocalLaw.«山东省».«淄博市».«居家养老服务»

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«滨州市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«滨州市».«草案征求意见»

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
按索引 2025-05-27 公布版本，2025-05-27 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«潍坊市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«潍坊市».«草案征求意见»

/-!
《烟台市停车管理条例》 · 2025年8月25日通过，2025年9月26日山东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
对照文本 https://renda.yantai.gov.cn/art/2025/10/9/art_106925_4771.html

第38条第一款第一句　实行政府定价或政府指导价的公共停车场应给予机动车至少三十分钟免费停放时长，交通场站停车场、停车楼、机械式立体停车场等场所除外。

模型适用于机动车在公共停车场停放的情形，免费时长以秒计。定价方式及场所是否适用例外由外部核定。
-/

namespace LocalLaw.«山东省».«烟台市».«停车管理»

/- 原文 · 第三十八条（全文）
第三十八条　除交通场站停车场、停车楼、机械式立体停车场等场所外，实行政府定价、政府指导价的公共停车场应当给予机动车不少于三十分钟的免费停放时长。鼓励实行市场调节价的公共停车场参照执行。
军车以及执行公务的警车、消防车、救护车、工程抢险车、市政服务车等实行免费停放。
-/
def meetsFreeParkingMinimum (freeSeconds : Nat) (regulatedPricing exemptSite : Bool) : Prop :=
  regulatedPricing = false ∨ exemptSite = true ∨ 1800 ≤ freeSeconds

theorem short_duration_iff_scope_exception (freeSeconds : Nat) (regulatedPricing exemptSite : Bool)
    (belowMinimum : freeSeconds < 1800) :
    meetsFreeParkingMinimum freeSeconds regulatedPricing exemptSite ↔
      regulatedPricing = false ∨ exemptSite = true := by
  simp [meetsFreeParkingMinimum, Nat.not_le_of_gt belowMinimum]

example : meetsFreeParkingMinimum 1800 true false := by unfold meetsFreeParkingMinimum; decide
example : ¬ meetsFreeParkingMinimum 1799 true false := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 true true := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 false false := by unfold meetsFreeParkingMinimum; decide

end LocalLaw.«山东省».«烟台市».«停车管理»

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
按索引 2017-03-30 公布版本，2017-03-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«聊城市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«聊城市».«草案征求意见»

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
按索引 2024-09-29 公布版本，2024-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«菏泽市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«菏泽市».«草案征求意见»

/-!
《青岛市全民健身条例》 · 2023年8月25日青岛市人大常委会通过，9月27日山东省人大常委会批准，2024年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d

仅核验新建居民住宅区的面积条件。人口以人计，两类面积均以平方厘米计。
将“或者”理解为满足任一项即可。其余配建标准、规划和工程同步要求须另行核实。
-/

namespace LocalLaw.«山东省».«青岛市».«全民健身»

/- 原文 · 第十四条（全文）
第十四条　新建、改建、扩建居民住宅区，应当按照有关居住区规划设计标准和公共服务设施配套标准，配建体育场地设施。其中，新建居民住宅区应当按照室内人均建筑面积不低于0.1平方米或者室外人均用地不低于0.3平方米的标准配建体育场地设施。
住宅项目土地使用权出让时，配建体育场地设施的建设规模和用地指标应当纳入规划条件，设施的建设标准应当纳入建设条件。自然资源和规划、住房城乡建设部门应当按照各自职责，对房地产开发企业落实规划条件和建设条件情况进行监督管理。
居民住宅区配建的体育场地设施应当与居民住宅区主体工程同步设计、同步施工、同步投入使用，不得侵占、挪用或者擅自改变用途；未与居民住宅区主体工程同步设计、同步施工的，自然资源和规划部门不予核发建设工程竣工规划核实认可文件。
-/
def meets (residents indoor outdoor : Nat) : Prop :=
  0 < residents ∧
    (1000 * residents ≤ indoor ∨ 3000 * residents ≤ outdoor)

theorem outdoor_iff (residents indoor outdoor : Nat) (h : 0 < residents)
    (shortfall : indoor < 1000 * residents) :
    meets residents indoor outdoor ↔ 3000 * residents ≤ outdoor := by
  unfold meets
  omega

-- 100 人，室内 9 平方米，室外 29 平方米。两项都差 1 平方米。
example : ¬ meets 100 90000 290000 := by unfold meets; decide
example : meets 100 90000 300000 ∧ meets 100 100000 0 := by unfold meets; decide

end LocalLaw.«山东省».«青岛市».«全民健身»

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
按索引 2024-04-15 公布版本，2024-04-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«临汾市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«临汾市».«草案征求意见»

/-!
《大同市生活垃圾分类管理条例》 · 2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812

第27条　生活垃圾转运设施内的生活垃圾存放时间不得超过二十四小时。

模型适用于生活垃圾转运设施运营单位，仅形式化第一项的存放时限。存放时长以整秒计。
-/

namespace LocalLaw.«山西省».«大同市».«生活垃圾分类管理»

/- 原文 · 第二十七条（全文）
第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
（一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
（三）法律、法规的其他规定。
-/
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide

end LocalLaw.«山西省».«大同市».«生活垃圾分类管理»

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
按索引 2024-08-09 公布版本，2024-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«太原市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，应当将法规草案及其起草、修改的说明向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«太原市».«草案征求意见»

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
按索引 2024-06-04 公布版本，2024-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«晋中市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在市级主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«晋中市».«草案征求意见»

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
按索引 2024-08-08 公布版本，2024-08-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«晋城市».«草案征求意见»

/- 原文 · 第五十四条
第五十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在晋城人大网、《太行日报》、“晋城在线”和其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«晋城市».«草案征求意见»

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«运城市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在新闻媒体上公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«运城市».«草案征求意见»

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
按索引 2023-08-03 公布版本，2023-08-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«长治市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在长治人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«长治市».«草案征求意见»

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«阳泉市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案修改稿及其起草、修改的说明向社会公布，公开征求意见；但是，经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«阳泉市».«草案征求意见»

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«东莞市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的人民代表大会代表、镇人大主席团、人大街道工委以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«东莞市».«草案征求意见»

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
按索引 2024-08-02 公布版本，2024-08-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«中山市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
市人民代表大会常务委员会工作机构应当将法规草案发送相关领域的市人民代表大会代表，有关机关、组织和专家征求意见。
列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况经整理后，可以根据需要印发市人民代表大会常务委员会会议作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«中山市».«草案征求意见»

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
按索引 2024-11-01 公布版本，2024-11-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«云浮市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用书面征求意见、座谈会、论证会、听证会等多种形式。
常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«云浮市».«草案征求意见»

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
按索引 2024-08-09 公布版本，2024-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«佛山市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当将法规草案及其起草、修改的说明等在互联网等媒体上公布征求意见，重要的地方性法规案还应当在本行政区域发行的报纸上全文公布征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
除前款规定的形式外，征求意见可以采取书面发送、召开座谈会、论证会、听证会，实地调研和委托社情民意调查机构调查等多种形式。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅材料。
地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门、人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«佛山市».«草案征求意见»

/-
《广州早茶传承保护规定》第八条第二款（2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准）
https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html
建模范围　传统方式现场制作的早茶食品，从制成到提供食用通常不超过 24 小时。因传统技艺制作需要超时的，由市餐饮相关行业协会等明确。
假定食品属于以传统方式现场制作的早茶，起止时刻用同一时间轴的整数秒表示。
只检查一般时限。超时不自动认定违法，还须核对相关行业协会等明确的特殊情形。
此处不判断食品是否安全、明示义务是否履行或如何定价。
-/

namespace LocalLaw.«广州市».«广州早茶»

/- 原文 · 第八条（全条）
第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。
-/
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega

end LocalLaw.«广州市».«广州早茶»

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
按索引 2024-08-12 公布版本，2024-08-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«惠州市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«惠州市».«草案征求意见»

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«揭阳市».«草案征求意见»

/- 原文 · 第五十八条
第五十八条　市人民代表大会常务委员会有关工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为市人民代表大会常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«揭阳市».«草案征求意见»

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
按索引 2024-08-06 公布版本，2024-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«梅州市».«草案征求意见»

/- 原文 · 第五十五条
第五十五条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«梅州市».«草案征求意见»

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
按索引 2024-12-03 公布版本，2024-12-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«汕头市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«汕头市».«草案征求意见»

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«汕尾市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«汕尾市».«草案征求意见»

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
按索引 2024-10-15 公布版本，2024-10-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«江门市».«草案征求意见»

/- 原文 · 第五十四条
第五十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«江门市».«草案征求意见»

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
按索引 2025-08-20 公布版本，2025-08-20 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«河源市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«河源市».«草案征求意见»

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
按索引 2024-04-15 公布版本，2024-04-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«清远市».«草案征求意见»

/- 原文 · 第五十七条
第五十七条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«清远市».«草案征求意见»

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
按索引 2024-10-09 公布版本，2024-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«湛江市».«草案征求意见»

/- 原文 · 第六十二条
第六十二条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«湛江市».«草案征求意见»

/-!
《珠海市文明行为条例》 · 2020年11月27日通过，2021年1月20日广东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
对照文本 https://law.nlaw.org/regulations/%E5%B9%BF%E4%B8%9C/ff80808177e757ac01780021310919d4/

第23条餐饮经营者行为规范（节俭消费提示制度及最低消费）　餐饮经营者应当建立节俭消费提示制度，不得设置最低消费。

模型适用于餐饮经营者，输入为是否已建立节俭消费提示制度以及是否设置最低消费。
-/

namespace LocalLaw.«广东省».«珠海市».«文明行为»

/- 原文 · 第二十三条（全文）
第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
（二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
（三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。
-/
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide

end LocalLaw.«广东省».«珠海市».«文明行为»

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
按索引 2024-06-03 公布版本，2024-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«肇庆市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发，作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«肇庆市».«草案征求意见»

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
按索引 2024-08-02 公布版本，2024-08-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«茂名市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表，区、县级市人民代表大会常务委员会以及有关机关、组织和专家征求意见。征求意见的时间一般不少于十五天。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«茂名市».«草案征求意见»

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
按索引 2024-12-18 公布版本，2024-12-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«阳江市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«阳江市».«草案征求意见»

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
按索引 2024-09-30 公布版本，2024-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«韶关市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人大常委会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«韶关市».«草案征求意见»

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
按索引 2025-10-01 公布版本，2025-10-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构负责收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«北海市».«草案征求意见»

/-!
《南宁市公园条例》 · 2018年7月26日通过，2018年11月28日广西壮族自治区人大常委会批准，2021年7月28日获批修正
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
对照文本 https://gxfjylxh.cn/Htmls/news/202404/141.html

第29条第二款第二、三句　公园内车辆行驶最高时速为十五公里，执行紧急任务的车辆除外。

本规则适用于已在公园内行驶的车辆。最高时速以米每小时计，紧急任务由外部核定。
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«公园»

/- 原文 · 第二十九条（全文）
第二十九条  除以下车辆外，其他车辆未经公园管理机构准许，不得进入公园：
（一）老年人、残疾人的非机动轮椅车，婴儿手推车；
（二）正在执行任务的公安、消防、救护、抢险等特种车辆；
（三）在设有自行车道的公园，未安装动力驱动装置的自行车。
准许进入公园的车辆，应当按照公园管理机构规定的路线行驶，在指定的地点停放。公园内车辆行驶最高时速不得超过十五公里。但执行紧急任务的车辆除外。
-/
def meetsSpeedRule (speedMetersPerHour : Nat) (emergencyDuty : Bool) : Prop :=
  speedMetersPerHour ≤ 15000 ∨ emergencyDuty = true

theorem above_park_limit_iff_emergency (speedMetersPerHour : Nat) (emergencyDuty : Bool)
    (aboveLimit : 15000 < speedMetersPerHour) :
    meetsSpeedRule speedMetersPerHour emergencyDuty ↔ emergencyDuty = true := by
  simp [meetsSpeedRule, Nat.not_le_of_gt aboveLimit]

example : meetsSpeedRule 15000 false := by unfold meetsSpeedRule; decide
example : ¬ meetsSpeedRule 15001 false := by unfold meetsSpeedRule; decide
example : meetsSpeedRule 15001 true := by unfold meetsSpeedRule; decide

end LocalLaw.«广西壮族自治区».«南宁市».«公园»

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
按索引 2025-08-08 公布版本，2025-08-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«草案征求意见»

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
按索引 2025-09-30 公布版本，2025-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。收集到的意见由常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
按索引 2025-06-18 公布版本，2025-06-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»

/-!
《桂林市政务服务条例》 · 2026年2月28日通过，2026年5月28日广西壮族自治区人大常委会批准，2026年6月10日公布
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6

第13条　政务服务部门对非其主管的相关政策规定或审批监管信息有疑问的，可以函告有关部门。有关部门应自收到函告之日起三个工作日内作出明确书面回复。

限于有关部门收到本条所述函告的情形。自收函之日起计算的工作日数、回复是否明确及是否采用书面形式，均由外部核定。
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«政务服务»

/- 原文 · 第十三条（全文）
第十三条　政务服务部门对不属于本部门主管的行业规划、技术标准规范、工作规程等相关政策规定或者审批监管信息存在疑问的，可以采取函告方式与有关部门进行沟通。有关部门应当自收到函告之日起三个工作日内作出明确书面回复。
-/
def meetsResponseRequirement (elapsedWorkingDays : Nat) (clear written : Bool) : Prop :=
  elapsedWorkingDays ≤ 3 ∧ clear = true ∧ written = true

theorem fourth_working_day_exceeds_response_deadline (elapsedWorkingDays : Nat)
    (clear written : Bool) (h : 4 ≤ elapsedWorkingDays) :
    ¬ meetsResponseRequirement elapsedWorkingDays clear written := by
  intro response
  exact Nat.not_succ_le_self 3 (Nat.le_trans h response.1)

example : meetsResponseRequirement 3 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 4 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 false true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 true false := by unfold meetsResponseRequirement; decide

end LocalLaw.«广西壮族自治区».«桂林市».«政务服务»

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
按索引 2026-06-05 公布版本，2026-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«草案征求意见»

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
按索引 2026-04-02 公布版本，2026-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见，由常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
按索引 2025-08-09 公布版本，2025-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»

/- 原文 · 第五十一条
第五十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在玉林人大网、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
按索引 2025-12-09 公布版本，2025-12-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。
向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
按索引 2025-10-09 公布版本，2025-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«草案征求意见»

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
按索引 2026-06-11 公布版本，2026-08-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。
向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«草案征求意见»

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
按索引 2025-06-19 公布版本，2025-06-19 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作机构应当将法规草案发送有关机关、组织、市人民代表大会代表和自治区人民代表大会常务委员会有关工作机构征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«草案征求意见»

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
按索引 2025-04-11 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«草案征求意见»

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
按索引 2025-04-23 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«草案征求意见»

/- 原文 · 第三十五条
第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«草案征求意见»

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
按索引 2024-06-20 公布版本，2024-06-20 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«草案征求意见»

/- 原文 · 第二十八条
第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«草案征求意见»

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
按索引 2025-04-17 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«草案征求意见»

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
按索引 2024-10-10 公布版本，2024-10-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等，在报纸或者其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
按索引 2025-04-16 公布版本，2025-04-16 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«草案征求意见»

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
按索引 2025-04-30 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«草案征求意见»

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
按索引 2017-05-31 公布版本，2017-05-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«上饶市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会有关工作机构应当在市人民代表大会常务委员会会议后将法规草案及其说明等在上饶人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«上饶市».«草案征求意见»

/-!
《九江市历史建筑保护条例》 · 2019年5月28日通过，2019年7月26日江西省人大常委会批准，2019年8月15日公布
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3

第13条　历史建筑名录应及时向社会公布，公布后应在三十个工作日内于历史建筑显著位置设置保护标志并建立档案。

模型适用于市、县（市）人民政府。及时公布、设置位置是否显著由外部核定。
保护标志设置和档案建立所用时间，以自名录公布之日起经过的工作日数表示。
-/

namespace LocalLaw.«江西省».«九江市».«历史建筑保护»

/- 原文 · 第十三条（全文）
第十三条  市、县（市）人民政府应当及时向社会公布历史建筑名录，并自公布之日起三十个工作日内，在历史建筑显著位置设置保护标志，建立档案。
-/
def meetsPublicationAndProtectionRequirements (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) : Prop :=
  publishedPromptly = true ∧ markerVisible = true ∧ markerWorkdays ≤ 30 ∧ archiveWorkdays ≤ 30

theorem marker_after_thirty_workdays_precludes_compliance (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) (late : 30 < markerWorkdays) :
    ¬ meetsPublicationAndProtectionRequirements publishedPromptly markerVisible markerWorkdays
      archiveWorkdays := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2.1 late

example : meetsPublicationAndProtectionRequirements true true 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 31 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 30 31 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true false 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

end LocalLaw.«江西省».«九江市».«历史建筑保护»

/-!
《南昌市电梯安全管理条例》 · 2024年12月30日通过，2025年3月26日江西省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
对照文本 https://www.nc.gov.cn/scgzbz/scjggzhbz/202506/8486a36ccc0547c48d31be49450034c9.shtml

第31条第一款第一句及第二款第二分句　电梯检验、检测应在受理后二十个工作日内完成，经机构负责人批准可延长十个工作日，整改期限不计入。

输入为从受理到完成的工作日数，已依法扣除整改期限。是否经机构负责人批准延长由外部核定。
-/

namespace LocalLaw.«江西省».«南昌市».«电梯安全»

/- 原文 · 第三十一条（全文）
第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。
-/
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide

end LocalLaw.«江西省».«南昌市».«电梯安全»

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
按索引 2017-03-29 公布版本，2017-03-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«吉安市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«吉安市».«草案征求意见»

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
按索引 2017-04-06 公布版本，2017-04-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«赣州市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在《赣南日报》和赣州人大网站等媒体上向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«赣州市».«草案征求意见»

/-!
《保定市养犬管理条例》 · 2021年7月8日通过，2021年9月29日河北省人大常委会批准，2021年10月12日公布
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399

第19条　养犬人应在取得犬狂犬病免疫证明后十日内向县级公安机关申请登记，并按期年检。

取得免疫证明到提交登记申请的间隔以日计。受理机关是否为县级公安机关、是否按期年检由外部核定。
-/

namespace LocalLaw.«河北省».«保定市».«养犬管理»

/- 原文 · 第十九条（全文）
第十九条　本行政区域内实行养犬登记制度，养犬人应当在犬只取得犬狂犬病免疫证明后十日内，向县级公安机关申请办理养犬登记，养犬登记应当按期年检。
-/
def meetsRegistrationRequirements (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) : Prop :=
  daysSinceCertificate ≤ 10 ∧ appliedToCountyPolice = true ∧ inspectedOnTime = true

theorem late_application_precludes_compliance (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) (late : 10 < daysSinceCertificate) :
    ¬ meetsRegistrationRequirements daysSinceCertificate appliedToCountyPolice inspectedOnTime := by
  intro meets
  exact Nat.not_lt_of_ge meets.1 late

example : meetsRegistrationRequirements 10 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 11 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 false true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 true false := by
  unfold meetsRegistrationRequirements
  decide

end LocalLaw.«河北省».«保定市».«养犬管理»

/-!
《唐山市城市供水用水管理条例》 · 2020年6月7日通过，2020年9月24日河北省人大常委会批准，2020年9月28日公布
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1

第12条　新建、改建、扩建城市供水设施在投入使用或连接公共供水管网通水前，应清洗消毒并由有资质的机构检测合格。

模型适用于新建、改建、扩建的城市供水设施。输入表示在投入使用或连接城市公共供水管网通水前已完成的事项。
-/

namespace LocalLaw.«河北省».«唐山市».«城市供水用水»

/- 原文 · 第十二条（全文）
第十二条　新建、改建、扩建的城市供水设施，在投入使用或者与城市公共供水管网系统连接通水前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。
-/
def meetsPrerequisites (cleanedAndDisinfected qualifiedTestPassed : Bool) : Prop :=
  cleanedAndDisinfected = true ∧ qualifiedTestPassed = true

theorem missing_qualified_pass_precludes_readiness (cleanedAndDisinfected : Bool) :
    ¬ meetsPrerequisites cleanedAndDisinfected false := by
  intro meets
  cases meets.2

example : meetsPrerequisites true true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites false true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites true false := by unfold meetsPrerequisites; decide

end LocalLaw.«河北省».«唐山市».«城市供水用水»

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
按索引 2026-06-05 公布版本，2026-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«承德市».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的法规案，经常务委员会审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«承德市».«草案征求意见»

/- 《沧州市电梯安全条例》
国家库镜像公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
从接到电梯困人故障报告起计，本条适用范围的到场时限为三十分钟。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«河北省».«沧州市».«电梯到场时间»

/- 原文 · 第三十六条（全文）
第三十六条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障后，方可继续使用。
-/
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def result (forceMajeure : Bool) (sec : Nat) : Option Bool :=
  if forceMajeure then none else some (decide (sec ≤ 1800))

example : result true 1801 = none ∧ result false 1801 = some false := by decide

end LocalLaw.«河北省».«沧州市».«电梯到场时间»

/-!
《石家庄市供热用热条例》 · 2022年8月24日修订，2022年9月28日河北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7

第40条第一款　供热单位原因造成室温不达标或停热超过二十四小时的，供热单位应按规定或合同约定将相关热费退至用户指定账户。

以连续停热时长的整分钟数为输入。室温是否达标及原因是否归于供热单位由外部认定。
-/

namespace LocalLaw.«河北省».«石家庄市».«供热用热»

/- 原文 · 第四十条（全文）
第四十条　因供热单位原因导致热用户室内温度不达标或者停止供热超过二十四小时的，供热单位应当按照规定或者合同约定退还不达标天数的热费到热用户指定账户。
具体退费办法由市人民政府制定。
-/
def refundRequired (providerCaused belowStandard : Bool) (outageMinutes : Nat) : Prop :=
  providerCaused = true ∧ (belowStandard = true ∨ 1440 < outageMinutes)

theorem refund_at_24_iff (belowStandard : Bool) :
    refundRequired true belowStandard 1440 ↔ belowStandard = true := by
  simp [refundRequired]

example : ¬ refundRequired true false 1440 := by
  unfold refundRequired
  decide

example : refundRequired true false 1441 := by
  unfold refundRequired
  decide

example : ¬ refundRequired false true 1441 := by
  unfold refundRequired
  decide

end LocalLaw.«河北省».«石家庄市».«供热用热»

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
按索引 2024-07-30 公布版本，2024-07-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«秦皇岛市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等在秦皇岛人大网站或者《秦皇岛日报》上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«秦皇岛市».«草案征求意见»

/- 《衡水市电梯安全管理条例》
国家库镜像公布日 2024-06-11，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
从接到乘客被困通知起计，本条适用范围的到场时限为三十分钟。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。
-/

namespace LocalLaw.«河北省».«衡水市».«电梯到场时间»

/- 原文 · 第二十六条（全文）
第二十六条　电梯维护保养单位应当对其维护保养的电梯安全性能负责。
电梯维护保养单位履行下列电梯安全义务：
（一）制定并执行电梯维护保养安全管理制度、维护保养计划和方案；
（二）建立二十四小时维护保养值班制度，设立值班电话并保持畅通；接到乘客被困通知后，三十分钟内赶到现场实施救援；
（三）维护保养期间应当采取围蔽、警示等必要的安全防护措施；
（四）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
（五）发现电梯不符合安全技术规范要求、存在事故隐患的，及时排除故障并书面告知电梯使用单位；故障暂时难以排除的，立即通知电梯使用单位停止使用电梯；
（六）使用本单位人员开展维护保养作业，维护保养作业现场具有相应资质的维护保养人员不得少于二人，每名维护保养人员负责维护保养的电梯不得超过三十部；
（七）每年至少组织一次对维护保养人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
（八）在电梯轿厢内或者出入口的显著位置张贴本单位名称及应急救援电话、维护保养信息；
（九）不得将国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件用于电梯维护保养；
（十）不得在电梯控制系统中设置技术障碍；
（十一）法律、法规和安全技术规范规定的其他义务。
-/
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

end LocalLaw.«河北省».«衡水市».«电梯到场时间»

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
按索引 2025-06-11 公布版本，2025-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«邢台市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«邢台市».«草案征求意见»

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
按索引 2026-08-02 公布版本，2026-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«邯郸市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，在法规案提交前，未向社会公开征求意见的，经常务委员会会议审议后，法制工作委员会应当将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«邯郸市».«草案征求意见»

/- 《南阳市电梯安全管理条例》
国家库镜像公布日 2023-07-14，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
从接到乘客被困报告起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。仅讨论无不可抗力情形，不处理该例外作用范围的解释。
-/

namespace LocalLaw.«河南省».«南阳市».«电梯到场时间»

/- 原文 · 第二十五条（全文）
第二十五条　除不可抗力外，承担法定救援责任的电梯维护保养单位应急救援电话应当保持即时有效应答；接到乘客被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，电梯维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区外的其他区域的，应当在一小时内到达现场。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«河南省».«南阳市».«电梯到场时间»

/- 《平顶山市住宅电梯安全管理条例》
国家库镜像公布日 2025-01-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
从接到电梯乘用人被困报告起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。
-/

namespace LocalLaw.«河南省».«平顶山市».«电梯到场时间»

/- 原文 · 第十七条（全文）
第十七条　电梯维护保养单位应当制定应急救援预案，应急救援电话应当保持二十四小时即时有效应答。接到电梯乘用人被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区以外区域的，应当在一个小时内到达现场，并采取必要的应急救援措施。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«河南省».«平顶山市».«电梯到场时间»

/-!
《洛阳市停车管理条例》 · 2024年5月8日通过，2024年5月30日河南省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
对照文本 https://law.nlaw.org/regulations/%E6%B2%B3%E5%8D%97/ff808181905e6a0c0190715897d32743/

第22条第一款第一句（首次备案期限）　从事停车设施经营服务的，应在取得营业执照后十五日内向城市管理部门备案。

适用于首次备案。输入为依法计得的办照至备案日数及备案是否向城市管理部门办理。
-/

namespace LocalLaw.«河南省».«洛阳市».«停车管理»

/- 原文 · 第二十二条（全文）
第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。
-/
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide

end LocalLaw.«河南省».«洛阳市».«停车管理»

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
按索引 2025-10-21 公布版本，2025-10-21 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河南省».«濮阳市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河南省».«濮阳市».«草案征求意见»

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
按索引 2025-04-18 公布版本，2025-04-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河南省».«焦作市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河南省».«焦作市».«草案征求意见»

/-
《郑州市轨道交通条例》 · 2026年6月30日市人大常委会通过修改决定，8月1日省人大常委会批准，8月13日公布第三次修正文本
https://www.zzrd.gov.cn/law/show.aspx?nid=101
-/

namespace LocalLaw.«郑州市».«轨道投诉»

/- 原文 · 第三十五条
第三十五条　市交通运输行政主管部门和轨道交通经营单位应当建立投诉受理制度，公布投诉渠道，接受投诉，并应当自接受投诉之日起五个工作日内作出答复。
乘客对轨道交通经营单位答复有异议的，可以向市交通运输行政主管部门申诉，市交通运输行政主管部门应当自接受申诉之日起五个工作日内作出答复。
-/

/- 假定乘客已向经营单位投诉，对答复有异议，向主管部门申诉且已被接受。
first 和 second 分别从接受投诉、接受申诉之日起按工作日计数。没有把申诉前的等待计入，
合计十个工作日是本例的额外前提，不能当作统一办理期限。 -/
def bothTimely (first second : Nat) : Prop :=
  first ≤ 5 ∧ second ≤ 5

theorem tenDaysSplit (first second : Nat) (total : first + second = 10) :
    bothTimely first second ↔ first = 5 ∧ second = 5 := by
  unfold bothTimely
  omega

example : bothTimely 5 5 ∧ ¬ bothTimely 4 6 := by simp [bothTimely]

end LocalLaw.«郑州市».«轨道投诉»

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
按索引 2025-04-08 公布版本，2025-04-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«海南省».«三亚市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«海南省».«三亚市».«草案征求意见»

/-!
《海口市公园条例》 · 2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a

第13条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

模型以整厘米计距离。布尔参数分别表示出入口是否属于综合公园或专类公园、拟设置物是否为商业服务设施或摊点。
-/

namespace LocalLaw.«海南省».«海口市».«公园»

/- 原文 · 第十三条（全文）
第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。
-/
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide

end LocalLaw.«海南省».«海口市».«公园»

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
按索引 2024-12-17 公布版本，2024-12-17 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖北省».«咸宁市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖北省».«咸宁市».«草案征求意见»

/-!
《宜昌市养犬管理条例》 · 2022年10月28日通过，2022年11月25日湖北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e

第11条　已经取得免疫证明的，养犬人应在免疫有效期届满前再次为犬只接种狂犬病疫苗。

以已取得免疫证明的犬只为对象，并以同一时间基准表示再次接种和免疫有效期届满的时点。
-/

namespace LocalLaw.«湖北省».«宜昌市».«养犬管理»

/- 原文 · 第十一条（全文）
第十一条  本市依法实行犬只狂犬病强制免疫制度。养犬人应当在犬只出生满九十日起十五日内到农业农村部门确定的动物狂犬病免疫接种点接种狂犬病疫苗，并领取免疫证明。已经取得免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只接种疫苗。
农业农村部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
禁止饲养未经狂犬病免疫的犬只。
-/
def renewalTimely (vaccinationTime expiryTime : Nat) : Prop :=
  vaccinationTime < expiryTime

theorem renewal_at_expiry_is_late (expiryTime : Nat) :
    ¬ renewalTimely expiryTime expiryTime := by
  simp [renewalTimely]

example : renewalTimely 99 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 100 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 101 100 := by unfold renewalTimely; decide

end LocalLaw.«湖北省».«宜昌市».«养犬管理»

/-!
《武汉市既有住宅加装电梯条例》 · 2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行
https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml

仅处理属于本条例范围的同一住宅单元。专有部分面积采用相同的精确单位。
总量、参与量和同意量按同一口径汇总，人数与面积的对应关系由调用方核实。
本模型不判断其他申报、审查和施工条件。
-/

namespace LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 原文 · 第七条（全文）
第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。
-/
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]

end LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
按索引 2025-10-15 公布版本，2025-10-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«常德市».«草案征求意见»

/- 原文 · 第二十七条
第二十七条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过常德人大网向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«常德市».«草案征求意见»

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
按索引 2025-12-25 公布版本，2026-02-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«永州市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«永州市».«草案征求意见»

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
按索引 2018-04-18 公布版本，2018-06-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«湘潭市».«草案征求意见»

/- 原文 · 第二十八条
第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案、法规草案修改稿及其起草、修改的说明等通过《湘潭日报》、湘潭人大网等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«湘潭市».«草案征求意见»

/-
《长沙市轨道交通条例》 · 2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/

namespace LocalLaw.«长沙市».«轨道投诉»

/- 原文 · 第五十三条
第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。
-/

/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]

end LocalLaw.«长沙市».«轨道投诉»

/-!
《兰州牛肉拉面产业促进条例》 · 2026年6月23日通过，2026年9月23日甘肃省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a

第23条第二款　兰州牛肉拉面生产经营者应依法检验自产产品。经检验不符合食品安全标准的产品不得销售，并应依法处置。

以本市行政区域内生产经营者自产的兰州牛肉拉面产品为对象。
检验结论和是否依法处置由外部核定。
-/

namespace LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 原文 · 第二十三条（全文）
第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。
-/
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide

end LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
按索引 2025-06-23 公布版本，2025-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，听取意见可以采取座谈会、论证会、书面征询等多种形式。
常务委员会工作机构应当将法规草案发送有关机关、组织、基层立法联系点和相关领域的人大代表、专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«草案征求意见»

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
按索引 2024-12-06 公布版本，2024-12-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«定西市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面意见。听取意见可以采取座谈会、论证会、听证会等多种形式。并将法规草案发送有关单位和市人民代表大会常务委员会立法顾问、有关专家、基层立法联系点征求意见。
列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后将法规草案向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。市人民代表大会常务委员会法制工作机构负责意见的收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«定西市».«草案征求意见»

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
按索引 2024-08-01 公布版本，2024-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«平凉市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«平凉市».«草案征求意见»

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
按索引 2024-08-13 公布版本，2024-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«庆阳市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入市人民代表大会常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改、废止的说明等向社会公布，征求意见，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«庆阳市».«草案征求意见»

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«武威市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改、废止的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«武威市».«草案征求意见»

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
按索引 2024-07-31 公布版本，2024-08-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«白银市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«白银市».«草案征求意见»

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
按索引 2024-08-13 公布版本，2024-08-13 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«酒泉市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式提出，由常务委员会工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«酒泉市».«草案征求意见»

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
按索引 2025-04-18 公布版本，2025-04-19 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«陇南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或者电子邮件等方式向常务委员会工作机构提出，由常务委员会法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«陇南市».«草案征求意见»

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
按索引 2024-10-02 公布版本，2024-10-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«三明市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在三明人大网站或者《三明日报》等媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«三明市».«草案征求意见»

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
按索引 2024-12-01 公布版本，2024-12-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«南平市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在常务委员会门户网站或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«南平市».«草案征求意见»

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
按索引 2025-06-03 公布版本，2025-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«厦门市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的法规案，应当将法规草案在报纸或者网络上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«厦门市».«草案征求意见»

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
按索引 2025-03-28 公布版本，2025-03-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«宁德市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在宁德人大网或者闽东日报上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«宁德市».«草案征求意见»

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
按索引 2024-12-06 公布版本，2024-12-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«泉州市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«泉州市».«草案征求意见»

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«漳州市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在漳州人大网或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«漳州市».«草案征求意见»

/-!
《福州市城市养犬管理条例》 · 2023年8月29日通过，2023年9月22日福建省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
对照文本 https://rd.fuzhou.gov.cn/fzdfxfg/202311/t20231110_4714902.htm

第18条第一款　养犬登记证或犬牌遗失后，应在十五日内向原登记机关申请补发。

适用于养犬登记证或犬牌已遗失且已提出补发申请的情形。输入为依法计得的日数，以及申请是否向原登记机关提出。
-/

namespace LocalLaw.«福建省».«福州市».«城市养犬»

/- 原文 · 第十八条（全文）
第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。
-/
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide

end LocalLaw.«福建省».«福州市».«城市养犬»

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
按索引 2025-03-28 公布版本，2025-03-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«莆田市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在莆田人大网或者本市的报纸等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«莆田市».«草案征求意见»

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«龙岩市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案在常务委员会门户网站或者本市范围内发行的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«龙岩市».«草案征求意见»

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
按索引 2019-03-27 公布版本，2019-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«西藏自治区».«山南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«西藏自治区».«山南市».«草案征求意见»

/-!
《拉萨市机动车停车场条例》 · 2024年7月24日通过，2024年7月31日西藏自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6

第7条　确需变更机动车停车场专项规划的，应报市人民政府批准，且不得减少停车泊位总数。

以确需变更的机动车停车场专项规划为对象，输入为变更前后各自的泊位总数及是否经市人民政府批准。
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»

/- 原文 · 第七条（全文）
第七条　市城市管理主管部门应当会同公安机关交通管理、交通运输、住房和城乡建设、发展改革和自然资源等主管部门组织编制机动车停车场专项规划，报市人民政府批准后实施。
任何单位和个人不得随意变更机动车停车场专项规划。确需变更的，应当报市人民政府批准，但不得减少停车泊位总数。
-/
def amendmentMeetsRule (beforeSpaces afterSpaces : Nat) (approved : Bool) : Prop :=
  approved = true ∧ beforeSpaces ≤ afterSpaces

theorem unchanged_total_iff (spaces : Nat) (approved : Bool) :
    amendmentMeetsRule spaces spaces approved ↔ approved = true := by
  simp [amendmentMeetsRule]

example : amendmentMeetsRule 80 80 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 79 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 81 false := by unfold amendmentMeetsRule; decide

end LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
按索引 2026-06-01 公布版本，2026-06-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«西藏自治区».«那曲市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后，将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«西藏自治区».«那曲市».«草案征求意见»

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
按索引 2025-03-31 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«六盘水市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«六盘水市».«草案征求意见»

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
按索引 2024-03-28 公布版本，2024-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«安顺市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«安顺市».«草案征求意见»

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«毕节市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«毕节市».«草案征求意见»

/-!
《贵阳市停车场条例》 · 2022年12月9日通过，2023年3月25日贵州省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774

第17条　在道路停车泊位停放不超过15分钟，或在其他停车场停放不超过30分钟，免收机动车停放服务费。

以停放地点和实际停放时长为输入，时长单位为秒。本模型判定第一、二项的时长免收情形。
-/

namespace LocalLaw.«贵州省».«贵阳市».«停车场»

/- 原文 · 第十七条（全文）
第十七条　有下列情形之一的，免收机动车停放服务费：
（一）在道路停车泊位停放不超过15分钟的；
（二）在道路停车泊位以外的其他停车场停放不超过30分钟的；
（三）执行任务的军车、制式警车、消防车、抢险救灾车，执行紧急服务的救护车、市政设施维护维修车和殡葬车。
超过免费停放时长的，按照实际停放时长计费。
法律、法规对免收机动车停放服务费有其他规定的，从其规定。
-/
def durationExempt (onRoad : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if onRoad then 900 else 1800)

theorem over_fifteen_iff (onRoad : Bool) (seconds : Nat)
    (longer : 900 < seconds) (within : seconds ≤ 1800) :
    durationExempt onRoad seconds ↔ onRoad = false := by
  cases onRoad <;> simp [durationExempt, longer, within]

example : durationExempt true 900 := by unfold durationExempt; decide
example : ¬ durationExempt true 901 := by unfold durationExempt; decide
example : durationExempt false 1800 := by unfold durationExempt; decide
example : ¬ durationExempt false 1801 := by unfold durationExempt; decide

end LocalLaw.«贵州省».«贵阳市».«停车场»

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
按索引 2025-03-31 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«遵义市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«遵义市».«草案征求意见»

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«铜仁市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«铜仁市».«草案征求意见»

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
按索引 2026-04-11 公布版本，2026-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«草案征求意见»

/- 原文 · 第二十五条
第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«草案征求意见»

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
按索引 2025-04-23 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«草案征求意见»

/- 原文 · 第二十五条
第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«草案征求意见»

/-!
《大连市供热用热条例》 · 2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8

仅比较无特殊合同约定的居民用户，假定处在供热用热期内。
输入为以十分之一摄氏度表示的某次室温读数。单次达标不能推导全天达标，未达标也不直接推导退费。
-/

namespace LocalLaw.«辽宁省».«大连市».«供热用热»

/- 原文 · 第二十三条（全文）
第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。
-/
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]

end LocalLaw.«辽宁省».«大连市».«供热用热»

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«辽宁省».«沈阳市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«辽宁省».«沈阳市».«草案征求意见»

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
按索引 2024-08-07 公布版本，2024-08-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«咸阳市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«咸阳市».«草案征求意见»

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
按索引 2025-04-14 公布版本，2025-04-14 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«商洛市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
公民、法人和其他组织可以对法规草案或者法规草案审议稿提出书面意见和建议，送法制工作委员会。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«商洛市».«草案征求意见»

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
按索引 2024-03-26 公布版本，2024-03-26 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«安康市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«安康市».«草案征求意见»

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
按索引 2024-09-29 公布版本，2024-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«宝鸡市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«宝鸡市».«草案征求意见»

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
按索引 2024-10-09 公布版本，2024-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«延安市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«延安市».«草案征求意见»

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
按索引 2024-06-04 公布版本，2024-06-04 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«榆林市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«榆林市».«草案征求意见»

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
按索引 2024-05-30 公布版本，2024-05-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«汉中市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«汉中市».«草案征求意见»

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
按索引 2024-03-27 公布版本，2024-03-27 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«渭南市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«渭南市».«草案征求意见»

/-
《西安市公共汽车客运条例》 · 2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
-/

namespace LocalLaw.«西安市».«公交投诉»

/- 原文 · 第六十条
第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。
-/

/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]

end LocalLaw.«西安市».«公交投诉»

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
按索引 2024-08-06 公布版本，2024-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«铜川市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«铜川市».«草案征求意见»

/-!
《西宁市节约用水条例》 · 2023年1月10日修订，2023年6月2日批准，国家库索引公布日2023年6月15日
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c

第15条　列入规定的重点监控名录且达到规定取水规模的用水单位，应依规定和规范安装用水计量在线监测设备、保存原始监测记录并保证设备正常运行。

列名和取水规模是否达到规定标准由外部核定。安装参数表示是否依国家有关规定和监测计量规范安装在线监测设备。
-/

namespace LocalLaw.«青海省».«西宁市».«节约用水»

/- 原文 · 第十五条（全文）
第十五条　列入国家、省、市级重点监控用水单位名录的取水量达到取水规模以上的用水单位应当按照国家有关规定和监测计量规范，安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。
-/
def meetsMonitoringRequirement (listed scaleReached installed recordsRetained operating : Bool) : Prop :=
  (listed = true ∧ scaleReached = true) →
    installed = true ∧ recordsRetained = true ∧ operating = true

theorem missing_records_preclude_compliance (installed operating : Bool) :
    ¬ meetsMonitoringRequirement true true installed false operating := by
  intro meets
  cases (meets ⟨rfl, rfl⟩).2.1

example : meetsMonitoringRequirement true true true true true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true false true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true true false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement false true false false false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement true false false false false := by unfold meetsMonitoringRequirement; decide

end LocalLaw.«青海省».«西宁市».«节约用水»

/-!
《哈尔滨市电梯安全管理条例》 · 2020年6月30日修正，2020年10月22日黑龙江省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab

第28条　电梯使用管理单位应自电梯报废之日起三十日内向原登记部门办理使用登记证书注销手续。

以已经报废的电梯为对象。输入为从报废日起经过的天数及办理注销的部门是否为原登记部门。
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»

/- 原文 · 第二十八条（全文）
第二十八条  电梯存在无法消除的严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用管理单位应当按照相关规定予以报废，采取必要措施消除报废电梯及重要零部件的使用功能，并自报废之日起三十日内向原登记部门办理使用登记证书注销手续。
-/
def cancellationMeetsRule (daysSinceScrapping : Nat) (atOriginalAuthority : Bool) : Prop :=
  daysSinceScrapping ≤ 30 ∧ atOriginalAuthority = true

theorem cancellation_at_deadline (atOriginalAuthority : Bool) :
    cancellationMeetsRule 30 atOriginalAuthority ↔ atOriginalAuthority = true := by
  simp [cancellationMeetsRule]

example : cancellationMeetsRule 30 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 31 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 29 false := by
  unfold cancellationMeetsRule
  decide

end LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«黑龙江省».«大庆市».«草案征求意见»

/- 原文 · 第五十九条
第五十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案修改文稿向相关领域的市人民代表大会代表以及有关部门、组织、专家和基层立法联系点征求意见，并向社会公布征求意见，但经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日，但特殊情况的除外。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«黑龙江省».«大庆市».«草案征求意见»
