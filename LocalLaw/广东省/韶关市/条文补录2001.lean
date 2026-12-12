import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第二十九条（节选）　燃气经营者应当履行下列燃气安全应急管理职责：（一）制定本单位应急预案，报所在地市、县（市、区）燃气主管部门备案；（二）配备应急管理装备、器材，定期组织应急人员演练，提高应急人员应急处置能力；（三）建立燃气安全评估机制；（四）法律、法规规定的其他应急管理职责。
清单义务适用
-/
def check_696130ab9e2d_29 : Rule := ⟨.duty, "燃气经营者应当履行下列燃气安全应急管理职责：", ["制定本单位应急预案，报所在地市、县（市、区）燃气主管部门备案", "配备应急管理装备、器材，定期组织应急人员演练，提高应急人员应急处置能力", "建立燃气安全评估机制", "法律、法规规定的其他应急管理职责"]⟩
theorem rule_696130ab9e2d_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_696130ab9e2d_29.items[k]? = some s) (a : eligible e s) :
    review check_696130ab9e2d_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_696130ab9e2d_29 e k s h a
example : tests check_696130ab9e2d_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第八条（节选）　南雄市人民政府设立的珠玑古巷管理机构，具体负责下列工作：（一）组织实施珠玑古巷本体的保护规划；（二）组织实施珠玑古巷本体的维护与修缮；（三）珠玑古巷本体基础设施、公共设施、环境卫生等日常监督管理；（四）搜集有关珠玑古巷历史文化资源保护的意见建议；（五）开展珠玑古巷历史文化资源发掘、研究、交流、宣传；（六）其他保护和管理工作。
清单职责适用
-/
def check_53ddcadd0308_8 : Rule := ⟨.responsibility, "南雄市人民政府设立的珠玑古巷管理机构，具体负责下列工作：", ["组织实施珠玑古巷本体的保护规划", "组织实施珠玑古巷本体的维护与修缮", "珠玑古巷本体基础设施、公共设施、环境卫生等日常监督管理", "搜集有关珠玑古巷历史文化资源保护的意见建议", "开展珠玑古巷历史文化资源发掘、研究、交流、宣传", "其他保护和管理工作"]⟩
theorem rule_53ddcadd0308_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_53ddcadd0308_8.items[k]? = some s) (a : eligible e s) :
    review check_53ddcadd0308_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_53ddcadd0308_8 e k s h a
example : tests check_53ddcadd0308_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
