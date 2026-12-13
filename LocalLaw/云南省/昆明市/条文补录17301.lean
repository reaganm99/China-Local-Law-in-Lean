import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二条（节选）　本条例所称清真食品，是指按照回族等少数民族的清真饮食习惯生产、加工、储运、销售（以下简称生产经营）的食品。
地方用语在完整释义下的个案归类
-/
def check_9134a8b2eaa8_2 : Rule :=
  ⟨"清真食品", "按照回族等少数民族的清真饮食习惯生产、加工、储运、销售（以下简称生产经营）的食品"⟩
theorem rule_9134a8b2eaa8_2 (e : Review) :
    assess check_9134a8b2eaa8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9134a8b2eaa8_2.term = .yes ∧
      ((e.description check_9134a8b2eaa8_2.meaning = .yes ∧ e.usage check_9134a8b2eaa8_2.term = .no) ∨
       (e.description check_9134a8b2eaa8_2.meaning = .no ∧ e.usage check_9134a8b2eaa8_2.term = .yes)) :=
  conflict_iff check_9134a8b2eaa8_2 e
example : tests check_9134a8b2eaa8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第三条（节选）　本条例所称的非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种知识、实践和传统文化表现形式，以及与其相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_7574ffbe1e09_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种知识、实践和传统文化表现形式，以及与其相关的实物和场所"⟩
theorem rule_7574ffbe1e09_3 (e : Review) :
    assess check_7574ffbe1e09_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7574ffbe1e09_3.term = .yes ∧
      ((e.description check_7574ffbe1e09_3.meaning = .yes ∧ e.usage check_7574ffbe1e09_3.term = .no) ∨
       (e.description check_7574ffbe1e09_3.meaning = .no ∧ e.usage check_7574ffbe1e09_3.term = .yes)) :=
  conflict_iff check_7574ffbe1e09_3 e
example : tests check_7574ffbe1e09_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
