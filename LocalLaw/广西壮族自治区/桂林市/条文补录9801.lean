import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第九条（节选）　限制养犬区具体范围由县级人民政府划定，并向社会公布。
办理事项与权限核对
-/
def check_01e2342ef382_9 : Rule :=
  ⟨"限制养犬区具体范围", "县级人民政府", none, "划定，并向社会公布", false⟩
theorem rule_01e2342ef382_9 (e : Evidence) :
    review check_01e2342ef382_9 e = seen check_01e2342ef382_9 ↔
    e.scope check_01e2342ef382_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_01e2342ef382_9.principal = .yes ∧ e.competent check_01e2342ef382_9.principal check_01e2342ef382_9.act = .yes ∧
    partnerStatus check_01e2342ef382_9 e = .yes ∧ e.recorded check_01e2342ef382_9.act = .yes :=
  seen_iff check_01e2342ef382_9 e
example : tests check_01e2342ef382_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十三条（节选）　常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
办理事项与权限核对
-/
def check_fdd75db03942_53 : Rule :=
  ⟨"常务委员会法制工作委员会研究拟订地方性法规解释草案，", "主任会议", none, "决定列入常务委员会会议议程", false⟩
theorem rule_fdd75db03942_53 (e : Evidence) :
    review check_fdd75db03942_53 e = seen check_fdd75db03942_53 ↔
    e.scope check_fdd75db03942_53.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fdd75db03942_53.principal = .yes ∧ e.competent check_fdd75db03942_53.principal check_fdd75db03942_53.act = .yes ∧
    partnerStatus check_fdd75db03942_53 e = .yes ∧ e.recorded check_fdd75db03942_53.act = .yes :=
  seen_iff check_fdd75db03942_53 e
example : tests check_fdd75db03942_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二条（节选）　其他实行城市化管理区域的具体范围，由市、县级人民政府划定并公布。
办理事项与权限核对
-/
def check_ce749d8b58c7_2 : Rule :=
  ⟨"其他实行城市化管理区域的具体范围，", "市、县级人民政府", none, "划定并公布", false⟩
theorem rule_ce749d8b58c7_2 (e : Evidence) :
    review check_ce749d8b58c7_2 e = seen check_ce749d8b58c7_2 ↔
    e.scope check_ce749d8b58c7_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ce749d8b58c7_2.principal = .yes ∧ e.competent check_ce749d8b58c7_2.principal check_ce749d8b58c7_2.act = .yes ∧
    partnerStatus check_ce749d8b58c7_2 e = .yes ∧ e.recorded check_ce749d8b58c7_2.act = .yes :=
  seen_iff check_ce749d8b58c7_2 e
example : tests check_ce749d8b58c7_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
