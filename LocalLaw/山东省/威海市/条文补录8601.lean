import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三十条（节选）　禁止在城市道路上停放车辆，但是依据本条例第十四条、第十七条的规定施划的道路停车泊位除外。
禁止事项明示除外核对
-/
def check_b1f0c753829c_30 : Rule :=
  ⟨"", .ban, "在城市道路上停放车辆", "依据本条例第十四条、第十七条的规定施划的道路停车泊位"⟩
theorem rule_b1f0c753829c_30 (e : Evidence) :
    (review check_b1f0c753829c_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b1f0c753829c_30.exception = .yes) ∧
    (review check_b1f0c753829c_30 e = ordinary check_b1f0c753829c_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b1f0c753829c_30.exception = .no ∧ e.happened check_b1f0c753829c_30.action = .yes) :=
  ⟨exception_iff check_b1f0c753829c_30 e, main_iff check_b1f0c753829c_30 e⟩
example : tests check_b1f0c753829c_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第三十八条（节选）　禁止在历史文化街区的核心保护区内新建、扩建建筑物。但是，新建、扩建必要的公益性基础设施和服务设施除外。
禁止事项明示除外核对
-/
def check_aa6d0d64f364_38 : Rule :=
  ⟨"", .ban, "在历史文化街区的核心保护区内新建、扩建建筑物", "新建、扩建必要的公益性基础设施和服务设施"⟩
theorem rule_aa6d0d64f364_38 (e : Evidence) :
    (review check_aa6d0d64f364_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_aa6d0d64f364_38.exception = .yes) ∧
    (review check_aa6d0d64f364_38 e = ordinary check_aa6d0d64f364_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_aa6d0d64f364_38.exception = .no ∧ e.happened check_aa6d0d64f364_38.action = .yes) :=
  ⟨exception_iff check_aa6d0d64f364_38 e, main_iff check_aa6d0d64f364_38 e⟩
example : tests check_aa6d0d64f364_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十条（节选）　除国家重大项目外，全面禁止围海填海。
禁止事项明示除外核对
-/
def check_329ec2c4b1d8_20 : Rule :=
  ⟨"全面", .ban, "围海填海", "国家重大项目"⟩
theorem rule_329ec2c4b1d8_20 (e : Evidence) :
    (review check_329ec2c4b1d8_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_329ec2c4b1d8_20.exception = .yes) ∧
    (review check_329ec2c4b1d8_20 e = ordinary check_329ec2c4b1d8_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_329ec2c4b1d8_20.exception = .no ∧ e.happened check_329ec2c4b1d8_20.action = .yes) :=
  ⟨exception_iff check_329ec2c4b1d8_20 e, main_iff check_329ec2c4b1d8_20 e⟩
example : tests check_329ec2c4b1d8_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
