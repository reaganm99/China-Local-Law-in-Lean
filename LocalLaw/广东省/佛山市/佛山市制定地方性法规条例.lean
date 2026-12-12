import Std

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
按索引 2024-08-09 公布版本，2024-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«佛山市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当将法规草案及其起草、修改的说明等在互联网等媒体上公布征求意见，重要的地方性法规案还应当在本行政区域发行的报纸上全文公布征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
除前款规定的形式外，征求意见可以采取书面发送、召开座谈会、论证会、听证会，实地调研和委托社情民意调查机构调查等多种形式。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅材料。
地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门、人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«佛山市».«草案征求意见»
