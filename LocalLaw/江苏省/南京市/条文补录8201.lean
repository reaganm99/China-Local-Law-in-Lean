import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第八条（节选）　设置地下占用设施时，不得反复挖掘公路、公路用地，
参照事件与行动次序核对
-/
def check_62b28c224f87_8 : Rule :=
  ⟨"设置地下占用设施", .during, .ban, "反复挖掘公路、公路用地"⟩
theorem rule_62b28c224f87_8 (e : Evidence) :
    review check_62b28c224f87_8 e = present check_62b28c224f87_8.mode ↔ matched check_62b28c224f87_8 e :=
  present_iff check_62b28c224f87_8 e
example : tests check_62b28c224f87_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十一条（节选）　律师担任国家机关法律顾问的，应当为重大决策、重大行政行为提供法律意见，
条件与行为同案核对
-/
def check_b837f99564d0_11 : Rule :=
  ⟨"律师担任国家机关法律顾问", .condition, .duty, "为重大决策、重大行政行为提供法律意见"⟩
theorem rule_b837f99564d0_11 (e : Evidence) :
    review check_b837f99564d0_11 e = present check_b837f99564d0_11.mode ↔ matched check_b837f99564d0_11 e :=
  present_iff check_b837f99564d0_11 e
example : tests check_b837f99564d0_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十四条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等开展行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批等业务，涉及重大资金、资源、项目的，应当依法查询公共信用信息，
条件与行为同案核对
-/
def check_515e0fb155dc_64 : Rule :=
  ⟨"行政机关、法律法规授权具有管理公共事务职能的组织等开展行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批等业务，涉及重大资金、资源、项目", .condition, .duty, "依法查询公共信用信息"⟩
theorem rule_515e0fb155dc_64 (e : Evidence) :
    review check_515e0fb155dc_64 e = present check_515e0fb155dc_64.mode ↔ matched check_515e0fb155dc_64 e :=
  present_iff check_515e0fb155dc_64 e
example : tests check_515e0fb155dc_64 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三十四条（节选）　暂时无法清除的，应当封填管道和检查井，
条件与行为同案核对
-/
def check_6713cf1183f8_34 : Rule :=
  ⟨"暂时无法清除", .condition, .duty, "封填管道和检查井"⟩
theorem rule_6713cf1183f8_34 (e : Evidence) :
    review check_6713cf1183f8_34 e = present check_6713cf1183f8_34.mode ↔ matched check_6713cf1183f8_34 e :=
  present_iff check_6713cf1183f8_34 e
example : tests check_6713cf1183f8_34 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
