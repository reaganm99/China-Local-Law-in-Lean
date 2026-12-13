import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
办理事项与权限核对
-/
def check_16dfab14d359_17 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，", "各代表团", none, "进行审议", false⟩
theorem rule_16dfab14d359_17 (e : Evidence) :
    review check_16dfab14d359_17 e = seen check_16dfab14d359_17 ↔
    e.scope check_16dfab14d359_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_16dfab14d359_17.principal = .yes ∧ e.competent check_16dfab14d359_17.principal check_16dfab14d359_17.act = .yes ∧
    partnerStatus check_16dfab14d359_17 e = .yes ∧ e.recorded check_16dfab14d359_17.act = .yes :=
  seen_iff check_16dfab14d359_17 e
example : tests check_16dfab14d359_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第四条（节选）　重点管理区为市、县、区建成区以及实行城市化管理的区域，重点管理区的具体范围，由市、县、区人民政府划定并向社会公布。
办理事项与权限核对
-/
def check_9b3fd1a20095_4 : Rule :=
  ⟨"重点管理区为市、县、区建成区以及实行城市化管理的区域，重点管理区的具体范围，", "市、县、区人民政府", none, "划定并向社会公布", false⟩
theorem rule_9b3fd1a20095_4 (e : Evidence) :
    review check_9b3fd1a20095_4 e = seen check_9b3fd1a20095_4 ↔
    e.scope check_9b3fd1a20095_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9b3fd1a20095_4.principal = .yes ∧ e.competent check_9b3fd1a20095_4.principal check_9b3fd1a20095_4.act = .yes ∧
    partnerStatus check_9b3fd1a20095_4 e = .yes ∧ e.recorded check_9b3fd1a20095_4.act = .yes :=
  seen_iff check_9b3fd1a20095_4 e
example : tests check_9b3fd1a20095_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十四条（节选）　现有居住区绿地和单位附属绿地的绿化建设，由物业等居住区管理机构和本单位负责。
办理事项与权限核对
-/
def check_c00ed16539d1_14 : Rule :=
  ⟨"现有居住区绿地和单位附属绿地的绿化建设，", "物业等居住区管理机构和本单位", none, "负责", false⟩
theorem rule_c00ed16539d1_14 (e : Evidence) :
    review check_c00ed16539d1_14 e = seen check_c00ed16539d1_14 ↔
    e.scope check_c00ed16539d1_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c00ed16539d1_14.principal = .yes ∧ e.competent check_c00ed16539d1_14.principal check_c00ed16539d1_14.act = .yes ∧
    partnerStatus check_c00ed16539d1_14 e = .yes ∧ e.recorded check_c00ed16539d1_14.act = .yes :=
  seen_iff check_c00ed16539d1_14 e
example : tests check_c00ed16539d1_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十五条（节选）　强行拆除、清除等所需费用由责任人承担。
办理事项与权限核对
-/
def check_9ed1898c7425_35 : Rule :=
  ⟨"强行拆除、清除等所需费用", "责任人", none, "承担", false⟩
theorem rule_9ed1898c7425_35 (e : Evidence) :
    review check_9ed1898c7425_35 e = seen check_9ed1898c7425_35 ↔
    e.scope check_9ed1898c7425_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9ed1898c7425_35.principal = .yes ∧ e.competent check_9ed1898c7425_35.principal check_9ed1898c7425_35.act = .yes ∧
    partnerStatus check_9ed1898c7425_35 e = .yes ∧ e.recorded check_9ed1898c7425_35.act = .yes :=
  seen_iff check_9ed1898c7425_35 e
example : tests check_9ed1898c7425_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
