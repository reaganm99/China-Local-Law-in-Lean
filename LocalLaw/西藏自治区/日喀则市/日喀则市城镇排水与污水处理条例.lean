import Std

/- 《日喀则市城镇排水与污水处理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市城镇排水与污水处理条例»

/- 原文
第三十条　公共排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
（一）排水管网外缘两侧各三米；
（二）排水泵站泵房边缘以外三十米；
（三）出水口、泄水口和具有调蓄功能的人工或者天然水塘边缘以外十米；
（四）检查井边缘以外三米。
-/

/- 公共排水设施的防护区设置义务。本条要求为公共排水设施设置防护区。此模型仅核对设置义务。 -/
def article30DesignationDuty (publicFacility designatedZone : Bool) : Bool :=
  !publicFacility || designatedZone

theorem article30_public_facilities_require_zone (designatedZone : Bool) :
    article30DesignationDuty true designatedZone = true ↔ designatedZone = true := by
  simp [article30DesignationDuty]

example : article30DesignationDuty true true = true := rfl
example : article30DesignationDuty true false = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市城镇排水与污水处理条例»
