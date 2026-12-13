import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十三条（节选）　动物和动物产品无害化处理场所应当严格按照国家规定
明示依据与义务适用事项
-/
def check_9375f55d4569_33 : Rule :=
  ⟨"动物和动物产品无害化处理场所", "国家规定", "应当严格按照", .direct⟩
theorem rule_9375f55d4569_33 (e : Evidence) :
    documented check_9375f55d4569_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_9375f55d4569_33.matter = .yes ∧
      e.identified check_9375f55d4569_33.basis = .yes ∧ e.fits check_9375f55d4569_33.matter check_9375f55d4569_33.basis = .yes ∧
      condition check_9375f55d4569_33.mode e = true ∧ e.performed check_9375f55d4569_33.basis check_9375f55d4569_33.action = .yes :=
  documented_iff check_9375f55d4569_33 e
example : tests check_9375f55d4569_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第十二条（节选）　学校举办者应当按照学校安全防范有关规定
明示依据与义务适用事项
-/
def check_baff3bd55a11_12 : Rule :=
  ⟨"学校举办者", "学校安全防范有关规定", "应当按照", .direct⟩
theorem rule_baff3bd55a11_12 (e : Evidence) :
    documented check_baff3bd55a11_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_baff3bd55a11_12.matter = .yes ∧
      e.identified check_baff3bd55a11_12.basis = .yes ∧ e.fits check_baff3bd55a11_12.matter check_baff3bd55a11_12.basis = .yes ∧
      condition check_baff3bd55a11_12.mode e = true ∧ e.performed check_baff3bd55a11_12.basis check_baff3bd55a11_12.action = .yes :=
  documented_iff check_baff3bd55a11_12 e
example : tests check_baff3bd55a11_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第三条（节选）　凡在本省境内从事野生动物保护、驯养繁殖、开发利用活动的单位和个人，必须遵守本办法
明示的遵守事项与依据
-/
def check_5354f9d80627_3 : Rule :=
  ⟨"凡在本省境内从事野生动物保护、驯养繁殖、开发利用活动的单位和个人，", "本办法", "必须遵守", .direct⟩
theorem rule_5354f9d80627_3 (e : Evidence) :
    documented check_5354f9d80627_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_5354f9d80627_3.matter = .yes ∧
      e.identified check_5354f9d80627_3.basis = .yes ∧ e.fits check_5354f9d80627_3.matter check_5354f9d80627_3.basis = .yes ∧
      condition check_5354f9d80627_3.mode e = true ∧ e.performed check_5354f9d80627_3.basis check_5354f9d80627_3.action = .yes :=
  documented_iff check_5354f9d80627_3 e
example : tests check_5354f9d80627_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十条（节选）　从国外引进林木种子、苗木，引进单位应当按照国家规定
明示依据与义务适用事项
-/
def check_1b3e925060c1_20 : Rule :=
  ⟨"从国外引进林木种子、苗木，引进单位", "国家规定", "应当按照", .direct⟩
theorem rule_1b3e925060c1_20 (e : Evidence) :
    documented check_1b3e925060c1_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_1b3e925060c1_20.matter = .yes ∧
      e.identified check_1b3e925060c1_20.basis = .yes ∧ e.fits check_1b3e925060c1_20.matter check_1b3e925060c1_20.basis = .yes ∧
      condition check_1b3e925060c1_20.mode e = true ∧ e.performed check_1b3e925060c1_20.basis check_1b3e925060c1_20.action = .yes :=
  documented_iff check_1b3e925060c1_20 e
example : tests check_1b3e925060c1_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十条（节选）　生态环境主管部门应当按照有关规定
明示依据与义务适用事项
-/
def check_11584eabb1f8_40 : Rule :=
  ⟨"生态环境主管部门", "有关规定", "应当按照", .direct⟩
theorem rule_11584eabb1f8_40 (e : Evidence) :
    documented check_11584eabb1f8_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_11584eabb1f8_40.matter = .yes ∧
      e.identified check_11584eabb1f8_40.basis = .yes ∧ e.fits check_11584eabb1f8_40.matter check_11584eabb1f8_40.basis = .yes ∧
      condition check_11584eabb1f8_40.mode e = true ∧ e.performed check_11584eabb1f8_40.basis check_11584eabb1f8_40.action = .yes :=
  documented_iff check_11584eabb1f8_40 e
example : tests check_11584eabb1f8_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
