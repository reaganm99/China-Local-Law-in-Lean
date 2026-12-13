import Std

/- 《西安市预防和制止家庭暴力条例》
西安市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127eba1772b49
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
-/

namespace LocalLaw.«陕西省».«西安市».«西安市预防和制止家庭暴力条例»

/- 原文
第一条　为了加强和规范预防和制止家庭暴力工作，保护家庭成员的合法权益，建立平等、和睦的家庭关系，促进社会和谐、文明进步，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 家庭关系的立法目的。以建立平等、和睦的家庭关系为目的之一 -/
def article1Rule (equal harmonious : Bool) : Bool :=
  equal && harmonious

theorem article1Criterion (equal : Bool) : article1Rule equal false = false := by cases equal <;> decide

example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide

/- 原文
第三条　本条例所称的家庭暴力，是指行为人以殴打、捆绑、残害、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为。
本条例所称的预防和制止家庭暴力，是指为防止家庭暴力行为的发生所进行的活动。
-/

/- 家庭暴力的伤害结果条件。行为给其家庭成员造成一定身体或精神等伤害是定义所需的结果 -/
def article3Rule (familyMember physicalHarm mentalHarm otherHarm : Bool) : Bool :=
  familyMember && (physicalHarm || mentalHarm || otherHarm)

theorem article3Criterion (physical mental other : Bool) : article3Rule false physical mental other = false := rfl

example : article3Rule true false true false = true := by decide
example : article3Rule false true true true = false := by decide

/- 原文
第七条　预防和制止家庭暴力是全社会的共同责任。
任何组织和个人都有劝阻、制止或者向有关部门控告和举报家庭暴力行为的权利和义务。
-/

/- 组织及个人的权利义务所涵盖的行为。共同责任涵盖劝阻、制止或向有关部门控告和举报 -/
def article7Rule (dissuasion intervention complaint report : Bool) : Bool :=
  dissuasion || intervention || complaint || report

theorem article7Criterion (intervention complaint report : Bool) : article7Rule true intervention complaint report = true := rfl

example : article7Rule false false false true = true := by decide
example : article7Rule false false false false = false := by decide

/- 原文
第十三条　医疗机构对家庭暴力受害人应当及时治疗，做好诊疗记录，出具诊断证明。
-/

/- 医疗机构的书面记录义务。对受害人做好诊疗记录并出具诊断证明 -/
def article13Rule (recordsKept certificateIssued : Bool) : Bool :=
  recordsKept && certificateIssued

theorem article13Criterion (recorded : Bool) : article13Rule recorded false = false := by cases recorded <;> decide

example : article13Rule true true = true := by decide
example : article13Rule true false = false := by decide

/- 原文
第十四条　中小学、幼儿园应当为遭受家庭暴力的未成年人提供帮助和保护，必要时向公安机关报案。
-/

/- 学校和幼儿园报案。未成年受害人在有必要时由中小学或幼儿园向公安机关报案 -/
def article14Rule (schoolOrKindergarten minorVictim reportingNecessary : Bool) : Bool :=
  schoolOrKindergarten && minorVictim && reportingNecessary

theorem article14Criterion (school minor : Bool) : article14Rule school minor false = false := by cases school <;> cases minor <;> decide

example : article14Rule true true true = true := by decide
example : article14Rule true true false = false := by decide

/- 原文
第十八条　各级司法行政部门、法律援助机构应当为经济困难无力诉讼的家庭暴力受害人，提供法律服务和法律援助。
-/

/- 法律服务和法律援助对象。受害人经济困难且无力诉讼的，由司法行政部门、法律援助机构提供服务和援助 -/
def article18Rule (victim financialHardship unableToLitigate : Bool) : Bool :=
  victim && financialHardship && unableToLitigate

theorem article18Criterion (victim unable : Bool) : article18Rule victim false unable = false := by cases victim <;> cases unable <;> decide

example : article18Rule true true true = true := by decide
example : article18Rule true false true = false := by decide

/- 原文
第二十条　家庭暴力施暴人所在单位接到受害人投诉后，应当对施暴人进行批评教育，责令改正，并视情节轻重给予相应处理。
-/

/- 施暴人单位收到投诉后的固定措施。受到害人投诉后，单位必须批评教育并责令改正 -/
def article20Rule (criticismAndEducation correctionOrdered : Bool) : Bool :=
  criticismAndEducation && correctionOrdered

theorem article20Criterion (educated : Bool) : article20Rule educated false = false := by cases educated <;> decide

example : article20Rule true true = true := by decide
example : article20Rule true false = false := by decide

/- 原文
第二十一条　社区居民委员会、村民委员会和家庭暴力施暴人所在单位，对家庭暴力受害人提出的请求，不及时处理，又不向有关部门反映的，对直接责任人给予批评教育，责令改正。
-/

/- 对直接责任人员的处理条件。规定单位对受害人请求既未及时处理也未上报时，直接责任人受到批评教育并被责令改正 -/
def article21Rule (coveredEntity victimRequest timelyHandling reported directlyResponsible : Bool) : Bool :=
  coveredEntity && victimRequest && !timelyHandling && !reported && directlyResponsible

theorem article21Criterion (responsible : Bool) : article21Rule true true false true responsible = false := rfl

example : article21Rule true true false false true = true := by decide
example : article21Rule true true false true true = false := by decide

/- 原文
第二十二条　有法定职责制止和处理家庭暴力行为的机关和组织，接到举报、报案和控告后，不及时制止和处理，导致矛盾激化，造成严重后果的，依法追究有关责任人的法律责任。
-/

/- 有关责任人的法律责任条件。有职责机关组织收到举报、报案或控告后未及时履职，导致矛盾激化并造成严重后果时依法追责 -/
def article22Rule (statutoryDuty receivedNotice untimelyResponse escalated seriousConsequence : Bool) : Bool :=
  statutoryDuty && receivedNotice && untimelyResponse && escalated && seriousConsequence

theorem article22Criterion : article22Rule true true true true false = false := rfl

example : article22Rule true true true true true = true := by decide
example : article22Rule true true true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市预防和制止家庭暴力条例»
