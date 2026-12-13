import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第五条（节选）　涉侨工作机构和人民团体依照有关法律法规开展活动，反映华侨华人的意见和诉求，协助有关部门落实侨务政策。
转引依据与办理记录
-/
def check_145441482432_5 : Rule :=
  ⟨"涉侨工作机构和人民团体", "有关法律法规", "开展活动，反映华侨华人的意见和诉求，协助有关部门落实侨务政策", .direct⟩
theorem rule_145441482432_5 (e : Evidence) :
    documented check_145441482432_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_145441482432_5.matter = .yes ∧
      e.identified check_145441482432_5.basis = .yes ∧ e.fits check_145441482432_5.matter check_145441482432_5.basis = .yes ∧
      condition check_145441482432_5.mode e = true ∧ e.performed check_145441482432_5.basis check_145441482432_5.action = .yes :=
  documented_iff check_145441482432_5 e
example : tests check_145441482432_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十四条（节选）　利用公共资源设置户外广告设施的，其设置权按照国有资产管理相关法律法规确定。
转引依据与办理记录
-/
def check_4b2525276af1_14 : Rule :=
  ⟨"利用公共资源设置户外广告设施的，其设置权", "国有资产管理相关法律法规", "确定", .direct⟩
theorem rule_4b2525276af1_14 (e : Evidence) :
    documented check_4b2525276af1_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b2525276af1_14.matter = .yes ∧
      e.identified check_4b2525276af1_14.basis = .yes ∧ e.fits check_4b2525276af1_14.matter check_4b2525276af1_14.basis = .yes ∧
      condition check_4b2525276af1_14.mode e = true ∧ e.performed check_4b2525276af1_14.basis check_4b2525276af1_14.action = .yes :=
  documented_iff check_4b2525276af1_14 e
example : tests check_4b2525276af1_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
