import Std

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
国家库镜像公布日 2023-07-28，施行日 2023-07-28
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文 · 第二十一条
第二十一条　市人大常委会通过本市国家机关工作人员的任免后，应当自通过之日起三日内发文通知有关机关，并在市人大常委会公报上予以公告。
市人大常委会代理主任，市人民代表大会专门委员会副主任委员、委员，市人大常委会代表资格审查委员会主任委员、副主任委员和委员，市人大常委会副秘书长和各工作机构的主任，市人民政府代理市长、副市长和秘书长，市人民政府组成部门的局长、主任，市监察委员会代理主任、副主任、委员，市高级人民法院代理院长、副院长和市各中级人民法院、北京知识产权法院、北京金融法院、北京互联网法院的院长、副院长，市人民检察院代理检察长、副检察长和市人民检察院各分院检察长、副检察长，以上人员的任免案在市人大常委会会议通过后，即通过本市新闻媒体予以公布。
-/

/-- 1 号「自通过之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft21 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue21 (elapsed : Nat) :
    ((∃ r : Int, daysLeft21 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft21] <;> omega

example : (daysLeft21 1 false 2, daysLeft21 1 false 3, daysLeft21 1 false 4, daysLeft21 1 true 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会任免国家机关工作人员条例»
