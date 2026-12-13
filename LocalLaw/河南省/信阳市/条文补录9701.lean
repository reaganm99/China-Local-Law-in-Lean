import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_ea33ca1693db_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_ea33ca1693db_3 (e : Evidence) :
    (review check_ea33ca1693db_3 e = present check_ea33ca1693db_3.mode ↔ eligible check_ea33ca1693db_3 e ∧
      e.confirms check_ea33ca1693db_3.conduct = .yes ∧ e.refutes check_ea33ca1693db_3.conduct = .no) ∧
    (review check_ea33ca1693db_3 e = absent check_ea33ca1693db_3.mode ↔ eligible check_ea33ca1693db_3 e ∧
      e.confirms check_ea33ca1693db_3.conduct = .no ∧ e.refutes check_ea33ca1693db_3.conduct = .yes) ∧
    (review check_ea33ca1693db_3 e = .conflict ↔ eligible check_ea33ca1693db_3 e ∧
      e.confirms check_ea33ca1693db_3.conduct = .yes ∧ e.refutes check_ea33ca1693db_3.conduct = .yes) :=
  outcomes check_ea33ca1693db_3 e
example : tests check_ea33ca1693db_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十四条（节选）　城市中心城区内河流沿线、道路沿线、公共区域、城乡结合部、临时闲置土地等裸露地面及其他城镇裸露地面，有关部门应当组织实施绿化、硬化、遮盖或者透水铺装等。
应为事项正反记录核对
-/
def check_ea33ca1693db_24 : Rule :=
  ⟨"城市中心城区内河流沿线、道路沿线、公共区域、城乡结合部、临时闲置土地等裸露地面及其他城镇裸露地面，有关部门", .duty, "组织实施绿化、硬化、遮盖或者透水铺装等"⟩
theorem rule_ea33ca1693db_24 (e : Evidence) :
    (review check_ea33ca1693db_24 e = present check_ea33ca1693db_24.mode ↔ eligible check_ea33ca1693db_24 e ∧
      e.confirms check_ea33ca1693db_24.conduct = .yes ∧ e.refutes check_ea33ca1693db_24.conduct = .no) ∧
    (review check_ea33ca1693db_24 e = absent check_ea33ca1693db_24.mode ↔ eligible check_ea33ca1693db_24 e ∧
      e.confirms check_ea33ca1693db_24.conduct = .no ∧ e.refutes check_ea33ca1693db_24.conduct = .yes) ∧
    (review check_ea33ca1693db_24 e = .conflict ↔ eligible check_ea33ca1693db_24 e ∧
      e.confirms check_ea33ca1693db_24.conduct = .yes ∧ e.refutes check_ea33ca1693db_24.conduct = .yes) :=
  outcomes check_ea33ca1693db_24 e
example : tests check_ea33ca1693db_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十九条（节选）　从事服装干洗和机动车维修等服务活动的经营者，应当按照国家相关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_ea33ca1693db_29 : Rule :=
  ⟨"从事服装干洗和机动车维修等服务活动的经营者，", .duty, "按照国家相关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_ea33ca1693db_29 (e : Evidence) :
    (review check_ea33ca1693db_29 e = present check_ea33ca1693db_29.mode ↔ eligible check_ea33ca1693db_29 e ∧
      e.confirms check_ea33ca1693db_29.conduct = .yes ∧ e.refutes check_ea33ca1693db_29.conduct = .no) ∧
    (review check_ea33ca1693db_29 e = absent check_ea33ca1693db_29.mode ↔ eligible check_ea33ca1693db_29 e ∧
      e.confirms check_ea33ca1693db_29.conduct = .no ∧ e.refutes check_ea33ca1693db_29.conduct = .yes) ∧
    (review check_ea33ca1693db_29 e = .conflict ↔ eligible check_ea33ca1693db_29 e ∧
      e.confirms check_ea33ca1693db_29.conduct = .yes ∧ e.refutes check_ea33ca1693db_29.conduct = .yes) :=
  outcomes check_ea33ca1693db_29 e
example : tests check_ea33ca1693db_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第三条（节选）　河道砂石资源属于国家所有，任何单位和个人不得非法开采。
禁止事项正反记录核对
-/
def check_2438e3e147ed_3 : Rule :=
  ⟨"河道砂石资源属于国家所有，任何单位和个人", .ban, "非法开采"⟩
theorem rule_2438e3e147ed_3 (e : Evidence) :
    (review check_2438e3e147ed_3 e = present check_2438e3e147ed_3.mode ↔ eligible check_2438e3e147ed_3 e ∧
      e.confirms check_2438e3e147ed_3.conduct = .yes ∧ e.refutes check_2438e3e147ed_3.conduct = .no) ∧
    (review check_2438e3e147ed_3 e = absent check_2438e3e147ed_3.mode ↔ eligible check_2438e3e147ed_3 e ∧
      e.confirms check_2438e3e147ed_3.conduct = .no ∧ e.refutes check_2438e3e147ed_3.conduct = .yes) ∧
    (review check_2438e3e147ed_3 e = .conflict ↔ eligible check_2438e3e147ed_3 e ∧
      e.confirms check_2438e3e147ed_3.conduct = .yes ∧ e.refutes check_2438e3e147ed_3.conduct = .yes) :=
  outcomes check_2438e3e147ed_3 e
example : tests check_2438e3e147ed_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
