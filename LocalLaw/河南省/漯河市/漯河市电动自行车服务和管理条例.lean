import Std

/- 《漯河市电动自行车服务和管理条例》
漯河市人民代表大会常务委员会 · 索引公布日 2023-08-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市电动自行车服务和管理条例»

/- 原文
第八条　本条例施行前已购买的不符合国家安全技术标准的电动自行车，实行过渡期管理，由公安机关交通管理部门按照有关规定发放临时号牌。过渡期限由市公安机关规定，报市人民政府同意，并及时向社会公布。
-/

/- 过渡期限公布程序。公安机关规定过渡期限，报市政府同意，并及时向社会公布 -/
def rule8 (setByPolice approvedByCity publishedPromptly : Bool) : Bool := setByPolice && approvedByCity && publishedPromptly

theorem publicationStillRequired : rule8 true true false = false := by rfl

example : rule8 true true true = true := by decide
example : rule8 true true false = false := by decide

/- 原文
第十七条　违反本条例规定，驾驶未注册登记、安装号牌的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处警告或者二十元罚款。
-/

/- 未登记、未安装号牌上道路行驶的行政处置。交管部门责令改正，并处警告或二十元罚款 -/
def rule17 (correction warning : Bool) (fine : Nat) : Bool :=
  correction && ((warning && fine == 0) || (!warning && fine == 20))

theorem onlyTwentyYuanFine (fine : Nat) : rule17 true false fine = (fine == 20) := by rfl

example : rule17 true false 20 = true := by decide
example : rule17 true false 21 = false := by decide
example : rule17 false true 0 = false := by decide
example : rule17 true true 0 = true := by decide

/- 原文
第十八条　违反本条例第十一条规定的，由公安机关交通管理部门责令改正，批评教育后放行；拒不改正的，处二十元罚款。
-/

/- 违反第十一条后的行政处置。交管部门责令改正，批评教育后放行，拒不改正处二十元罚款 -/
def rule18 (refusedCorrection : Bool) : Nat :=
  if refusedCorrection then 20 else 0

theorem refusalFineTwentyYuan : rule18 true = 20 := by rfl

example : rule18 true = 20 := by decide
example : rule18 false = 0 := by decide
example : rule18 false ≠ 20 := by decide

end LocalLaw.«河南省».«漯河市».«漯河市电动自行车服务和管理条例»
