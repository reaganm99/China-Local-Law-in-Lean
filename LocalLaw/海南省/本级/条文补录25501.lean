import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十二条（节选）　流域内的医疗废弃物应当按照国家规定
明示依据与义务适用事项
-/
def check_85a1932dad39_12 : Rule :=
  ⟨"流域内的医疗废弃物", "国家规定", "应当按照", .direct⟩
theorem rule_85a1932dad39_12 (e : Evidence) :
    documented check_85a1932dad39_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_85a1932dad39_12.matter = .yes ∧
      e.identified check_85a1932dad39_12.basis = .yes ∧ e.fits check_85a1932dad39_12.matter check_85a1932dad39_12.basis = .yes ∧
      condition check_85a1932dad39_12.mode e = true ∧ e.performed check_85a1932dad39_12.basis check_85a1932dad39_12.action = .yes :=
  documented_iff check_85a1932dad39_12 e
example : tests check_85a1932dad39_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十七条（节选）　市、县（区）、自治县动物卫生监督机构应当按照国家和本省的规定
明示依据与义务适用事项
-/
def check_3a76c6a7c110_17 : Rule :=
  ⟨"市、县（区）、自治县动物卫生监督机构", "国家和本省的规定", "应当按照", .direct⟩
theorem rule_3a76c6a7c110_17 (e : Evidence) :
    documented check_3a76c6a7c110_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_3a76c6a7c110_17.matter = .yes ∧
      e.identified check_3a76c6a7c110_17.basis = .yes ∧ e.fits check_3a76c6a7c110_17.matter check_3a76c6a7c110_17.basis = .yes ∧
      condition check_3a76c6a7c110_17.mode e = true ∧ e.performed check_3a76c6a7c110_17.basis check_3a76c6a7c110_17.action = .yes :=
  documented_iff check_3a76c6a7c110_17 e
example : tests check_3a76c6a7c110_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十五条（节选）　农业、林业、水利、农垦、环境资源等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_87004d71769d_25 : Rule :=
  ⟨"农业、林业、水利、农垦、环境资源等部门", "各自职责", "应当按照", .direct⟩
theorem rule_87004d71769d_25 (e : Evidence) :
    documented check_87004d71769d_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_87004d71769d_25.matter = .yes ∧
      e.identified check_87004d71769d_25.basis = .yes ∧ e.fits check_87004d71769d_25.matter check_87004d71769d_25.basis = .yes ∧
      condition check_87004d71769d_25.mode e = true ∧ e.performed check_87004d71769d_25.basis check_87004d71769d_25.action = .yes :=
  documented_iff check_87004d71769d_25 e
example : tests check_87004d71769d_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
