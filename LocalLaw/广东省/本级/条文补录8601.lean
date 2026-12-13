import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十八条（节选）　除法律、行政法规或者国务院规定的以外，不得设置对自贸试验区片区管理机构的考核、检查和评比项目。
禁止事项明示除外核对
-/
def check_15853e7aa7af_18 : Rule :=
  ⟨"", .ban, "设置对自贸试验区片区管理机构的考核、检查和评比项目", "法律、行政法规或者国务院规定的"⟩
theorem rule_15853e7aa7af_18 (e : Evidence) :
    (review check_15853e7aa7af_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_15853e7aa7af_18.exception = .yes) ∧
    (review check_15853e7aa7af_18 e = ordinary check_15853e7aa7af_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_15853e7aa7af_18.exception = .no ∧ e.happened check_15853e7aa7af_18.action = .yes) :=
  ⟨exception_iff check_15853e7aa7af_18 e, main_iff check_15853e7aa7af_18 e⟩
example : tests check_15853e7aa7af_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十八条（节选）　历史文化名镇、名村以及历史文化街区的核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_4d2c208bd80d_28 : Rule :=
  ⟨"历史文化名镇、名村以及历史文化街区的核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_4d2c208bd80d_28 (e : Evidence) :
    (review check_4d2c208bd80d_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4d2c208bd80d_28.exception = .yes) ∧
    (review check_4d2c208bd80d_28 e = ordinary check_4d2c208bd80d_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4d2c208bd80d_28.exception = .no ∧ e.happened check_4d2c208bd80d_28.action = .yes) :=
  ⟨exception_iff check_4d2c208bd80d_28 e, main_iff check_4d2c208bd80d_28 e⟩
example : tests check_4d2c208bd80d_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十条（节选）　对纳入保护名录的保护对象，在其核心保护范围内，不得进行与保护无关的建设活动。但新建、扩建必要的基础设施和公益性公共服务设施除外。
禁止事项明示除外核对
-/
def check_af315c3996bd_60 : Rule :=
  ⟨"对纳入保护名录的保护对象，在其核心保护范围内，", .ban, "进行与保护无关的建设活动", "新建、扩建必要的基础设施和公益性公共服务设施"⟩
theorem rule_af315c3996bd_60 (e : Evidence) :
    (review check_af315c3996bd_60 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_af315c3996bd_60.exception = .yes) ∧
    (review check_af315c3996bd_60 e = ordinary check_af315c3996bd_60.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_af315c3996bd_60.exception = .no ∧ e.happened check_af315c3996bd_60.action = .yes) :=
  ⟨exception_iff check_af315c3996bd_60 e, main_iff check_af315c3996bd_60 e⟩
example : tests check_af315c3996bd_60 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十三条（节选）　除法律、法规另有规定或者用户要求外，快递经营企业在处理用户个人信息时，应当对快递运单上个人信息采取加密、去标识化等保护措施。
义务事项明示除外核对
-/
def check_cddbaa8c4725_33 : Rule :=
  ⟨"快递经营企业在处理用户个人信息时，", .duty, "对快递运单上个人信息采取加密、去标识化等保护措施", "法律、法规另有规定或者用户要求"⟩
theorem rule_cddbaa8c4725_33 (e : Evidence) :
    (review check_cddbaa8c4725_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_cddbaa8c4725_33.exception = .yes) ∧
    (review check_cddbaa8c4725_33 e = ordinary check_cddbaa8c4725_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_cddbaa8c4725_33.exception = .no ∧ e.happened check_cddbaa8c4725_33.action = .yes) :=
  ⟨exception_iff check_cddbaa8c4725_33 e, main_iff check_cddbaa8c4725_33 e⟩
example : tests check_cddbaa8c4725_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第九条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入全省一体化政务服务平台办理。
义务事项明示除外核对
-/
def check_dfc53b17879f_9 : Rule :=
  ⟨"政务服务事项", .duty, "纳入全省一体化政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_dfc53b17879f_9 (e : Evidence) :
    (review check_dfc53b17879f_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_dfc53b17879f_9.exception = .yes) ∧
    (review check_dfc53b17879f_9 e = ordinary check_dfc53b17879f_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_dfc53b17879f_9.exception = .no ∧ e.happened check_dfc53b17879f_9.action = .yes) :=
  ⟨exception_iff check_dfc53b17879f_9 e, main_iff check_dfc53b17879f_9 e⟩
example : tests check_dfc53b17879f_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十六条（节选）　基本水文监测资料应当依法公开，但属于国家秘密的除外。
义务事项明示除外核对
-/
def check_a1b48d54ba55_26 : Rule :=
  ⟨"基本水文监测资料", .duty, "依法公开", "属于国家秘密的"⟩
theorem rule_a1b48d54ba55_26 (e : Evidence) :
    (review check_a1b48d54ba55_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a1b48d54ba55_26.exception = .yes) ∧
    (review check_a1b48d54ba55_26 e = ordinary check_a1b48d54ba55_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a1b48d54ba55_26.exception = .no ∧ e.happened check_a1b48d54ba55_26.action = .yes) :=
  ⟨exception_iff check_a1b48d54ba55_26 e, main_iff check_a1b48d54ba55_26 e⟩
example : tests check_a1b48d54ba55_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第六条（节选）　未使用政府性资金的企业投资项目，不得设定行政许可。但关系国家安全和生态安全、涉及重大生产力布局、战略性资源开发和重大公共利益的项目除外。
禁止事项明示除外核对
-/
def check_dcb392ab084b_6 : Rule :=
  ⟨"未使用政府性资金的企业投资项目，", .ban, "设定行政许可", "关系国家安全和生态安全、涉及重大生产力布局、战略性资源开发和重大公共利益的项目"⟩
theorem rule_dcb392ab084b_6 (e : Evidence) :
    (review check_dcb392ab084b_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_dcb392ab084b_6.exception = .yes) ∧
    (review check_dcb392ab084b_6 e = ordinary check_dcb392ab084b_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_dcb392ab084b_6.exception = .no ∧ e.happened check_dcb392ab084b_6.action = .yes) :=
  ⟨exception_iff check_dcb392ab084b_6 e, main_iff check_dcb392ab084b_6 e⟩
example : tests check_dcb392ab084b_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
