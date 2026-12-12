import Std

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
重庆市人民代表大会常务委员会 · 国家库快照版本 4028855b61cc679a0161cc7b23b2005a
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
-/

namespace LocalLaw.«重庆市».«重庆市实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第五条　国家机关工作人员在会议、接受媒体采访等面向公众的发言及公务活动中，应当使用普通话。
国家机关、社会团体和企事业单位的名称牌、标牌、指示牌、电子屏幕、标语、公文、印章等应当使用规范汉字。
-/

/- 第五条第一款。国家机关工作人员面向公众发言或在公务活动中应当使用普通话 -/
def mandarinForOfficialSpeech (official publicSpeech onOfficialDuty : Bool) : Bool :=
  official && (publicSpeech || onOfficialDuty)

theorem officialSpeechRequirement (publicSpeech onOfficialDuty : Bool) :
    mandarinForOfficialSpeech true publicSpeech onOfficialDuty =
      (publicSpeech || onOfficialDuty) := by
  rfl

example : mandarinForOfficialSpeech true false true = true := by decide
example : mandarinForOfficialSpeech false true true = false := by decide
example : mandarinForOfficialSpeech true false false = false := by decide

/- 原文
第八条　以汉语文出版的各类图书、报纸、期刊、电子和网络出版物、音像制品等出版物的报头（名）、刊名、封皮、内文、广告等应当使用规范汉字，音像制品、有声的电子和网络出版物等应当使用普通话。
新闻出版部门应当将国家通用语言文字的使用情况作为出版物编校质量考评和检查的内容，作为评选优秀出版物的重要条件,但符合本办法第二条第二款、第三款规定的出版物除外。
-/

/- 第八条第二款。出版物语言文字使用通常纳入编校质量考评检查和优秀出版物评选，符合第二条第二款或第三款的出版物除外 -/
def assessPublicationLanguage (minorityLanguageException otherArticleTwoException : Bool) :
    Bool :=
  !(minorityLanguageException || otherArticleTwoException)

theorem publicationException (minority other : Bool) :
    assessPublicationLanguage minority other = false ↔ minority = true ∨ other = true := by
  cases minority <;> cases other <;> decide

example : assessPublicationLanguage false false = true := by decide
example : assessPublicationLanguage true false = false := by decide
example : assessPublicationLanguage false true = false := by decide

/- 原文
第十条　鼓励公民使用普通话，努力提高普通话水平。1954年1月1日以后出生的下列人员，其普通话水平应当逐步达到相应的等级标准：
（一）国家机关工作人员的普通话达到三级甲等水平；
（二）学校、幼儿园及其他教育机构的教师的普通话达到二级以上水平，其中语文教师和对外汉语教学教师的普通话达到二级甲等水平，担任普通话教学的教师普通话达到一级水平；
（三）广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话达到一级水平，其中市级电台、电视台播音员和节目主持人的普通话达到一级甲等水平；
（四）公共服务行业中的播音员、解说员、导游员、话务员等岗位人员的普通话达到二级水平；
（五）大学、中等职业学校学生毕业时的普通话达到三级甲等以上水平，其中教师教育类汉语言文学专业学生毕业时的普通话达到二级甲等水平，教师教育类其他专业学生以及非教师教育类与口语表达密切相关的专业的学生，毕业时的普通话达到二级水平。
-/

/- 第十条第二、三项。1954年1月1日以后出生的教育机构教师及相关广电影视人员逐步达到对应等级 -/
inductive LanguageRole where
  | generalTeacher | chineseTeacher | chineseAsForeignLanguageTeacher | mandarinTeacher
  | broadcasterHostOrActor | municipalBroadcasterOrHost
  deriving DecidableEq

inductive GradeTarget where
  | levelTwoOrAbove | levelTwoA | levelOne | levelOneA
  deriving DecidableEq

def mandarinGradeTarget (birthDateYYYYMMDD : Nat) (role : LanguageRole) :
    Option GradeTarget :=
  if birthDateYYYYMMDD > 19540101 then
    some (match role with
      | .generalTeacher => .levelTwoOrAbove
      | .chineseTeacher | .chineseAsForeignLanguageTeacher => .levelTwoA
      | .mandarinTeacher | .broadcasterHostOrActor => .levelOne
      | .municipalBroadcasterOrHost => .levelOneA)
  else none

theorem mandarinGradeAfterCutoff (date : Nat) (later : date > 19540101) :
    mandarinGradeTarget date .municipalBroadcasterOrHost = some .levelOneA ∧
    mandarinGradeTarget date .broadcasterHostOrActor = some .levelOne := by
  simp [mandarinGradeTarget, later]

example : mandarinGradeTarget 19540102 .chineseTeacher = some .levelTwoA := by decide
example : mandarinGradeTarget 19540101 .chineseTeacher = none := by decide
example : mandarinGradeTarget 19750521 .mandarinTeacher = some .levelOne := by decide

/- 原文
第十四条　违反本办法第五条、第六条第一款和第二款、第七条、第八条第一款和第九条第二款规定的，属于单位责任的，由语言文字工作部门责令改正；拒不改正的，予以通报批评。属于个人责任的，由其所在单位予以批评教育；拒不改正的，由其所在单位作出处理。
违反本办法第十一条第一款规定的，由民政部门责令改正；拒不改正的，依据有关法律、法规进行处理。
违反本办法第十二条规定的，由工商部门责令改正；拒不改正的，依据有关法律、法规进行处理。
违反本办法第十三条规定的，由质量技术监督部门责令改正。
-/

/- 第十四条第一款。所列违规按单位责任或个人责任分别确定纠正或教育措施，拒不改正时分别适用后续措施 -/
inductive LanguageProvision where
  | articleFive | articleSixFirstOrSecond | articleSeven | articleEightFirst
  | articleNineSecond | other
  deriving DecidableEq

inductive LanguageEnforcement where
  | orderCorrection | publicCriticism | educationByEmployer | actionByEmployer
  deriving DecidableEq

def listedViolationMeasure (provision : LanguageProvision) (unitResponsible refuses : Bool) :
    Option LanguageEnforcement :=
  match provision with
  | .other => none
  | _ =>
    match unitResponsible, refuses with
    | true, false => some .orderCorrection
    | true, true => some .publicCriticism
    | false, false => some .educationByEmployer
    | false, true => some .actionByEmployer

theorem listedViolationRefusal (provision : LanguageProvision) (listed : provision ≠ .other) :
    listedViolationMeasure provision true true = some .publicCriticism ∧
    listedViolationMeasure provision false true = some .actionByEmployer := by
  cases provision <;> simp_all [listedViolationMeasure]

example : listedViolationMeasure .articleNineSecond true false = some .orderCorrection := by decide
example : listedViolationMeasure .other true true = none := by decide
example : listedViolationMeasure .articleSixFirstOrSecond false true = some .actionByEmployer := by decide

end LocalLaw.«重庆市».«重庆市实施《中华人民共和国国家通用语言文字法》办法»
