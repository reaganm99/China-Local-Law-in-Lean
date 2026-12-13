import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十条（节选）　主席团应当在举行乡镇人民代表大会会议七日前，将会议举行时间和会议事项通知代表，并至少提前一天将会议资料送达代表。
义务中的两项关联记录
-/
def check_771f7932214d_20 : Rule :=
  ⟨"主席团应当在举行乡镇人民代表大会会议七日前，将会议举行时间和会议事项通知代表，并至少提前一天将会议资料送达代表。", .duty, "在举行乡镇人民代表大会会议七日前，将会议举行时间和会议事项通知代表", "至少提前一天将会议资料送达代表"⟩
theorem rule_771f7932214d_20 (e : Evidence)
    (hs : e.scope check_771f7932214d_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_771f7932214d_20 e = .both ↔
      e.recorded check_771f7932214d_20.first = .yes ∧ e.recorded check_771f7932214d_20.second = .yes :=
  complete_iff check_771f7932214d_20 e hs hm
example : tests check_771f7932214d_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十二条（节选）　人民政府作出林权争议行政裁决，应当依法送达当事人，并获取送达回证。
义务中的两项关联记录
-/
def check_49b213a3db02_42 : Rule :=
  ⟨"人民政府作出林权争议行政裁决，应当依法送达当事人，并获取送达回证。", .duty, "依法送达当事人", "获取送达回证"⟩
theorem rule_49b213a3db02_42 (e : Evidence)
    (hs : e.scope check_49b213a3db02_42.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_49b213a3db02_42 e = .both ↔
      e.recorded check_49b213a3db02_42.first = .yes ∧ e.recorded check_49b213a3db02_42.second = .yes :=
  complete_iff check_49b213a3db02_42 e hs hm
example : tests check_49b213a3db02_42 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十八条（节选）　餐饮服务提供者应当将食品添加剂存放于专用橱柜等设施中，标示“食品添加剂”字样，与食品、食品相关产品等分开存放，妥善保管，并建立使用台账。
义务中的两项关联记录
-/
def check_963e732d8d37_28 : Rule :=
  ⟨"餐饮服务提供者应当将食品添加剂存放于专用橱柜等设施中，标示“食品添加剂”字样，与食品、食品相关产品等分开存放，妥善保管，并建立使用台账。", .duty, "将食品添加剂存放于专用橱柜等设施中，标示“食品添加剂”字样，与食品、食品相关产品等分开存放，妥善保管", "建立使用台账"⟩
theorem rule_963e732d8d37_28 (e : Evidence)
    (hs : e.scope check_963e732d8d37_28.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_963e732d8d37_28 e = .both ↔
      e.recorded check_963e732d8d37_28.first = .yes ∧ e.recorded check_963e732d8d37_28.second = .yes :=
  complete_iff check_963e732d8d37_28 e hs hm
example : tests check_963e732d8d37_28 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
