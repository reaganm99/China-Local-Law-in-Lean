import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十六条（节选）　本条例所称海绵城市设施，指采用自然或者人工模拟自然生态系统控制城市降雨径流的绿色设施及城市排水管渠、泵站等灰色设施，包括且不限于建筑与小区、道路、广场、停车场、公园绿地、排水设施中的下列设施：（一）透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；（二）湿塘、蓄水池、雨水罐等集蓄利用设施；（三）调节塘、调节池等调节设施；（四）植草沟、渗管、渗渠等转输设施；（五）植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施；（六）排水管渠、泵站等雨水收集、转输设施。
连续编号分项核对·列举事项的分项归属
-/
def check_cf90b48eede3_36 : Rule :=
  ⟨"本条例所称海绵城市设施，指采用自然或者人工模拟自然生态系统控制城市降雨径流的绿色设施及城市排水管渠、泵站等灰色设施，包括且不限于建筑与小区、道路、广场、停车场、公园绿地、排水设施中的下列设施：", .candidate, ["透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施", "湿塘、蓄水池、雨水罐等集蓄利用设施", "调节塘、调节池等调节设施", "植草沟、渗管、渗渠等转输设施", "植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施", "排水管渠、泵站等雨水收集、转输设施"]⟩
theorem rule_cf90b48eede3_36 (e : Evidence) :
    confirmed check_cf90b48eede3_36 e = true ↔ e.sameCase = true ∧ e.common check_cf90b48eede3_36.head = .yes ∧
      (∃ s ∈ check_cf90b48eede3_36.items, matched check_cf90b48eede3_36 e s = true) ∧
      (requiresAll check_cf90b48eede3_36.mode = true → ∀ s ∈ check_cf90b48eede3_36.items, accounted check_cf90b48eede3_36 e s = true) :=
  confirmed_iff check_cf90b48eede3_36 e
set_option maxRecDepth 4096 in
example : tests check_cf90b48eede3_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
