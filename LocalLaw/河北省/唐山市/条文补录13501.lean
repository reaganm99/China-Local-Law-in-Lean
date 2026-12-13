import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十条（节选）　工业遗产的核心物项调整按照原申请程序提出。
转引依据与办理记录
-/
def check_ea45c1d5c9d0_20 : Rule :=
  ⟨"工业遗产的核心物项调整", "原申请程序", "提出", .direct⟩
theorem rule_ea45c1d5c9d0_20 (e : Evidence) :
    documented check_ea45c1d5c9d0_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea45c1d5c9d0_20.matter = .yes ∧
      e.identified check_ea45c1d5c9d0_20.basis = .yes ∧ e.fits check_ea45c1d5c9d0_20.matter check_ea45c1d5c9d0_20.basis = .yes ∧
      condition check_ea45c1d5c9d0_20.mode e = true ∧ e.performed check_ea45c1d5c9d0_20.basis check_ea45c1d5c9d0_20.action = .yes :=
  documented_iff check_ea45c1d5c9d0_20 e
example : tests check_ea45c1d5c9d0_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四十六条（节选）　物业服务人依照法律、法规、规章的规定和物业服务合同的约定享有权利，履行义务。
转引依据与办理记录
-/
def check_25c00395baee_46 : Rule :=
  ⟨"物业服务人", "法律、法规、规章的规定和物业服务合同的约定", "享有权利，履行义务", .direct⟩
theorem rule_25c00395baee_46 (e : Evidence) :
    documented check_25c00395baee_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_25c00395baee_46.matter = .yes ∧
      e.identified check_25c00395baee_46.basis = .yes ∧ e.fits check_25c00395baee_46.matter check_25c00395baee_46.basis = .yes ∧
      condition check_25c00395baee_46.mode e = true ∧ e.performed check_25c00395baee_46.basis check_25c00395baee_46.action = .yes :=
  documented_iff check_25c00395baee_46 e
example : tests check_25c00395baee_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第五十二条（节选）　市人民政府派出机构所辖区域的防震减灾工作按照本条例执行。
转引依据与办理记录
-/
def check_514c960d3cd1_52 : Rule :=
  ⟨"市人民政府派出机构所辖区域的防震减灾工作", "本条例", "执行", .direct⟩
theorem rule_514c960d3cd1_52 (e : Evidence) :
    documented check_514c960d3cd1_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_514c960d3cd1_52.matter = .yes ∧
      e.identified check_514c960d3cd1_52.basis = .yes ∧ e.fits check_514c960d3cd1_52.matter check_514c960d3cd1_52.basis = .yes ∧
      condition check_514c960d3cd1_52.mode e = true ∧ e.performed check_514c960d3cd1_52.basis check_514c960d3cd1_52.action = .yes :=
  documented_iff check_514c960d3cd1_52 e
example : tests check_514c960d3cd1_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
