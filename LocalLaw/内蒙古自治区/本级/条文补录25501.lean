import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第八条（节选）　从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依照国家和自治区相关规定
明示依据与义务适用事项
-/
def check_5ece0de69ede_8 : Rule :=
  ⟨"从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，", "国家和自治区相关规定", "应当依照", .direct⟩
theorem rule_5ece0de69ede_8 (e : Evidence) :
    documented check_5ece0de69ede_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_5ece0de69ede_8.matter = .yes ∧
      e.identified check_5ece0de69ede_8.basis = .yes ∧ e.fits check_5ece0de69ede_8.matter check_5ece0de69ede_8.basis = .yes ∧
      condition check_5ece0de69ede_8.mode e = true ∧ e.performed check_5ece0de69ede_8.basis check_5ece0de69ede_8.action = .yes :=
  documented_iff check_5ece0de69ede_8 e
example : tests check_5ece0de69ede_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第九条（节选）　血站应当严格按照国家有关规定
明示依据与义务适用事项
-/
def check_e00354ccbff2_9 : Rule :=
  ⟨"血站", "国家有关规定", "应当严格按照", .direct⟩
theorem rule_e00354ccbff2_9 (e : Evidence) :
    documented check_e00354ccbff2_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_e00354ccbff2_9.matter = .yes ∧
      e.identified check_e00354ccbff2_9.basis = .yes ∧ e.fits check_e00354ccbff2_9.matter check_e00354ccbff2_9.basis = .yes ∧
      condition check_e00354ccbff2_9.mode e = true ∧ e.performed check_e00354ccbff2_9.basis check_e00354ccbff2_9.action = .yes :=
  documented_iff check_e00354ccbff2_9 e
example : tests check_e00354ccbff2_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十一条（节选）　使用农药应当严格遵守国家和自治区农药安全使用的有关要求
明示的遵守事项与依据
-/
def check_32c322bcd58d_31 : Rule :=
  ⟨"使用农药", "国家和自治区农药安全使用的有关要求", "应当严格遵守", .direct⟩
theorem rule_32c322bcd58d_31 (e : Evidence) :
    documented check_32c322bcd58d_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_32c322bcd58d_31.matter = .yes ∧
      e.identified check_32c322bcd58d_31.basis = .yes ∧ e.fits check_32c322bcd58d_31.matter check_32c322bcd58d_31.basis = .yes ∧
      condition check_32c322bcd58d_31.mode e = true ∧ e.performed check_32c322bcd58d_31.basis check_32c322bcd58d_31.action = .yes :=
  documented_iff check_32c322bcd58d_31 e
example : tests check_32c322bcd58d_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十八条（节选）　监狱、看守所、社区矫正机构、拘留所、强制隔离戒毒场所应当按照各自职责
明示依据与义务适用事项
-/
def check_b811b8fb2bad_18 : Rule :=
  ⟨"监狱、看守所、社区矫正机构、拘留所、强制隔离戒毒场所", "各自职责", "应当按照", .direct⟩
theorem rule_b811b8fb2bad_18 (e : Evidence) :
    documented check_b811b8fb2bad_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_b811b8fb2bad_18.matter = .yes ∧
      e.identified check_b811b8fb2bad_18.basis = .yes ∧ e.fits check_b811b8fb2bad_18.matter check_b811b8fb2bad_18.basis = .yes ∧
      condition check_b811b8fb2bad_18.mode e = true ∧ e.performed check_b811b8fb2bad_18.basis check_b811b8fb2bad_18.action = .yes :=
  documented_iff check_b811b8fb2bad_18 e
example : tests check_b811b8fb2bad_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第十八条（节选）　旗县级以上人民政府农牧、林业和草原、卫生健康、疾病预防控制等部门和单位应当按照各自职责
明示依据与义务适用事项
-/
def check_4cac192cc90b_18 : Rule :=
  ⟨"旗县级以上人民政府农牧、林业和草原、卫生健康、疾病预防控制等部门和单位", "各自职责", "应当按照", .direct⟩
theorem rule_4cac192cc90b_18 (e : Evidence) :
    documented check_4cac192cc90b_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_4cac192cc90b_18.matter = .yes ∧
      e.identified check_4cac192cc90b_18.basis = .yes ∧ e.fits check_4cac192cc90b_18.matter check_4cac192cc90b_18.basis = .yes ∧
      condition check_4cac192cc90b_18.mode e = true ∧ e.performed check_4cac192cc90b_18.basis check_4cac192cc90b_18.action = .yes :=
  documented_iff check_4cac192cc90b_18 e
example : tests check_4cac192cc90b_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十七条（节选）　畜禽定点屠宰厂（场）屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_d307f81e550e_17 : Rule :=
  ⟨"畜禽定点屠宰厂（场）屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_d307f81e550e_17 (e : Evidence) :
    documented check_d307f81e550e_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_d307f81e550e_17.matter = .yes ∧
      e.identified check_d307f81e550e_17.basis = .yes ∧ e.fits check_d307f81e550e_17.matter check_d307f81e550e_17.basis = .yes ∧
      condition check_d307f81e550e_17.mode e = true ∧ e.performed check_d307f81e550e_17.basis check_d307f81e550e_17.action = .yes :=
  documented_iff check_d307f81e550e_17 e
example : tests check_d307f81e550e_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十五条（节选）　邮政、快递、物流企业应当按照国家有关规定
明示依据与义务适用事项
-/
def check_ebdd3694c9a4_25 : Rule :=
  ⟨"邮政、快递、物流企业", "国家有关规定", "应当按照", .direct⟩
theorem rule_ebdd3694c9a4_25 (e : Evidence) :
    documented check_ebdd3694c9a4_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_ebdd3694c9a4_25.matter = .yes ∧
      e.identified check_ebdd3694c9a4_25.basis = .yes ∧ e.fits check_ebdd3694c9a4_25.matter check_ebdd3694c9a4_25.basis = .yes ∧
      condition check_ebdd3694c9a4_25.mode e = true ∧ e.performed check_ebdd3694c9a4_25.basis check_ebdd3694c9a4_25.action = .yes :=
  documented_iff check_ebdd3694c9a4_25 e
example : tests check_ebdd3694c9a4_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
