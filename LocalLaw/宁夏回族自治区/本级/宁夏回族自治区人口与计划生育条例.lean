import Std

/-
《宁夏回族自治区人口与计划生育条例》第38条第一款第一项（2021年11月30日第八次修正）
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
建模范围　符合本条适用条件的夫妻享受 10 天婚假，参加婚检的增加 3 天。
条文摘录 https://zfw.changzhou.gov.cn/html/czzf/2025/FLDLQHQA_0725/24618.html
修改说明 https://chinajob.mohrss.gov.cn/h5/c/2021-12-03/333549.shtml
版本和条数对照 https://law.vlaws.cn/24068/
假定已依法办理婚姻登记且符合本项适用条件。只核对本项的天数，不推断检查时间、证明要求或其他待遇。
-/

namespace LocalLaw.«宁夏回族自治区».«婚假»

/- 原文 · 第三十八条（全条）
第三十八条　符合法律、法规规定，办理婚姻登记、生育子女的夫妻，享受下列福利待遇：
（一）享受十天婚假，参加婚检的，增加三天婚假；
（二）女方除享受国家规定的产假外，增加六十天产假；
（三）男方享受二十五天护理假；
（四）在子女零至三周岁期间，每年给予夫妻双方各十天育儿假。
婚假、产假、护理假和育儿假期间工资福利待遇不变。
-/
def marriageDays (checked : Bool) : Nat :=
  10 + if checked then 3 else 0

theorem aboveTen (checked : Bool) :
    10 < marriageDays checked ↔ checked = true ∧ marriageDays checked = 13 := by
  cases checked <;> decide

example : marriageDays false = 10 := by decide
example : marriageDays true = 13 := by decide

end LocalLaw.«宁夏回族自治区».«婚假»
