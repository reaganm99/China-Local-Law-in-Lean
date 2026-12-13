import Std

/- 《泰安市暴雨灾害预警与响应条例》
泰安市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市暴雨灾害预警与响应条例»

/- 原文
第一条　为了防御暴雨灾害，规范暴雨灾害预警与响应活动，避免、减轻因暴雨灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国突发事件应对法》《中华人民共和国气象法》《气象灾害防御条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。防御暴雨灾害和规范预警响应均为条例目的。 -/
def rainOrdinanceObjective (disasterPrevention responseRegulation : Bool) : Bool :=
  disasterPrevention || responseRegulation

theorem rainOrdinanceObjective_rule (disasterPrevention responseRegulation : Bool) (h : disasterPrevention = true) :
    rainOrdinanceObjective disasterPrevention responseRegulation = true := by
  simp [rainOrdinanceObjective, h]

example : rainOrdinanceObjective true false = true := by decide
example : rainOrdinanceObjective false false = false := by decide

/- 原文
第五条　气象主管机构负责暴雨天气的监测、预报、预警，参与暴雨灾害应急处置，协助有关部门做好因暴雨引发的次生灾害的监测、预报、预警。
应急管理部门负责组织、协调、监督暴雨灾害的响应与处置工作，组织指导暴雨灾害应急救援工作，组织核查灾情，发布灾情以及救灾工作情况，组织、协调灾区救灾和救助受灾群众。
发展和改革、教育、工业和信息化、公安、民政、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、消防救援、通信、电力等部门、单位应当按照各自职责，做好暴雨灾害预警与响应的相关工作。
-/

/- 气象主管机构职责。暴雨天气监测和预报属于气象主管机构职责。 -/
def weatherAuthorityDuty (monitoring forecasting : Bool) : Bool :=
  monitoring || forecasting

theorem weatherAuthorityDuty_rule (monitoring forecasting : Bool) (h : monitoring = true) :
    weatherAuthorityDuty monitoring forecasting = true := by
  simp [weatherAuthorityDuty, h]

example : weatherAuthorityDuty true false = true := by decide
example : weatherAuthorityDuty false false = false := by decide

/- 原文
第七条　公民、法人和其他组织应当密切关注暴雨预警信号、灾害预警、安全警示和防御指引等发布情况，服从应急抢险救援指挥，配合做好人员转移和应急处置，开展防灾避险和自救互救，并应当根据暴雨预警信号，避免或者减少在暴雨发生区域的户外活动。
-/

/- 户外活动。在暴雨发生区域开展户外活动应根据预警信号避免或者减少活动。 -/
def reduceOutdoorActivity (warningSignal outdoorsInRainArea : Bool) : Bool :=
  warningSignal && outdoorsInRainArea

theorem reduceOutdoorActivity_rule (warningSignal outdoorsInRainArea : Bool) (h₁ : warningSignal = true) (h₂ : outdoorsInRainArea = true) :
    reduceOutdoorActivity warningSignal outdoorsInRainArea = true := by
  simp [reduceOutdoorActivity, h₁, h₂]

example : reduceOutdoorActivity true true = true := by decide
example : reduceOutdoorActivity true false = false := by decide

/- 原文
第九条　编制区域、流域的建设开发利用规划以及农业、林业、渔业、交通、水利、旅游、自然资源开发等规划和危险化学品企业、化工园区的建设规划时，应当统筹考虑气候可行性和暴雨灾害的风险性，避免、减轻暴雨灾害的影响。
-/

/- 规划考量。编制所列规划应统筹考虑气候可行性和暴雨灾害风险。 -/
def planningFactorsAddressed (climateFeasibility rainDisasterRisk : Bool) : Bool :=
  climateFeasibility && rainDisasterRisk

theorem planningFactorsAddressed_rule (climateFeasibility rainDisasterRisk : Bool) (h₁ : climateFeasibility = true) (h₂ : rainDisasterRisk = true) :
    planningFactorsAddressed climateFeasibility rainDisasterRisk = true := by
  simp [planningFactorsAddressed, h₁, h₂]

example : planningFactorsAddressed true true = true := by decide
example : planningFactorsAddressed true false = false := by decide

/- 原文
第十七条　应急响应启动后，市、县（市、区）人民政府可以根据应急响应级别、即将发生的突发事件的特点和可能造成的危害，采取下列一项或者多项应急措施：
（一）划定、标明暴雨灾害危险区域，采取相应封闭措施、启用应急避难场所，组织人员撤离、疏散，开展自救互救；
（二）及时发布避险意见和风险提示；
（三）关闭或者限制使用易受暴雨灾害危害的场所；
（四）停止户外集体活动、停课、停工、停业、停运；
（五）组织修建抢险救灾临时工程，保障道路、通信、供电、供水、供气、供热等设施的安全和正常运行；
（六）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
（七）临时征用房屋、运输工具、设施设备和场地等；
（八）责令有关部门、单位和消防救援队伍、专业应急救援队伍、地方应急救援队伍等进入应急待命状态；
（九）法律、法规规定的其他措施。
-/

/- 政府风险提示。应急响应启动后，市县政府可以按应急响应级别等因素及时发布风险提示。 -/
def mayIssueRiskNotice (responseStarted riskNoticeSelected : Bool) : Bool :=
  responseStarted && riskNoticeSelected

theorem mayIssueRiskNotice_rule (responseStarted riskNoticeSelected : Bool) (h₁ : responseStarted = true) (h₂ : riskNoticeSelected = true) :
    mayIssueRiskNotice responseStarted riskNoticeSelected = true := by
  simp [mayIssueRiskNotice, h₁, h₂]

example : mayIssueRiskNotice true true = true := by decide
example : mayIssueRiskNotice true false = false := by decide

/- 原文
第十九条　暴雨灾害应急保障物资实行分级储备、分级管理和分级负担制度，市、县（市、区）人民政府以及乡镇人民政府、街道办事处应当采取自行储备，或者依法委托企业、其他组织代为储备等形式，保障抢险救援物资、生活类救灾物资、救援队伍保障物资、生活必需品和应急处置装备的生产、供给。
-/

/- 应急物资储备形式。政府可以自行储备，或者依法委托企业、其他组织代为储备。 -/
def authorizedStockpilingForm (selfManaged lawfullyDelegated : Bool) : Bool :=
  selfManaged || lawfullyDelegated

theorem authorizedStockpilingForm_rule (selfManaged lawfullyDelegated : Bool) (h : selfManaged = true) :
    authorizedStockpilingForm selfManaged lawfullyDelegated = true := by
  simp [authorizedStockpilingForm, h]

example : authorizedStockpilingForm true false = true := by decide
example : authorizedStockpilingForm false false = false := by decide

/- 原文
第三十四条　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府或者有关部门责令改正；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：
（一）未按照规定采取暴雨灾害预防措施的；
（二）不服从所在地人民政府及其有关部门发布的暴雨灾害应急处置决定、命令，或者不配合实施其依法采取的暴雨灾害应急措施的。
-/

/- 责令改正。未采取规定的预防措施或不配合依法采取的应急措施可触发责令改正。 -/
def correctionGround (preventionOmitted lawfulMeasuresNotCooperatedWith : Bool) : Bool :=
  preventionOmitted || lawfulMeasuresNotCooperatedWith

theorem correctionGround_rule (preventionOmitted lawfulMeasuresNotCooperatedWith : Bool) (h : preventionOmitted = true) :
    correctionGround preventionOmitted lawfulMeasuresNotCooperatedWith = true := by
  simp [correctionGround, h]

example : correctionGround true false = true := by decide
example : correctionGround false false = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市暴雨灾害预警与响应条例»
