import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十四条（节选）　农村公路建设、养护和管理资金应当按照国家规定
明示依据与义务适用事项
-/
def check_9104310cc12f_34 : Rule :=
  ⟨"农村公路建设、养护和管理资金", "国家规定", "应当按照", .direct⟩
theorem rule_9104310cc12f_34 (e : Evidence) :
    documented check_9104310cc12f_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_9104310cc12f_34.matter = .yes ∧
      e.identified check_9104310cc12f_34.basis = .yes ∧ e.fits check_9104310cc12f_34.matter check_9104310cc12f_34.basis = .yes ∧
      condition check_9104310cc12f_34.mode e = true ∧ e.performed check_9104310cc12f_34.basis check_9104310cc12f_34.action = .yes :=
  documented_iff check_9104310cc12f_34 e
example : tests check_9104310cc12f_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第十八条（节选）　生产经营单位应当按照国家和本省规定
明示依据与义务适用事项
-/
def check_7112b0c8b543_18 : Rule :=
  ⟨"生产经营单位", "国家和本省规定", "应当按照", .direct⟩
theorem rule_7112b0c8b543_18 (e : Evidence) :
    documented check_7112b0c8b543_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_7112b0c8b543_18.matter = .yes ∧
      e.identified check_7112b0c8b543_18.basis = .yes ∧ e.fits check_7112b0c8b543_18.matter check_7112b0c8b543_18.basis = .yes ∧
      condition check_7112b0c8b543_18.mode e = true ∧ e.performed check_7112b0c8b543_18.basis check_7112b0c8b543_18.action = .yes :=
  documented_iff check_7112b0c8b543_18 e
example : tests check_7112b0c8b543_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十三条（节选）　动物、动物产品的运载工具、垫料、包装物应当符合国家和省畜牧兽医行政管理部门规定
明确适用的标准或规范
-/
def check_7cfaf9c5b680_13 : Rule :=
  ⟨"动物、动物产品的运载工具、垫料、包装物", "国家和省畜牧兽医行政管理部门规定", "应当符合", .direct⟩
theorem rule_7cfaf9c5b680_13 (e : Evidence) :
    documented check_7cfaf9c5b680_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_7cfaf9c5b680_13.matter = .yes ∧
      e.identified check_7cfaf9c5b680_13.basis = .yes ∧ e.fits check_7cfaf9c5b680_13.matter check_7cfaf9c5b680_13.basis = .yes ∧
      condition check_7cfaf9c5b680_13.mode e = true ∧ e.performed check_7cfaf9c5b680_13.basis check_7cfaf9c5b680_13.action = .yes :=
  documented_iff check_7cfaf9c5b680_13 e
example : tests check_7cfaf9c5b680_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十三条（节选）　畜禽养殖场布局、选址、建设应当符合国土空间规划和国家规定
明确适用的标准或规范
-/
def check_f4d2cdaac189_23 : Rule :=
  ⟨"畜禽养殖场布局、选址、建设", "国土空间规划和国家规定", "应当符合", .direct⟩
theorem rule_f4d2cdaac189_23 (e : Evidence) :
    documented check_f4d2cdaac189_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4d2cdaac189_23.matter = .yes ∧
      e.identified check_f4d2cdaac189_23.basis = .yes ∧ e.fits check_f4d2cdaac189_23.matter check_f4d2cdaac189_23.basis = .yes ∧
      condition check_f4d2cdaac189_23.mode e = true ∧ e.performed check_f4d2cdaac189_23.basis check_f4d2cdaac189_23.action = .yes :=
  documented_iff check_f4d2cdaac189_23 e
example : tests check_f4d2cdaac189_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十六条（节选）　屠宰、出售或者运输畜禽以及出售或者运输畜禽产品前，货主应当按照国务院农业农村主管部门的规定
明示依据与义务适用事项
-/
def check_f4d2cdaac189_36 : Rule :=
  ⟨"屠宰、出售或者运输畜禽以及出售或者运输畜禽产品前，货主", "国务院农业农村主管部门的规定", "应当按照", .direct⟩
theorem rule_f4d2cdaac189_36 (e : Evidence) :
    documented check_f4d2cdaac189_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4d2cdaac189_36.matter = .yes ∧
      e.identified check_f4d2cdaac189_36.basis = .yes ∧ e.fits check_f4d2cdaac189_36.matter check_f4d2cdaac189_36.basis = .yes ∧
      condition check_f4d2cdaac189_36.mode e = true ∧ e.performed check_f4d2cdaac189_36.basis check_f4d2cdaac189_36.action = .yes :=
  documented_iff check_f4d2cdaac189_36 e
example : tests check_f4d2cdaac189_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十九条（节选）　市场销售的畜禽及畜禽产品，应当按照法律、行政法规的规定
明示依据与义务适用事项
-/
def check_f4d2cdaac189_49 : Rule :=
  ⟨"市场销售的畜禽及畜禽产品，", "法律、行政法规的规定", "应当按照", .direct⟩
theorem rule_f4d2cdaac189_49 (e : Evidence) :
    documented check_f4d2cdaac189_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4d2cdaac189_49.matter = .yes ∧
      e.identified check_f4d2cdaac189_49.basis = .yes ∧ e.fits check_f4d2cdaac189_49.matter check_f4d2cdaac189_49.basis = .yes ∧
      condition check_f4d2cdaac189_49.mode e = true ∧ e.performed check_f4d2cdaac189_49.basis check_f4d2cdaac189_49.action = .yes :=
  documented_iff check_f4d2cdaac189_49 e
example : tests check_f4d2cdaac189_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第七条（节选）　从事终止妊娠手术的医疗保健机构，应当依照《中华人民共和国母婴保健法》的规定
明示依据与义务适用事项
-/
def check_009fc2d4fca4_7 : Rule :=
  ⟨"从事终止妊娠手术的医疗保健机构，", "《中华人民共和国母婴保健法》的规定", "应当依照", .direct⟩
theorem rule_009fc2d4fca4_7 (e : Evidence) :
    documented check_009fc2d4fca4_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_009fc2d4fca4_7.matter = .yes ∧
      e.identified check_009fc2d4fca4_7.basis = .yes ∧ e.fits check_009fc2d4fca4_7.matter check_009fc2d4fca4_7.basis = .yes ∧
      condition check_009fc2d4fca4_7.mode e = true ∧ e.performed check_009fc2d4fca4_7.basis check_009fc2d4fca4_7.action = .yes :=
  documented_iff check_009fc2d4fca4_7 e
example : tests check_009fc2d4fca4_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
