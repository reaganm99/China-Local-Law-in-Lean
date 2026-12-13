import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十四条（节选）　非法捕杀、倒卖、走私国家重点保护野生动物及其产品构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_87584af74f84_24 : Rule :=
  ⟨"非法捕杀、倒卖、走私国家重点保护野生动物及其产品构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_87584af74f84_24 (e : Evidence) :
    inspectCase check_87584af74f84_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87584af74f84_24.situation = .yes ∧ e.responseScope check_87584af74f84_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87584af74f84_24.branch e = .yes ∧
    e.record check_87584af74f84_24.branch check_87584af74f84_24.response = .yes :=
  documented_iff check_87584af74f84_24 e
example : tests check_87584af74f84_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十九条（节选）　对拒不改正或者情节严重的，学校可以采取训导、专题教育、心理辅导与行为干预等管理教育措施，或者可以根据情况给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_b7d1c1323c52_19 : Rule :=
  ⟨"对拒不改正或者情节严重的", "学校可以采取训导、专题教育、心理辅导与行为干预等管理教育措施，或者可以根据情况给予处分", .discipline⟩
theorem rule_b7d1c1323c52_19 (e : Evidence) :
    inspectCase check_b7d1c1323c52_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7d1c1323c52_19.situation = .yes ∧ e.responseScope check_b7d1c1323c52_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7d1c1323c52_19.branch e = .yes ∧
    e.record check_b7d1c1323c52_19.branch check_b7d1c1323c52_19.response = .yes :=
  documented_iff check_b7d1c1323c52_19 e
example : tests check_b7d1c1323c52_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第六十六条（节选）　互联网上网服务营业场所违反本条例第二十九条规定，擅自停止实施管理技术措施和安全技术措施的，由县级以上人民政府文化行政主管部门、公安部门予以警告，可以并处以5000元以上1万以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b62d991f8e76_66 : Rule :=
  ⟨"互联网上网服务营业场所违反本条例第二十九条规定，擅自停止实施管理技术措施和安全技术措施的", "由县级以上人民政府文化行政主管部门、公安部门予以警告，可以并处以5000元以上1万以下的罚款", .impose⟩
theorem rule_b62d991f8e76_66 (e : Evidence) :
    inspectCase check_b62d991f8e76_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b62d991f8e76_66.situation = .yes ∧ e.responseScope check_b62d991f8e76_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b62d991f8e76_66.branch e = .yes ∧
    e.record check_b62d991f8e76_66.branch check_b62d991f8e76_66.response = .yes :=
  documented_iff check_b62d991f8e76_66 e
example : tests check_b62d991f8e76_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
