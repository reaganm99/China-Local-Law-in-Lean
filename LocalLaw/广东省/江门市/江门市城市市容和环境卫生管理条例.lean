import Std

/- 《江门市城市市容和环境卫生管理条例》
江门市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2023-10-10
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
-/

namespace LocalLaw.«广东省».«江门市».«江门市城市市容和环境卫生管理条例»

/- 原文
第三条　本市市容和环境卫生工作坚持统一领导、分区负责、公众参与、社会监督的原则，实行科学化、规范化、精细化的管理。
-/

/- 市容环卫工作原则。坚持统一领导、分区负责、公众参与和社会监督。 -/
def sanitationWorkPrinciplesRule (unifiedLeadership districtResponsibility publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && districtResponsibility && publicParticipation && socialOversight

theorem sanitationWorkPrinciples : sanitationWorkPrinciplesRule true true true true = true := by decide

example : sanitationWorkPrinciplesRule true true true true = true := by decide
example : sanitationWorkPrinciplesRule true true true false = false := by decide

/- 原文
第十三条　责任人应当在市容和环境卫生责任区内履行下列责任：
（一）保持市容整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱拉挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无鼠蝇蚊蟑等病媒生物和白蚁孳生地；
（三）保持水域卫生整洁，不得将废弃物排入水体，采取设置水面漂浮物拦截装置等措施防止漂浮物流出责任区；
（四）按照规定设置环境卫生设施，并保持其整洁、完好；
（五）按照规定分类投放生活垃圾。
责任人可以自行履行市容和环境卫生责任区责任，也可以委托他人履行。
-/

/- 责任履行方式。责任人可以自行履行责任区责任，也可以委托他人履行。 -/
def permittedServiceMode (personal delegated : Bool) : Bool :=
  personal || delegated

theorem delegationIsPermitted (personal : Bool) :
    permittedServiceMode personal true = true := by
  cases personal <;> decide

example : permittedServiceMode true false = true := by decide
example : permittedServiceMode false false = false := by decide

end LocalLaw.«广东省».«江门市».«江门市城市市容和环境卫生管理条例»
