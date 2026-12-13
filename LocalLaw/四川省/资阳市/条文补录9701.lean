import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十八条（节选）　符合本条规定确需建设的项目或者设施，建设单位应当依法办理审批手续。
应为事项正反记录核对
-/
def check_a770aac2e55d_18 : Rule :=
  ⟨"符合本条规定确需建设的项目或者设施，建设单位", .duty, "依法办理审批手续"⟩
theorem rule_a770aac2e55d_18 (e : Evidence) :
    (review check_a770aac2e55d_18 e = present check_a770aac2e55d_18.mode ↔ eligible check_a770aac2e55d_18 e ∧
      e.confirms check_a770aac2e55d_18.conduct = .yes ∧ e.refutes check_a770aac2e55d_18.conduct = .no) ∧
    (review check_a770aac2e55d_18 e = absent check_a770aac2e55d_18.mode ↔ eligible check_a770aac2e55d_18 e ∧
      e.confirms check_a770aac2e55d_18.conduct = .no ∧ e.refutes check_a770aac2e55d_18.conduct = .yes) ∧
    (review check_a770aac2e55d_18 e = .conflict ↔ eligible check_a770aac2e55d_18 e ∧
      e.confirms check_a770aac2e55d_18.conduct = .yes ∧ e.refutes check_a770aac2e55d_18.conduct = .yes) :=
  outcomes check_a770aac2e55d_18 e
example : tests check_a770aac2e55d_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第九条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_463c8cd5aa99_9 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_463c8cd5aa99_9 (e : Evidence) :
    (review check_463c8cd5aa99_9 e = present check_463c8cd5aa99_9.mode ↔ eligible check_463c8cd5aa99_9 e ∧
      e.confirms check_463c8cd5aa99_9.conduct = .yes ∧ e.refutes check_463c8cd5aa99_9.conduct = .no) ∧
    (review check_463c8cd5aa99_9 e = absent check_463c8cd5aa99_9.mode ↔ eligible check_463c8cd5aa99_9 e ∧
      e.confirms check_463c8cd5aa99_9.conduct = .no ∧ e.refutes check_463c8cd5aa99_9.conduct = .yes) ∧
    (review check_463c8cd5aa99_9 e = .conflict ↔ eligible check_463c8cd5aa99_9 e ∧
      e.confirms check_463c8cd5aa99_9.conduct = .yes ∧ e.refutes check_463c8cd5aa99_9.conduct = .yes) :=
  outcomes check_463c8cd5aa99_9 e
example : tests check_463c8cd5aa99_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十条（节选）　提案人或者起草单位应当根据年度立法计划的安排，及时组织地方性法规草案起草小组，作出进度安排，按时完成任务。
应为事项正反记录核对
-/
def check_463c8cd5aa99_30 : Rule :=
  ⟨"提案人或者起草单位", .duty, "根据年度立法计划的安排，及时组织地方性法规草案起草小组，作出进度安排，按时完成任务"⟩
theorem rule_463c8cd5aa99_30 (e : Evidence) :
    (review check_463c8cd5aa99_30 e = present check_463c8cd5aa99_30.mode ↔ eligible check_463c8cd5aa99_30 e ∧
      e.confirms check_463c8cd5aa99_30.conduct = .yes ∧ e.refutes check_463c8cd5aa99_30.conduct = .no) ∧
    (review check_463c8cd5aa99_30 e = absent check_463c8cd5aa99_30.mode ↔ eligible check_463c8cd5aa99_30 e ∧
      e.confirms check_463c8cd5aa99_30.conduct = .no ∧ e.refutes check_463c8cd5aa99_30.conduct = .yes) ∧
    (review check_463c8cd5aa99_30 e = .conflict ↔ eligible check_463c8cd5aa99_30 e ∧
      e.confirms check_463c8cd5aa99_30.conduct = .yes ∧ e.refutes check_463c8cd5aa99_30.conduct = .yes) :=
  outcomes check_463c8cd5aa99_30 e
example : tests check_463c8cd5aa99_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十三条（节选）　市人民政府有关部门应当按照国家规定探索建立市场主体除名制度。
应为事项正反记录核对
-/
def check_e2b28ad575cd_23 : Rule :=
  ⟨"市人民政府有关部门", .duty, "按照国家规定探索建立市场主体除名制度"⟩
theorem rule_e2b28ad575cd_23 (e : Evidence) :
    (review check_e2b28ad575cd_23 e = present check_e2b28ad575cd_23.mode ↔ eligible check_e2b28ad575cd_23 e ∧
      e.confirms check_e2b28ad575cd_23.conduct = .yes ∧ e.refutes check_e2b28ad575cd_23.conduct = .no) ∧
    (review check_e2b28ad575cd_23 e = absent check_e2b28ad575cd_23.mode ↔ eligible check_e2b28ad575cd_23 e ∧
      e.confirms check_e2b28ad575cd_23.conduct = .no ∧ e.refutes check_e2b28ad575cd_23.conduct = .yes) ∧
    (review check_e2b28ad575cd_23 e = .conflict ↔ eligible check_e2b28ad575cd_23 e ∧
      e.confirms check_e2b28ad575cd_23.conduct = .yes ∧ e.refutes check_e2b28ad575cd_23.conduct = .yes) :=
  outcomes check_e2b28ad575cd_23 e
example : tests check_e2b28ad575cd_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十六条（节选）　确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告。
应为事项正反记录核对
-/
def check_e2b28ad575cd_46 : Rule :=
  ⟨"确需采取普遍停产停业等措施的，", .duty, "提前书面通知企业或者向社会公告"⟩
theorem rule_e2b28ad575cd_46 (e : Evidence) :
    (review check_e2b28ad575cd_46 e = present check_e2b28ad575cd_46.mode ↔ eligible check_e2b28ad575cd_46 e ∧
      e.confirms check_e2b28ad575cd_46.conduct = .yes ∧ e.refutes check_e2b28ad575cd_46.conduct = .no) ∧
    (review check_e2b28ad575cd_46 e = absent check_e2b28ad575cd_46.mode ↔ eligible check_e2b28ad575cd_46 e ∧
      e.confirms check_e2b28ad575cd_46.conduct = .no ∧ e.refutes check_e2b28ad575cd_46.conduct = .yes) ∧
    (review check_e2b28ad575cd_46 e = .conflict ↔ eligible check_e2b28ad575cd_46 e ∧
      e.confirms check_e2b28ad575cd_46.conduct = .yes ∧ e.refutes check_e2b28ad575cd_46.conduct = .yes) :=
  outcomes check_e2b28ad575cd_46 e
example : tests check_e2b28ad575cd_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
