import Std

/- 《中国（上海）自由贸易试验区临港新片区条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
-/

namespace LocalLaw.«上海市».«中国（上海）自由贸易试验区临港新片区条例»

/- 原文
第五十三条　取得相关资质或者当事人指定的外籍人员，可以采用线上或者线下方式出席涉临港新片区相关商事仲裁、调解程序。
执业年限满一年的外国律师，可以受聘担任注册在临港新片区内的律师事务所的法律顾问。鼓励注册在临港新片区内的律师事务所引进获得特许律师执业许可的中国籍涉外法律服务人才。
-/

/- 第二款关于聘任外国律师为法律顾问的条件。执业满一年的外国律师可以受聘担任注册在临港新片区的律师事务所的法律顾问。 -/
def foreignLawyerConsultantEligible
    (foreignLawyer firmRegisteredInLingang : Bool) (completedPracticeYears : Nat) : Bool :=
  foreignLawyer && firmRegisteredInLingang && decide (1 ≤ completedPracticeYears)

theorem one_completed_year_meets_foreign_lawyer_threshold
    (completedPracticeYears : Nat) (h : 1 ≤ completedPracticeYears) :
    foreignLawyerConsultantEligible true true completedPracticeYears = true := by
  simp [foreignLawyerConsultantEligible, h]

example : foreignLawyerConsultantEligible true true 1 = true := rfl
example : foreignLawyerConsultantEligible true true 0 = false := rfl
example : foreignLawyerConsultantEligible true false 2 = false := rfl

end LocalLaw.«上海市».«中国（上海）自由贸易试验区临港新片区条例»
