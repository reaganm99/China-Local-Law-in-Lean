import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第六条（节选）　城固县人民政府设立张骞墓保护管理机构，承担张骞墓保护、管理及利用的具体工作，依法履行以下职责：（一）负责张骞墓日常保护和管理；（二）实施张骞墓保护等有关规划；（三）对涉及张骞墓的规划和建设项目提出意见；（四）协助做好张骞墓考古工作；（五）组织实施张骞墓本体和附属文物展示；（六）组织实施张骞墓相关文物和史料的征集、整理、收藏以及陈列展示；（七）开展张骞墓相关的学术研究和交流工作；（八）其他与张骞墓保护管理及利用有关的工作。
清单职责适用
-/
def check_cdf153830a86_6 : Rule := ⟨.responsibility, "城固县人民政府设立张骞墓保护管理机构，承担张骞墓保护、管理及利用的具体工作，依法履行以下职责：", ["负责张骞墓日常保护和管理", "实施张骞墓保护等有关规划", "对涉及张骞墓的规划和建设项目提出意见", "协助做好张骞墓考古工作", "组织实施张骞墓本体和附属文物展示", "组织实施张骞墓相关文物和史料的征集、整理、收藏以及陈列展示", "开展张骞墓相关的学术研究和交流工作", "其他与张骞墓保护管理及利用有关的工作"]⟩
theorem rule_cdf153830a86_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_cdf153830a86_6.items[k]? = some s) (a : eligible e s) :
    review check_cdf153830a86_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_cdf153830a86_6 e k s h a
example : tests check_cdf153830a86_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
