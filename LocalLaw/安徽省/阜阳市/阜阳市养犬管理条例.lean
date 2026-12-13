import Std

/- 《阜阳市养犬管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市养犬管理条例»

/- 原文
第九条　任何单位和个人均有权对违反本条例规定的行为进行劝阻或者通过12345热线、110进行举报。接到举报的有关部门应当依法查处，及时将查处情况告知举报人，并对举报人信息予以保密。
-/

/- 举报处理义务。有关部门接到举报后须依法查处、及时告知举报人查处结果并对其信息保密。 -/
def meetsDogReportDuties (received investigatedLawfully notifiedOnTime keptConfidential : Prop) :
    Prop :=
  received → investigatedLawfully ∧ notifiedOnTime ∧ keptConfidential

theorem receivedDogReportRequiresNoticeAndConfidentiality
    (received investigatedLawfully notifiedOnTime keptConfidential : Prop)
    (h : meetsDogReportDuties received investigatedLawfully notifiedOnTime keptConfidential)
    (hReceived : received) : notifiedOnTime ∧ keptConfidential :=
  (h hReceived).2

example : meetsDogReportDuties True True True True := by
  intro _
  exact ⟨trivial, trivial, trivial⟩

example : ¬ meetsDogReportDuties True True False True := by
  intro h
  exact (h trivial).2.1

/- 原文
第十条　养犬管理按照重点管理区和一般管理区实行分区域管理。
重点管理区为本市市区建成区、县（市）人民政府所在地镇（街道）建成区、乡镇人民政府所在地建成区以及其他实行城市化管理的区域。
一般管理区为重点管理区以外的区域。
-/

/- 管理区域划分。所列三类建成区及其他实行城市化管理的区域划为重点管理区，其余为一般管理区。 -/
def keyDogManagementArea
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement : Bool) : Bool :=
  cityBuiltUp || countySeatBuiltUp || townshipSeatBuiltUp || otherUrbanManagement

def ordinaryDogManagementArea
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement : Bool) : Bool :=
  !keyDogManagementArea cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement

theorem urbanManagedAreaIsNotOrdinary
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp : Bool) :
    ordinaryDogManagementArea cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp true = false := by
  simp [ordinaryDogManagementArea, keyDogManagementArea]

example : ordinaryDogManagementArea false false false false = true := by decide
example : ordinaryDogManagementArea false false false true = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市养犬管理条例»


/- 《阜阳市养犬管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市养犬管理条例».Extra21

/- 原文
第二十一条　养犬人、犬只经营机构、动物诊疗机构等发现犬只患有或者疑似患有狂犬病的，应当立即向农业农村部门报告，并迅速采取隔离等控制措施，防止疫情扩散。
-/

/- 发现患病或疑似犬只的报告义务。养犬人及犬只经营或动物诊疗机构等发现犬只患有或疑似狂犬病时立即向农业农村部门报告 -/
def suspectedRabiesAdministrativeReport (dogKeeper canineBusiness veterinaryClinic otherCoveredActor dogHasRabies suspectedRabies : Bool) : Bool :=
  (dogKeeper || canineBusiness || veterinaryClinic || otherCoveredActor) && (dogHasRabies || suspectedRabies)

theorem suspectedRabiesAdministrativeReportBoundary :
    suspectedRabiesAdministrativeReport true true true true true true = true ∧ suspectedRabiesAdministrativeReport true true true true false false = false := by decide

example : suspectedRabiesAdministrativeReport true true true true true true = true := by decide
example : suspectedRabiesAdministrativeReport true true true true false false = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市养犬管理条例».Extra21
