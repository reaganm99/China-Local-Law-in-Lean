import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第五条（节选）　市、县级文物保护管理机构具体负责本行政区域内石刻的修缮保养、科学研究、安全保护、陈列展示、推广宣传及石刻资料的收集整理等日常工作。
属地管辖及办理职责核对
-/
def check_3054a57c1cae_5 : Rule :=
  ⟨"市、县级文物保护管理机构", .specific, some "本行政区域内", "石刻的修缮保养、科学研究、安全保护、陈列展示、推广宣传及石刻资料的收集整理等日常工作"⟩
theorem rule_3054a57c1cae_5 (e : Evidence) :
    review check_3054a57c1cae_5 e = .responsible ↔ withinRemit check_3054a57c1cae_5 e :=
  responsible_iff check_3054a57c1cae_5 e
example : tests check_3054a57c1cae_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
