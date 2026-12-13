import Std

/- 《阳泉市黑热病防治规定》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-12-15，施行日 2020-12-15
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市黑热病防治规定»

/- 原文
第六条　市、县（区）人民政府公安机关负责收容流浪犬，排查家养犬只带病情况，依法处理带病犬只，防止转移、买卖病犬或者疑似病犬。
市、县（区）人民政府农业农村部门负责犬只检测、疫情处置、犬尸无害化处理等监督管理工作，查验犬只养殖、交易、诊疗等动物防疫措施。
市、县（区）人民政府住房和城乡建设、城市管理部门负责白蛉消杀和依法查处养犬人妨害市容环境卫生的行为。
市、县（区）人民政府司法行政、交通运输、医疗保障等其他相关部门按照各自职责，共同做好黑热病防治工作。
-/

/- 第三款。市、县（区）政府住房和城乡建设、城市管理部门依法查处养犬人妨害市容环境卫生的行为。 -/
inductive LocalTier where
  | city | countyOrDistrict | township
  deriving DecidableEq

inductive LocalOffice where
  | housingAndUrbanRuralConstruction | urbanManagement | other
  deriving DecidableEq

def amenityRemit (tier : LocalTier) (office : LocalOffice) (ownerObstructs : Bool) : Prop :=
  (tier = .city ∨ tier = .countyOrDistrict) ∧
    (office = .housingAndUrbanRuralConstruction ∨ office = .urbanManagement) ∧
    ownerObstructs = true

theorem amenityRemit_iff (tier : LocalTier) (office : LocalOffice) (obstructs : Bool) :
    amenityRemit tier office obstructs ↔
      (tier = .city ∨ tier = .countyOrDistrict) ∧ obstructs = true ∧
        (office = .housingAndUrbanRuralConstruction ∨ office = .urbanManagement) := by
  unfold amenityRemit
  constructor
  · rintro ⟨level, department, conduct⟩
    exact ⟨level, conduct, department⟩
  · rintro ⟨level, conduct, department⟩
    exact ⟨level, department, conduct⟩

example : amenityRemit .countyOrDistrict .urbanManagement true := by
  unfold amenityRemit
  decide

example : ¬ amenityRemit .township .urbanManagement true := by
  unfold amenityRemit
  decide

/- 原文
第十八条　违反本规定，卫生健康行政主管部门有下列行为之一，由同级人民政府或者上级人民政府卫生健康行政部门责令改正，通报批评；造成黑热病传播、流行或者其他严重后果的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）未依法履行黑热病疫情报告职责，隐瞒、谎报、缓报黑热病疫情的；
（二）发生或者可能发生黑热病传播时未及时采取预防、控制措施的。
-/

/- 首段前分句。卫生健康行政主管部门有本条所列行为之一时，同级人民政府或上级政府卫生健康行政部门责令改正并通报批评。 -/
inductive CorrectingAuthority where
  | peerGovernment | superiorHealthDepartment | other
  deriving DecidableEq

def listedBreachCorrection (listedBreach : Bool) (authority : CorrectingAuthority) : Prop :=
  listedBreach = true ∧ (authority = .peerGovernment ∨ authority = .superiorHealthDepartment)

theorem listedBreachCorrection_routes (listedBreach : Bool) :
    listedBreachCorrection listedBreach .peerGovernment ↔
      listedBreachCorrection listedBreach .superiorHealthDepartment := by
  constructor
  · intro h
    exact ⟨h.1, Or.inr rfl⟩
  · intro h
    exact ⟨h.1, Or.inl rfl⟩

example : listedBreachCorrection true .superiorHealthDepartment := by
  unfold listedBreachCorrection
  decide

example : ¬ listedBreachCorrection false .peerGovernment := by
  unfold listedBreachCorrection
  decide

example : ¬ listedBreachCorrection true .other := by
  unfold listedBreachCorrection
  decide

end LocalLaw.«山西省».«阳泉市».«阳泉市黑热病防治规定»


/- 《阳泉市黑热病防治规定》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-12-15，施行日 2020-12-15
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市黑热病防治规定».Extra10

/- 原文
第十条　犬只经营、诊疗机构发现犬只患有或者疑似患有内脏利什曼病时,应当立即向所在地市、县（区）人民政府农业农村部门报告，并依法采取隔离等控制措施，防止疫情扩散，不得随意丢弃病死犬只或者犬只病理组织。
-/

/- 患病或疑似患病的报告义务。犬只经营诊疗机构发现患病或疑似患病应立即报所在地市或县区农业农村部门 -/
def dogDiseaseNotification (canineBusinessOrClinic diagnosedDisease suspectedDisease immediateReport cityAgricultureAuthority countyDistrictAgricultureAuthority : Bool) : Bool :=
  canineBusinessOrClinic && (diagnosedDisease || suspectedDisease) && immediateReport && (cityAgricultureAuthority || countyDistrictAgricultureAuthority)

theorem dogDiseaseNotificationBoundary :
    dogDiseaseNotification true true true true true true = true ∧ dogDiseaseNotification true true true false true true = false := by decide

example : dogDiseaseNotification true true true true true true = true := by decide
example : dogDiseaseNotification true true true false true true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市黑热病防治规定».Extra10
