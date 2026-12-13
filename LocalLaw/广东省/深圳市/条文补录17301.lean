import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二条（节选）　本条例所称公用事业特许经营（以下简称特许经营），是指深圳市人民政府（以下简称市政府）通过公平竞争方式确定的公用事业特许经营者（以下简称经营者），在特定范围和期限内从事某项公用事业经营活动。
地方用语在完整释义下的个案归类
-/
def check_0549520b35d8_2 : Rule :=
  ⟨"公用事业特许经营（以下简称特许经营）", "深圳市人民政府（以下简称市政府）通过公平竞争方式确定的公用事业特许经营者（以下简称经营者），在特定范围和期限内从事某项公用事业经营活动"⟩
theorem rule_0549520b35d8_2 (e : Review) :
    assess check_0549520b35d8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0549520b35d8_2.term = .yes ∧
      ((e.description check_0549520b35d8_2.meaning = .yes ∧ e.usage check_0549520b35d8_2.term = .no) ∨
       (e.description check_0549520b35d8_2.meaning = .no ∧ e.usage check_0549520b35d8_2.term = .yes)) :=
  conflict_iff check_0549520b35d8_2 e
example : tests check_0549520b35d8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三条（节选）　本条例所称工资，是指用人单位依据国家有关规定和劳动关系双方的约定，以货币形式支付给员工的劳动报酬。
地方用语在完整释义下的个案归类
-/
def check_6ddc9235b69d_3 : Rule :=
  ⟨"工资", "用人单位依据国家有关规定和劳动关系双方的约定，以货币形式支付给员工的劳动报酬"⟩
theorem rule_6ddc9235b69d_3 (e : Review) :
    assess check_6ddc9235b69d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ddc9235b69d_3.term = .yes ∧
      ((e.description check_6ddc9235b69d_3.meaning = .yes ∧ e.usage check_6ddc9235b69d_3.term = .no) ∨
       (e.description check_6ddc9235b69d_3.meaning = .no ∧ e.usage check_6ddc9235b69d_3.term = .yes)) :=
  conflict_iff check_6ddc9235b69d_3 e
example : tests check_6ddc9235b69d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十五条（节选）　本条例所称最低工资，是指员工在正常工作时间内提供了正常劳动后，用人单位应当支付的最低限额的劳动报酬。
地方用语在完整释义下的个案归类
-/
def check_6ddc9235b69d_35 : Rule :=
  ⟨"最低工资", "员工在正常工作时间内提供了正常劳动后，用人单位应当支付的最低限额的劳动报酬"⟩
theorem rule_6ddc9235b69d_35 (e : Review) :
    assess check_6ddc9235b69d_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ddc9235b69d_35.term = .yes ∧
      ((e.description check_6ddc9235b69d_35.meaning = .yes ∧ e.usage check_6ddc9235b69d_35.term = .no) ∨
       (e.description check_6ddc9235b69d_35.meaning = .no ∧ e.usage check_6ddc9235b69d_35.term = .yes)) :=
  conflict_iff check_6ddc9235b69d_35 e
example : tests check_6ddc9235b69d_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
