import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十二条（节选）　农村公路养护作业时应当严格执行国家规定
明示依据与义务适用事项
-/
def check_52e8080f99df_22 : Rule :=
  ⟨"农村公路养护作业时", "国家规定", "应当严格执行", .direct⟩
theorem rule_52e8080f99df_22 (e : Evidence) :
    documented check_52e8080f99df_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_52e8080f99df_22.matter = .yes ∧
      e.identified check_52e8080f99df_22.basis = .yes ∧ e.fits check_52e8080f99df_22.matter check_52e8080f99df_22.basis = .yes ∧
      condition check_52e8080f99df_22.mode e = true ∧ e.performed check_52e8080f99df_22.basis check_52e8080f99df_22.action = .yes :=
  documented_iff check_52e8080f99df_22 e
example : tests check_52e8080f99df_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十四条（节选）　林木种苗、木材和林产品应当按照有关规定
明示依据与义务适用事项
-/
def check_600cb1eb0c98_24 : Rule :=
  ⟨"林木种苗、木材和林产品", "有关规定", "应当按照", .direct⟩
theorem rule_600cb1eb0c98_24 (e : Evidence) :
    documented check_600cb1eb0c98_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_600cb1eb0c98_24.matter = .yes ∧
      e.identified check_600cb1eb0c98_24.basis = .yes ∧ e.fits check_600cb1eb0c98_24.matter check_600cb1eb0c98_24.basis = .yes ∧
      condition check_600cb1eb0c98_24.mode e = true ∧ e.performed check_600cb1eb0c98_24.basis check_600cb1eb0c98_24.action = .yes :=
  documented_iff check_600cb1eb0c98_24 e
example : tests check_600cb1eb0c98_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十二条（节选）　使用燃气的大型商贸建筑、公共建筑及十六层以上的民用（公寓）住宅项目，建设单位应当按照国家规范
明示依据与义务适用事项
-/
def check_828f9557fba9_12 : Rule :=
  ⟨"使用燃气的大型商贸建筑、公共建筑及十六层以上的民用（公寓）住宅项目，建设单位", "国家规范", "应当按照", .direct⟩
theorem rule_828f9557fba9_12 (e : Evidence) :
    documented check_828f9557fba9_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_828f9557fba9_12.matter = .yes ∧
      e.identified check_828f9557fba9_12.basis = .yes ∧ e.fits check_828f9557fba9_12.matter check_828f9557fba9_12.basis = .yes ∧
      condition check_828f9557fba9_12.mode e = true ∧ e.performed check_828f9557fba9_12.basis check_828f9557fba9_12.action = .yes :=
  documented_iff check_828f9557fba9_12 e
example : tests check_828f9557fba9_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
