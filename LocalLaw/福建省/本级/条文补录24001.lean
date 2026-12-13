import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第四十七条（节选）　（二）一品一码食品安全信息追溯，是指在生产、加工、销售以及餐饮服务等环节实施的食品安全信息追溯管理。
地方文件明列术语与完整释义
-/
def check_7638779670e2_47 : Rule :=
  ⟨"一品一码食品安全信息追溯", "在生产、加工、销售以及餐饮服务等环节实施的食品安全信息追溯管理"⟩
theorem rule_7638779670e2_47 (e : Review) :
    assess check_7638779670e2_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7638779670e2_47.term = .yes ∧
      ((e.description check_7638779670e2_47.meaning = .yes ∧ e.usage check_7638779670e2_47.term = .no) ∨
       (e.description check_7638779670e2_47.meaning = .no ∧ e.usage check_7638779670e2_47.term = .yes)) :=
  conflict_iff check_7638779670e2_47 e
example : tests check_7638779670e2_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五十三条（节选）　本条例所称军属，是指军人的配偶、父母（扶养人）、未成年子女、不能独立生活的成年子女。
地方文件明列术语与完整释义
-/
def check_e28281b09d7b_53 : Rule :=
  ⟨"军属", "军人的配偶、父母（扶养人）、未成年子女、不能独立生活的成年子女"⟩
theorem rule_e28281b09d7b_53 (e : Review) :
    assess check_e28281b09d7b_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e28281b09d7b_53.term = .yes ∧
      ((e.description check_e28281b09d7b_53.meaning = .yes ∧ e.usage check_e28281b09d7b_53.term = .no) ∨
       (e.description check_e28281b09d7b_53.meaning = .no ∧ e.usage check_e28281b09d7b_53.term = .yes)) :=
  conflict_iff check_e28281b09d7b_53 e
example : tests check_e28281b09d7b_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第三条（节选）　本条例所称行政事业性收费，是指国家机关和事业单位以及法律、法规授权的组织（以下简称收费单位）根据有关法律、法规，按照规定程序批准，在实施社会公共管理或者提供特定公共服务中，向特定对象收取的非营利性费用。
地方文件明列术语与完整释义
-/
def check_f3d71c1a3787_3 : Rule :=
  ⟨"行政事业性收费", "国家机关和事业单位以及法律、法规授权的组织（以下简称收费单位）根据有关法律、法规，按照规定程序批准，在实施社会公共管理或者提供特定公共服务中，向特定对象收取的非营利性费用"⟩
theorem rule_f3d71c1a3787_3 (e : Review) :
    assess check_f3d71c1a3787_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f3d71c1a3787_3.term = .yes ∧
      ((e.description check_f3d71c1a3787_3.meaning = .yes ∧ e.usage check_f3d71c1a3787_3.term = .no) ∨
       (e.description check_f3d71c1a3787_3.meaning = .no ∧ e.usage check_f3d71c1a3787_3.term = .yes)) :=
  conflict_iff check_f3d71c1a3787_3 e
example : tests check_f3d71c1a3787_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
