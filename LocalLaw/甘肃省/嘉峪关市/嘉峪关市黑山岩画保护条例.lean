import Std

/- 《嘉峪关市黑山岩画保护条例》
嘉峪关市人民代表大会常务委员会 · 索引公布日 2020-04-13，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市黑山岩画保护条例»

/- 原文
第四条　黑山岩画保护范围按照甘肃省人民政府公布的范围确定，建设控制地带按照甘肃省文物行政主管部门会同省住房和城乡建设部门公布的范围确定。
-/

/- 两类范围的公布主体。保护范围依省政府公布，建设控制地带依省文物主管部门会同省住建部门公布。 -/
def bothDesignationsSupported (protectionScopePublishedByProvince controlZoneJointlyPublished : Bool) : Bool := protectionScopePublishedByProvince && controlZoneJointlyPublished
theorem bothDesignationsSupportedBoundary (v : Bool) : bothDesignationsSupported v true = v := by cases v <;> rfl
example : bothDesignationsSupported true true = true := by decide
example : bothDesignationsSupported false true = false := by decide

/- 原文
第七条　市黑山岩画保护管理机构行使下列职责：
（一）贯彻执行有关法律、法规、规章和政策；
（二）组织实施黑山岩画保护规划，提出岩画保护利用的科学建议；
（三）负责黑山岩画的传承保护、岩画病害研究、学术研究及展示利用、宣传推广、文创产品开发等，充分应用新技术、新材料提高文物保护水平和效率；
（四）在黑山岩画保护区域边界设立保护标志、界桩、界碑、警示碑、标语及其他保护设施，并管理基础设施及其他公共设施建设；
（五）制定黑山岩画保护管理应急预案，参与处置危及黑山岩画安全的突发事件；
（六）对黑山岩画分布较为集中的区域，应当采取人防、技防和其他防控手段进行保护；对零星分布、不可移动且自然风化严重、濒临损毁的岩画，应当采取影像、摹绘和数字化等形式进行抢救性保护；对无法实施原址保护的，应当依法迁移至市文物行政主管部门指定的国有文物收藏单位收藏;
（七）依法保护文物安全；
（八）建立黑山岩画保护巡查制度，根据黑山岩画分布情况，聘请文物保护员依法实施巡查保护，开展调查、监测、巡查等日常管理工作；
（九）建立黑山岩画保护档案，利用先进技术，实现档案数字化；
（十）接到公民、法人和其他组织在黑山岩画保护规划范围以外发现岩画或者疑似岩画报告后，立即赶赴现场，采取临时保护措施，必要时可通知公安部门协助保护现场;
（十一）行使市文物行政主管部门授予或委托的其他职责。
-/

/- 岩画档案。市黑山岩画保护管理机构建立保护档案并实现档案数字化。 -/
def archiveDutiesMet (recordsEstablished archiveDigitized : Bool) : Bool := recordsEstablished && archiveDigitized
theorem archiveDutiesMetBoundary (v : Bool) : archiveDutiesMet v true = v := by cases v <;> rfl
example : archiveDutiesMet true true = true := by decide
example : archiveDutiesMet false true = false := by decide

/- 原文
第十二条　在黑山岩画保护范围内禁止下列行为：
（一）移动、损害黑山岩画保护标志、界桩、界碑及其他保护设施的行为；
（二）探矿、采矿等行为；
（三）交通、电力、水利、农业等其他建设工程类的行为；
（四）开垦植被、改变水系、存放易燃易爆物品和其他危险品等破坏生态环境的行为；
（五）取土、取石等破坏地形地貌的行为；
（六）祭祀、殡葬及驾驶机动车辆进行越野、探险等行为；
（七）建设工程或者爆破、钻探、挖掘等作业。因特殊需要组织实施的，应依法征得国家文物局同意，省人民政府批准,在充分保证黑山岩画依存环境、文化景观安全的前提下组织实施；
（八）其他可能损害黑山岩画及其所依附的岩石、崖壁的行为。
-/

/- 损坏保护标志。在保护范围内损害保护标志、界桩、界碑及其他保护设施属于禁止行为。 -/
def markerDamageProhibited (withinProtectionArea damagesProtectionMarker : Bool) : Bool := withinProtectionArea && damagesProtectionMarker
theorem markerDamageProhibitedBoundary (v : Bool) : markerDamageProhibited v true = v := by cases v <;> rfl
example : markerDamageProhibited true true = true := by decide
example : markerDamageProhibited false true = false := by decide

/- 原文
第十七条　公安、市场监督管理、文物等部门对依法收缴的黑山岩画，应当在结案后无偿移交市文物行政主管部门。
-/

/- 收缴岩画移交。对依法收缴的岩画，结案后应无偿移交市文物行政主管部门。 -/
def handoverDutyTriggered (lawfullyConfiscated caseClosed : Bool) : Bool := lawfullyConfiscated && caseClosed
theorem handoverDutyTriggeredBoundary (v : Bool) : handoverDutyTriggered v true = v := by cases v <;> rfl
example : handoverDutyTriggered true true = true := by decide
example : handoverDutyTriggered false true = false := by decide

/- 原文
第二十一条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。逾期既不申请行政复议、也不提起行政诉讼又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 强制执行申请。期限届满未申请复议、未提起诉讼且未履行处罚决定时，由作出决定的机关申请法院强制执行。 -/
def courtEnforcementApplicationRequired (expired review litigation performed : Bool) : Bool :=
  expired && !review && !litigation && !performed
theorem reviewPreventsApplication (expired litigation performed : Bool) :
    courtEnforcementApplicationRequired expired true litigation performed = false := by
  cases expired <;> rfl
example : courtEnforcementApplicationRequired true false false false = true := by decide
example : courtEnforcementApplicationRequired true false false true = false := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市黑山岩画保护条例»
