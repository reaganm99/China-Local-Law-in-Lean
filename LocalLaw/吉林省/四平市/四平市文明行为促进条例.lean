import Std

/- 《四平市文明行为促进条例》
四平市人民代表大会常务委员会 · 索引公布日 2023-12-19，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
-/

namespace LocalLaw.«吉林省».«四平市».«四平市文明行为促进条例»

/- 原文
第十一条　公民应当维护校园秩序，遵守下列规定：
（一）教师应当关爱学生，不得歧视、侮辱、体罚学生，不得收受学生和家长礼品礼金；
（二）学生应当遵守学校规章制度，尊重教师，友爱同学，不得校园欺凌、打架、吸烟、酗酒、赌博、吸毒；
（三）学生及家长不得实施扰乱教学秩序和危害教师人身安全的行为。
-/

/- 第一项教师禁止行为。教师不得歧视、侮辱、体罚学生，也不得收受学生和家长的礼品礼金。 -/
def observesTeacherProhibitions (discriminates insults corporalPunishment acceptsGifts :
    Bool) : Bool :=
  !discriminates && !insults && !corporalPunishment && !acceptsGifts

theorem giftsRemainProhibited (acceptsGifts : Bool) :
    observesTeacherProhibitions false false false acceptsGifts = !acceptsGifts := by
  rfl

example : observesTeacherProhibitions false false false false = true := by decide
example : observesTeacherProhibitions false false false true = false := by decide

/- 原文
第十二条　公民应当维护家庭和睦，遵守下列规定：
（一）夫妻互相忠实，互相尊重，互相关爱；
（二）尊敬长辈，经常关心、看望、照料老人；
（三）关爱未成年人身心健康，培养良好行为习惯；
（四）不得实施家庭暴力、虐待或遗弃家庭成员。
-/

/- 第一项夫妻相互义务。夫妻应当互相忠实、尊重和关爱。 -/
def observesSpousalDuties (mutualFidelity mutualRespect mutualCare : Bool) : Bool :=
  mutualFidelity && mutualRespect && mutualCare

theorem mutualCareCompletesSpousalDuties (mutualCare : Bool) :
    observesSpousalDuties true true mutualCare = mutualCare := by
  rfl

example : observesSpousalDuties true true true = true := by decide
example : observesSpousalDuties true true false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市文明行为促进条例»
