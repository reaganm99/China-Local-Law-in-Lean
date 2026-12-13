import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十一条（节选）　有关部门应当按照职责分工，依法加强对学校周边地区建设活动和生产经营活动的监督管理，及时制止和查处下列影响学生人身安全的行为：（一）建设易燃、易爆、有毒、有害等危及学校和学生安全项目的；（二）进行有噪声、大气、水等方面环境污染以及其他影响学校和学生安全的生产经营活动的；
按共同前提逐项核对前两项归属
-/
def check_328fb01f80c8_11 : Rule :=
  ⟨"有关部门应当按照职责分工，依法加强对学校周边地区建设活动和生产经营活动的监督管理，及时制止和查处下列影响学生人身安全的行为", .member, "建设易燃、易爆、有毒、有害等危及学校和学生安全项目的", "进行有噪声、大气、水等方面环境污染以及其他影响学校和学生安全的生产经营活动的"⟩
theorem rule_328fb01f80c8_11 (e : Evidence) (i : Position) :
    review check_328fb01f80c8_11 e i = .listed ↔
    e.applies check_328fb01f80c8_11 i (words check_328fb01f80c8_11 i) = .yes ∧
    e.fact check_328fb01f80c8_11 i (words check_328fb01f80c8_11 i) = .yes :=
  positive_iff check_328fb01f80c8_11 e i
example : tests check_328fb01f80c8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五十六条（节选）　机动车驾驶人有下列情形之一的，处二百元罚款:（一）从事工程渣土、煤炭、混凝土搅拌、危险化学品运输的机动车，未按规定安装、使用行驶记录仪或者卫星定位系统的；（二）阻碍执行任务的警车、消防车、救护车和工程救险车的；
按共同前提逐项核对前两项归属
-/
def check_1310f342a142_56 : Rule :=
  ⟨"机动车驾驶人有下列情形之一的，处二百元罚款", .member, "从事工程渣土、煤炭、混凝土搅拌、危险化学品运输的机动车，未按规定安装、使用行驶记录仪或者卫星定位系统的", "阻碍执行任务的警车、消防车、救护车和工程救险车的"⟩
theorem rule_1310f342a142_56 (e : Evidence) (i : Position) :
    review check_1310f342a142_56 e i = .listed ↔
    e.applies check_1310f342a142_56 i (words check_1310f342a142_56 i) = .yes ∧
    e.fact check_1310f342a142_56 i (words check_1310f342a142_56 i) = .yes :=
  positive_iff check_1310f342a142_56 e i
example : tests check_1310f342a142_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
