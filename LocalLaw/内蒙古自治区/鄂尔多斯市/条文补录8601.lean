import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十四条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当全部纳入网上政务服务平台办理。
义务事项明示除外核对
-/
def check_6e673c210492_14 : Rule :=
  ⟨"政务服务事项", .duty, "全部纳入网上政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_6e673c210492_14 (e : Evidence) :
    (review check_6e673c210492_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6e673c210492_14.exception = .yes) ∧
    (review check_6e673c210492_14 e = ordinary check_6e673c210492_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6e673c210492_14.exception = .no ∧ e.happened check_6e673c210492_14.action = .yes) :=
  ⟨exception_iff check_6e673c210492_14 e, main_iff check_6e673c210492_14 e⟩
example : tests check_6e673c210492_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十条（节选）　除合同另有约定或者法律、行政法规另有规定外，行政机关、事业单位和国有企业不得强制要求民营经济组织以审计机关的审计结果作为结算依据。
禁止事项明示除外核对
-/
def check_031a5ec38e46_20 : Rule :=
  ⟨"行政机关、事业单位和国有企业", .ban, "强制要求民营经济组织以审计机关的审计结果作为结算依据", "合同另有约定或者法律、行政法规另有规定"⟩
theorem rule_031a5ec38e46_20 (e : Evidence) :
    (review check_031a5ec38e46_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_031a5ec38e46_20.exception = .yes) ∧
    (review check_031a5ec38e46_20 e = ordinary check_031a5ec38e46_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_031a5ec38e46_20.exception = .no ∧ e.happened check_031a5ec38e46_20.action = .yes) :=
  ⟨exception_iff check_031a5ec38e46_20 e, main_iff check_031a5ec38e46_20 e⟩
example : tests check_031a5ec38e46_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十条（节选）　禁止在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库；但是以提升安全水平、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_149fc2916d13_20 : Rule :=
  ⟨"", .ban, "在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库", "以提升安全水平、生态环境保护水平为目的的改建"⟩
theorem rule_149fc2916d13_20 (e : Evidence) :
    (review check_149fc2916d13_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_149fc2916d13_20.exception = .yes) ∧
    (review check_149fc2916d13_20 e = ordinary check_149fc2916d13_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_149fc2916d13_20.exception = .no ∧ e.happened check_149fc2916d13_20.action = .yes) :=
  ⟨exception_iff check_149fc2916d13_20 e, main_iff check_149fc2916d13_20 e⟩
example : tests check_149fc2916d13_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
