import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十七条（节选）　古梨树保护管理机构按照下列规定，确定古梨树的养护责任主体，并依法履行监管职责：（一）农村承包土地上的古梨树，承包人为养护责任主体；依法流转的承包地上的古梨树，实际经营者为流转期内的养护责任主体；（二）农村宅基地及其房前屋后的古梨树，宅基地使用权人或者住户为养护责任主体；（三）机关、团体、学校、企业事业单位等用地范围内的古梨树，所在单位为养护责任主体；（四）无人养护的古梨树，或者养护责任主体无力承担养护责任的，古梨树保护管理机构为养护责任主体。
职责清单中适用项目的记录
-/
def check_452a65d7b3fd_17 : Rule :=
  ⟨"古梨树保护管理机构按照下列规定，确定古梨树的养护责任主体，并依法履行监管职责：", .role, ["农村承包土地上的古梨树，承包人为养护责任主体；依法流转的承包地上的古梨树，实际经营者为流转期内的养护责任主体", "农村宅基地及其房前屋后的古梨树，宅基地使用权人或者住户为养护责任主体", "机关、团体、学校、企业事业单位等用地范围内的古梨树，所在单位为养护责任主体", "无人养护的古梨树，或者养护责任主体无力承担养护责任的，古梨树保护管理机构为养护责任主体"]⟩
theorem rule_452a65d7b3fd_17 (e : Evidence) :
    confirmed check_452a65d7b3fd_17 e = true ↔ e.sameCase = true ∧ e.common check_452a65d7b3fd_17.head = .yes ∧
      (∃ s ∈ check_452a65d7b3fd_17.items, matched check_452a65d7b3fd_17 e s = true) ∧
      (requiresAll check_452a65d7b3fd_17.mode = true → ∀ s ∈ check_452a65d7b3fd_17.items, accounted check_452a65d7b3fd_17 e s = true) :=
  confirmed_iff check_452a65d7b3fd_17 e
set_option maxRecDepth 4096 in
example : tests check_452a65d7b3fd_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十一条（节选）　重点治理损害市容和环境卫生的下列行为：（一）乱贴、乱涂、乱发小广告，违规设置户外广告；（二）随地吐痰，乱丢、乱倒生活垃圾，乱倒、遗撒、违规堆放建筑垃圾；（三）违规占道经营；（四）露天焚烧秸秆、落叶等产生烟尘污染物质；（五）损坏城市树木花草和绿化设施。
列举事项的分项归属
-/
def check_24ab4220355f_41 : Rule :=
  ⟨"重点治理损害市容和环境卫生的下列行为：", .candidate, ["乱贴、乱涂、乱发小广告，违规设置户外广告", "随地吐痰，乱丢、乱倒生活垃圾，乱倒、遗撒、违规堆放建筑垃圾", "违规占道经营", "露天焚烧秸秆、落叶等产生烟尘污染物质", "损坏城市树木花草和绿化设施"]⟩
theorem rule_24ab4220355f_41 (e : Evidence) :
    confirmed check_24ab4220355f_41 e = true ↔ e.sameCase = true ∧ e.common check_24ab4220355f_41.head = .yes ∧
      (∃ s ∈ check_24ab4220355f_41.items, matched check_24ab4220355f_41 e s = true) ∧
      (requiresAll check_24ab4220355f_41.mode = true → ∀ s ∈ check_24ab4220355f_41.items, accounted check_24ab4220355f_41 e s = true) :=
  confirmed_iff check_24ab4220355f_41 e
set_option maxRecDepth 4096 in
example : tests check_24ab4220355f_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
