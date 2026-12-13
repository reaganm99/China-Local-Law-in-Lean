import Std

/- 《乌鲁木齐市居家养老服务条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281fc2576142
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市居家养老服务条例»

/- 原文
第二十六条　本条例自2017年[1](http://t.dianping.com/deal/6343621)月1日起施行。
-/

/- 施行日。档案首个月份数字带自动链接，按原文字面2017年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def homeElderCareOriginalEffectiveDate (date : Nat) : Bool :=
  decide (20170101 ≤ date)

theorem homeElderCareOriginalEffectiveDateBoundary :
    homeElderCareOriginalEffectiveDate 20170101 = true ∧ homeElderCareOriginalEffectiveDate 20161231 = false := by decide

example : homeElderCareOriginalEffectiveDate 20170101 = true := by decide
example : homeElderCareOriginalEffectiveDate 20161231 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市居家养老服务条例»
