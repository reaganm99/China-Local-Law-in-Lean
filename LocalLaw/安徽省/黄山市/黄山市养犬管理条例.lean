import Std

/- 《黄山市养犬管理条例》
黄山市人民代表大会常务委员会 · 索引公布日 2022-10-17，施行日 2022-10-17
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例»

/- 原文
第三条　市、县（区）人民政府应当建立由城市管理、公安、农业农村、卫生防疫、市场监管、财政等部门参加的养犬管理工作协调机制，协调解决养犬管理工作中的重大问题。
养犬管理工作所需经费纳入财政预算。
-/

/- 市、县（区）人民政府的协调机制。六类部门均应参加养犬管理工作协调机制，允许其他部门参加。 -/
def requiredCoordinationParticipation
    (urbanManagement police agriculture health marketRegulation finance : Bool) : Bool :=
  urbanManagement && police && agriculture && health && marketRegulation && finance

theorem missingFinancePreventsRequiredParticipation
    (urbanManagement police agriculture health marketRegulation finance : Bool)
    (missingFinance : finance = false) :
    requiredCoordinationParticipation
      urbanManagement police agriculture health marketRegulation finance = false := by
  simp [requiredCoordinationParticipation, missingFinance]

example : requiredCoordinationParticipation true true true true true true = true := by decide
example : requiredCoordinationParticipation true true true true true false = false := by decide

/- 原文
第五条　业主委员会、物业服务企业应当收集管理服务区域内养犬相关信息，协助做好养犬管理工作，可以组织制定并监督实施文明养犬规约，依法调解因养犬引起的纠纷。
业主委员会、物业服务企业应当对管理服务区域内的违法养犬行为进行劝阻。对犬吠扰民、犬只伤人等情况予以记录，并及时向公安部门报告。
-/

/- 第二款，业主委员会和物业服务企业对管理服务区域内相关事件的报告。对犬吠扰民、犬只伤人等情况予以记录并及时向公安部门报告。模型覆盖条文明列的两类事件。 -/
def mustRecordAndReportToPolice
    (inServiceArea nuisanceBarking dogInjury : Bool) : Bool :=
  inServiceArea && (nuisanceBarking || dogInjury)

theorem injuryTriggersRecordingAndReporting (nuisanceBarking : Bool) :
    mustRecordAndReportToPolice true nuisanceBarking true = true := by
  simp [mustRecordAndReportToPolice]

example : mustRecordAndReportToPolice true true false = true := by decide
example : mustRecordAndReportToPolice false true true = false := by decide

/- 原文
第三十四条　违反本条例第十九条第一款规定，养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
违反本条例第十九条第三款规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。
-/

/- 第一款，公安部门对未有效制止扰民犬吠的罚款。违反第十九条第一款且警告后不改正的，处二百元以上五百元以下罚款。 -/
def admissibleBarkingFine
    (violatedArticle19ParagraphOne warned failedToCorrect : Bool) (amount : Nat) : Prop :=
  violatedArticle19ParagraphOne = true ∧ warned = true ∧ failedToCorrect = true ∧
    200 ≤ amount ∧ amount ≤ 500

theorem barkingFineWithinStatutoryBounds
    (violatedArticle19ParagraphOne warned failedToCorrect : Bool) (amount : Nat)
    (admissible : admissibleBarkingFine
      violatedArticle19ParagraphOne warned failedToCorrect amount) :
    200 ≤ amount ∧ amount ≤ 500 :=
  admissible.2.2.2

example : admissibleBarkingFine true true true 200 := by
  unfold admissibleBarkingFine
  decide
example : admissibleBarkingFine true true true 500 := by
  unfold admissibleBarkingFine
  decide
example : ¬ admissibleBarkingFine true true true 501 := by
  unfold admissibleBarkingFine
  decide
example : ¬ admissibleBarkingFine true false true 200 := by
  unfold admissibleBarkingFine
  decide

end LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例»


/- 《黄山市养犬管理条例》
黄山市人民代表大会常务委员会 · 索引公布日 2022-10-17，施行日 2022-10-17
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例».Extra7

/- 原文
第七条　对饲养的犬只依法实行狂犬病免疫制度。犬只犬龄满三个月或者免疫间隔期满前，应当接受狂犬病免疫接种。
农业农村部门应当按照合理布局、方便接种的原则设置狂犬病免疫点，也可以委托符合条件的动物诊疗机构、宠物服务场所开展犬只狂犬病免疫接种工作，并向社会公布。
农业农村部门应当对已接种狂犬病疫苗的犬只发放狂犬病免疫证。
免疫机构或者场所工作人员应当对接种狂犬病疫苗的犬只健康基本状况进行评估，发现狂犬病疫犬或者疑似狂犬病疫犬的，应当立即报告有关管理部门处理。
-/

/- 第七条第三款。农业农村部门应当对已接种狂犬病疫苗的犬只发放狂犬病免疫证 -/
def certificateRequired (vaccinatedAgainstRabies : Bool) : Prop :=
  vaccinatedAgainstRabies = true

theorem certificateRequiredAfterVaccination :
    certificateRequired true := rfl

example : certificateRequired true := certificateRequiredAfterVaccination
example : ¬ certificateRequired false := by unfold certificateRequired; decide

/- 原文
第二十六条　未登记犬只、无主犬只，经农业农村部门检疫合格的，可以由符合本条例规定条件的个人或者单位领养。
被领养的犬只应当按照规定接受狂犬病免疫，办理养犬登记并植入电子标识。
-/

/- 第二十六条第一款及第二款登记部分。未登记或无主犬只经农业农村部门检疫合格后，可由符合法定条件的个人或单位领养；领养后应当办理养犬登记 -/
inductive AdopterKind where
  | individual
  | entity

structure AdoptionCase where
  adopterKind : AdopterKind
  eligibleUnderRegulation : Bool
  unregistered : Bool
  ownerless : Bool
  clearedByAgricultureDepartment : Bool

def mayAdopt (c : AdoptionCase) : Prop :=
  (c.unregistered || c.ownerless) = true ∧
  c.clearedByAgricultureDepartment = true ∧
  c.eligibleUnderRegulation = true

def adoptionRegistrationRequired (hasAdopted : Bool) : Prop :=
  hasAdopted = true

theorem adoptionRequiresClearance (c : AdoptionCase) (h : mayAdopt c) :
    c.clearedByAgricultureDepartment = true :=
  h.2.1

example : mayAdopt ⟨.entity, true, false, true, true⟩ := by unfold mayAdopt; decide
example : mayAdopt ⟨.individual, true, true, false, true⟩ := by unfold mayAdopt; decide
example : ¬ mayAdopt ⟨.individual, true, true, true, false⟩ := by unfold mayAdopt; decide
example : ¬ mayAdopt ⟨.entity, false, true, false, true⟩ := by unfold mayAdopt; decide
example : adoptionRegistrationRequired true := by unfold adoptionRegistrationRequired; decide
example : ¬ adoptionRegistrationRequired false := by unfold adoptionRegistrationRequired; decide

end LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例».Extra7


/- 《黄山市养犬管理条例》
黄山市人民代表大会常务委员会 · 索引公布日 2022-10-17，施行日 2022-10-17
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例».Extra22

/- 原文
第二十二条　对病死或者死因不明的犬尸，养犬人应当按照动物防疫相关规定处理，不得自行掩埋或者丢弃犬尸。
-/

/- 责任主体与禁止行为。病死或死因不明的犬尸，养犬人依法处理，不得自行掩埋或丢弃。 -/
inductive DogDeath22 where
  | disease | unknown | other

def ownerDisposalDuty22 (isKeeper : Bool) (death : DogDeath22) : Bool :=
  isKeeper && (match death with
    | .disease | .unknown => true
    | .other => false)

def disposalProhibited22 (isKeeper : Bool) (death : DogDeath22)
    (selfBurial discards : Bool) : Bool :=
  ownerDisposalDuty22 isKeeper death && (selfBurial || discards)

theorem unknownDeathBurialProhibited22 : disposalProhibited22 true .unknown true false = true := rfl
example : disposalProhibited22 true .disease false true = true := rfl
example : disposalProhibited22 true .unknown false false = false := rfl
example : disposalProhibited22 false .unknown true false = false := rfl

end LocalLaw.«安徽省».«黄山市».«黄山市养犬管理条例».Extra22
