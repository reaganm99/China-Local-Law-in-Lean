import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第六十一条（节选）　城市管理行政执法人员在执法过程中，可以采取下列措施：（一）询问当事人和其他相关人员；（二）以勘验、检查、拍照、录音、录像等方式现场取证；（三）查阅、调取、复制与违法行为有关的文书资料；（四）依法查封、扣押与违法行为有关的场所、设施或者财物；（五）法律、法规规定可以采取的其他措施。
清单许可适用
-/
def check_b173d151d448_61 : Rule := ⟨.option, "城市管理行政执法人员在执法过程中，可以采取下列措施：", ["询问当事人和其他相关人员", "以勘验、检查、拍照、录音、录像等方式现场取证", "查阅、调取、复制与违法行为有关的文书资料", "依法查封、扣押与违法行为有关的场所、设施或者财物", "法律、法规规定可以采取的其他措施"]⟩
theorem rule_b173d151d448_61 (e : Evidence) (k : Nat) (s : String)
    (h : check_b173d151d448_61.items[k]? = some s) (a : eligible e s) :
    review check_b173d151d448_61 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b173d151d448_61 e k s h a
example : tests check_b173d151d448_61 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
