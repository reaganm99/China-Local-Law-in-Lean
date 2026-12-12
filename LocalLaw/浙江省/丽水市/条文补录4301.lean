import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第六条（节选）　传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列职责:（一）收集整理传统村落申报认定材料；（二）编制并组织实施传统村落保护发展规划；（三）完善传统村落基础设施、公共服务设施，修复传统风貌，合理利用村落资源，改善人居环境；（四）指导、监督村民委员会做好传统村落保护和利用工作；（五）法律、法规规定的其他职责。
逐项履行核对
-/
def check_7902e4e621f0_6 : Rule := ⟨.duty, "传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列职责:", ["收集整理传统村落申报认定材料", "编制并组织实施传统村落保护发展规划", "完善传统村落基础设施、公共服务设施，修复传统风貌，合理利用村落资源，改善人居环境", "指导、监督村民委员会做好传统村落保护和利用工作", "法律、法规规定的其他职责"]⟩
theorem rule_7902e4e621f0_6 (e : Evidence) (k : Nat) (s : String) (h : check_7902e4e621f0_6.items[k]? = some s) :
    (review check_7902e4e621f0_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7902e4e621f0_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7902e4e621f0_6 e k s h, applicable check_7902e4e621f0_6 e k s h⟩
example : probes check_7902e4e621f0_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
