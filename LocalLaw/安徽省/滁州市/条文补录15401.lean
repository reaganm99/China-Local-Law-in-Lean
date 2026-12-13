import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十八条（节选）　卫生健康部门应当支持各类医疗机构为老年人提供下列服务：（一）建立老年人健康档案，提供疾病预防、健康评估、健康体检等基本公共卫生服务；（二）完善老年人家庭医生签约制度；（三）鼓励为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理等延伸性医疗服务和康复保健服务。
连续编号分项核对·列举事项的分项归属
-/
def check_0b0baaf00115_18 : Rule :=
  ⟨"卫生健康部门应当支持各类医疗机构为老年人提供下列服务：", .candidate, ["建立老年人健康档案，提供疾病预防、健康评估、健康体检等基本公共卫生服务", "完善老年人家庭医生签约制度", "鼓励为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理等延伸性医疗服务和康复保健服务"]⟩
theorem rule_0b0baaf00115_18 (e : Evidence) :
    confirmed check_0b0baaf00115_18 e = true ↔ e.sameCase = true ∧ e.common check_0b0baaf00115_18.head = .yes ∧
      (∃ s ∈ check_0b0baaf00115_18.items, matched check_0b0baaf00115_18 e s = true) ∧
      (requiresAll check_0b0baaf00115_18.mode = true → ∀ s ∈ check_0b0baaf00115_18.items, accounted check_0b0baaf00115_18 e s = true) :=
  confirmed_iff check_0b0baaf00115_18 e
set_option maxRecDepth 4096 in
example : tests check_0b0baaf00115_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十二条（节选）　城市绿化养护管理责任人按照下列规定确定：（一）政府投资建设的绿地，由所在地城市绿化行政主管部门或者所属单位负责；（二）铁路、公路、机场、河道管理范围内的防护绿地，根据职责分工由相应的主管部门负责；（三）单位管界内的附属绿地由该单位负责；（四）居住区绿地，由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由其所在地的镇人民政府或者街道办事处负责；（五）苗圃、草圃和花圃等生产绿地，由经营单位负责；（六）其他城市绿地由产权人或者管理人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_49cd2bc0ffd3_22 : Rule :=
  ⟨"城市绿化养护管理责任人按照下列规定确定：", .candidate, ["政府投资建设的绿地，由所在地城市绿化行政主管部门或者所属单位负责", "铁路、公路、机场、河道管理范围内的防护绿地，根据职责分工由相应的主管部门负责", "单位管界内的附属绿地由该单位负责", "居住区绿地，由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由其所在地的镇人民政府或者街道办事处负责", "苗圃、草圃和花圃等生产绿地，由经营单位负责", "其他城市绿地由产权人或者管理人负责"]⟩
theorem rule_49cd2bc0ffd3_22 (e : Evidence) :
    confirmed check_49cd2bc0ffd3_22 e = true ↔ e.sameCase = true ∧ e.common check_49cd2bc0ffd3_22.head = .yes ∧
      (∃ s ∈ check_49cd2bc0ffd3_22.items, matched check_49cd2bc0ffd3_22 e s = true) ∧
      (requiresAll check_49cd2bc0ffd3_22.mode = true → ∀ s ∈ check_49cd2bc0ffd3_22.items, accounted check_49cd2bc0ffd3_22 e s = true) :=
  confirmed_iff check_49cd2bc0ffd3_22 e
set_option maxRecDepth 4096 in
example : tests check_49cd2bc0ffd3_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
