import Std

/- 《柳州市农贸市场管理条例》
柳州市人民代表大会 · 索引公布日 2023-06-12，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市农贸市场管理条例»

/- 原文
第五条　市场监督管理部门主管农贸市场的监督管理工作，负责农贸市场管理协调的日常工作，受理消费投诉和举报，监督管理市场内食品安全、经营秩序、环境卫生等工作。
商务主管部门负责组织编制农贸市场专项规划，制定农贸市场建设规范，指导督促农贸市场建设和升级改造工作。
卫生健康主管部门负责监督指导农贸市场爱国卫生、病媒生物预防控制和公共卫生事件处置等工作。
农业农村主管部门负责农贸市场动物防疫条件的监督检查，指导农贸市场重大动物疫病防控工作。
城市管理综合执法部门负责农贸市场周边环境卫生的日常监督管理和市容环境整治工作。
公安、自然资源和规划、住房和城乡建设、应急管理、林业和园林、生态环境等部门，按照各自职责做好农贸市场监督管理工作。
-/

/- 投诉举报受理。限定市场监督管理部门受理农贸市场消费投诉和举报的职责。 -/
def marketSupervisionReceives (atMarket complaint report : Bool) : Bool := atMarket && (complaint || report)
theorem marketSupervisionReceivesRule (atMarket complaint report : Bool) (h₁ : atMarket = true) (h₂ : report = true) :
    marketSupervisionReceives atMarket complaint report = true := by simp [marketSupervisionReceives, *]
example : marketSupervisionReceives true false true = true := by decide
example : marketSupervisionReceives false true true = false := by decide

/- 原文
第十四条　本条例实施前已建成的不符合本市农贸市场建设规范的农贸市场，市、县（区）人民政府应当采取有效措施，引导、鼓励、督促农贸市场开办者进行升级改造。
-/

/- 存量市场升级。实施前已建成且不符合本市建设规范的农贸市场触发政府引导、鼓励和督促改造。 -/
def existingMarketUpgrade (builtBefore meetsCityStandards : Bool) : Bool := builtBefore && !meetsCityStandards
theorem existingMarketUpgradeRule (builtBefore meetsCityStandards : Bool) (h₁ : builtBefore = true) (h₂ : meetsCityStandards = false) :
    existingMarketUpgrade builtBefore meetsCityStandards = true := by simp [existingMarketUpgrade, *]
example : existingMarketUpgrade true false = true := by decide
example : existingMarketUpgrade true true = false := by decide

/- 原文
第十五条　县（区）人民政府在本辖区设定用于销售农产品、农副产品的临时经营区域，应当结合农贸市场专项规划和农贸市场建设规范进行合理设置，必要时听取周边农贸市场开办者、场内经营者和村（居）民委员会、村（居）民代表等意见。
-/

/- 临时经营区域。从区县设定的农产品临时区域识别必要时听取意见的责任。 -/
def temporaryMarketConsultation (countySetting designatedProducts needed : Bool) : Bool := countySetting && designatedProducts && needed
theorem temporaryMarketConsultationRule (countySetting designatedProducts needed : Bool) (h₁ : countySetting = true) (h₂ : designatedProducts = true) (h₃ : needed = true) :
    temporaryMarketConsultation countySetting designatedProducts needed = true := by simp [temporaryMarketConsultation, *]
example : temporaryMarketConsultation true true true = true := by decide
example : temporaryMarketConsultation true true false = false := by decide

/- 原文
第二十一条　农贸市场开办者应当建立健全并组织落实市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、受理投诉举报等管理制度；在农贸市场显著位置设置宣传栏和公示栏，公布农贸市场基本信息、服务项目、收费标准、管理制度、食品安全信息、投诉举报电话等有关事项。
-/

/- 市场信息公示。刻画市场显著位置设置宣传栏和公示栏的要求。 -/
def marketBoards (conspicuous publicityBoard noticeBoard : Bool) : Bool := conspicuous && publicityBoard && noticeBoard
theorem marketBoardsRule (conspicuous publicityBoard noticeBoard : Bool) (h₁ : conspicuous = true) (h₂ : publicityBoard = true) (h₃ : noticeBoard = true) :
    marketBoards conspicuous publicityBoard noticeBoard = true := by simp [marketBoards, *]
example : marketBoards true true true = true := by decide
example : marketBoards true true false = false := by decide

/- 原文
第二十三条　农贸市场开办者应当承担下列食品安全管理责任：
（一）配备专职或者兼职食品安全管理人员、专业技术人员，明确场内经营者的食品安全管理责任，组织食品安全知识培训；
（二）建立食品场内经营者档案，如实记录场内经营者名称或者姓名、社会信用代码或者身份证号码、联系方式、住所、食用农产品主要品种、进货渠道、产地等信息，信息保存期限不少于食品场内经营者停止销售后六个月；
（三）查验食用农产品产地证明或者购货凭证、合格证明文件；对无法提供相关文件的食用农产品，应当进行抽样检验或者快速检测，检验检测合格的，方可入场销售，但是农民个人销售其自产自销的少量食用农产品除外；
（四）配备检验设备和检验人员，或者委托具有资质的食品检验机构，开展食用农产品抽样检验或者快速检测；
（五）法律、法规规定的其他责任。
-/

/- 经营者档案保存。刻画停止销售后不少于六个月的档案保存期限。 -/
def sufficientRetention (months : Nat) : Prop := 6 ≤ months
theorem sixMonthsSuffice : sufficientRetention 6 := by unfold sufficientRetention; decide
example : sufficientRetention 7 := by unfold sufficientRetention; decide
example : ¬ sufficientRetention 5 := by unfold sufficientRetention; decide

/- 原文
第二十四条　农贸市场开办者应当承担下列公共安全管理责任：
（一）按照标准配置完好有效的消防设施、器材，设置消防安全标志，确定消防安全管理人员，组织实施消防安全管理工作；
（二）建立健全并落实生产安全事故隐患排查治理制度，及时发现并消除事故隐患，事故隐患排查治理情况应当如实记录，并向场内经营者通报；制定突发事件应急预案，定期组织开展应急培训和应急演练，加强安全检查与保障；
（三）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
（四）法律、法规规定的其他责任。
-/

/- 事故隐患记录与通报。仅刻画事故隐患排查治理情况的如实记录及经营者通报。 -/
def hazardRecords (recordedTruthfully notifiedOperators : Bool) : Bool := recordedTruthfully && notifiedOperators
theorem hazardRecordsRule (recordedTruthfully notifiedOperators : Bool) (h₁ : recordedTruthfully = true) (h₂ : notifiedOperators = true) :
    hazardRecords recordedTruthfully notifiedOperators = true := by simp [hazardRecords, *]
example : hazardRecords true true = true := by decide
example : hazardRecords true false = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市农贸市场管理条例»


/- 《柳州市农贸市场管理条例》
柳州市人民代表大会 · 索引公布日 2023-06-12，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市农贸市场管理条例».Extra26

/- 原文
第二十六条　农贸市场开办者应当按照防疫要求，承担防疫责任：
（一）落实传染病疫情、重大动物疫病防控管理工作；
（二）做好农贸市场防疫消毒和病媒生物防控工作，完善和落实防范、消除病媒生物的制度和措施；
（三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
（四）法律、法规规定的其他义务。
-/

/- 第二十六条首句。农贸市场开办者应当按照防疫要求承担防疫责任。 -/
inductive MarketRole where
  | operator
  | individualVendor
  deriving DecidableEq

def bearsPreventionDuty (role : MarketRole) : Bool :=
  decide (role = .operator)

theorem marketOperatorHasDuty : bearsPreventionDuty .operator = true := by
  decide

example : bearsPreventionDuty .operator = true := by decide
example : bearsPreventionDuty .individualVendor = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市农贸市场管理条例».Extra26
