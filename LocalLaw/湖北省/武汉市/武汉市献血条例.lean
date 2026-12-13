import Std

/- 《武汉市献血条例》
武汉市人民代表大会常务委员会 · 索引公布日 2023-05-17，施行日 2023-06-14
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市献血条例»

/- 原文
第二条　本条例适用于本市行政区域内的献血、采血、供血、用血以及相关管理活动。
-/

/- 地域和活动范围。仅本市行政区域内的献血、采血、供血、用血及相关管理活动纳入 -/
inductive Activity2 where
  | donation | collection | supply | use | relatedManagement | unrelated
def covered2 (withinCity : Bool) : Activity2 → Bool
  | .unrelated => false
  | _ => withinCity
theorem outsideNotCovered : covered2 false .donation = false := rfl
example : covered2 true .relatedManagement = true := rfl
example : covered2 true .unrelated = false := rfl

/- 原文
第六条　武汉血液中心是不以营利为目的的公益性组织，负责本市行政区域内血液采集、检测、制备、供应等组织实施工作，开展血液相关科学研究，接受市卫生健康主管部门的监督管理。
禁止非法采血、供血。除法律、法规另有规定外，其他任何单位和个人不得从事采血、供血活动。
-/

/- 血液中心的组织性质与监督。中心为非营利公益组织并接受市卫健部门监督 -/
def centerStatus6 (publicPurpose forProfit : Bool) : Bool :=
  publicPurpose && !forProfit
def centerSupervisor6 : String := "市卫生健康主管部门"
theorem centerPublicNonprofit : centerStatus6 true false = true ∧
    centerSupervisor6 = "市卫生健康主管部门" := by decide
example : centerStatus6 true false = true := rfl
example : centerStatus6 true true = false := rfl

/- 原文
第九条　本市将无偿献血工作列入精神文明建设内容，作为文明单位创建的必要考核指标。
-/

/- 文明单位创建考核。无偿献血工作属于精神文明建设并是文明单位创建的必要考核指标 -/
def assessment9 (civilizedUnitApplication indicatorIncluded : Bool) : Bool :=
  !civilizedUnitApplication || indicatorIncluded
theorem omittedIndicatorFails : assessment9 true false = false := rfl
example : assessment9 true true = true := rfl
example : assessment9 true false = false := rfl

/- 原文
第十条　本市加强与其他城市的献血工作合作，推动信息互联互通和血液互调互补，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。
-/

/- 跨城市献血工作合作的行政方面。推动跨城市信息互联和献血宣传动员协同 -/
def coordination10 (informationLink jointPublicity : Bool) : Bool :=
  informationLink && jointPublicity
theorem publicityAloneIncomplete : coordination10 false true = false := rfl
example : coordination10 true true = true := rfl
example : coordination10 true false = false := rfl

/- 原文
第三十一条　本市对献血者、造血干细胞捐献者、献血和造血干细胞捐献志愿者给予下列优待：
（一）献全血累计达到一千毫升以上或者献血次数累计达到二十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到六百小时以上的志愿者，免费游览市、区所属公园和政府投资主办的景区等场所；
（二）献全血累计达到三千毫升以上或者献血次数累计达到三十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到一千小时以上的志愿者，除享受前项优待外，免交公立医院普通门诊挂号费以及诊查费；
（三）献全血累计达到四千毫升以上或者献血次数累计达到四十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到三千小时以上的志愿者，除享受前二项优待外，免费乘坐市内线路的公共汽（电）车、过江渡轮和城市轨道交通等公共交通工具；
（四）造血干细胞捐献者、荣获国家无偿献血奉献奖终身荣誉奖的献血者，除享受前三项优待外，给予指定项目免费体检的优待。
前款中的献血次数按照以下规定折算统计：全血每二百毫升按一次计算；单采血小板或者其他成分血，按照国家、省、市的规定折算为全血量，每二百毫升按一次计算。
在本市献血、捐献造血干细胞的个人、献血和造血干细胞捐献志愿者，同时享受国家和省规定的优待。
-/

/- 城市公共服务优待。按全血累计量、已依法折算次数或志愿小时分三级，干细胞捐献者和终身荣誉奖获得者另享体检并兼有前三项 -/
def level31 (ml times hours : Nat) (special : Bool) : Nat :=
  if special then 4
  else if ml ≥ 4000 ∨ times ≥ 40 ∨ hours ≥ 3000 then 3
  else if ml ≥ 3000 ∨ times ≥ 30 ∨ hours ≥ 1000 then 2
  else if ml ≥ 1000 ∨ times ≥ 20 ∨ hours ≥ 600 then 1
  else 0
def benefits31 (level : Nat) : Bool × Bool × Bool × Bool :=
  (decide (level ≥ 1), decide (level ≥ 2), decide (level ≥ 3), decide (level ≥ 4))
def wholeBloodTimes31 (ml : Nat) : Nat := ml / 200
theorem transportIncludesPriorBenefits :
    ∀ ml times hours, ml ≥ 4000 ∨ times ≥ 40 ∨ hours ≥ 3000 →
      benefits31 (level31 ml times hours false) = (true, true, true, false) := by
  intro ml times hours h
  simp [level31, h, benefits31]
example : benefits31 (level31 0 0 0 true) = (true, true, true, true) := by decide
example : benefits31 (level31 999 4 599 false) = (false, false, false, false) := by decide

/- 原文
第三十二条　献血、造血干细胞捐献褒扬和优待的具体实施办法，由市卫生健康主管部门会同市财政、交通运输、文化和旅游、园林和林业等有关主管部门和市红十字会制定。
-/

/- 制定机关及会同机关。市卫健主管部门会同相关主管部门和市红十字会制定具体实施办法 -/
def jointPlan32 (healthLead otherDepartments redCross : Bool) : Bool :=
  healthLead && otherDepartments && redCross
theorem redCrossParticipationRequired (others : Bool) : jointPlan32 true others false = false := by
  cases others <;> rfl
example : jointPlan32 true true true = true := rfl
example : jointPlan32 false true true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市献血条例»


/- 《武汉市献血条例》
武汉市人民代表大会常务委员会 · 索引公布日 2023-05-17，施行日 2023-06-14
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市献血条例».Extra22

/- 原文
第二十二条　医疗机构临床用血应当制定用血计划，加强血液管理，推行节约用血医疗措施，采用成分输血、自体输血等技术手段，提高血液利用效率，降低异体血液依赖，不得浪费和滥用血液。
-/

/- 医疗机构用血治理节选。医疗机构须制定计划，加强管理，采取节约措施、提高效率、减少对异体血液依赖并杜绝浪费滥用。 -/
def wuhanClinicalBloodGovernance (usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse : Bool) : Bool :=
  usePlan && strengthensManagement && implementsConservationPolicy && improvesEfficiency && reducesDependenceOnAllogeneicBlood && noWaste && noMisuse

theorem wuhanClinicalBloodGovernanceIff (usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse : Bool) :
    wuhanClinicalBloodGovernance usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse = true ↔ usePlan = true ∧ strengthensManagement = true ∧ implementsConservationPolicy = true ∧ improvesEfficiency = true ∧ reducesDependenceOnAllogeneicBlood = true ∧ noWaste = true ∧ noMisuse = true := by
  simp [wuhanClinicalBloodGovernance, Bool.and_eq_true, and_assoc]

example : wuhanClinicalBloodGovernance true true true true true true true = true := by decide
example : wuhanClinicalBloodGovernance false true true true true true true = false := by decide
example : wuhanClinicalBloodGovernance true false true true true true true = false := by decide
example : wuhanClinicalBloodGovernance true true false true true true true = false := by decide
example : wuhanClinicalBloodGovernance true true true false true true true = false := by decide
example : wuhanClinicalBloodGovernance true true true true false true true = false := by decide
example : wuhanClinicalBloodGovernance true true true true true false true = false := by decide
example : wuhanClinicalBloodGovernance true true true true true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市献血条例».Extra22
