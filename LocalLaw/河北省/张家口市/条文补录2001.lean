import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十三条（节选）　保护责任人应当履行以下保护责任：（一）按照有关技术标准对历史建筑进行日常维护和修缮，防渗防潮防蛀，保持建筑的外部造型、风貌特征，保持整洁美观；（二）保障建筑物结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向相关行业主管部门报告；（三）转让、出租、出借建筑物时，告知受让人、承租人、借用人对建筑物的保护责任；（四）按照保护图则的要求合法合理地使用、利用；（五）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_87f7cfd59687_23 : Rule := ⟨.duty, "保护责任人应当履行以下保护责任：", ["按照有关技术标准对历史建筑进行日常维护和修缮，防渗防潮防蛀，保持建筑的外部造型、风貌特征，保持整洁美观", "保障建筑物结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向相关行业主管部门报告", "转让、出租、出借建筑物时，告知受让人、承租人、借用人对建筑物的保护责任", "按照保护图则的要求合法合理地使用、利用", "法律、法规规定的其他保护责任"]⟩
theorem rule_87f7cfd59687_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_87f7cfd59687_23.items[k]? = some s) (a : eligible e s) :
    review check_87f7cfd59687_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87f7cfd59687_23 e k s h a
example : tests check_87f7cfd59687_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
