import Std

/- 《白城市农贸市场管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
-/

namespace LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例»

/- 原文
第十六条　场内经营者应当遵守下列规定：
（一）在指定的地点或者区域亮证亮照经营。
（二）使用合格计量器具，明码标价。
（三）经营直接入口食品及熟食制品的，规范使用防尘、防蝇、消毒等设施器具，从业人员应当办理健康证并规范着装。
（四）不得超出店（摊）范围、占道经营，不得擅自悬挂、张贴广告，及时清理经营所产生的垃圾、杂物、积水等。
（五）法律、法规和规章规定的其他责任。
-/

/- 场内经营亮证亮照及明码标价。场内经营者须在指定地点或区域亮证亮照，使用合格计量器具并明码标价。 -/
def StallDisplayCompliance (designatedPlace credentials qualifiedMeasures prices : Prop) : Prop :=
  designatedPlace ∧ credentials ∧ qualifiedMeasures ∧ prices
theorem stallDisplayRequired (designatedPlace credentials qualifiedMeasures prices : Prop)
    (h : StallDisplayCompliance designatedPlace credentials qualifiedMeasures prices) :
    prices := h.2.2.2
example : StallDisplayCompliance True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : ¬ StallDisplayCompliance True True True False := stallDisplayRequired True True True False

end LocalLaw.«吉林省».«白城市».«白城市农贸市场管理条例»
