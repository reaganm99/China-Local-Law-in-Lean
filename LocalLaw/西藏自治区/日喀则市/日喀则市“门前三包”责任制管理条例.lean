import Std

/- 《日喀则市“门前三包”责任制管理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2019-12-01，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市“门前三包”责任制管理条例»

/- 原文
第二条　本条例所称“门前三包”责任制管理是指，责任人对责任区域内的环境卫生、绿化美化和市容秩序履行相应维护管理的责任要求。
-/

/- 责任制定义。责任区域管理包含环境卫生、绿化美化和市容秩序。 -/
def threeDuties (sanitation landscaping order : Bool) : Bool :=
  sanitation && landscaping && order

theorem threeDutiesRule (a b : Bool) : threeDuties a b false = false := by
  simp [threeDuties]

example : threeDuties true true true = true := by decide
example : threeDuties true false true = false := by decide

/- 原文
第四条　“门前三包”责任制管理，应当签订目标责任书，明确责任人、责任区域、标准以及相应的责任。
-/

/- 责任书。签订责任书并明确责任人、责任区域、标准和责任。 -/
def responsibilityAgreement (signed actor area standard duties : Bool) : Bool :=
  signed && actor && area && standard && duties

theorem responsibilityAgreementRule (a b c d : Bool) : responsibilityAgreement false a b c d = false := by
  simp [responsibilityAgreement]

example : responsibilityAgreement true true true true true = true := by decide
example : responsibilityAgreement true true true false true = false := by decide

/- 原文
第六条　城市管理部门是本行政区域内“门前三包”责任制管理的主管部门，负责组织实施本条例。
市城市管理部门负责全市“门前三包”责任制管理的组织实施和监督检查工作，查处职责范围内的“门前三包”责任制管理违法行为。
县（区）城市管理部门负责本辖区内“门前三包”责任制管理的组织实施和监督检查以及违法行为的查处。
乡（镇）人民政府、街道办事处应当按照属地管理原则划定责任区域，与责任人签订“门前三包”责任书并监督执行。
生态环境、住房和城乡建设、林业和草原、公安、新闻宣传、市场监督管理、卫生健康等部门，按照各自职责做好“门前三包”责任制管理的相关工作。
-/

/- 属地实施。乡镇政府与街道办事处划定属地责任区，签订责任书并监督执行。 -/
def localThreeDutiesAdministration (areasAssigned agreementsSigned supervised : Bool) : Bool :=
  areasAssigned && agreementsSigned && supervised

theorem localThreeDutiesAdministrationRule (a b : Bool) : localThreeDutiesAdministration a b false = false := by
  simp [localThreeDutiesAdministration]

example : localThreeDutiesAdministration true true true = true := by decide
example : localThreeDutiesAdministration true true false = false := by decide

/- 原文
第七条　“门前三包”责任制管理的主要内容：
（一）包环境卫生：责任区域内无污物、油渍、废弃物和积水；建（构）筑物临街的墙体、门窗、橱窗、门面招牌和灯饰保持整洁；建（构）筑物临街的屋檐、窗檐、顶棚无灰垢和积存垃圾；遇冰雪天气，及时清除门前冰雪；建筑（装修）工地围挡施工，砂石、土方、水泥等遮盖管理。
（二）包绿化美化：责任区域内无乱张贴、乱涂写、乱刻画、乱吊挂，无乱设广告；树木和公共设施上无晾晒；无损坏花草、树木行为；无破坏绿化设施和占用绿地行为；门面招牌画面、字体无残缺，灯光显示完整；设置空调外机、防盗网（窗）等附属设施应当符合相关规定。
（三）包市容秩序：责任区域内无乱设摊点、乱搭建、乱堆放，无环境噪声污染，无出店经营；无乱停乱放；无侵占、损坏或者擅自拆除、迁移、封闭市政、环境卫生设施；无擅自挖掘、占用人行道；不得擅自设置路障等妨碍通行的设施；无放置占道灯箱、指示牌；不得在责任区域内从事洗车、生产、加工等经营活动。
-/

/- 责任内容。选取门前冰雪清除、保护绿地和人行道通行义务。 -/
def threeDutiesExamples (snowOrIce clearedPromptly occupiesGreenSpace obstructsWalkway : Bool) : Bool :=
  (!snowOrIce || clearedPromptly) && !occupiesGreenSpace && !obstructsWalkway

theorem threeDutiesExamplesRule (a b c : Bool) : threeDutiesExamples a b c true = false := by
  simp [threeDutiesExamples]

example : threeDutiesExamples true true false false = true := by decide
example : threeDutiesExamples true false false false = false := by decide

/- 原文
第十条　“门前三包”责任制管理的责任人包括：本市行政区域内城市建成区以及确定实行城市化管理区域内临街的机关、团体、部队、企事业单位、个体工商户、集贸市场开办单位、建筑工地建设单位、拆迁工地施工单位、居民住户等。
“门前三包”责任制管理按照下列原则确定责任人：
（一）道路两侧由建（构）筑物产权人负责，产权人、管理人、使用人之间有约定的，由约定的责任人负责。
（二）火车站、汽车站、停车场、集贸市场、旅游景区、公园、体育场、展览展销场所、报刊亭、警务亭、广场、公共绿地、公共厕所，由经营或者管理单位负责。
（三）建筑工地由建设单位负责。
（四）住宅小区由物业管理单位负责，没有物业管理单位的由产权人负责。
-/

/- 住宅小区责任人。有物业管理单位的由该单位负责，否则由产权人负责。 -/
def communityDutyHolder (hasPropertyManager candidateIsManager candidateIsOwner : Bool) : Bool :=
  (hasPropertyManager && candidateIsManager) || (!hasPropertyManager && candidateIsOwner)

theorem communityDutyHolderRule (manager owner : Bool) : communityDutyHolder false manager owner = owner := by
  simp [communityDutyHolder]

example : communityDutyHolder false false true = true := by decide
example : communityDutyHolder true false true = false := by decide

/- 原文
第十五条　市、县（区）人民政府应当建立 “门前三包”责任制管理奖励机制，对责任落实成绩突出的，予以表彰、奖励。
-/

/- 表彰奖励。对责任落实成绩突出的责任人予以表彰、奖励。 -/
def threeDutiesReward (isResponsible outstanding : Bool) : Bool :=
  isResponsible && outstanding

theorem threeDutiesRewardRule (a : Bool) : threeDutiesReward a false = false := by
  simp [threeDutiesReward]

example : threeDutiesReward true true = true := by decide
example : threeDutiesReward true false = false := by decide

/- 原文
第二十二条　责任人年度内因违反本条例受到两次以上处
罚的，由城市管理部门挂牌警示。
-/

/- 挂牌警示。责任人年度内因违反条例受罚至少两次，由城市管理部门挂牌警示。 -/
def postedWarning (annualPenalties : Nat) : Bool :=
  decide (2 ≤ annualPenalties)

theorem postedWarningRule  : postedWarning 2 = true := by
  simp [postedWarning]

example : postedWarning 2 = true := by decide
example : postedWarning 1 = false := by decide

/- 原文
第二十三条　在“门前三包”责任制管理工作中，国家工作人员玩忽职守、滥用职权、徇私舞弊的，给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 工作人员责任。工作中玩忽职守、滥用职权或徇私舞弊的国家工作人员受到处分。 -/
def staffDiscipline (stateWorker neglect abuse favoritism : Bool) : Bool :=
  stateWorker && (neglect || abuse || favoritism)

theorem staffDisciplineRule (a b c : Bool) : staffDiscipline false a b c = false := by
  simp [staffDiscipline]

example : staffDiscipline true true false false = true := by decide
example : staffDiscipline true false false false = false := by decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市“门前三包”责任制管理条例»
