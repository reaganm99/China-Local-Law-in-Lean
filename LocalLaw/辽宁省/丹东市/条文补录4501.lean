import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十五条（节选）　市、县（市）城乡规划主管部门应当依据国家有关规范，结合实际，组织制定本辖区内居住区的容积率、绿地率、日照间距、停车配建、居家社区养老服务设施等方面的技术规范，报市、县（市）人民政府批准后公布实施。
报批后两项程序核对
-/
def check_afed4ad3c930_15 : Rule := ⟨"市、县（市）城乡规划主管部门应当依据国家有关规范，结合实际，组织制定本辖区内居住区的容积率、绿地率、日照间距、停车配建、居家社区养老服务设施等方面的技术规范，", "报", "市、县（市）人民政府", .approval, .publish, some .implement⟩
theorem rule_afed4ad3c930_15 (e : Evidence) : review check_afed4ad3c930_15 e = .met ↔ inOrder check_afed4ad3c930_15 e :=
  ordered_iff check_afed4ad3c930_15 e
example : tests check_afed4ad3c930_15 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三十三条（节选）　供热价格和计缴费办法由市、县价格主管部门会同供热行政主管等有关部门制定，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_428261599381_33 : Rule := ⟨"供热价格和计缴费办法由市、县价格主管部门会同供热行政主管等有关部门制定，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_428261599381_33 (e : Evidence) : review check_428261599381_33 e = .met ↔ inOrder check_428261599381_33 e :=
  ordered_iff check_428261599381_33 e
example : tests check_428261599381_33 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十二条（节选）　在河道管理范围内已建的厂房、仓库、工业和民用建筑以及其它公共设施，由水行政主管部门提出整改方案，报市、县人民政府批准后实施。
报批后单项程序核对
-/
def check_094012389146_32 : Rule := ⟨"在河道管理范围内已建的厂房、仓库、工业和民用建筑以及其它公共设施，由水行政主管部门提出整改方案，", "报", "市、县人民政府", .approval, .implement, none⟩
theorem rule_094012389146_32 (e : Evidence) : review check_094012389146_32 e = .met ↔ inOrder check_094012389146_32 e :=
  ordered_iff check_094012389146_32 e
example : tests check_094012389146_32 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
