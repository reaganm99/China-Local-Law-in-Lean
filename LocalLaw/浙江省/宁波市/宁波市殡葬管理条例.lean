import Std

/- 《宁波市殡葬管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2002-11-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市殡葬管理条例»

/- 原文
第六条　出具火化遗体的死亡证明，按下列规定办理：
（一）在医院死亡的，由医院（含卫生行政部门规定的医疗机构，下同）出具死亡证明；
（二）其他正常死亡、非正常死亡（指交通事故，自然灾害等以及犯罪行为造成的死亡）和无名、无主遗体，由死亡地或遗体所在地公安部门出具死亡证明。
殡仪馆应当凭死亡证明接收和火化遗体。
-/

/- 殡仪馆接收遗体时的死亡证明。医院死亡由医院出具死亡证明，条文列举的其他遗体由死亡地或遗体所在地公安部门出具死亡证明 -/
inductive DeathCertificateIssuer where
  | hospital | deathPlacePolice | bodyLocationPolice | other
  deriving DecidableEq

def validDeathCertificate (hospitalDeath : Bool) (issuer : DeathCertificateIssuer) : Bool :=
  if hospitalDeath then
    decide (issuer = .hospital)
  else
    decide (issuer = .deathPlacePolice ∨ issuer = .bodyLocationPolice)

theorem eitherLocalPoliceCertificate :
    validDeathCertificate false .deathPlacePolice = true ∧
      validDeathCertificate false .bodyLocationPolice = true := by decide

example : validDeathCertificate true .hospital = true := by decide
example : validDeathCertificate true .deathPlacePolice = false := by decide
example : validDeathCertificate false .other = false := by decide

/- 原文
第二十二条　除按本条例规定批准的公墓、公益性墓地外，其他地域或场所均为禁坟区。禁坟区内禁止建立墓园和墓区以及新建、扩建坟墓。
-/

/- 禁坟区和区内禁止的行为。条例批准的公墓、公益性墓地以外为禁坟区，区内禁止建立墓园和墓区以及新建、扩建坟墓 -/
inductive CemeteryAction where
  | establishCemetery | establishBurialArea | buildGrave | expandGrave | other

def prohibitedBurialAction (approvedCemetery approvedPublicBurialGround : Bool)
    (action : CemeteryAction) : Bool :=
  !(approvedCemetery || approvedPublicBurialGround) &&
    (match action with
     | .establishCemetery | .establishBurialArea | .buildGrave | .expandGrave => true
     | .other => false)

theorem unapprovedExpansionProhibited :
    prohibitedBurialAction false false .expandGrave = true := by decide

example : prohibitedBurialAction true false .buildGrave = false := by decide
example : prohibitedBurialAction false false .establishBurialArea = true := by decide
example : prohibitedBurialAction false false .other = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市殡葬管理条例»
