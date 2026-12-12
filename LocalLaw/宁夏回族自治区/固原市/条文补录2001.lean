import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十五条（节选）　固原北朝隋唐墓地建设控制地带内，禁止从事下列活动：（一）进行破坏墓葬遗址历史风貌的建设活动；（二）建设污染墓葬遗址及其环境的设施；（三）建设损害遗址真实性的各类人造景观、景点。
清单禁止适用
-/
def check_0562b9d3673a_15 : Rule := ⟨.prohibition, "固原北朝隋唐墓地建设控制地带内，禁止从事下列活动：", ["进行破坏墓葬遗址历史风貌的建设活动", "建设污染墓葬遗址及其环境的设施", "建设损害遗址真实性的各类人造景观、景点"]⟩
theorem rule_0562b9d3673a_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_0562b9d3673a_15.items[k]? = some s) (a : eligible e s) :
    review check_0562b9d3673a_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0562b9d3673a_15 e k s h a
example : tests check_0562b9d3673a_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
