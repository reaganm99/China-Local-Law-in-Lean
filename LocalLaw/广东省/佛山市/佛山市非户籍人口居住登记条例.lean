import Std

/- 《佛山市非户籍人口居住登记条例》
佛山市人民代表大会常务委员会 · 索引公布日 2021-06-02，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市非户籍人口居住登记条例»

/- 原文
第二十五条　违反本条例第十一条规定，居所报送人未按照规定报送非本市户籍人口居住信息的，由公安机关责令限期改正，逾期未改正的，按照未报送人数每人二百元处以罚款。
-/

/- 未按规定报送居住信息的责令改正与罚款。居所报送人违反第十一条时由公安机关责令限期改正。逾期未改正时，按未报送人数每人二百元计罚。违规及逾期未改正作为外部输入。 -/
inductive ResidenceReportCorrection where
  | none | policeOrderByDeadline
  deriving DecidableEq

def residenceReportCorrection (article11Violation : Bool) : ResidenceReportCorrection :=
  if article11Violation then .policeOrderByDeadline else .none

def residenceReportFine (article11Violation uncorrectedAfterDeadline : Bool)
    (unreportedPeople : Nat) : Nat :=
  if article11Violation && uncorrectedAfterDeadline then unreportedPeople * 200 else 0

theorem lateResidenceReportFine_increasesPerPerson (unreportedPeople : Nat) :
    residenceReportFine true true (unreportedPeople + 1) =
      residenceReportFine true true unreportedPeople + 200 := by
  simp [residenceReportFine, Nat.add_mul]

example : residenceReportFine true true 3 = 600 := by decide
example : residenceReportFine false true 3 = 0 := by decide
example : residenceReportFine true false 3 = 0 := by decide
example : residenceReportCorrection true = .policeOrderByDeadline := by decide
example : residenceReportCorrection false = .none := by decide

/- 原文
第二十八条　违反本条例第十八条第二款规定，居所报送人未安装并正常运行符合相关标准的门禁和视频监控系统的，由公安机关责令限期改正，逾期未改正的，处一千元罚款。
-/

/- 违反第十八条第二款后的行政处理。以第十八条第二款违规事实为输入。公安机关责令限期改正，逾期仍未改正时处一千元罚款。 -/
structure Article28Response where
  policeCorrectionOrder : Bool
  fineYuan : Nat
  deriving DecidableEq

def article28Response (article18Paragraph2Violation uncorrectedAfterDeadline : Bool) :
    Article28Response :=
  ⟨article18Paragraph2Violation,
    if article18Paragraph2Violation && uncorrectedAfterDeadline then 1000 else 0⟩

theorem uncorrectedArticle18Violation_hasFixedFine (violation : Bool)
    (h : violation = true) : article28Response violation true = ⟨true, 1000⟩ := by
  simp [article28Response, h]

example : article28Response true true = ⟨true, 1000⟩ := by decide
example : article28Response true false = ⟨true, 0⟩ := by decide
example : article28Response false true = ⟨false, 0⟩ := by decide

end LocalLaw.«广东省».«佛山市».«佛山市非户籍人口居住登记条例»
