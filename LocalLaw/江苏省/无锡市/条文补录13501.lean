import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十四条（节选）　勘察单位对建设工程勘察质量负责，应当按照法律、法规规定和工程建设强制性标准开展勘察工作，提供真实、准确的地质、测量、水文等勘察成果。
转引依据与办理记录
-/
def check_baea46f1855e_14 : Rule :=
  ⟨"勘察单位对建设工程勘察质量负责，应当", "法律、法规规定和工程建设强制性标准", "开展勘察工作，提供真实、准确的地质、测量、水文等勘察成果", .direct⟩
theorem rule_baea46f1855e_14 (e : Evidence) :
    documented check_baea46f1855e_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_baea46f1855e_14.matter = .yes ∧
      e.identified check_baea46f1855e_14.basis = .yes ∧ e.fits check_baea46f1855e_14.matter check_baea46f1855e_14.basis = .yes ∧
      condition check_baea46f1855e_14.mode e = true ∧ e.performed check_baea46f1855e_14.basis check_baea46f1855e_14.action = .yes :=
  documented_iff check_baea46f1855e_14 e
example : tests check_baea46f1855e_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六十四条（节选）　建设工程相关行业协会按照其章程组织建设工程质量管理业务培训和质量行为自律教育，开展建设工程质量评优活动，发现建设工程质量违法行为，及时报告监督管理部门。
转引依据与办理记录
-/
def check_baea46f1855e_64 : Rule :=
  ⟨"建设工程相关行业协会", "其章程", "组织建设工程质量管理业务培训和质量行为自律教育，开展建设工程质量评优活动，发现建设工程质量违法行为，及时报告监督管理部门", .direct⟩
theorem rule_baea46f1855e_64 (e : Evidence) :
    documented check_baea46f1855e_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_baea46f1855e_64.matter = .yes ∧
      e.identified check_baea46f1855e_64.basis = .yes ∧ e.fits check_baea46f1855e_64.matter check_baea46f1855e_64.basis = .yes ∧
      condition check_baea46f1855e_64.mode e = true ∧ e.performed check_baea46f1855e_64.basis check_baea46f1855e_64.action = .yes :=
  documented_iff check_baea46f1855e_64 e
example : tests check_baea46f1855e_64 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
