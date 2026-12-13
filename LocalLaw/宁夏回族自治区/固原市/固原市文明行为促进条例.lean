import Std

/- 《固原市文明行为促进条例》
固原市人民代表大会常务委员会 · 索引公布日 2023-08-07，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市文明行为促进条例»

/- 原文
第六条　单位和组织应当支持和参与文明行为促进工作：
（一）开展群众性精神文明创建活动，选树道德模范等精神文明先进典型；
（二）根据本行业、本单位特点，制定文明公约、道德守则和行业规范等；
（三）将文明行为规范纳入学校教育、入职培训、岗位培训内容，开展文明行为教育；
（四）用人单位在同等条件下可以优先录用和聘用各类先进人物；
（五）承担文明行为促进工作职责的主管部门，可以在公民中聘请文明行为义务监督员，协助做好文明行为宣传教育工作，制止和纠正不文明行为；
（六）有条件的场所和单位设立爱心服务点，设置独立的母婴室，配备自动体外除颤仪等急救设备，为需要帮助的公民提供便利服务；
（七）其他相关文明行为促进工作。
-/

/- 第四项优先录用和聘用。同等条件下，用人单位可以优先录用和聘用先进人物。 -/
def preferredHiringAllowed (equalConditions advancedPerson : Bool) : Bool :=
  equalConditions && advancedPerson

theorem preferredHiringAllowedCase (advancedPerson : Bool) : preferredHiringAllowed false advancedPerson = false := by
  simp [preferredHiringAllowed]

example : preferredHiringAllowed true true = true := by decide
example : preferredHiringAllowed false true = false := by decide

/- 原文
第九条　市、县（区）人民政府及其有关部门（单位）应当科学规划、合理布局、建设完善下列公共基础设施、服务设施：
（一）道路、桥梁、公共交通工具、非机动车道、交通标志标线、电子监控等交通设施；
（二）人行横道、过街天桥、绿化照明和机动车、非机动车、电动自行车停车泊位、充电桩等市政设施；
（三）盲道、缘石坡道、残疾人专用停车位等无障碍设施；
（四）公共厕所、生活垃圾分类处置、污水收集处理等环卫设施；
（五）新时代文明实践中心（所、站）、规划馆、体育场（馆）、图书馆、文化馆、博物馆、美术馆、音乐馆、科技馆、影剧院等公共文化服务设施；
（六）社会主义核心价值观、创建文明城市等公益广告宣传设施；
（七）窗口单位和公共场所设置母婴室、无障碍卫生间、志愿服务站等便民设施设备；
（八）其他与文明行为促进工作有关的设施。
-/

/- 第三项无障碍设施。市县区人民政府及其有关部门单位负有规划、合理布局及建设完善无障碍设施的职责。 -/
def accessibilityDutyMet (coveredBody planned properlyLocated builtAndImproved : Bool) : Bool :=
  !coveredBody || (planned && properlyLocated && builtAndImproved)

theorem accessibilityDutyMetCase  : accessibilityDutyMet true true true false = false := by
  simp [accessibilityDutyMet]

example : accessibilityDutyMet true true true true = true := by decide
example : accessibilityDutyMet true true true false = false := by decide

/- 原文
第十条　公民应当遵守下列文明行为：
（一）爱国守法，明礼诚信，团结友善，勤俭自强，敬业奉献；
（二）邻里和睦，相互尊重，互帮互助，和谐相处，家庭和美，尊老爱幼，夫妻和睦，传承家风；
（三）移风易俗，文明节庆，文明嫁娶，文明祭祀，绿色殡葬；
（四）文明上网，理性表达，传播先进文化，抵制网络暴力、网络谣言、不良信息；
（五）文明用餐，拒食野味，节约粮食，使用公筷公勺，践行“光盘行动”；
（六）文明旅游，爱护旅游设施，尊重当地风俗，遵守景区景点秩序和旅游行为规范，服从引导管理；
（七）文明营运，保持车身内外整洁，车厢干净无异味，营运车辆驾驶人用语文明、服务规范，杜绝甩客、欺客和拒载等行为；
（八）文明服务，诚信经营，自觉履约，遵守商业道德，拒绝参与和包庇、纵容违规售卖等不文明商业活动；
（九）健康卫生，从事食品加工制作、接触直接入口食品工作的餐饮服务从业人员按规定佩戴口罩和工作衣帽；
（十）垃圾分类，单位或者个人在指定地点分类投放生活垃圾，生活垃圾收集、运输单位分类收集、运输生活垃圾。
-/

/- 第十项生活垃圾投放。单位或者个人应当在指定地点分类投放生活垃圾。 -/
def householdWasteDeposit (designatedPlace sorted : Bool) : Bool :=
  designatedPlace && sorted

theorem householdWasteDepositCase (sorted : Bool) : householdWasteDeposit false sorted = false := by
  simp [householdWasteDeposit]

example : householdWasteDeposit true true = true := by decide
example : householdWasteDeposit false true = false := by decide

/- 原文
第十一条　在全社会倡导下列文明行为：
（一）绿色生活，参与全民阅读、全民健身、爱国卫生运动等活动，践行文明健康绿色环保生活方式；
（二）低碳出行，优先选择步行、骑行、乘坐公共交通工具，爱护和合理使用共享交通工具；
（三）理性消费，优先使用可循环利用的产品，拒绝过度包装，减少使用一次性消费品；
（四）传承文脉，保护历史文化遗址遗迹和传统村落、古村落、古树名木，保护城乡特色风貌；
（五）志愿服务，参与邻里互助、扶贫济困、扶老救孤、恤病助残、助医助学、生态保护、乡村振兴、社区治理、法律服务、赛会服务等志愿服务活动；
（六）匡扶正义，拾金不昧，救死扶伤，助人为乐，弘扬正气；
（七）无偿献血，捐献造血干细胞、人体器官（组织）、遗体；
（八）其他有益于社会文明进步的行为。
-/

/- 第二项低碳出行倡导。步行、骑行、公共交通均为倡导优先选择的出行方式。 -/
def preferredTravelMode (walking cycling publicTransport : Bool) : Bool :=
  walking || cycling || publicTransport

theorem preferredTravelModeCase  : preferredTravelMode false false true = true := by
  simp [preferredTravelMode]

example : preferredTravelMode false true false = true := by decide
example : preferredTravelMode false false false = false := by decide

/- 原文
第二十一条　违反本条例第十三条第一项、第二项、第三项规定，行人未走人行道或者未按照规定靠路边行走、横过机动车道的，由公安交通管理部门处警告或者十元罚款，未按交通信号指示通行，跨越、倚坐道路隔离设施的，由公安交通管理部门处警告或者三十元罚款；驾驶非机动车违反规定停放的，由公安交通管理部门处二十元罚款，未依法登记、悬挂号牌上道路行驶的，由公安交通管理部门处三十元罚款；驾驶机动车违反规定停车或者临时停车，妨碍其他车辆、行人通行的，行经人行横道，不按规定减速、停车、避让行人的，由公安交通管理部门处一百元罚款。
-/

/- 行人违反交通信号的处罚。公安交通管理部门对未按交通信号指示通行的行人处警告或三十元罚款。 -/
def pedestrianSignalFineValid (trafficPolice : Bool) (yuan : Nat) : Bool :=
  trafficPolice && decide (yuan = 30)

theorem pedestrianSignalFineValidCase  : pedestrianSignalFineValid true 30 = true := by
  simp [pedestrianSignalFineValid]

example : pedestrianSignalFineValid true 30 = true := by decide
example : pedestrianSignalFineValid true 10 = false := by decide

/- 原文
第二十四条　有关部门（单位）及其工作人员在文明行为促进工作中，玩忽职守、滥用职权、徇私舞弊的，由相关主管机关按照规定给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 主管机关处分。有关部门单位及其工作人员在文明行为促进工作中有玩忽职守、滥用职权或徇私舞弊行为的，由相关主管机关依规处分。 -/
def disciplineRequired (inPromotionWork neglect abuse favoritism : Bool) : Bool :=
  inPromotionWork && (neglect || abuse || favoritism)

theorem disciplineRequiredCase  : disciplineRequired true false true false = true := by
  simp [disciplineRequired]

example : disciplineRequired true false true false = true := by decide
example : disciplineRequired false true true true = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市文明行为促进条例»
