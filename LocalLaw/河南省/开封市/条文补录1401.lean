import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三条（节选）　开封古城保护应当坚持科学规划、保护优先、合理利用、严格管理的原则，
并列原则核对
-/
def check_fdace2a45291_3 : Rule := ⟨.principles, "开封古城保护", "坚持", "科学规划", ["保护优先", "合理利用", "严格管理"]⟩
theorem rule_fdace2a45291_3 (e : Evidence) :
    review check_fdace2a45291_3 e = .unmet ↔ gap check_fdace2a45291_3 e :=
  gap_iff check_fdace2a45291_3 e
example : tests check_fdace2a45291_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当坚持政府主导、科学规划、统筹建设、依法管理的原则。
并列原则核对
-/
def check_07ae270b0e0c_3 : Rule := ⟨.principles, "中小学校、幼儿园规划建设，", "坚持", "政府主导", ["科学规划", "统筹建设", "依法管理"]⟩
theorem rule_07ae270b0e0c_3 (e : Evidence) :
    review check_07ae270b0e0c_3 e = .unmet ↔ gap check_07ae270b0e0c_3 e :=
  gap_iff check_07ae270b0e0c_3 e
example : tests check_07ae270b0e0c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十三条（节选）　新建、改建、扩建中小学校、幼儿园的选址和规划设计，应当符合国家有关标准和设计规范。
标准规范核对
-/
def check_07ae270b0e0c_13 : Rule := ⟨.technical, "新建、改建、扩建中小学校、幼儿园的选址和规划设计，", "符合", "国家有关标准和设计规范", []⟩
theorem rule_07ae270b0e0c_13 (e : Evidence) :
    review check_07ae270b0e0c_13 e = .unmet ↔ gap check_07ae270b0e0c_13 e :=
  gap_iff check_07ae270b0e0c_13 e
example : tests check_07ae270b0e0c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十八条（节选）　中小学校、幼儿园建筑设计应当符合国家和省规定的设计规范和建设标准，
标准规范核对
-/
def check_07ae270b0e0c_18 : Rule := ⟨.technical, "中小学校、幼儿园建筑设计", "符合", "国家和省规定的设计规范和建设标准", []⟩
theorem rule_07ae270b0e0c_18 (e : Evidence) :
    review check_07ae270b0e0c_18 e = .unmet ↔ gap check_07ae270b0e0c_18 e :=
  gap_iff check_07ae270b0e0c_18 e
example : tests check_07ae270b0e0c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十二条（节选）　停车场设计方案应当符合国家、省停车设施设置标准和设计规范，
标准规范核对
-/
def check_222aa06450e5_22 : Rule := ⟨.technical, "停车场设计方案", "符合", "国家、省停车设施设置标准和设计规范", []⟩
theorem rule_222aa06450e5_22 (e : Evidence) :
    review check_222aa06450e5_22 e = .unmet ↔ gap check_222aa06450e5_22 e :=
  gap_iff check_222aa06450e5_22 e
example : tests check_222aa06450e5_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第三条（节选）　城市供水应当遵循合理开发、综合利用、保障民生、节约用水、安全卫生的原则，
并列原则核对
-/
def check_d585e90fe0a9_3 : Rule := ⟨.principles, "城市供水", "遵循", "合理开发", ["综合利用", "保障民生", "节约用水", "安全卫生"]⟩
theorem rule_d585e90fe0a9_3 (e : Evidence) :
    review check_d585e90fe0a9_3 e = .unmet ↔ gap check_d585e90fe0a9_3 e :=
  gap_iff check_d585e90fe0a9_3 e
example : tests check_d585e90fe0a9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十二条（节选）　城市供水设备、管网应当符合保障水质安全的要求。
规定要求核对
-/
def check_d585e90fe0a9_22 : Rule := ⟨.provisions, "城市供水设备、管网", "符合", "保障水质安全的要求", []⟩
theorem rule_d585e90fe0a9_22 (e : Evidence) :
    review check_d585e90fe0a9_22 e = .unmet ↔ gap check_d585e90fe0a9_22 e :=
  gap_iff check_d585e90fe0a9_22 e
example : tests check_d585e90fe0a9_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十一条（节选）　设置户外广告应当符合国家和省、市城市容貌标准和设置规划。
规划方案核对
-/
def check_9c5f62fb3172_21 : Rule := ⟨.planning, "设置户外广告", "符合", "国家和省、市城市容貌标准和设置规划", []⟩
theorem rule_9c5f62fb3172_21 (e : Evidence) :
    review check_9c5f62fb3172_21 e = .unmet ↔ gap check_9c5f62fb3172_21 e :=
  gap_iff check_9c5f62fb3172_21 e
example : tests check_9c5f62fb3172_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十八条（节选）　新建、改建、扩建公共厕所，应当符合国家环境卫生设施设置标准。
标准规范核对
-/
def check_9c5f62fb3172_28 : Rule := ⟨.technical, "新建、改建、扩建公共厕所，", "符合", "国家环境卫生设施设置标准", []⟩
theorem rule_9c5f62fb3172_28 (e : Evidence) :
    review check_9c5f62fb3172_28 e = .unmet ↔ gap check_9c5f62fb3172_28 e :=
  gap_iff check_9c5f62fb3172_28 e
example : tests check_9c5f62fb3172_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十九条（节选）　城市垃圾处置应当符合国家规定的规范和标准。
标准规范核对
-/
def check_9c5f62fb3172_29 : Rule := ⟨.technical, "城市垃圾处置", "符合", "国家规定的规范和标准", []⟩
theorem rule_9c5f62fb3172_29 (e : Evidence) :
    review check_9c5f62fb3172_29 e = .unmet ↔ gap check_9c5f62fb3172_29 e :=
  gap_iff check_9c5f62fb3172_29 e
example : tests check_9c5f62fb3172_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第五条（节选）　城市绿化应当坚持科学规划、生态优先、因地制宜、共建共享、严格保护的原则，
并列原则核对
-/
def check_025ff1eca78b_5 : Rule := ⟨.principles, "城市绿化", "坚持", "科学规划", ["生态优先", "因地制宜", "共建共享", "严格保护"]⟩
theorem rule_025ff1eca78b_5 (e : Evidence) :
    review check_025ff1eca78b_5 e = .unmet ↔ gap check_025ff1eca78b_5 e :=
  gap_iff check_025ff1eca78b_5 e
example : tests check_025ff1eca78b_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第十二条（节选）　城市饮用水水源保护区的划定应当符合国家饮用水水源保护区划分技术规范。
标准规范核对
-/
def check_bf13622f74fc_12 : Rule := ⟨.technical, "城市饮用水水源保护区的划定", "符合", "国家饮用水水源保护区划分技术规范", []⟩
theorem rule_bf13622f74fc_12 (e : Evidence) :
    review check_bf13622f74fc_12 e = .unmet ↔ gap check_bf13622f74fc_12 e :=
  gap_iff check_bf13622f74fc_12 e
example : tests check_bf13622f74fc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三条（节选）　河湖保护与管理应当坚持科学规划、保护优先、系统治理、合理利用的原则。
并列原则核对
-/
def check_f8defeea56dd_3 : Rule := ⟨.principles, "河湖保护与管理", "坚持", "科学规划", ["保护优先", "系统治理", "合理利用"]⟩
theorem rule_f8defeea56dd_3 (e : Evidence) :
    review check_f8defeea56dd_3 e = .unmet ↔ gap check_f8defeea56dd_3 e :=
  gap_iff check_f8defeea56dd_3 e
example : tests check_f8defeea56dd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三条（节选）　贾鲁河保护应当坚持统筹规划、绿色发展、系统治理、协同推进的原则。
并列原则核对
-/
def check_f66a9407ccef_3 : Rule := ⟨.principles, "贾鲁河保护", "坚持", "统筹规划", ["绿色发展", "系统治理", "协同推进"]⟩
theorem rule_f66a9407ccef_3 (e : Evidence) :
    review check_f66a9407ccef_3 e = .unmet ↔ gap check_f66a9407ccef_3 e :=
  gap_iff check_f66a9407ccef_3 e
example : tests check_f66a9407ccef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
