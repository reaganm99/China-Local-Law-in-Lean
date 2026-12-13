import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第九条（节选）　乡、镇人民政府和街道办事处依照职责负责组织落实辖区内城市管理具体工作，相关村民委员会、居民委员会应当予以配合。
应为事项正反记录核对
-/
def check_9ddf1a8e5ec8_9 : Rule :=
  ⟨"乡、镇人民政府和街道办事处依照职责负责组织落实辖区内城市管理具体工作，相关村民委员会、居民委员会", .duty, "予以配合"⟩
theorem rule_9ddf1a8e5ec8_9 (e : Evidence) :
    (review check_9ddf1a8e5ec8_9 e = present check_9ddf1a8e5ec8_9.mode ↔ eligible check_9ddf1a8e5ec8_9 e ∧
      e.confirms check_9ddf1a8e5ec8_9.conduct = .yes ∧ e.refutes check_9ddf1a8e5ec8_9.conduct = .no) ∧
    (review check_9ddf1a8e5ec8_9 e = absent check_9ddf1a8e5ec8_9.mode ↔ eligible check_9ddf1a8e5ec8_9 e ∧
      e.confirms check_9ddf1a8e5ec8_9.conduct = .no ∧ e.refutes check_9ddf1a8e5ec8_9.conduct = .yes) ∧
    (review check_9ddf1a8e5ec8_9 e = .conflict ↔ eligible check_9ddf1a8e5ec8_9 e ∧
      e.confirms check_9ddf1a8e5ec8_9.conduct = .yes ∧ e.refutes check_9ddf1a8e5ec8_9.conduct = .yes) :=
  outcomes check_9ddf1a8e5ec8_9 e
example : tests check_9ddf1a8e5ec8_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十五条（节选）　实行物业管理的区域，物业服务企业、业主或者物业使用人应当按照法律、法规的规定以及依法签订的物业服务合同、依法制定的管理规约，履行各自义务。
应为事项正反记录核对
-/
def check_9ddf1a8e5ec8_35 : Rule :=
  ⟨"实行物业管理的区域，物业服务企业、业主或者物业使用人", .duty, "按照法律、法规的规定以及依法签订的物业服务合同、依法制定的管理规约，履行各自义务"⟩
theorem rule_9ddf1a8e5ec8_35 (e : Evidence) :
    (review check_9ddf1a8e5ec8_35 e = present check_9ddf1a8e5ec8_35.mode ↔ eligible check_9ddf1a8e5ec8_35 e ∧
      e.confirms check_9ddf1a8e5ec8_35.conduct = .yes ∧ e.refutes check_9ddf1a8e5ec8_35.conduct = .no) ∧
    (review check_9ddf1a8e5ec8_35 e = absent check_9ddf1a8e5ec8_35.mode ↔ eligible check_9ddf1a8e5ec8_35 e ∧
      e.confirms check_9ddf1a8e5ec8_35.conduct = .no ∧ e.refutes check_9ddf1a8e5ec8_35.conduct = .yes) ∧
    (review check_9ddf1a8e5ec8_35 e = .conflict ↔ eligible check_9ddf1a8e5ec8_35 e ∧
      e.confirms check_9ddf1a8e5ec8_35.conduct = .yes ∧ e.refutes check_9ddf1a8e5ec8_35.conduct = .yes) :=
  outcomes check_9ddf1a8e5ec8_35 e
example : tests check_9ddf1a8e5ec8_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十三条（节选）　市、县区人民政府应当依托长三角养老服务一体化等协作机制，加强居家养老服务交流合作，推动实行涉老信息共享、资源共用、标准互认和养老服务补贴跨区域结算，提升居家养老服务协同发展水平。
应为事项正反记录核对
-/
def check_a25ae08e6792_33 : Rule :=
  ⟨"市、县区人民政府", .duty, "依托长三角养老服务一体化等协作机制，加强居家养老服务交流合作，推动实行涉老信息共享、资源共用、标准互认和养老服务补贴跨区域结算，提升居家养老服务协同发展水平"⟩
theorem rule_a25ae08e6792_33 (e : Evidence) :
    (review check_a25ae08e6792_33 e = present check_a25ae08e6792_33.mode ↔ eligible check_a25ae08e6792_33 e ∧
      e.confirms check_a25ae08e6792_33.conduct = .yes ∧ e.refutes check_a25ae08e6792_33.conduct = .no) ∧
    (review check_a25ae08e6792_33 e = absent check_a25ae08e6792_33.mode ↔ eligible check_a25ae08e6792_33 e ∧
      e.confirms check_a25ae08e6792_33.conduct = .no ∧ e.refutes check_a25ae08e6792_33.conduct = .yes) ∧
    (review check_a25ae08e6792_33 e = .conflict ↔ eligible check_a25ae08e6792_33 e ∧
      e.confirms check_a25ae08e6792_33.conduct = .yes ∧ e.refutes check_a25ae08e6792_33.conduct = .yes) :=
  outcomes check_a25ae08e6792_33 e
example : tests check_a25ae08e6792_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十一条（节选）　所采砂石用于销售的，应当办理河道采砂许可证。
应为事项正反记录核对
-/
def check_5d04df693b27_21 : Rule :=
  ⟨"所采砂石用于销售的，", .duty, "办理河道采砂许可证"⟩
theorem rule_5d04df693b27_21 (e : Evidence) :
    (review check_5d04df693b27_21 e = present check_5d04df693b27_21.mode ↔ eligible check_5d04df693b27_21 e ∧
      e.confirms check_5d04df693b27_21.conduct = .yes ∧ e.refutes check_5d04df693b27_21.conduct = .no) ∧
    (review check_5d04df693b27_21 e = absent check_5d04df693b27_21.mode ↔ eligible check_5d04df693b27_21 e ∧
      e.confirms check_5d04df693b27_21.conduct = .no ∧ e.refutes check_5d04df693b27_21.conduct = .yes) ∧
    (review check_5d04df693b27_21 e = .conflict ↔ eligible check_5d04df693b27_21 e ∧
      e.confirms check_5d04df693b27_21.conduct = .yes ∧ e.refutes check_5d04df693b27_21.conduct = .yes) :=
  outcomes check_5d04df693b27_21 e
example : tests check_5d04df693b27_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，遵循政府主导、全民参与、科学治理、社会监督的原则，实现共建共治共享。
应为事项正反记录核对
-/
def check_1d40e6196a55_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，遵循政府主导、全民参与、科学治理、社会监督的原则，实现共建共治共享"⟩
theorem rule_1d40e6196a55_3 (e : Evidence) :
    (review check_1d40e6196a55_3 e = present check_1d40e6196a55_3.mode ↔ eligible check_1d40e6196a55_3 e ∧
      e.confirms check_1d40e6196a55_3.conduct = .yes ∧ e.refutes check_1d40e6196a55_3.conduct = .no) ∧
    (review check_1d40e6196a55_3 e = absent check_1d40e6196a55_3.mode ↔ eligible check_1d40e6196a55_3 e ∧
      e.confirms check_1d40e6196a55_3.conduct = .no ∧ e.refutes check_1d40e6196a55_3.conduct = .yes) ∧
    (review check_1d40e6196a55_3 e = .conflict ↔ eligible check_1d40e6196a55_3 e ∧
      e.confirms check_1d40e6196a55_3.conduct = .yes ∧ e.refutes check_1d40e6196a55_3.conduct = .yes) :=
  outcomes check_1d40e6196a55_3 e
example : tests check_1d40e6196a55_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
