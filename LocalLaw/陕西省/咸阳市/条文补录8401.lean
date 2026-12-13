import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第六条（节选）　镇人民政府、街道办事处具体负责本辖区内秸秆露天焚烧管理和综合利用工作，
属地管辖及办理职责核对
-/
def check_c3614a2155ae_6 : Rule :=
  ⟨"镇人民政府、街道办事处", .specific, some "本辖区内", "秸秆露天焚烧管理和综合利用工作"⟩
theorem rule_c3614a2155ae_6 (e : Evidence) :
    review check_c3614a2155ae_6 e = .responsible ↔ withinRemit check_c3614a2155ae_6 e :=
  responsible_iff check_c3614a2155ae_6 e
example : tests check_c3614a2155ae_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
