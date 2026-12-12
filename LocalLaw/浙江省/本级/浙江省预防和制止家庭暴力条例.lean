import Std

/- 《浙江省预防和制止家庭暴力条例》
浙江省人民代表大会常务委员会 · 索引公布日 2010-09-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
-/

namespace LocalLaw.«浙江省».«本级».«浙江省预防和制止家庭暴力条例»

/- 原文
第十八条　家庭暴力受害人因客观原因不能或者不便向人民法院起诉的，妇女联合会、工会、共青团、残疾人联合会及老年人组织等应当为其向人民法院起诉提供支持和帮助。
-/

/- 起诉支持义务的触发条件。家庭暴力受害人因客观原因不能或者不便起诉时，有关组织应当提供起诉支持和帮助 -/
def litigationSupport (victim objective unable inconvenient : Bool) : Bool :=
  victim && objective && (unable || inconvenient)

theorem litigationSupport_iff (victim objective unable inconvenient : Bool) :
    litigationSupport victim objective unable inconvenient = true ↔
      victim = true ∧ objective = true ∧ (unable = true ∨ inconvenient = true) := by
  simp [litigationSupport, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : litigationSupport true true false true = true := by decide
example : litigationSupport true false true true = false := by decide

/- 原文
第二十一条　中小学校、幼儿园和其他教育机构，应当为遭受家庭暴力的未成年人提供保护和帮助；必要时，将有关情况及时告知相关单位、组织或者向公安机关报案。
-/

/- 教育机构对未成年受害人的保护帮助和必要时的告知或报案。教育机构对未成年受害人负有保护和帮助义务，必要时及时告知相关单位、组织或者向公安机关报案 -/
def educationalProtection (institution minor victim : Bool) : Bool :=
  institution && minor && victim

def educationalNotice (institution minor victim necessary : Bool) : Bool :=
  educationalProtection institution minor victim && necessary

theorem noticeImpliesEducationalProtection (institution minor victim necessary : Bool)
    (notice : educationalNotice institution minor victim necessary = true) :
    educationalProtection institution minor victim = true := by
  simp only [educationalNotice, Bool.and_eq_true] at notice
  exact notice.1

example : educationalNotice true true true true = true := by decide
example : educationalProtection true true true = true ∧
    educationalNotice true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省预防和制止家庭暴力条例»
