import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第十条（节选）　编制青年水闸东西干渠管理利用专项规划应当遵循以下原则：（一）渠道开发利用与环境保护工作相协调，有利于促进生态文明建设和经济社会发展；（二）与国民经济和社会发展规划、国土空间规划、环境保护规划、旅游发展规划、农业发展规划以及其他专项规划相衔接；（三）对干渠的管理利用不得减少渠道水域面积；（四）综合发挥干渠的生态景观、休闲等功能。
清单义务适用
-/
def check_47ceeebc13d5_10 : Rule := ⟨.duty, "编制青年水闸东西干渠管理利用专项规划应当遵循以下原则：", ["渠道开发利用与环境保护工作相协调，有利于促进生态文明建设和经济社会发展", "与国民经济和社会发展规划、国土空间规划、环境保护规划、旅游发展规划、农业发展规划以及其他专项规划相衔接", "对干渠的管理利用不得减少渠道水域面积", "综合发挥干渠的生态景观、休闲等功能"]⟩
theorem rule_47ceeebc13d5_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_47ceeebc13d5_10.items[k]? = some s) (a : eligible e s) :
    review check_47ceeebc13d5_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_47ceeebc13d5_10 e k s h a
example : tests check_47ceeebc13d5_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
