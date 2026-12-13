import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十一条（节选）　新建、扩建必要的基础设施和公共服务设施，城乡规划主管部门核发建设工程规划许可证前，应当征求文物主管部门的意见。
应为事项正反记录核对
-/
def check_e00c3f7fa86a_11 : Rule :=
  ⟨"新建、扩建必要的基础设施和公共服务设施，城乡规划主管部门核发建设工程规划许可证前，", .duty, "征求文物主管部门的意见"⟩
theorem rule_e00c3f7fa86a_11 (e : Evidence) :
    (review check_e00c3f7fa86a_11 e = present check_e00c3f7fa86a_11.mode ↔ eligible check_e00c3f7fa86a_11 e ∧
      e.confirms check_e00c3f7fa86a_11.conduct = .yes ∧ e.refutes check_e00c3f7fa86a_11.conduct = .no) ∧
    (review check_e00c3f7fa86a_11 e = absent check_e00c3f7fa86a_11.mode ↔ eligible check_e00c3f7fa86a_11 e ∧
      e.confirms check_e00c3f7fa86a_11.conduct = .no ∧ e.refutes check_e00c3f7fa86a_11.conduct = .yes) ∧
    (review check_e00c3f7fa86a_11 e = .conflict ↔ eligible check_e00c3f7fa86a_11 e ∧
      e.confirms check_e00c3f7fa86a_11.conduct = .yes ∧ e.refutes check_e00c3f7fa86a_11.conduct = .yes) :=
  outcomes check_e00c3f7fa86a_11 e
example : tests check_e00c3f7fa86a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十条（节选）　徽州古城保护范围内的单位和个人，应当保护环境，节能减排，推广应用低碳清洁能源，淘汰燃煤小锅炉。
应为事项正反记录核对
-/
def check_e00c3f7fa86a_20 : Rule :=
  ⟨"徽州古城保护范围内的单位和个人，", .duty, "保护环境，节能减排，推广应用低碳清洁能源，淘汰燃煤小锅炉"⟩
theorem rule_e00c3f7fa86a_20 (e : Evidence) :
    (review check_e00c3f7fa86a_20 e = present check_e00c3f7fa86a_20.mode ↔ eligible check_e00c3f7fa86a_20 e ∧
      e.confirms check_e00c3f7fa86a_20.conduct = .yes ∧ e.refutes check_e00c3f7fa86a_20.conduct = .no) ∧
    (review check_e00c3f7fa86a_20 e = absent check_e00c3f7fa86a_20.mode ↔ eligible check_e00c3f7fa86a_20 e ∧
      e.confirms check_e00c3f7fa86a_20.conduct = .no ∧ e.refutes check_e00c3f7fa86a_20.conduct = .yes) ∧
    (review check_e00c3f7fa86a_20 e = .conflict ↔ eligible check_e00c3f7fa86a_20 e ∧
      e.confirms check_e00c3f7fa86a_20.conduct = .yes ∧ e.refutes check_e00c3f7fa86a_20.conduct = .yes) :=
  outcomes check_e00c3f7fa86a_20 e
example : tests check_e00c3f7fa86a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第九条（节选）　市场主体应当遵守法律法规，恪守社会主义核心价值观，发扬徽商优良传统，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护等方面的法定义务。
应为事项正反记录核对
-/
def check_8c9207a71c16_9 : Rule :=
  ⟨"市场主体", .duty, "遵守法律法规，恪守社会主义核心价值观，发扬徽商优良传统，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护等方面的法定义务"⟩
theorem rule_8c9207a71c16_9 (e : Evidence) :
    (review check_8c9207a71c16_9 e = present check_8c9207a71c16_9.mode ↔ eligible check_8c9207a71c16_9 e ∧
      e.confirms check_8c9207a71c16_9.conduct = .yes ∧ e.refutes check_8c9207a71c16_9.conduct = .no) ∧
    (review check_8c9207a71c16_9 e = absent check_8c9207a71c16_9.mode ↔ eligible check_8c9207a71c16_9 e ∧
      e.confirms check_8c9207a71c16_9.conduct = .no ∧ e.refutes check_8c9207a71c16_9.conduct = .yes) ∧
    (review check_8c9207a71c16_9 e = .conflict ↔ eligible check_8c9207a71c16_9 e ∧
      e.confirms check_8c9207a71c16_9.conduct = .yes ∧ e.refutes check_8c9207a71c16_9.conduct = .yes) :=
  outcomes check_8c9207a71c16_9 e
example : tests check_8c9207a71c16_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十一条（节选）　实行历史建筑保护责任人制度，屯溪老街管理委员会应当与历史建筑保护责任人签订责任书，对历史建筑的保护义务等事项作出约定。
应为事项正反记录核对
-/
def check_0a4f9a15755d_11 : Rule :=
  ⟨"实行历史建筑保护责任人制度，屯溪老街管理委员会", .duty, "与历史建筑保护责任人签订责任书，对历史建筑的保护义务等事项作出约定"⟩
theorem rule_0a4f9a15755d_11 (e : Evidence) :
    (review check_0a4f9a15755d_11 e = present check_0a4f9a15755d_11.mode ↔ eligible check_0a4f9a15755d_11 e ∧
      e.confirms check_0a4f9a15755d_11.conduct = .yes ∧ e.refutes check_0a4f9a15755d_11.conduct = .no) ∧
    (review check_0a4f9a15755d_11 e = absent check_0a4f9a15755d_11.mode ↔ eligible check_0a4f9a15755d_11 e ∧
      e.confirms check_0a4f9a15755d_11.conduct = .no ∧ e.refutes check_0a4f9a15755d_11.conduct = .yes) ∧
    (review check_0a4f9a15755d_11 e = .conflict ↔ eligible check_0a4f9a15755d_11 e ∧
      e.confirms check_0a4f9a15755d_11.conduct = .yes ∧ e.refutes check_0a4f9a15755d_11.conduct = .yes) :=
  outcomes check_0a4f9a15755d_11 e
example : tests check_0a4f9a15755d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十三条（节选）　鼓励公民、法人和其他组织与县级以上国家综合档案馆、国有博物馆、高等院校等机构合作，开展徽州文书档案研究利用活动，相关机构应当维护其合法权益。
应为事项正反记录核对
-/
def check_29a86f92f04e_23 : Rule :=
  ⟨"鼓励公民、法人和其他组织与县级以上国家综合档案馆、国有博物馆、高等院校等机构合作，开展徽州文书档案研究利用活动，相关机构", .duty, "维护其合法权益"⟩
theorem rule_29a86f92f04e_23 (e : Evidence) :
    (review check_29a86f92f04e_23 e = present check_29a86f92f04e_23.mode ↔ eligible check_29a86f92f04e_23 e ∧
      e.confirms check_29a86f92f04e_23.conduct = .yes ∧ e.refutes check_29a86f92f04e_23.conduct = .no) ∧
    (review check_29a86f92f04e_23 e = absent check_29a86f92f04e_23.mode ↔ eligible check_29a86f92f04e_23 e ∧
      e.confirms check_29a86f92f04e_23.conduct = .no ∧ e.refutes check_29a86f92f04e_23.conduct = .yes) ∧
    (review check_29a86f92f04e_23 e = .conflict ↔ eligible check_29a86f92f04e_23 e ∧
      e.confirms check_29a86f92f04e_23.conduct = .yes ∧ e.refutes check_29a86f92f04e_23.conduct = .yes) :=
  outcomes check_29a86f92f04e_23 e
example : tests check_29a86f92f04e_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
