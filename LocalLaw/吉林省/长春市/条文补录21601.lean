import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十四条（节选）　创新柔性人才引进机制,支持企业、高等学校和科研院所设立人才工作站、离岸创新基地等柔性引才平台，对其在场地、设备、研发、薪酬奖励等方面的投入，按照一定比例给予资金补助。
明确转引的办理依据及事项
-/
def check_fd0676113048_14 : Rule :=
  ⟨"创新柔性人才引进机制,支持企业、高等学校和科研院所设立人才工作站、离岸创新基地等柔性引才平台，对其在场地、设备、研发、薪酬奖励等方面的投入，", "一定比例", "给予资金补助", .direct⟩
theorem rule_fd0676113048_14 (e : Evidence) :
    documented check_fd0676113048_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd0676113048_14.matter = .yes ∧
      e.identified check_fd0676113048_14.basis = .yes ∧ e.fits check_fd0676113048_14.matter check_fd0676113048_14.basis = .yes ∧
      condition check_fd0676113048_14.mode e = true ∧ e.performed check_fd0676113048_14.basis check_fd0676113048_14.action = .yes :=
  documented_iff check_fd0676113048_14 e
example : tests check_fd0676113048_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第三十三条（节选）　对召回的肉品，按照国家和省的规定处置，并向市场监督主管部门报告有关情况。
明确转引的办理依据及事项
-/
def check_d77b6c85b624_33 : Rule :=
  ⟨"对召回的肉品，", "国家和省的规定", "处置，并向市场监督主管部门报告有关情况", .direct⟩
theorem rule_d77b6c85b624_33 (e : Evidence) :
    documented check_d77b6c85b624_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_d77b6c85b624_33.matter = .yes ∧
      e.identified check_d77b6c85b624_33.basis = .yes ∧ e.fits check_d77b6c85b624_33.matter check_d77b6c85b624_33.basis = .yes ∧
      condition check_d77b6c85b624_33.mode e = true ∧ e.performed check_d77b6c85b624_33.basis check_d77b6c85b624_33.action = .yes :=
  documented_iff check_d77b6c85b624_33 e
example : tests check_d77b6c85b624_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
