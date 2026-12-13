import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第三十二条（节选）　任何单位和个人不得占用垃圾站（点）前通道，妨碍垃圾清运车辆的正常作业。
并列主体的禁止行为
-/
def check_0b8f22303edb_32 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "占用垃圾站（点）前通道，妨碍垃圾清运车辆的正常作业"⟩
theorem rule_0b8f22303edb_32 (e : Evidence) :
    assess check_0b8f22303edb_32 e = judge check_0b8f22303edb_32.mode .yes ↔ e.applied check_0b8f22303edb_32.context = .yes ∧
      (∃ c ∈ check_0b8f22303edb_32.categories, e.identity c = .yes) ∧ e.observed check_0b8f22303edb_32.action = .yes :=
  observed_iff check_0b8f22303edb_32 e
example : tests check_0b8f22303edb_32 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
