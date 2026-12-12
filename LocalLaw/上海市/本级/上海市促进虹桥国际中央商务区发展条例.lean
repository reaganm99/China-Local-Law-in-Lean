import Std

/- 《上海市促进虹桥国际中央商务区发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-10-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
-/

namespace LocalLaw.«上海市».«上海市促进虹桥国际中央商务区发展条例»

/- 原文
第五十六条　本市支持商务区推动长三角公共服务共享，在知识产权保护、国际贸易法律服务、国际商事仲裁等领域，为长三角的各类市场主体联通国际提供便捷、可靠的服务。
市知识产权部门在商务区设立长三角企业商标受理窗口，向长三角企业提供商标注册、续展、变更、转让等服务。
注册在长三角并在商务区功能性平台备案的企业，其依法聘请或者雇佣的外籍人员，可以在本市办理外国人工作许可。
-/

/- 第三款。在长三角注册且在商务区功能性平台备案的企业，其依法聘请或雇佣的外籍人员可以在上海办理外国人工作许可。 -/
def localWorkPermitRoute (registered filed lawfullyEngaged foreignWorker : Bool) : Bool :=
  registered && filed && lawfullyEngaged && foreignWorker

theorem noLocalWorkPermitRouteWithoutFiling (registered lawfullyEngaged foreignWorker : Bool) :
    localWorkPermitRoute registered false lawfullyEngaged foreignWorker = false := by
  cases registered <;> rfl

example : localWorkPermitRoute true true true true = true := by decide
example : localWorkPermitRoute true true false true = false := by decide

end LocalLaw.«上海市».«上海市促进虹桥国际中央商务区发展条例»
