import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十四条（节选）　村（居）民委员会可以依法召集村（居）民会议，将下列事项纳入村规民约、居民公约：（一）村（居）民保持自家庭院、房前屋后清洁卫生的行为规范；（二）生产、生活垃圾的处理以及秸秆禁烧和利用的行为规范；（三）农村生活污水治理的行为规范；（四）农村公共空间秩序和环境卫生的行为规范；（五）爱护农村人居环境治理设施的行为规范；（六）违反村规民约、居民公约的处理办法；（七）其他与农村人居环境治理有关需要纳入的事项。
列举事项的分项归属
-/
def check_1b4b68a579c9_14 : Rule :=
  ⟨"村（居）民委员会可以依法召集村（居）民会议，将下列事项纳入村规民约、居民公约：", .candidate, ["村（居）民保持自家庭院、房前屋后清洁卫生的行为规范", "生产、生活垃圾的处理以及秸秆禁烧和利用的行为规范", "农村生活污水治理的行为规范", "农村公共空间秩序和环境卫生的行为规范", "爱护农村人居环境治理设施的行为规范", "违反村规民约、居民公约的处理办法", "其他与农村人居环境治理有关需要纳入的事项"]⟩
theorem rule_1b4b68a579c9_14 (e : Evidence) :
    confirmed check_1b4b68a579c9_14 e = true ↔ e.sameCase = true ∧ e.common check_1b4b68a579c9_14.head = .yes ∧
      (∃ s ∈ check_1b4b68a579c9_14.items, matched check_1b4b68a579c9_14 e s = true) ∧
      (requiresAll check_1b4b68a579c9_14.mode = true → ∀ s ∈ check_1b4b68a579c9_14.items, accounted check_1b4b68a579c9_14 e s = true) :=
  confirmed_iff check_1b4b68a579c9_14 e
set_option maxRecDepth 4096 in
example : tests check_1b4b68a579c9_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
