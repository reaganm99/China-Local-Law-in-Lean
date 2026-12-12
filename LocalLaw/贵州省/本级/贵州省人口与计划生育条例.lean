import Std

/-
《贵州省人口与计划生育条例》第33条第一句中有关产假的规定（2021年9月29日第七次修正）
https://wjw.guizhou.gov.cn/ztzl_500663/hmzcmbk/202501/P020250107385700512152.pdf
建模范围　对本条所列符合政策生育的国家机关工作人员、企业事业单位职工，女方在国家规定产假之外增加 60 天。
国家规定天数由外部按个人情况给出。本例假定两人均符合主体及生育条件，只计本条产假增量。
示例为假设输入，不对国家规定天数、其他增加事由或工资待遇作出判断。
-/

namespace LocalLaw.«贵州省».«产假增量»

/- 原文 · 第三十三条（全条）
第三十三条　国家机关工作人员、企业事业单位职工依法登记结婚的，除享受国家规定的婚假外，增加婚假10天；符合政策生育的，除享受国家规定的产假外，女方增加产假60天，男方享受护理假15天，3周岁以下婴幼儿的父母双方每年享受育儿假各10天；接受节育手术的，按照规定享受休假。在享受以上规定假期间的工资照发，福利待遇不变，不影响考勤、考核和晋级、晋职、提薪。
-/
def maternityDays (national : Nat) : Nat := national + 60

theorem compareTotals (first second : Nat) :
    maternityDays first ≤ maternityDays second ↔ first ≤ second := by
  unfold maternityDays
  omega

example : maternityDays 100 = 160 := by decide
example : maternityDays 110 - maternityDays 100 = 10 := by decide

end LocalLaw.«贵州省».«产假增量»
