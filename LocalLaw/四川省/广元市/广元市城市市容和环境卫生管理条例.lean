import Std

/- 《广元市城市市容和环境卫生管理条例》
广元市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
-/

namespace LocalLaw.«四川省».«广元市».«广元市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 管理原则。同时列明统一领导、分级负责、属地管理、公众参与、社会监督 -/
structure SanitationPrinciples where
  unifiedLeadership : Bool
  tieredResponsibilities : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def coversSanitationPrinciples (p : SanitationPrinciples) : Bool :=
  p.unifiedLeadership && p.tieredResponsibilities && p.territorialManagement &&
    p.publicParticipation && p.socialOversight

theorem managementPrinciplesIncludePublicParticipation :
    coversSanitationPrinciples ⟨true, true, true, false, true⟩ = false := rfl

example : coversSanitationPrinciples ⟨true, true, true, true, true⟩ = true := rfl
example : coversSanitationPrinciples ⟨true, true, false, true, true⟩ = false := rfl

/- 原文
第八条　市、县（区）人民政府市容环境卫生主管部门和文化广电旅游、教育、卫生健康等有关部门，广播、电视、报刊、网络等媒体，以及车站、机场、旅游景点等公共场所的经营管理者，应当加强城市市容和环境卫生宣传，增强市民维护城市市容和环境卫生意识。
-/

/- 市容环境卫生宣传。相关行政部门、媒体及公共场所经营管理者均须加强宣传 -/
inductive OutreachRole where
  | sanitationAuthority | otherRelevantDepartment | medium | publicPlaceOperator | other

def sanitationOutreachRequired : OutreachRole → Bool
  | .other => false
  | _ => true

theorem publicPlaceOperatorsPromoteSanitation :
    sanitationOutreachRequired .publicPlaceOperator = true := rfl

example : sanitationOutreachRequired .medium = true := rfl
example : sanitationOutreachRequired .other = false := rfl

/- 原文
第三十条　任何单位和个人不得有下列影响公共场所环境卫生的行为：
（一）随地吐痰、吐口香糖、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、玻璃瓶（渣）、包装袋（盒）等废弃物；
（二）从建（构）筑物或车内向外抛掷杂物、废弃物；
（三）在非指定地点倾倒生活污水、废弃油脂、粪便、丢弃动物尸体等废弃物或将废弃物扫入、排入城市排水沟、地下管道、河道；
（四）临街经营场所在经营活动中污损街面道路；
（五）在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹；
（六）在禁止的区域露天烧烤食品或者为露天烧烤食品提供场地；
（七）在城市道路、广场、绿地等非指定祭祀场所抛撒、焚烧冥器及冥钞等祭祀用品；
（八）法律法规禁止的其他影响城市环境卫生的行为。
-/

/- 公共场所卫生中的抛掷和临街经营。禁止从建构筑物或车内向外抛掷杂物废弃物，以及临街经营污损街面道路 -/
inductive ThrowOrigin where
  | structure | vehicle | other

def publicSanitationViolation (origin : ThrowOrigin) (throwsWasteOutside streetTradeSoiling : Bool) : Bool :=
  (throwsWasteOutside && (match origin with
    | .other => false
    | _ => true)) || streetTradeSoiling

theorem vehicleThrowingIsCovered (soiling : Bool) :
    publicSanitationViolation .vehicle true soiling = true := rfl

example : publicSanitationViolation .other false true = true := rfl
example : publicSanitationViolation .vehicle false false = false := rfl

/- 原文
第四十二条　垃圾运输应当采取全密闭方式，不得混装混运，不得污染城市道路和环境，不得随意倾倒、丢弃、遗撒、堆放，运输车辆应当及时清洗、消毒，保持整洁卫生。
建筑垃圾运输车辆应当保持清洁，放大号牌，加装数字化监控设备，随车携带车辆运输、处置证明。
-/

/- 建筑垃圾运输车辆随车证明。建筑垃圾运输车辆应携带车辆运输、处置证明 -/
def carriesRequiredWasteProof (constructionWaste transportProof disposalProof : Bool) : Bool :=
  !constructionWaste || (transportProof && disposalProof)

theorem constructionWasteRequiresDisposalProof (transportProof : Bool) :
    carriesRequiredWasteProof true transportProof false = false := by
  cases transportProof <;> rfl

example : carriesRequiredWasteProof true true true = true := rfl
example : carriesRequiredWasteProof true false true = false := rfl

/- 原文
第五十五条　市、县（区）人民政府市容环境卫生主管部门或者其他依照本条例规定行使监督管理职权的部门，未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处理。
-/

/- 监督管理部门失履职责。有监督管理职权的部门未依规定履职时，对直接责任人员依法处理 -/
inductive SanitationStaffRole where
  | supervisor (directlyResponsible : Bool)
  | otherStaff (directlyResponsible : Bool)

def sanitationHandling (supervisoryDepartment dutyFailure : Bool) (staff : SanitationStaffRole) : Bool :=
  supervisoryDepartment && dutyFailure && (match staff with
    | .supervisor direct | .otherStaff direct => direct)

theorem supervisorTitleAloneDoesNotTriggerHandling (dept failure : Bool) :
    sanitationHandling dept failure (.supervisor false) = false := by
  cases dept <;> cases failure <;> rfl

example : sanitationHandling true true (.otherStaff true) = true := rfl
example : sanitationHandling true false (.supervisor true) = false := rfl

end LocalLaw.«四川省».«广元市».«广元市城市市容和环境卫生管理条例»
