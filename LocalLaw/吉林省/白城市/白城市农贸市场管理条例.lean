import Std

/- 《白城市农贸市场管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
-/

namespace LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例»

/- 原文
第十六条　场内经营者应当遵守下列规定：
（一）在指定的地点或者区域亮证亮照经营。
（二）使用合格计量器具，明码标价。
（三）经营直接入口食品及熟食制品的，规范使用防尘、防蝇、消毒等设施器具，从业人员应当办理健康证并规范着装。
（四）不得超出店（摊）范围、占道经营，不得擅自悬挂、张贴广告，及时清理经营所产生的垃圾、杂物、积水等。
（五）法律、法规和规章规定的其他责任。
-/

/- 场内经营亮证亮照及明码标价。场内经营者须在指定地点或区域亮证亮照，使用合格计量器具并明码标价。 -/
def StallDisplayCompliance (designatedPlace credentials qualifiedMeasures prices : Prop) : Prop :=
  designatedPlace ∧ credentials ∧ qualifiedMeasures ∧ prices
theorem stallDisplayRequired (designatedPlace credentials qualifiedMeasures prices : Prop)
    (h : StallDisplayCompliance designatedPlace credentials qualifiedMeasures prices) :
    prices := h.2.2.2
example : StallDisplayCompliance True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : ¬ StallDisplayCompliance True True True False := stallDisplayRequired True True True False

end LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例»


/- 《白城市农贸市场管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
-/

namespace LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例».Extra11

/- 原文
第十一条　农贸市场开办者应当履行下列食品安全管理责任：
（一）建立场内经营者档案并及时更新，严格督促场内经营者履行食品安全主体责任。发现违反食品安全情形的，及时制止，并报告市场监督管理部门。
（二）加强食品质量安全风险防控，开展日常安全监督检查。对食用农产品，查验进货凭证、产品质量合格凭证或承诺达标合格证。对动物产品，严格遵守区域隔离规定，依法建立并落实清洗消毒和无害化处理制度。发现未附有检疫证明和检疫标志的食用动物产品进入市场销售，及时向市场监督管理部门报告。
（三）法律、法规和规章规定的其他食品安全管理责任。
-/

/- 第一项及第二项前段。开办者须建立和及时更新场内经营者档案，严格督促经营者履责，发现违法情形时及时制止并报告。开办者须加强食品质量安全风险防控并开展日常安全监督检查，对食用农产品查验规定的凭证 -/
def foodSafetyManagement (kept updated supervised violation stopped reported : Bool) : Bool :=
  kept && updated && supervised && (!violation || (stopped && reported))

theorem missingFoodSafetyReportFails (kept updated supervised stopped : Bool) :
    foodSafetyManagement kept updated supervised true stopped false = false := by
  simp [foodSafetyManagement]

example : foodSafetyManagement true true true true true true = true := by decide
example : foodSafetyManagement true true true true true false = false := by decide

def routineFoodOversight (riskPrevention dailyChecks edibleProduce checkedRequiredDocuments : Bool) :
    Bool :=
  riskPrevention && dailyChecks && (!edibleProduce || checkedRequiredDocuments)

example : routineFoodOversight true true true true = true := by decide
example : routineFoodOversight true true true false = false := by decide

/- 原文
第十二条　农贸市场开办者应当履行下列公共安全管理责任：
（一）建立并落实消防安全管理制度，按照标准配置消防设施、器材，设置消防安全标志，定期组织消防安全检查，确保疏散通道、安全出口、消防车通道畅通以及消防设施正常运行。
（二）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，并在农贸市场内公布。
（三）按照规定安装符合标准的视频安防监控设备，定期检验维修，保持设备正常运行。
（四）法律、法规和规章规定的其他公共安全管理责任。
-/

/- 第二项。开办者须定期排查治理生产安全事故隐患，如实记录并在场内公布排查治理情况 -/
def hazardReviewComplies (periodicReviewAndRemediation truthfulRecord postedInMarket : Bool) :
    Bool :=
  periodicReviewAndRemediation && truthfulRecord && postedInMarket

theorem unpublishedHazardReviewFails (review truthful : Bool) :
    hazardReviewComplies review truthful false = false := by
  simp [hazardReviewComplies]

example : hazardReviewComplies true true true = true := by decide
example : hazardReviewComplies true false true = false := by decide

/- 原文
第十五条　农贸市场开办者应当履行下列公共卫生管理责任：
（一）落实传染病疫情、动物疫病防控管理要求，完善防范、消除病媒生物的制度和措施，做好农贸市场防疫消毒和病媒生物防控工作。
（二）发现传染病、动植物疫病的，及时向医疗机构、有关专业机构或者部门报告，依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展调查、消杀等工作。
（三）在农贸市场张贴禁止吸烟、禁止随地吐痰标识，对相关行为进行劝阻。
（四）法律、法规和规章规定的其他公共卫生管理责任。
-/

/- 第三项。开办者须在市场张贴禁烟、禁止随地吐痰标识，对相关行为进行劝阻 -/
def marketConductManagement
    (noSmokingSign noSpittingSign smoking spitting discouragedSmoking discouragedSpitting : Bool) :
    Bool :=
  noSmokingSign && noSpittingSign && (!smoking || discouragedSmoking) &&
    (!spitting || discouragedSpitting)

theorem undiscouragedConductFails (spitting discouragedSpitting : Bool) :
    marketConductManagement true true true spitting false discouragedSpitting = false := by
  simp [marketConductManagement]

example : marketConductManagement true true true false true false = true := by decide
example : marketConductManagement true true false true false false = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例».Extra11
