import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三条（节选）　自治州开展立法活动应当遵循以下原则：（一）坚持中国共产党的领导，坚持中国特色社会主义政治发展道路，坚持维护祖国统一、社会稳定和进步、促进各民族共同团结奋斗、共同繁荣发展；（二）坚持不抵触、有特色、可操作，依照法定权限和程序开展立法活动，维护社会主义法制的统一；（三）坚持问题导向、立法为民，根据实际需要进行立法；（四）坚持立法公开，充分发扬民主，保障公众通过多种途径参与立法活动；（五）结合自治州实际，突出民族特色和地方特点。
清单义务适用
-/
def check_e170ceb835b4_3 : Rule := ⟨.duty, "自治州开展立法活动应当遵循以下原则：", ["坚持中国共产党的领导，坚持中国特色社会主义政治发展道路，坚持维护祖国统一、社会稳定和进步、促进各民族共同团结奋斗、共同繁荣发展", "坚持不抵触、有特色、可操作，依照法定权限和程序开展立法活动，维护社会主义法制的统一", "坚持问题导向、立法为民，根据实际需要进行立法", "坚持立法公开，充分发扬民主，保障公众通过多种途径参与立法活动", "结合自治州实际，突出民族特色和地方特点"]⟩
theorem rule_e170ceb835b4_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_e170ceb835b4_3.items[k]? = some s) (a : eligible e s) :
    review check_e170ceb835b4_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e170ceb835b4_3 e k s h a
example : tests check_e170ceb835b4_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
