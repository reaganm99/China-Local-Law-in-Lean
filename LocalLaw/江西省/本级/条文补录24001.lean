import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第三条（节选）　本条例所称军人，是指在中国人民解放军服现役的军官、军士、义务兵等人员。
地方文件明列术语与完整释义
-/
def check_e2edd1c806f3_3 : Rule :=
  ⟨"军人", "在中国人民解放军服现役的军官、军士、义务兵等人员"⟩
theorem rule_e2edd1c806f3_3 (e : Review) :
    assess check_e2edd1c806f3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2edd1c806f3_3.term = .yes ∧
      ((e.description check_e2edd1c806f3_3.meaning = .yes ∧ e.usage check_e2edd1c806f3_3.term = .no) ∨
       (e.description check_e2edd1c806f3_3.meaning = .no ∧ e.usage check_e2edd1c806f3_3.term = .yes)) :=
  conflict_iff check_e2edd1c806f3_3 e
example : tests check_e2edd1c806f3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第五十五条（节选）　（一）办案机关是指依法行使侦查权、检察权和审判权的机关。
地方文件明列术语与完整释义
-/
def check_f31bf9506cb9_55 : Rule :=
  ⟨"办案机关", "依法行使侦查权、检察权和审判权的机关"⟩
theorem rule_f31bf9506cb9_55 (e : Review) :
    assess check_f31bf9506cb9_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f31bf9506cb9_55.term = .yes ∧
      ((e.description check_f31bf9506cb9_55.meaning = .yes ∧ e.usage check_f31bf9506cb9_55.term = .no) ∨
       (e.description check_f31bf9506cb9_55.meaning = .no ∧ e.usage check_f31bf9506cb9_55.term = .yes)) :=
  conflict_iff check_f31bf9506cb9_55 e
example : tests check_f31bf9506cb9_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第三十七条（节选）　（六）植物保护事故，是指因推广植物保护技术及产品，或者因实施植物保护措施，造成使用者或者他人经济损失、人身伤害及其他损失，以及造成环境污染的事件。
地方文件明列术语与完整释义
-/
def check_57b3eac4a48f_37 : Rule :=
  ⟨"植物保护事故", "因推广植物保护技术及产品，或者因实施植物保护措施，造成使用者或者他人经济损失、人身伤害及其他损失，以及造成环境污染的事件"⟩
theorem rule_57b3eac4a48f_37 (e : Review) :
    assess check_57b3eac4a48f_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_57b3eac4a48f_37.term = .yes ∧
      ((e.description check_57b3eac4a48f_37.meaning = .yes ∧ e.usage check_57b3eac4a48f_37.term = .no) ∨
       (e.description check_57b3eac4a48f_37.meaning = .no ∧ e.usage check_57b3eac4a48f_37.term = .yes)) :=
  conflict_iff check_57b3eac4a48f_37 e
example : tests check_57b3eac4a48f_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二条（节选）　本条例所称涉案物品价格鉴证是指，涉案物品价格鉴证机构接受司法机关、行政执法机关、仲裁机构（以下统称委托单位）的委托，对刑事、民事、行政案件所涉及的各类有形物品进行的价格鉴定、认证和评估。
地方文件明列术语与完整释义
-/
def check_d005060d1f86_2 : Rule :=
  ⟨"涉案物品价格鉴证", "，涉案物品价格鉴证机构接受司法机关、行政执法机关、仲裁机构（以下统称委托单位）的委托，对刑事、民事、行政案件所涉及的各类有形物品进行的价格鉴定、认证和评估"⟩
theorem rule_d005060d1f86_2 (e : Review) :
    assess check_d005060d1f86_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d005060d1f86_2.term = .yes ∧
      ((e.description check_d005060d1f86_2.meaning = .yes ∧ e.usage check_d005060d1f86_2.term = .no) ∨
       (e.description check_d005060d1f86_2.meaning = .no ∧ e.usage check_d005060d1f86_2.term = .yes)) :=
  conflict_iff check_d005060d1f86_2 e
example : tests check_d005060d1f86_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第五十二条（节选）　（一）地震安全性评价，是指根据对建设工程场址和场址周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震动参数，以及场地的地震地质灾害预测结果。
地方文件明列术语与完整释义
-/
def check_ee0c0e3e8790_52 : Rule :=
  ⟨"地震安全性评价", "根据对建设工程场址和场址周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震动参数，以及场地的地震地质灾害预测结果"⟩
theorem rule_ee0c0e3e8790_52 (e : Review) :
    assess check_ee0c0e3e8790_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee0c0e3e8790_52.term = .yes ∧
      ((e.description check_ee0c0e3e8790_52.meaning = .yes ∧ e.usage check_ee0c0e3e8790_52.term = .no) ∨
       (e.description check_ee0c0e3e8790_52.meaning = .no ∧ e.usage check_ee0c0e3e8790_52.term = .yes)) :=
  conflict_iff check_ee0c0e3e8790_52 e
example : tests check_ee0c0e3e8790_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
