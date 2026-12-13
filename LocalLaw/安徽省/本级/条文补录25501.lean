import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十条（节选）　仲裁参与人和其他人员应当按照国家规定
明示依据与义务适用事项
-/
def check_5546a2343297_30 : Rule :=
  ⟨"仲裁参与人和其他人员", "国家规定", "应当按照", .direct⟩
theorem rule_5546a2343297_30 (e : Evidence) :
    documented check_5546a2343297_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_5546a2343297_30.matter = .yes ∧
      e.identified check_5546a2343297_30.basis = .yes ∧ e.fits check_5546a2343297_30.matter check_5546a2343297_30.basis = .yes ∧
      condition check_5546a2343297_30.mode e = true ∧ e.performed check_5546a2343297_30.basis check_5546a2343297_30.action = .yes :=
  documented_iff check_5546a2343297_30 e
example : tests check_5546a2343297_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第十三条（节选）　各级工商行政管理部门对制造、安装、维修危险性较大的特种设备或者生产易燃易爆物品、剧毒介质及其他化学危险品的，应当根据国家有关规定
明示依据与义务适用事项
-/
def check_4c8391f57392_13 : Rule :=
  ⟨"各级工商行政管理部门对制造、安装、维修危险性较大的特种设备或者生产易燃易爆物品、剧毒介质及其他化学危险品的，", "国家有关规定", "应当根据", .direct⟩
theorem rule_4c8391f57392_13 (e : Evidence) :
    documented check_4c8391f57392_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_4c8391f57392_13.matter = .yes ∧
      e.identified check_4c8391f57392_13.basis = .yes ∧ e.fits check_4c8391f57392_13.matter check_4c8391f57392_13.basis = .yes ∧
      condition check_4c8391f57392_13.mode e = true ∧ e.performed check_4c8391f57392_13.basis check_4c8391f57392_13.action = .yes :=
  documented_iff check_4c8391f57392_13 e
example : tests check_4c8391f57392_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第七条（节选）　任何组织和个人开展数据收集、存储、加工、使用、提供、共享、开放、交易等活动（以下简称数据活动），应当遵守法律、法规
明示的遵守事项与依据
-/
def check_c9e07fee6bf6_7 : Rule :=
  ⟨"任何组织和个人开展数据收集、存储、加工、使用、提供、共享、开放、交易等活动（以下简称数据活动），", "法律、法规", "应当遵守", .direct⟩
theorem rule_c9e07fee6bf6_7 (e : Evidence) :
    documented check_c9e07fee6bf6_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_c9e07fee6bf6_7.matter = .yes ∧
      e.identified check_c9e07fee6bf6_7.basis = .yes ∧ e.fits check_c9e07fee6bf6_7.matter check_c9e07fee6bf6_7.basis = .yes ∧
      condition check_c9e07fee6bf6_7.mode e = true ∧ e.performed check_c9e07fee6bf6_7.basis check_c9e07fee6bf6_7.action = .yes :=
  documented_iff check_c9e07fee6bf6_7 e
example : tests check_c9e07fee6bf6_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十七条（节选）　血站应当按照国家有关要求
明示依据与义务适用事项
-/
def check_b50419df9aef_17 : Rule :=
  ⟨"血站", "国家有关要求", "应当按照", .direct⟩
theorem rule_b50419df9aef_17 (e : Evidence) :
    documented check_b50419df9aef_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_b50419df9aef_17.matter = .yes ∧
      e.identified check_b50419df9aef_17.basis = .yes ∧ e.fits check_b50419df9aef_17.matter check_b50419df9aef_17.basis = .yes ∧
      condition check_b50419df9aef_17.mode e = true ∧ e.performed check_b50419df9aef_17.basis check_b50419df9aef_17.action = .yes :=
  documented_iff check_b50419df9aef_17 e
example : tests check_b50419df9aef_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第八条（节选）　畜禽饲养场的选址、设计应当符合国家规定
明确适用的标准或规范
-/
def check_5bf7acbd44e9_8 : Rule :=
  ⟨"畜禽饲养场的选址、设计", "国家规定", "应当符合", .direct⟩
theorem rule_5bf7acbd44e9_8 (e : Evidence) :
    documented check_5bf7acbd44e9_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_5bf7acbd44e9_8.matter = .yes ∧
      e.identified check_5bf7acbd44e9_8.basis = .yes ∧ e.fits check_5bf7acbd44e9_8.matter check_5bf7acbd44e9_8.basis = .yes ∧
      condition check_5bf7acbd44e9_8.mode e = true ∧ e.performed check_5bf7acbd44e9_8.basis check_5bf7acbd44e9_8.action = .yes :=
  documented_iff check_5bf7acbd44e9_8 e
example : tests check_5bf7acbd44e9_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十三条（节选）　道路货物运输站（场）经营者应当按照国家规定
明示依据与义务适用事项
-/
def check_36842c2a0965_43 : Rule :=
  ⟨"道路货物运输站（场）经营者", "国家规定", "应当按照", .direct⟩
theorem rule_36842c2a0965_43 (e : Evidence) :
    documented check_36842c2a0965_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_36842c2a0965_43.matter = .yes ∧
      e.identified check_36842c2a0965_43.basis = .yes ∧ e.fits check_36842c2a0965_43.matter check_36842c2a0965_43.basis = .yes ∧
      condition check_36842c2a0965_43.mode e = true ∧ e.performed check_36842c2a0965_43.basis check_36842c2a0965_43.action = .yes :=
  documented_iff check_36842c2a0965_43 e
example : tests check_36842c2a0965_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
