import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十五条（节选）　除法定中介服务事项外，不得强制或者变相强制行政相对人接受中介服务。
禁止事项明示除外核对
-/
def check_d525f3e32ae3_65 : Rule :=
  ⟨"", .ban, "强制或者变相强制行政相对人接受中介服务", "法定中介服务事项"⟩
theorem rule_d525f3e32ae3_65 (e : Evidence) :
    (review check_d525f3e32ae3_65 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d525f3e32ae3_65.exception = .yes) ∧
    (review check_d525f3e32ae3_65 e = ordinary check_d525f3e32ae3_65.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d525f3e32ae3_65.exception = .no ∧ e.happened check_d525f3e32ae3_65.action = .yes) :=
  ⟨exception_iff check_d525f3e32ae3_65 e, main_iff check_d525f3e32ae3_65 e⟩
example : tests check_d525f3e32ae3_65 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十五条（节选）　公园应当在5时至8时对晨练者开放和免收门票。但动物园、游乐园和正在举办大型经营性活动的其他公园除外。
义务事项明示除外核对
-/
def check_bb38994544c2_15 : Rule :=
  ⟨"公园", .duty, "在5时至8时对晨练者开放和免收门票", "动物园、游乐园和正在举办大型经营性活动的其他公园"⟩
theorem rule_bb38994544c2_15 (e : Evidence) :
    (review check_bb38994544c2_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bb38994544c2_15.exception = .yes) ∧
    (review check_bb38994544c2_15 e = ordinary check_bb38994544c2_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bb38994544c2_15.exception = .no ∧ e.happened check_bb38994544c2_15.action = .yes) :=
  ⟨exception_iff check_bb38994544c2_15 e, main_iff check_bb38994544c2_15 e⟩
example : tests check_bb38994544c2_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第七条（节选）　自然人、法人和非法人组织对其合法取得的数据，可以依法使用、加工。法律、行政法规另有规定或者当事人另有约定的除外。
可选事项明示除外核对
-/
def check_c60da1b0126d_7 : Rule :=
  ⟨"自然人、法人和非法人组织对其合法取得的数据，", .option, "依法使用、加工", "法律、行政法规另有规定或者当事人另有约定的"⟩
theorem rule_c60da1b0126d_7 (e : Evidence) :
    (review check_c60da1b0126d_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c60da1b0126d_7.exception = .yes) ∧
    (review check_c60da1b0126d_7 e = ordinary check_c60da1b0126d_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c60da1b0126d_7.exception = .no ∧ e.happened check_c60da1b0126d_7.action = .yes) :=
  ⟨exception_iff check_c60da1b0126d_7 e, main_iff check_c60da1b0126d_7 e⟩
example : tests check_c60da1b0126d_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十一条（节选）　除用于公益性的规划、科研、教学等活动外，应当遵守气象探测资料汇交单位和个人的附加使用限制条件。
义务事项明示除外核对
-/
def check_c50aadf5543a_21 : Rule :=
  ⟨"", .duty, "遵守气象探测资料汇交单位和个人的附加使用限制条件", "用于公益性的规划、科研、教学等活动"⟩
theorem rule_c50aadf5543a_21 (e : Evidence) :
    (review check_c50aadf5543a_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c50aadf5543a_21.exception = .yes) ∧
    (review check_c50aadf5543a_21 e = ordinary check_c50aadf5543a_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c50aadf5543a_21.exception = .no ∧ e.happened check_c50aadf5543a_21.action = .yes) :=
  ⟨exception_iff check_c50aadf5543a_21 e, main_iff check_c50aadf5543a_21 e⟩
example : tests check_c50aadf5543a_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十条（节选）　因建设航道及其设施，损坏或者需要搬迁水利水电工程、跨河建筑物和其他设施的，建设单位应当按照国家规定给予赔偿、修复或者搬迁，但违法的工程设施除外。
义务事项明示除外核对
-/
def check_05babb19b552_10 : Rule :=
  ⟨"因建设航道及其设施，损坏或者需要搬迁水利水电工程、跨河建筑物和其他设施的，建设单位", .duty, "按照国家规定给予赔偿、修复或者搬迁", "违法的工程设施"⟩
theorem rule_05babb19b552_10 (e : Evidence) :
    (review check_05babb19b552_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_05babb19b552_10.exception = .yes) ∧
    (review check_05babb19b552_10 e = ordinary check_05babb19b552_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_05babb19b552_10.exception = .no ∧ e.happened check_05babb19b552_10.action = .yes) :=
  ⟨exception_iff check_05babb19b552_10 e, main_iff check_05babb19b552_10 e⟩
example : tests check_05babb19b552_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十二条（节选）　除领取通行凭证、交费和高速公路管理人员及执行紧急公务的人员外，禁止在高速公路安全岛前后各一百米内停车、行走、滞留及上下人员。
禁止事项明示除外核对
-/
def check_41a05fc83c29_32 : Rule :=
  ⟨"", .ban, "在高速公路安全岛前后各一百米内停车、行走、滞留及上下人员", "领取通行凭证、交费和高速公路管理人员及执行紧急公务的人员"⟩
theorem rule_41a05fc83c29_32 (e : Evidence) :
    (review check_41a05fc83c29_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_41a05fc83c29_32.exception = .yes) ∧
    (review check_41a05fc83c29_32 e = ordinary check_41a05fc83c29_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_41a05fc83c29_32.exception = .no ∧ e.happened check_41a05fc83c29_32.action = .yes) :=
  ⟨exception_iff check_41a05fc83c29_32 e, main_iff check_41a05fc83c29_32 e⟩
example : tests check_41a05fc83c29_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
