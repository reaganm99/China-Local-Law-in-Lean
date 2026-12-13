import Std

/- 《汕尾市乡村振兴示范带条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2023-12-29，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市乡村振兴示范带条例»

/- 原文
第一条　为了实施乡村振兴战略，推进“百县千镇万村高质量发展工程”促进城乡区域协调发展，提高乡村振兴示范带建设成效，发挥引领辐射作用，推动连带成片、连片示范、全域提升，根据《中华人民共和国乡村振兴促进法》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的示范带建设。本条例以提高示范带建设成效和发挥引领辐射作用为目的。 -/
def coversBeltAims (improvement reach : Bool) : Bool :=
  improvement && reach
theorem noReachOmitsSelectedAim (improvement : Bool) : coversBeltAims improvement false = false := by
  cases improvement <;> rfl
example : coversBeltAims true true = true := by decide
example : coversBeltAims true false = false := by decide

/- 原文
第十五条　县级人民政府有关部门探索建立乡村振兴示范带市场化运营的第三方评估机制，定期评估示范带市场化运营的工作情况，探索具备条件的乡村振兴示范带项目开展市场化运营。
-/

/- 市场化运营第三方评估机制。县级人民政府有关部门探索建立第三方评估机制并定期评估运营工作。 -/
def coversEvaluationElements (thirdParty periodic : Bool) : Bool :=
  thirdParty && periodic
theorem noPeriodicityOmitsReviewElement (thirdParty : Bool) : coversEvaluationElements thirdParty false = false := by
  cases thirdParty <;> rfl
example : coversEvaluationElements true true = true := by decide
example : coversEvaluationElements true false = false := by decide

/- 原文
第二十三条　鼓励和支持乡村振兴示范带依托本地文化、旅游资源，发展红色旅游、滨海旅游、生态旅游、人文旅游、文化体验等乡村产业，建设爱国主义教育基地、国防教育基地、农业研学基地等研学科普基地，推广具有本地文化特色的旅游线路、旅游服务、旅游产品，推动乡村文旅融合发展。
-/

/- 依托本地资源的文化旅游产业。鼓励和支持示范带依托本地资源发展滨海旅游或生态旅游等产业。 -/
def matchesTourismSupport (belt localResources coastal ecological : Bool) : Bool :=
  belt && localResources && (coastal || ecological)
theorem coastalMatchesSelectedDirection (ecological : Bool) : matchesTourismSupport true true true ecological = true := by
  rfl
example : matchesTourismSupport true true false true = true := by decide
example : matchesTourismSupport true false true true = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市乡村振兴示范带条例»
