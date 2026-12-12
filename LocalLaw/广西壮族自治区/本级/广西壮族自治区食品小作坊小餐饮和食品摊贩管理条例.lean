import Std

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-03-27
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例»

/- 原文
第二十四条　乡镇人民政府、街道办事处应当按照方便群众生活、合理布局的原则，统筹考虑交通、噪声、市容等因素，并在听取周边居民委员会、居民代表意见后，划定食品摊贩经营区域（路段），确定经营时段。
食品摊贩经营点应当与垃圾场、公共厕所、畜禽养殖场等污染源保持二十五米以上直线距离。
中小学校、幼儿园校门外一百米范围内，不得划定食品摊贩经营区域。
-/

/- 食品摊贩经营点和经营区域的距离限制。以整厘米表示距离，经营点与最近污染源相距至少二十五米，经营区域不得落在最近中小学校或幼儿园校门外一百米范围内。 -/
def meetsVendingDistanceLimits (pollutionDistanceCm schoolGateDistanceCm : Nat) : Prop :=
  2500 ≤ pollutionDistanceCm ∧ 10000 < schoolGateDistanceCm

theorem school_boundary_excludes_designation (pollutionDistanceCm : Nat) :
    ¬ meetsVendingDistanceLimits pollutionDistanceCm 10000 := by
  intro h
  exact (Nat.lt_irrefl 10000) h.2

example : meetsVendingDistanceLimits 2500 10001 := by
  unfold meetsVendingDistanceLimits
  decide
example : ¬ meetsVendingDistanceLimits 2499 10001 := by
  unfold meetsVendingDistanceLimits
  decide

/- 原文
第二十五条　乡镇人民政府、街道办事处应当将食品摊贩集中经营区域（路段）、时段的规划设置、摊位数量等信息向社会公布。
食品摊贩申请在划定区域（路段）进行经营的，根据划定区域（路段）的摊位实际可容纳数，申请摊位数量多于实际划定的摊位数量的，乡镇人民政府、街道办事处应当按照公开、公平、公正的原则，通过抽签、摇号等方式予以安排，并向社会公布。
-/

/- 食品摊贩集中经营区域摊位申请超过实划数量的安排。申请数量超过实划数量时，应按公开、公平、公正原则，以抽签、摇号等方式安排，并向社会公布。 -/
def oversubscriptionRequiresPublicAllocation (applications designatedStalls : Nat) : Prop :=
  designatedStalls < applications

theorem equal_count_does_not_trigger_oversubscription (designatedStalls : Nat) :
    ¬ oversubscriptionRequiresPublicAllocation designatedStalls designatedStalls :=
  Nat.lt_irrefl designatedStalls

example : oversubscriptionRequiresPublicAllocation 8 7 := by
  unfold oversubscriptionRequiresPublicAllocation
  decide
example : ¬ oversubscriptionRequiresPublicAllocation 7 8 := by
  unfold oversubscriptionRequiresPublicAllocation
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例»
