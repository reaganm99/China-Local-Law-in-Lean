import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十五条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_7c2358d84109_45 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_7c2358d84109_45 (e : Evidence) :
    review check_7c2358d84109_45 e = .recorded ↔ e.scope check_7c2358d84109_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c2358d84109_45 e = .yes ∧ e.record check_7c2358d84109_45.action = .yes ∧
      e.follows check_7c2358d84109_45.basis check_7c2358d84109_45.action = .yes :=
  recorded_iff check_7c2358d84109_45 e
example : tests check_7c2358d84109_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十条（节选）　县（区）人民政府根据本行政区域茶叶生长状况和天气情况，发布当年自然状态下生长的日照绿茶鲜叶开采日。
所据情况和办理记录
-/
def check_c8919a5c769c_10 : Rule :=
  ⟨"县（区）人民政府", .circumstance, "根据本行政区域茶叶生长状况和天气情况", "发布当年自然状态下生长的日照绿茶鲜叶开采日"⟩
theorem rule_c8919a5c769c_10 (e : Evidence) :
    review check_c8919a5c769c_10 e = .recorded ↔ e.scope check_c8919a5c769c_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8919a5c769c_10 e = .yes ∧ e.record check_c8919a5c769c_10.action = .yes ∧
      e.follows check_c8919a5c769c_10.basis check_c8919a5c769c_10.action = .yes :=
  recorded_iff check_c8919a5c769c_10 e
example : tests check_c8919a5c769c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第五条（节选）　日照经济技术开发区管理委员会、山海天旅游度假区管理委员会按照规定职责做好海上交通安全管理的有关工作。
授权范围和办理记录
-/
def check_7d936bc43c44_5 : Rule :=
  ⟨"日照经济技术开发区管理委员会、山海天旅游度假区管理委员会", .authorization, "按照规定职责", "做好海上交通安全管理的有关工作"⟩
theorem rule_7d936bc43c44_5 (e : Evidence) :
    review check_7d936bc43c44_5 e = .recorded ↔ e.scope check_7d936bc43c44_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7d936bc43c44_5 e = .yes ∧ e.record check_7d936bc43c44_5.action = .yes ∧
      e.follows check_7d936bc43c44_5.basis check_7d936bc43c44_5.action = .yes :=
  recorded_iff check_7d936bc43c44_5 e
example : tests check_7d936bc43c44_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第七条（节选）　沿海乡镇人民政府、街道办事处按照职责做好海岸带保护与利用管理有关工作，并指导村民委员会、居民委员会的海岸带保护工作。
授权范围和办理记录
-/
def check_12cac828da32_7 : Rule :=
  ⟨"沿海乡镇人民政府、街道办事处", .authorization, "按照职责", "做好海岸带保护与利用管理有关工作，并指导村民委员会、居民委员会的海岸带保护工作"⟩
theorem rule_12cac828da32_7 (e : Evidence) :
    review check_12cac828da32_7 e = .recorded ↔ e.scope check_12cac828da32_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_12cac828da32_7 e = .yes ∧ e.record check_12cac828da32_7.action = .yes ∧
      e.follows check_12cac828da32_7.basis check_12cac828da32_7.action = .yes :=
  recorded_iff check_12cac828da32_7 e
example : tests check_12cac828da32_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第六条（节选）　乡镇人民政府、街道办事处按照职责做好饮用水水源地保护有关工作。
授权范围和办理记录
-/
def check_bf14dc861168_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .authorization, "按照职责", "做好饮用水水源地保护有关工作"⟩
theorem rule_bf14dc861168_6 (e : Evidence) :
    review check_bf14dc861168_6 e = .recorded ↔ e.scope check_bf14dc861168_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf14dc861168_6 e = .yes ∧ e.record check_bf14dc861168_6.action = .yes ∧
      e.follows check_bf14dc861168_6.basis check_bf14dc861168_6.action = .yes :=
  recorded_iff check_bf14dc861168_6 e
example : tests check_bf14dc861168_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十三条（节选）　饮用水水源保护区根据饮用水水源类型、水域特点和确保饮用水安全的要求划定，包括一定面积的水域、陆域，实行特殊保护，防止污染和破坏。
明示办理依据和办理记录
-/
def check_bf14dc861168_13 : Rule :=
  ⟨"饮用水水源保护区", .standard, "根据饮用水水源类型、水域特点和确保饮用水安全的要求", "划定，包括一定面积的水域、陆域，实行特殊保护，防止污染和破坏"⟩
theorem rule_bf14dc861168_13 (e : Evidence) :
    review check_bf14dc861168_13 e = .recorded ↔ e.scope check_bf14dc861168_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf14dc861168_13 e = .yes ∧ e.record check_bf14dc861168_13.action = .yes ∧
      e.follows check_bf14dc861168_13.basis check_bf14dc861168_13.action = .yes :=
  recorded_iff check_bf14dc861168_13 e
example : tests check_bf14dc861168_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
