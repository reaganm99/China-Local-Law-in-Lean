import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第九条（节选）　市场开办者应当履行下列义务：（一）按照产品种类合理设置交易区，设置分区标识，实行生熟、干湿分区销售；（二）与经营者签订协议，明确双方权利义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_28c996611771_9 : Rule :=
  ⟨"市场开办者应当履行下列义务：", .duty, ["按照产品种类合理设置交易区，设置分区标识，实行生熟、干湿分区销售", "与经营者签订协议，明确双方权利义务"]⟩
theorem rule_28c996611771_9 (e : Evidence) :
    confirmed check_28c996611771_9 e = true ↔ e.sameCase = true ∧ e.common check_28c996611771_9.head = .yes ∧
      (∃ s ∈ check_28c996611771_9.items, matched check_28c996611771_9 e s = true) ∧
      (requiresAll check_28c996611771_9.mode = true → ∀ s ∈ check_28c996611771_9.items, accounted check_28c996611771_9 e s = true) :=
  confirmed_iff check_28c996611771_9 e
set_option maxRecDepth 4096 in
example : tests check_28c996611771_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十六条（节选）　城市园林绿地管理实行以下分工：（一）公共绿地、防护绿地、风景林地由市、县（市、区）人民政府城市园林绿化行政主管部门、镇人民政府或者其主管部门负责；（二）单位附属绿地由该单位负责；（三）居住区、居住小区绿地，实行物业管理的，由业主委员会或者业主委员会委托物业服务企业负责；未实行物业管理的，由县（市、区）人民政府城市园林绿化行政主管部门确定的单位或者居民负责；（四）苗圃、草圃、花圃等生产绿地由其经营单位负责；（五）建设工程范围内保留的绿地，在建设期间由建设单位负责；（六）临街的单位和门店经营者负责管理维护其门前责任地段的绿化；（七）开发区的绿地由开发单位或者开发区内的土地使用权单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_01d02694f337_16 : Rule :=
  ⟨"城市园林绿地管理实行以下分工：", .candidate, ["公共绿地、防护绿地、风景林地由市、县（市、区）人民政府城市园林绿化行政主管部门、镇人民政府或者其主管部门负责", "单位附属绿地由该单位负责", "居住区、居住小区绿地，实行物业管理的，由业主委员会或者业主委员会委托物业服务企业负责；未实行物业管理的，由县（市、区）人民政府城市园林绿化行政主管部门确定的单位或者居民负责", "苗圃、草圃、花圃等生产绿地由其经营单位负责", "建设工程范围内保留的绿地，在建设期间由建设单位负责", "临街的单位和门店经营者负责管理维护其门前责任地段的绿化", "开发区的绿地由开发单位或者开发区内的土地使用权单位负责"]⟩
theorem rule_01d02694f337_16 (e : Evidence) :
    confirmed check_01d02694f337_16 e = true ↔ e.sameCase = true ∧ e.common check_01d02694f337_16.head = .yes ∧
      (∃ s ∈ check_01d02694f337_16.items, matched check_01d02694f337_16 e s = true) ∧
      (requiresAll check_01d02694f337_16.mode = true → ∀ s ∈ check_01d02694f337_16.items, accounted check_01d02694f337_16 e s = true) :=
  confirmed_iff check_01d02694f337_16 e
set_option maxRecDepth 4096 in
example : tests check_01d02694f337_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
