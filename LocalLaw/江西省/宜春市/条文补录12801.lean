import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第六条（节选）　明月山温泉风景名胜区管理委员会（以下简称明月山管委会）是市人民政府的派出机构，依照本条例负责温汤地热水资源日常保护和管理工作，履行下列职责：(一)宣传、贯彻有关地热水资源保护和管理的法律、法规和规章;(二)拟订温汤地热水资源开发利用与保护规划草案；(三)组织实施温汤地热水资源开发利用与保护规划;(四)制定并组织实施温汤地热水资源的具体保护制度；(五)负责温汤地热水资源保护和管理相关协调工作；(六)管理温汤地热水资源基础设施及其他公共设施;(七)负责温汤地热水资源保护、利用和管理的其他事项。
职责清单中适用项目的记录
-/
def check_5d64c4002b64_6 : Rule :=
  ⟨"明月山温泉风景名胜区管理委员会（以下简称明月山管委会）是市人民政府的派出机构，依照本条例负责温汤地热水资源日常保护和管理工作，履行下列职责：", .role, ["宣传、贯彻有关地热水资源保护和管理的法律、法规和规章", "拟订温汤地热水资源开发利用与保护规划草案", "组织实施温汤地热水资源开发利用与保护规划", "制定并组织实施温汤地热水资源的具体保护制度", "负责温汤地热水资源保护和管理相关协调工作", "管理温汤地热水资源基础设施及其他公共设施", "负责温汤地热水资源保护、利用和管理的其他事项"]⟩
theorem rule_5d64c4002b64_6 (e : Evidence) :
    confirmed check_5d64c4002b64_6 e = true ↔ e.sameCase = true ∧ e.common check_5d64c4002b64_6.head = .yes ∧
      (∃ s ∈ check_5d64c4002b64_6.items, matched check_5d64c4002b64_6 e s = true) ∧
      (requiresAll check_5d64c4002b64_6.mode = true → ∀ s ∈ check_5d64c4002b64_6.items, accounted check_5d64c4002b64_6 e s = true) :=
  confirmed_iff check_5d64c4002b64_6 e
set_option maxRecDepth 4096 in
example : tests check_5d64c4002b64_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
