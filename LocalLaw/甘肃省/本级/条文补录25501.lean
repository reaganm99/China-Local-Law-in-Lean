import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十条（节选）　自然资源、生态环境、应急管理、城市管理等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_a5c6ea98f137_40 : Rule :=
  ⟨"自然资源、生态环境、应急管理、城市管理等部门", "各自职责", "应当按照", .direct⟩
theorem rule_a5c6ea98f137_40 (e : Evidence) :
    documented check_a5c6ea98f137_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_a5c6ea98f137_40.matter = .yes ∧
      e.identified check_a5c6ea98f137_40.basis = .yes ∧ e.fits check_a5c6ea98f137_40.matter check_a5c6ea98f137_40.basis = .yes ∧
      condition check_a5c6ea98f137_40.mode e = true ∧ e.performed check_a5c6ea98f137_40.basis check_a5c6ea98f137_40.action = .yes :=
  documented_iff check_a5c6ea98f137_40 e
example : tests check_a5c6ea98f137_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第六条（节选）　从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依照国家规定
明示依据与义务适用事项
-/
def check_d2738782f38e_6 : Rule :=
  ⟨"从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，", "国家规定", "应当依照", .direct⟩
theorem rule_d2738782f38e_6 (e : Evidence) :
    documented check_d2738782f38e_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2738782f38e_6.matter = .yes ∧
      e.identified check_d2738782f38e_6.basis = .yes ∧ e.fits check_d2738782f38e_6.matter check_d2738782f38e_6.basis = .yes ∧
      condition check_d2738782f38e_6.mode e = true ∧ e.performed check_d2738782f38e_6.basis check_d2738782f38e_6.action = .yes :=
  documented_iff check_d2738782f38e_6 e
example : tests check_d2738782f38e_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十四条（节选）　屠宰、出售或者运输动物以及出售或者运输动物产品前，货主应当按照国家规定
明示依据与义务适用事项
-/
def check_d2738782f38e_34 : Rule :=
  ⟨"屠宰、出售或者运输动物以及出售或者运输动物产品前，货主", "国家规定", "应当按照", .direct⟩
theorem rule_d2738782f38e_34 (e : Evidence) :
    documented check_d2738782f38e_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2738782f38e_34.matter = .yes ∧
      e.identified check_d2738782f38e_34.basis = .yes ∧ e.fits check_d2738782f38e_34.matter check_d2738782f38e_34.basis = .yes ∧
      condition check_d2738782f38e_34.mode e = true ∧ e.performed check_d2738782f38e_34.basis check_d2738782f38e_34.action = .yes :=
  documented_iff check_d2738782f38e_34 e
example : tests check_d2738782f38e_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十八条（节选）　因科研、药用、展示等特殊情形需要非食用性利用的野生动物，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_d2738782f38e_38 : Rule :=
  ⟨"因科研、药用、展示等特殊情形需要非食用性利用的野生动物，", "国家有关规定", "应当按照", .direct⟩
theorem rule_d2738782f38e_38 (e : Evidence) :
    documented check_d2738782f38e_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2738782f38e_38.matter = .yes ∧
      e.identified check_d2738782f38e_38.basis = .yes ∧ e.fits check_d2738782f38e_38.matter check_d2738782f38e_38.basis = .yes ∧
      condition check_d2738782f38e_38.mode e = true ∧ e.performed check_d2738782f38e_38.basis check_d2738782f38e_38.action = .yes :=
  documented_iff check_d2738782f38e_38 e
example : tests check_d2738782f38e_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十三条（节选）　运输或者邮寄林木种苗应当按照有关法律法规的规定
明示依据与义务适用事项
-/
def check_72699bfb0296_23 : Rule :=
  ⟨"运输或者邮寄林木种苗", "有关法律法规的规定", "应当按照", .direct⟩
theorem rule_72699bfb0296_23 (e : Evidence) :
    documented check_72699bfb0296_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_72699bfb0296_23.matter = .yes ∧
      e.identified check_72699bfb0296_23.basis = .yes ∧ e.fits check_72699bfb0296_23.matter check_72699bfb0296_23.basis = .yes ∧
      condition check_72699bfb0296_23.mode e = true ∧ e.performed check_72699bfb0296_23.basis check_72699bfb0296_23.action = .yes :=
  documented_iff check_72699bfb0296_23 e
example : tests check_72699bfb0296_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十条（节选）　药品生产、批发企业应当按照国家有关规定
明示依据与义务适用事项
-/
def check_1856cfe5cbc9_20 : Rule :=
  ⟨"药品生产、批发企业", "国家有关规定", "应当按照", .direct⟩
theorem rule_1856cfe5cbc9_20 (e : Evidence) :
    documented check_1856cfe5cbc9_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_1856cfe5cbc9_20.matter = .yes ∧
      e.identified check_1856cfe5cbc9_20.basis = .yes ∧ e.fits check_1856cfe5cbc9_20.matter check_1856cfe5cbc9_20.basis = .yes ∧
      condition check_1856cfe5cbc9_20.mode e = true ∧ e.performed check_1856cfe5cbc9_20.basis check_1856cfe5cbc9_20.action = .yes :=
  documented_iff check_1856cfe5cbc9_20 e
example : tests check_1856cfe5cbc9_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十五条（节选）　进入自然保护区实验区从事科学试验、教学实习以及驯化、繁殖珍稀、濒危野生动植物等活动，应当严格遵守相关法律法规
明示的遵守事项与依据
-/
def check_a20a495ffee9_15 : Rule :=
  ⟨"进入自然保护区实验区从事科学试验、教学实习以及驯化、繁殖珍稀、濒危野生动植物等活动，", "相关法律法规", "应当严格遵守", .direct⟩
theorem rule_a20a495ffee9_15 (e : Evidence) :
    documented check_a20a495ffee9_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_a20a495ffee9_15.matter = .yes ∧
      e.identified check_a20a495ffee9_15.basis = .yes ∧ e.fits check_a20a495ffee9_15.matter check_a20a495ffee9_15.basis = .yes ∧
      condition check_a20a495ffee9_15.mode e = true ∧ e.performed check_a20a495ffee9_15.basis check_a20a495ffee9_15.action = .yes :=
  documented_iff check_a20a495ffee9_15 e
example : tests check_a20a495ffee9_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
