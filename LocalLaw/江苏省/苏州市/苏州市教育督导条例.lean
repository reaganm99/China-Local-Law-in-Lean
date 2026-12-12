import Std

/- 《苏州市教育督导条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市教育督导条例»

/- 原文
第八条　市和县级市、区人民政府设立总督学和副总督学。总督学由教育行政部门主要负责人担任。
市和县级市、区人民政府根据教育督导工作需要，任命专职督学，聘任兼职督学，向督学颁发督学证。兼职督学的任期为三年，可以连续任职，连续任职不得超过三个任期。兼职督学在开展教育督导工作时与专职督学享有同等职权。
督学的取消任命或者解聘按照相关规定执行。
兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，按照规定纳入教育督导经费列支。
-/

/- 第二款兼职督学连续任职期限。兼职督学每任期三年，连续任职至多三个任期。 -/
def partTimeTermYears : Nat := 3

def partTimeConsecutiveTermLimit (terms : Nat) : Prop :=
  terms ≤ 3

theorem threeConsecutiveTermsSpanNineYears :
    partTimeConsecutiveTermLimit 3 ∧ 3 * partTimeTermYears = 9 := by
  unfold partTimeConsecutiveTermLimit partTimeTermYears
  decide

example : partTimeConsecutiveTermLimit 2 := by
  unfold partTimeConsecutiveTermLimit
  decide
example : ¬ partTimeConsecutiveTermLimit 4 := by
  unfold partTimeConsecutiveTermLimit
  decide

/- 原文
第十条　市和县级市、区人民政府应当按照督学与学校数不少于一比五的比例配备督学，其中专职督学按照每八百到一千名专任教师配备一名，并根据本行政区域内教育规模、学校数量或者在校学生数的比例，合理划分教育督导责任区。
-/

/- 督学人数与学校数量的最低配备比例。每五所学校至少配备一名督学；以五倍督学人数覆盖学校数量表示最低配备比例。 -/
def inspectorRatioMet (inspectors schools : Nat) : Prop :=
  schools ≤ 5 * inspectors

theorem oneMoreSchoolRequiresAnotherInspector (inspectors : Nat) :
    ¬ inspectorRatioMet inspectors (5 * inspectors + 1) ∧
      inspectorRatioMet (inspectors + 1) (5 * inspectors + 1) := by
  unfold inspectorRatioMet
  omega

example : inspectorRatioMet 2 10 := by
  unfold inspectorRatioMet
  decide
example : ¬ inspectorRatioMet 2 11 := by
  unfold inspectorRatioMet
  decide

end LocalLaw.«江苏省».«苏州市».«苏州市教育督导条例»
