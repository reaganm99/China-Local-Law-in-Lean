import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十条（节选）　市人民代表大会修改、废止其制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_87603b381bc0_30 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_87603b381bc0_30 (e : Evidence) :
    review check_87603b381bc0_30 e = success check_87603b381bc0_30.mode ↔
    e.scope check_87603b381bc0_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_87603b381bc0_30.authority = .yes ∧ e.version check_87603b381bc0_30.authority = .yes ∧
    route check_87603b381bc0_30 e = .yes ∧ e.performed check_87603b381bc0_30.act = .yes ∧
    e.conformity check_87603b381bc0_30.authority check_87603b381bc0_30.act = .yes :=
  success_iff check_87603b381bc0_30 e
example : tests check_87603b381bc0_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十七条（节选）　由水利工程提供水源的用水单位和个人应当节约用水、计划用水，按照有关规定实行有偿用水和计量交费。
按明文援引核对办理
-/
def check_39f3af7ad3ce_27 : Rule :=
  ⟨"由水利工程提供水源的用水单位和个人应当节约用水、计划用水，", "按照", "有关规定", "实行有偿用水和计量交费", .direct⟩
theorem rule_39f3af7ad3ce_27 (e : Evidence) :
    review check_39f3af7ad3ce_27 e = success check_39f3af7ad3ce_27.mode ↔
    e.scope check_39f3af7ad3ce_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39f3af7ad3ce_27.authority = .yes ∧ e.version check_39f3af7ad3ce_27.authority = .yes ∧
    route check_39f3af7ad3ce_27 e = .yes ∧ e.performed check_39f3af7ad3ce_27.act = .yes ∧
    e.conformity check_39f3af7ad3ce_27.authority check_39f3af7ad3ce_27.act = .yes :=
  success_iff check_39f3af7ad3ce_27 e
example : tests check_39f3af7ad3ce_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十三条（节选）　发挥普惠金融发展风险补偿基金作用，对在科技贷款等活动中出现损失的，按照规定给予风险补偿。
按明文援引核对办理
-/
def check_84f95c50e780_43 : Rule :=
  ⟨"发挥普惠金融发展风险补偿基金作用，对在科技贷款等活动中出现损失的，", "按照", "规定", "给予风险补偿", .direct⟩
theorem rule_84f95c50e780_43 (e : Evidence) :
    review check_84f95c50e780_43 e = success check_84f95c50e780_43.mode ↔
    e.scope check_84f95c50e780_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84f95c50e780_43.authority = .yes ∧ e.version check_84f95c50e780_43.authority = .yes ∧
    route check_84f95c50e780_43 e = .yes ∧ e.performed check_84f95c50e780_43.act = .yes ∧
    e.conformity check_84f95c50e780_43.authority check_84f95c50e780_43.act = .yes :=
  success_iff check_84f95c50e780_43 e
example : tests check_84f95c50e780_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
