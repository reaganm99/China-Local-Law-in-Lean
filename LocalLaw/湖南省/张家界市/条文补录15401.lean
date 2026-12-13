import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十四条（节选）　其责任主体按照下列规定确定：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者业主负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地由土地储备管理机构负责；（五）空闲土地由土地使用权人负责；（六）其他区域由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_9cc4ad6b4b80_24 : Rule :=
  ⟨"其责任主体按照下列规定确定：", .candidate, ["单位范围内的，由所在单位负责", "居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者业主负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地由土地储备管理机构负责", "空闲土地由土地使用权人负责", "其他区域由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_9cc4ad6b4b80_24 (e : Evidence) :
    confirmed check_9cc4ad6b4b80_24 e = true ↔ e.sameCase = true ∧ e.common check_9cc4ad6b4b80_24.head = .yes ∧
      (∃ s ∈ check_9cc4ad6b4b80_24.items, matched check_9cc4ad6b4b80_24 e s = true) ∧
      (requiresAll check_9cc4ad6b4b80_24.mode = true → ∀ s ∈ check_9cc4ad6b4b80_24.items, accounted check_9cc4ad6b4b80_24 e s = true) :=
  confirmed_iff check_9cc4ad6b4b80_24 e
set_option maxRecDepth 4096 in
example : tests check_9cc4ad6b4b80_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
