import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十条（节选）　村（居）民委员会可以依法召集村（居）民会议，将下列事项纳入村规民约、居民公约：（一）村容村貌、生活垃圾、厕所粪污、生活污水、农业废弃物治理的行为规范；（二）庭院内外环境卫生治理的行为规范；（三）文明乡风建设的相关规范；（四）保洁、垃圾清运、厕所粪污和生活污水治理等费用的筹集和使用；（五）违反村规民约、居民公约的处理办法；（六）其他与农村人居环境治理有关的事项。
列举事项的分项归属
-/
def check_e94d9ca5beb4_20 : Rule :=
  ⟨"村（居）民委员会可以依法召集村（居）民会议，将下列事项纳入村规民约、居民公约：", .candidate, ["村容村貌、生活垃圾、厕所粪污、生活污水、农业废弃物治理的行为规范", "庭院内外环境卫生治理的行为规范", "文明乡风建设的相关规范", "保洁、垃圾清运、厕所粪污和生活污水治理等费用的筹集和使用", "违反村规民约、居民公约的处理办法", "其他与农村人居环境治理有关的事项"]⟩
theorem rule_e94d9ca5beb4_20 (e : Evidence) :
    confirmed check_e94d9ca5beb4_20 e = true ↔ e.sameCase = true ∧ e.common check_e94d9ca5beb4_20.head = .yes ∧
      (∃ s ∈ check_e94d9ca5beb4_20.items, matched check_e94d9ca5beb4_20 e s = true) ∧
      (requiresAll check_e94d9ca5beb4_20.mode = true → ∀ s ∈ check_e94d9ca5beb4_20.items, accounted check_e94d9ca5beb4_20 e s = true) :=
  confirmed_iff check_e94d9ca5beb4_20 e
set_option maxRecDepth 4096 in
example : tests check_e94d9ca5beb4_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
