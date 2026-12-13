import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第三条（节选）　本办法所称房地产登记，是指自然资源行政主管部门依当事人的申请或者依职权，对土地使用权、房屋所有权、房地产他项权和其他依法应当登记的房地产权利以及与此相关的事项进行记载、公示的行为。
地方用语在完整释义下的个案归类
-/
def check_05334fdfe300_3 : Rule :=
  ⟨"房地产登记", "自然资源行政主管部门依当事人的申请或者依职权，对土地使用权、房屋所有权、房地产他项权和其他依法应当登记的房地产权利以及与此相关的事项进行记载、公示的行为"⟩
theorem rule_05334fdfe300_3 (e : Review) :
    assess check_05334fdfe300_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_05334fdfe300_3.term = .yes ∧
      ((e.description check_05334fdfe300_3.meaning = .yes ∧ e.usage check_05334fdfe300_3.term = .no) ∨
       (e.description check_05334fdfe300_3.meaning = .no ∧ e.usage check_05334fdfe300_3.term = .yes)) :=
  conflict_iff check_05334fdfe300_3 e
example : tests check_05334fdfe300_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二条（节选）　本条例所称见义勇为人员是指在法定职责以外，为维护社会秩序，保护国家的、社会的、集体的利益和公民的生命财产的安全，同违法犯罪分子作斗争或者排除治安灾害事故中表现英勇，作出突出贡献的人员。
地方用语在完整释义下的个案归类
-/
def check_c3c0c3cf606d_2 : Rule :=
  ⟨"见义勇为人员", "在法定职责以外，为维护社会秩序，保护国家的、社会的、集体的利益和公民的生命财产的安全，同违法犯罪分子作斗争或者排除治安灾害事故中表现英勇，作出突出贡献的人员"⟩
theorem rule_c3c0c3cf606d_2 (e : Review) :
    assess check_c3c0c3cf606d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c3c0c3cf606d_2.term = .yes ∧
      ((e.description check_c3c0c3cf606d_2.meaning = .yes ∧ e.usage check_c3c0c3cf606d_2.term = .no) ∨
       (e.description check_c3c0c3cf606d_2.meaning = .no ∧ e.usage check_c3c0c3cf606d_2.term = .yes)) :=
  conflict_iff check_c3c0c3cf606d_2 e
example : tests check_c3c0c3cf606d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第六十条（节选）　本条例所称普惠性民办幼儿园是指设立条件、保育教育质量达到同类公办幼儿园水平，受政府委托和资助提供幼儿教育服务，执行政府指导价收费的民办幼儿园。
地方用语在完整释义下的个案归类
-/
def check_9d783a2744d0_60 : Rule :=
  ⟨"普惠性民办幼儿园", "设立条件、保育教育质量达到同类公办幼儿园水平，受政府委托和资助提供幼儿教育服务，执行政府指导价收费的民办幼儿园"⟩
theorem rule_9d783a2744d0_60 (e : Review) :
    assess check_9d783a2744d0_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9d783a2744d0_60.term = .yes ∧
      ((e.description check_9d783a2744d0_60.meaning = .yes ∧ e.usage check_9d783a2744d0_60.term = .no) ∨
       (e.description check_9d783a2744d0_60.meaning = .no ∧ e.usage check_9d783a2744d0_60.term = .yes)) :=
  conflict_iff check_9d783a2744d0_60 e
example : tests check_9d783a2744d0_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二条（节选）　本条例所称生态公益林，是指以维护和改善生态环境、保持生态平衡、保护生物多样性为主体功能，发挥公益性作用的森林、林木和林地。
地方用语在完整释义下的个案归类
-/
def check_94541b94951b_2 : Rule :=
  ⟨"生态公益林", "以维护和改善生态环境、保持生态平衡、保护生物多样性为主体功能，发挥公益性作用的森林、林木和林地"⟩
theorem rule_94541b94951b_2 (e : Review) :
    assess check_94541b94951b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94541b94951b_2.term = .yes ∧
      ((e.description check_94541b94951b_2.meaning = .yes ∧ e.usage check_94541b94951b_2.term = .no) ∨
       (e.description check_94541b94951b_2.meaning = .no ∧ e.usage check_94541b94951b_2.term = .yes)) :=
  conflict_iff check_94541b94951b_2 e
example : tests check_94541b94951b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
