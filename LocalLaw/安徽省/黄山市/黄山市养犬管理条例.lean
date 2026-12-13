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
