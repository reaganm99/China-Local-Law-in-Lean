import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十五条（节选）　城市绿地建设责任按照下列规定确定：（一）公园绿地、广场用地、道路绿地由城市绿化主管部门负责；（二）铁路、公路、河渠、湖泊等工程建设项目附属绿地由有关主管部门负责；（三）居住区绿地由建设单位负责，单位附属绿地由所在单位负责；（四）生产绿地由经营者负责，防护绿地由管理单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_669c880f94e6_15 : Rule :=
  ⟨"城市绿地建设责任按照下列规定确定：", .candidate, ["公园绿地、广场用地、道路绿地由城市绿化主管部门负责", "铁路、公路、河渠、湖泊等工程建设项目附属绿地由有关主管部门负责", "居住区绿地由建设单位负责，单位附属绿地由所在单位负责", "生产绿地由经营者负责，防护绿地由管理单位负责"]⟩
theorem rule_669c880f94e6_15 (e : Evidence) :
    confirmed check_669c880f94e6_15 e = true ↔ e.sameCase = true ∧ e.common check_669c880f94e6_15.head = .yes ∧
      (∃ s ∈ check_669c880f94e6_15.items, matched check_669c880f94e6_15 e s = true) ∧
      (requiresAll check_669c880f94e6_15.mode = true → ∀ s ∈ check_669c880f94e6_15.items, accounted check_669c880f94e6_15 e s = true) :=
  confirmed_iff check_669c880f94e6_15 e
set_option maxRecDepth 4096 in
example : tests check_669c880f94e6_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十七条（节选）　城市绿化的保护和管理责任，按照下列规定确定：（一）政府投资建设或者社会资本投资建设移交政府管理的城市公共绿地、风景林地、行道树及干道绿化带，由城市绿化主管部门或者由其委托的单位负责；（二）生产绿地由经营者负责，防护绿地由管理单位负责；（三）单位附属绿地由所在单位负责；（四）居住区绿地由业主、业主委员会委托的管理机构负责；没有确定管理机构的，由所在地街道办事处或者乡（镇）人民政府负责协调解决。
连续编号分项核对·列举事项的分项归属
-/
def check_669c880f94e6_17 : Rule :=
  ⟨"城市绿化的保护和管理责任，按照下列规定确定：", .candidate, ["政府投资建设或者社会资本投资建设移交政府管理的城市公共绿地、风景林地、行道树及干道绿化带，由城市绿化主管部门或者由其委托的单位负责", "生产绿地由经营者负责，防护绿地由管理单位负责", "单位附属绿地由所在单位负责", "居住区绿地由业主、业主委员会委托的管理机构负责；没有确定管理机构的，由所在地街道办事处或者乡（镇）人民政府负责协调解决"]⟩
theorem rule_669c880f94e6_17 (e : Evidence) :
    confirmed check_669c880f94e6_17 e = true ↔ e.sameCase = true ∧ e.common check_669c880f94e6_17.head = .yes ∧
      (∃ s ∈ check_669c880f94e6_17.items, matched check_669c880f94e6_17 e s = true) ∧
      (requiresAll check_669c880f94e6_17.mode = true → ∀ s ∈ check_669c880f94e6_17.items, accounted check_669c880f94e6_17 e s = true) :=
  confirmed_iff check_669c880f94e6_17 e
set_option maxRecDepth 4096 in
example : tests check_669c880f94e6_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
