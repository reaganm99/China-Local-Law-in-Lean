import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十四条（节选）　水库管理单位应当做好下列水源保护管理工作：（一）配合生态环境等部门在水库库区合理布设水质监测点；（二）加强库区、管理范围内供水工程设施的保护和管理；（三）开展水库日常巡查和保洁工作；（四）对保护区内损害水源以及损毁供水工程设施、保护区地理界标、警示标志、隔离防护设施等违法行为进行劝阻和依法制止，及时报告并协助有关部门进行查处；（五）加强对退耕后已移交土地的日常管理，防止复耕。
清单义务适用
-/
def check_393c663015b8_14 : Rule := ⟨.duty, "水库管理单位应当做好下列水源保护管理工作：", ["配合生态环境等部门在水库库区合理布设水质监测点", "加强库区、管理范围内供水工程设施的保护和管理", "开展水库日常巡查和保洁工作", "对保护区内损害水源以及损毁供水工程设施、保护区地理界标、警示标志、隔离防护设施等违法行为进行劝阻和依法制止，及时报告并协助有关部门进行查处", "加强对退耕后已移交土地的日常管理，防止复耕"]⟩
theorem rule_393c663015b8_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_393c663015b8_14.items[k]? = some s) (a : eligible e s) :
    review check_393c663015b8_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_393c663015b8_14 e k s h a
example : tests check_393c663015b8_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
