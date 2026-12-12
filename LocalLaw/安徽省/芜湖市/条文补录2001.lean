import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十二条（节选）　市、县（区）人民政府应当做好下列居家养老服务工作：（一）为计划生育特殊家庭和最低生活保障家庭中的老年人提供适当的免费居家养老服务；（二）为八十周岁以上老年人购买意外伤害保险，并在其住所免费安装应急呼叫设施；（三）对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予护理补贴；（四）对经济困难的老年人，逐步给予养老服务补贴；（五）职责范围内的其他居家养老服务工作。
清单义务适用
-/
def check_1904fff16654_12 : Rule := ⟨.duty, "市、县（区）人民政府应当做好下列居家养老服务工作：", ["为计划生育特殊家庭和最低生活保障家庭中的老年人提供适当的免费居家养老服务", "为八十周岁以上老年人购买意外伤害保险，并在其住所免费安装应急呼叫设施", "对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予护理补贴", "对经济困难的老年人，逐步给予养老服务补贴", "职责范围内的其他居家养老服务工作"]⟩
theorem rule_1904fff16654_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_1904fff16654_12.items[k]? = some s) (a : eligible e s) :
    review check_1904fff16654_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1904fff16654_12 e k s h a
example : tests check_1904fff16654_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十四条（节选）　镇人民政府、街道办事处应当做好下列居家养老服务工作：（一）配备专职或者兼职的居家养老服务工作人员；（二）指导居民委员会、村民委员会开展居家养老服务工作；（三）引导居家养老服务机构、志愿服务组织和服务性企业依法开展居家养老服务工作；（四）配合相关部门整合社会资源，建立社区居家养老服务平台；（五）职责范围内的其他居家养老服务工作。
清单义务适用
-/
def check_1904fff16654_14 : Rule := ⟨.duty, "镇人民政府、街道办事处应当做好下列居家养老服务工作：", ["配备专职或者兼职的居家养老服务工作人员", "指导居民委员会、村民委员会开展居家养老服务工作", "引导居家养老服务机构、志愿服务组织和服务性企业依法开展居家养老服务工作", "配合相关部门整合社会资源，建立社区居家养老服务平台", "职责范围内的其他居家养老服务工作"]⟩
theorem rule_1904fff16654_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_1904fff16654_14.items[k]? = some s) (a : eligible e s) :
    review check_1904fff16654_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1904fff16654_14 e k s h a
example : tests check_1904fff16654_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
