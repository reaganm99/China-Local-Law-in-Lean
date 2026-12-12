import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十一条（节选）　申报民间传世铜鼓区域性保护乡（镇）、村应当具备以下条件：（一）民间传世铜鼓收藏较集中；（二）民间传世铜鼓仍在节庆活动中使用；（三）成立民间传世铜鼓所有权人管理组织；（四）民间传世铜鼓所有权人接受文化行政部门管理。
清单义务适用
-/
def check_f16056c8603f_21 : Rule := ⟨.duty, "申报民间传世铜鼓区域性保护乡（镇）、村应当具备以下条件：", ["民间传世铜鼓收藏较集中", "民间传世铜鼓仍在节庆活动中使用", "成立民间传世铜鼓所有权人管理组织", "民间传世铜鼓所有权人接受文化行政部门管理"]⟩
theorem rule_f16056c8603f_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_f16056c8603f_21.items[k]? = some s) (a : eligible e s) :
    review check_f16056c8603f_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f16056c8603f_21 e k s h a
example : tests check_f16056c8603f_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十三条（节选）　文化生态保护区申报应当具备以下条件：（一）非物质文化遗产代表性项目相对集中、特色鲜明、形式和内容保持完整；（二）当地居民有保护传承的意愿；（三）代表性项目传承、传播活动正常、效果显著；（四）有固定的传承活动场所和传承人。
清单义务适用
-/
def check_7554250bfca3_13 : Rule := ⟨.duty, "文化生态保护区申报应当具备以下条件：", ["非物质文化遗产代表性项目相对集中、特色鲜明、形式和内容保持完整", "当地居民有保护传承的意愿", "代表性项目传承、传播活动正常、效果显著", "有固定的传承活动场所和传承人"]⟩
theorem rule_7554250bfca3_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_7554250bfca3_13.items[k]? = some s) (a : eligible e s) :
    review check_7554250bfca3_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7554250bfca3_13 e k s h a
example : tests check_7554250bfca3_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
