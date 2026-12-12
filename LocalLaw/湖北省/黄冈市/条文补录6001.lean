import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第五十三条（节选）　审计部门、财政部门应当对政府设立或者接受政府补贴、补助的养老服务组织的政府补贴资金使用情况进行监督，并向社会公布审计结果。
同案两步履行核对
-/
def check_2fd93f15a258_53 : Rule :=
  ⟨"审计部门、财政部门应当", "对政府设立或者接受政府补贴、补助的养老服务组织的政府补贴资金使用情况进行监督", "并", "向社会公布审计结果", .must⟩
theorem rule_2fd93f15a258_53 (e : Evidence) :
    review check_2fd93f15a258_53 e = .met ↔ complete check_2fd93f15a258_53 e :=
  met_iff check_2fd93f15a258_53 e
example : tests check_2fd93f15a258_53 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第十四条（节选）　交通运输部门设置城市公共交通站点名称，应当与当地标准地名统一，并做到同站同名。
同案两步履行核对
-/
def check_828faf43a59b_14 : Rule :=
  ⟨"交通运输部门设置城市公共交通站点名称，应当", "与当地标准地名统一", "并", "做到同站同名", .must⟩
theorem rule_828faf43a59b_14 (e : Evidence) :
    review check_828faf43a59b_14 e = .met ↔ complete check_828faf43a59b_14 e :=
  met_iff check_828faf43a59b_14 e
example : tests check_828faf43a59b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十七条（节选）　在道路上运输垃圾、渣土、砂石、灰浆、水泥、煤炭等散装、流体物料的车辆，应当采取密闭、覆盖、清洗、包扎等措施，不得泄漏、遗撒或者带泥运行。
同案履行及禁止核对
-/
def check_4a8c5ce4c918_27 : Rule :=
  ⟨"在道路上运输垃圾、渣土、砂石、灰浆、水泥、煤炭等散装、流体物料的车辆，应当", "采取密闭、覆盖、清洗、包扎等措施", "不得", "泄漏、遗撒或者带泥运行", .mustNot⟩
theorem rule_4a8c5ce4c918_27 (e : Evidence) :
    review check_4a8c5ce4c918_27 e = .met ↔ complete check_4a8c5ce4c918_27 e :=
  met_iff check_4a8c5ce4c918_27 e
example : tests check_4a8c5ce4c918_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
