import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十八条（节选）　政府扶持和其他组织、个人赠予合作社的资产，应当用于合作社的发展。国家另有规定或者双方另有约定的除外。
义务事项明示除外核对
-/
def check_8f538e7242cf_18 : Rule :=
  ⟨"政府扶持和其他组织、个人赠予合作社的资产，", .duty, "用于合作社的发展", "国家另有规定或者双方另有约定的"⟩
theorem rule_8f538e7242cf_18 (e : Evidence) :
    (review check_8f538e7242cf_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8f538e7242cf_18.exception = .yes) ∧
    (review check_8f538e7242cf_18 e = ordinary check_8f538e7242cf_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8f538e7242cf_18.exception = .no ∧ e.happened check_8f538e7242cf_18.action = .yes) :=
  ⟨exception_iff check_8f538e7242cf_18 e, main_iff check_8f538e7242cf_18 e⟩
example : tests check_8f538e7242cf_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十四条（节选）　除法律、行政法规和国家另有规定外，国家机关、事业单位和国有企业招用人员，不得将毕业院校、国（境）外学习经历、学习方式（全日制和非全日制）等作为限制性条件。
禁止事项明示除外核对
-/
def check_14fe127ce9b8_64 : Rule :=
  ⟨"国家机关、事业单位和国有企业招用人员，", .ban, "将毕业院校、国（境）外学习经历、学习方式（全日制和非全日制）等作为限制性条件", "法律、行政法规和国家另有规定"⟩
theorem rule_14fe127ce9b8_64 (e : Evidence) :
    (review check_14fe127ce9b8_64 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_14fe127ce9b8_64.exception = .yes) ∧
    (review check_14fe127ce9b8_64 e = ordinary check_14fe127ce9b8_64.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_14fe127ce9b8_64.exception = .no ∧ e.happened check_14fe127ce9b8_64.action = .yes) :=
  ⟨exception_iff check_14fe127ce9b8_64 e, main_iff check_14fe127ce9b8_64 e⟩
example : tests check_14fe127ce9b8_64 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十一条（节选）　不得在餐饮服务场所主动或者免费提供一次性餐具，但餐后打包的除外。
禁止事项明示除外核对
-/
def check_8356279fe0f8_21 : Rule :=
  ⟨"", .ban, "在餐饮服务场所主动或者免费提供一次性餐具", "餐后打包的"⟩
theorem rule_8356279fe0f8_21 (e : Evidence) :
    (review check_8356279fe0f8_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8356279fe0f8_21.exception = .yes) ∧
    (review check_8356279fe0f8_21 e = ordinary check_8356279fe0f8_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8356279fe0f8_21.exception = .no ∧ e.happened check_8356279fe0f8_21.action = .yes) :=
  ⟨exception_iff check_8356279fe0f8_21 e, main_iff check_8356279fe0f8_21 e⟩
example : tests check_8356279fe0f8_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
