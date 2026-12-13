import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十五条（节选）　制定与市场主体生产经营活动密切相关的政策措施，可能影响市场主体正常生产经营的，应当为市场主体留出必要的适应调整期，但是影响国家安全和损害公共利益的除外。
义务事项明示除外核对
-/
def check_3f81740941e3_35 : Rule :=
  ⟨"制定与市场主体生产经营活动密切相关的政策措施，可能影响市场主体正常生产经营的，", .duty, "为市场主体留出必要的适应调整期", "影响国家安全和损害公共利益的"⟩
theorem rule_3f81740941e3_35 (e : Evidence) :
    (review check_3f81740941e3_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3f81740941e3_35.exception = .yes) ∧
    (review check_3f81740941e3_35 e = ordinary check_3f81740941e3_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3f81740941e3_35.exception = .no ∧ e.happened check_3f81740941e3_35.action = .yes) :=
  ⟨exception_iff check_3f81740941e3_35 e, main_iff check_3f81740941e3_35 e⟩
example : tests check_3f81740941e3_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十八条（节选）　参加城市集中供热的热用户，应当向供热主管部门或供热主管部门委托的供热设施建设单位缴纳城市供热工程建设资金，但已由房地产开发单位代缴城市供热工程建设资金的热用户除外。
义务事项明示除外核对
-/
def check_85792f03d51e_18 : Rule :=
  ⟨"参加城市集中供热的热用户，", .duty, "向供热主管部门或供热主管部门委托的供热设施建设单位缴纳城市供热工程建设资金", "已由房地产开发单位代缴城市供热工程建设资金的热用户"⟩
theorem rule_85792f03d51e_18 (e : Evidence) :
    (review check_85792f03d51e_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_85792f03d51e_18.exception = .yes) ∧
    (review check_85792f03d51e_18 e = ordinary check_85792f03d51e_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_85792f03d51e_18.exception = .no ∧ e.happened check_85792f03d51e_18.action = .yes) :=
  ⟨exception_iff check_85792f03d51e_18 e, main_iff check_85792f03d51e_18 e⟩
example : tests check_85792f03d51e_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第七条（节选）　房屋登记应当根据当事人的申请进行，但本条例第二十六条规定的情形除外。
义务事项明示除外核对
-/
def check_94a182d77e32_7 : Rule :=
  ⟨"房屋登记", .duty, "根据当事人的申请进行", "本条例第二十六条规定的情形"⟩
theorem rule_94a182d77e32_7 (e : Evidence) :
    (review check_94a182d77e32_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_94a182d77e32_7.exception = .yes) ∧
    (review check_94a182d77e32_7 e = ordinary check_94a182d77e32_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_94a182d77e32_7.exception = .no ∧ e.happened check_94a182d77e32_7.action = .yes) :=
  ⟨exception_iff check_94a182d77e32_7 e, main_iff check_94a182d77e32_7 e⟩
example : tests check_94a182d77e32_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十五条（节选）　禁止在人行道上停放机动车，但是依法施划的停车泊位除外。
禁止事项明示除外核对
-/
def check_4e3e1f2a03cc_35 : Rule :=
  ⟨"", .ban, "在人行道上停放机动车", "依法施划的停车泊位"⟩
theorem rule_4e3e1f2a03cc_35 (e : Evidence) :
    (review check_4e3e1f2a03cc_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4e3e1f2a03cc_35.exception = .yes) ∧
    (review check_4e3e1f2a03cc_35 e = ordinary check_4e3e1f2a03cc_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4e3e1f2a03cc_35.exception = .no ∧ e.happened check_4e3e1f2a03cc_35.action = .yes) :=
  ⟨exception_iff check_4e3e1f2a03cc_35 e, main_iff check_4e3e1f2a03cc_35 e⟩
example : tests check_4e3e1f2a03cc_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
