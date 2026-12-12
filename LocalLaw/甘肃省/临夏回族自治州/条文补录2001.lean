import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第二十九条（节选）　物业服务人应当在前期物业管理期间履行以下职责：（一）对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，并协助专业管理部门督促落实；（二）就共用设施设备的安装位置、管线走向等事项向建设单位提出建议，并参与共用设施设备的安装、调试等工作；（三）收集物业共有部分、共用设施设备等工程信息资料，建立日常管理档案；（四）向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序。
清单义务适用
-/
def check_964f80f2700f_29 : Rule := ⟨.duty, "物业服务人应当在前期物业管理期间履行以下职责：", ["对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，并协助专业管理部门督促落实", "就共用设施设备的安装位置、管线走向等事项向建设单位提出建议，并参与共用设施设备的安装、调试等工作", "收集物业共有部分、共用设施设备等工程信息资料，建立日常管理档案", "向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序"]⟩
theorem rule_964f80f2700f_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_964f80f2700f_29.items[k]? = some s) (a : eligible e s) :
    review check_964f80f2700f_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_964f80f2700f_29 e k s h a
example : tests check_964f80f2700f_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
