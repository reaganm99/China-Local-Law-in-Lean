import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第四十条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当按照国家有关网络安全、数据安全、个人信息保护和互联网信息服务管理的规定
明示依据与义务适用事项
-/
def check_5e84e09d7002_40 : Rule :=
  ⟨"人力资源服务机构通过互联网提供人力资源服务的，", "国家有关网络安全、数据安全、个人信息保护和互联网信息服务管理的规定", "应当按照", .direct⟩
theorem rule_5e84e09d7002_40 (e : Evidence) :
    documented check_5e84e09d7002_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_5e84e09d7002_40.matter = .yes ∧
      e.identified check_5e84e09d7002_40.basis = .yes ∧ e.fits check_5e84e09d7002_40.matter check_5e84e09d7002_40.basis = .yes ∧
      condition check_5e84e09d7002_40.mode e = true ∧ e.performed check_5e84e09d7002_40.basis check_5e84e09d7002_40.action = .yes :=
  documented_iff check_5e84e09d7002_40 e
example : tests check_5e84e09d7002_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第二十六条（节选）　学校应当按照国家规定
明示依据与义务适用事项
-/
def check_e731cc5329d4_26 : Rule :=
  ⟨"学校", "国家规定", "应当按照", .direct⟩
theorem rule_e731cc5329d4_26 (e : Evidence) :
    documented check_e731cc5329d4_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_e731cc5329d4_26.matter = .yes ∧
      e.identified check_e731cc5329d4_26.basis = .yes ∧ e.fits check_e731cc5329d4_26.matter check_e731cc5329d4_26.basis = .yes ∧
      condition check_e731cc5329d4_26.mode e = true ∧ e.performed check_e731cc5329d4_26.basis check_e731cc5329d4_26.action = .yes :=
  documented_iff check_e731cc5329d4_26 e
example : tests check_e731cc5329d4_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十四条（节选）　船舶和港口经营人在进行油类等散装液体污染危害性货物装卸作业时，应当按照有关规定
明示依据与义务适用事项
-/
def check_abfd3a490c9c_34 : Rule :=
  ⟨"船舶和港口经营人在进行油类等散装液体污染危害性货物装卸作业时，", "有关规定", "应当按照", .direct⟩
theorem rule_abfd3a490c9c_34 (e : Evidence) :
    documented check_abfd3a490c9c_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_abfd3a490c9c_34.matter = .yes ∧
      e.identified check_abfd3a490c9c_34.basis = .yes ∧ e.fits check_abfd3a490c9c_34.matter check_abfd3a490c9c_34.basis = .yes ∧
      condition check_abfd3a490c9c_34.mode e = true ∧ e.performed check_abfd3a490c9c_34.basis check_abfd3a490c9c_34.action = .yes :=
  documented_iff check_abfd3a490c9c_34 e
example : tests check_abfd3a490c9c_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十五条（节选）　血站应当按照国家有关要求
明示依据与义务适用事项
-/
def check_f605177db084_25 : Rule :=
  ⟨"血站", "国家有关要求", "应当按照", .direct⟩
theorem rule_f605177db084_25 (e : Evidence) :
    documented check_f605177db084_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_f605177db084_25.matter = .yes ∧
      e.identified check_f605177db084_25.basis = .yes ∧ e.fits check_f605177db084_25.matter check_f605177db084_25.basis = .yes ∧
      condition check_f605177db084_25.mode e = true ∧ e.performed check_f605177db084_25.basis check_f605177db084_25.action = .yes :=
  documented_iff check_f605177db084_25 e
example : tests check_f605177db084_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四十条（节选）　血站应当按照国家和省有关规定
明示依据与义务适用事项
-/
def check_f605177db084_40 : Rule :=
  ⟨"血站", "国家和省有关规定", "应当按照", .direct⟩
theorem rule_f605177db084_40 (e : Evidence) :
    documented check_f605177db084_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_f605177db084_40.matter = .yes ∧
      e.identified check_f605177db084_40.basis = .yes ∧ e.fits check_f605177db084_40.matter check_f605177db084_40.basis = .yes ∧
      condition check_f605177db084_40.mode e = true ∧ e.performed check_f605177db084_40.basis check_f605177db084_40.action = .yes :=
  documented_iff check_f605177db084_40 e
example : tests check_f605177db084_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十条（节选）　畜禽定点屠宰厂（点）屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_66b50374a6d6_20 : Rule :=
  ⟨"畜禽定点屠宰厂（点）屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_66b50374a6d6_20 (e : Evidence) :
    documented check_66b50374a6d6_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_66b50374a6d6_20.matter = .yes ∧
      e.identified check_66b50374a6d6_20.basis = .yes ∧ e.fits check_66b50374a6d6_20.matter check_66b50374a6d6_20.basis = .yes ∧
      condition check_66b50374a6d6_20.mode e = true ∧ e.performed check_66b50374a6d6_20.basis check_66b50374a6d6_20.action = .yes :=
  documented_iff check_66b50374a6d6_20 e
example : tests check_66b50374a6d6_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十三条（节选）　药品生产、批发企业应当按照国家有关规定
明示依据与义务适用事项
-/
def check_4797477adf6c_23 : Rule :=
  ⟨"药品生产、批发企业", "国家有关规定", "应当按照", .direct⟩
theorem rule_4797477adf6c_23 (e : Evidence) :
    documented check_4797477adf6c_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_4797477adf6c_23.matter = .yes ∧
      e.identified check_4797477adf6c_23.basis = .yes ∧ e.fits check_4797477adf6c_23.matter check_4797477adf6c_23.basis = .yes ∧
      condition check_4797477adf6c_23.mode e = true ∧ e.performed check_4797477adf6c_23.basis check_4797477adf6c_23.action = .yes :=
  documented_iff check_4797477adf6c_23 e
example : tests check_4797477adf6c_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
