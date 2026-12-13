import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二条（节选）　本条例所称农村可再生能源，是指农村生产生活所使用的生物质能（沼气及其他生物质燃气、秸秆、薪柴、生物炭等）、太阳能、风能等非化石能源。
地方用语在完整释义下的个案归类
-/
def check_93db01053232_2 : Rule :=
  ⟨"农村可再生能源", "农村生产生活所使用的生物质能（沼气及其他生物质燃气、秸秆、薪柴、生物炭等）、太阳能、风能等非化石能源"⟩
theorem rule_93db01053232_2 (e : Review) :
    assess check_93db01053232_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_93db01053232_2.term = .yes ∧
      ((e.description check_93db01053232_2.meaning = .yes ∧ e.usage check_93db01053232_2.term = .no) ∨
       (e.description check_93db01053232_2.meaning = .no ∧ e.usage check_93db01053232_2.term = .yes)) :=
  conflict_iff check_93db01053232_2 e
example : tests check_93db01053232_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二条（节选）　本条例所称民用建筑节能，是指在保证建筑使用功能和室内热环境质量的前提下，通过提高建筑围护结构的保温隔热性能、选用节能型的用能设备、促进可再生能源与建筑一体化应用等方式降低建筑使用过程中能源消耗的活动（以下简称建筑节能）。
地方用语在完整释义下的个案归类
-/
def check_eb0208c26ead_2 : Rule :=
  ⟨"民用建筑节能", "在保证建筑使用功能和室内热环境质量的前提下，通过提高建筑围护结构的保温隔热性能、选用节能型的用能设备、促进可再生能源与建筑一体化应用等方式降低建筑使用过程中能源消耗的活动（以下简称建筑节能）"⟩
theorem rule_eb0208c26ead_2 (e : Review) :
    assess check_eb0208c26ead_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb0208c26ead_2.term = .yes ∧
      ((e.description check_eb0208c26ead_2.meaning = .yes ∧ e.usage check_eb0208c26ead_2.term = .no) ∨
       (e.description check_eb0208c26ead_2.meaning = .no ∧ e.usage check_eb0208c26ead_2.term = .yes)) :=
  conflict_iff check_eb0208c26ead_2 e
example : tests check_eb0208c26ead_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第五十一条（节选）　本条例所称畜禽产品，是指来源于畜牧业的可供人类食用的肉、蛋、乳、脏器等畜禽初级产品。
地方用语在完整释义下的个案归类
-/
def check_84aaa05e14de_51 : Rule :=
  ⟨"畜禽产品", "来源于畜牧业的可供人类食用的肉、蛋、乳、脏器等畜禽初级产品"⟩
theorem rule_84aaa05e14de_51 (e : Review) :
    assess check_84aaa05e14de_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84aaa05e14de_51.term = .yes ∧
      ((e.description check_84aaa05e14de_51.meaning = .yes ∧ e.usage check_84aaa05e14de_51.term = .no) ∨
       (e.description check_84aaa05e14de_51.meaning = .no ∧ e.usage check_84aaa05e14de_51.term = .yes)) :=
  conflict_iff check_84aaa05e14de_51 e
example : tests check_84aaa05e14de_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_2bdfbe7f95fd_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_2bdfbe7f95fd_3 (e : Review) :
    assess check_2bdfbe7f95fd_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2bdfbe7f95fd_3.term = .yes ∧
      ((e.description check_2bdfbe7f95fd_3.meaning = .yes ∧ e.usage check_2bdfbe7f95fd_3.term = .no) ∨
       (e.description check_2bdfbe7f95fd_3.meaning = .no ∧ e.usage check_2bdfbe7f95fd_3.term = .yes)) :=
  conflict_iff check_2bdfbe7f95fd_3 e
example : tests check_2bdfbe7f95fd_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
