import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第十四条（节选）　除法律、行政法规或者国务院规定的以外，不得设置对自贸试验区片区管理机构的考核、检查和评比项目；
禁止事项明示除外核对
-/
def check_4568229a5cfb_14 : Rule :=
  ⟨"", .ban, "设置对自贸试验区片区管理机构的考核、检查和评比项目", "法律、行政法规或者国务院规定的"⟩
theorem rule_4568229a5cfb_14 (e : Evidence) :
    (review check_4568229a5cfb_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4568229a5cfb_14.exception = .yes) ∧
    (review check_4568229a5cfb_14 e = ordinary check_4568229a5cfb_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4568229a5cfb_14.exception = .no ∧ e.happened check_4568229a5cfb_14.action = .yes) :=
  ⟨exception_iff check_4568229a5cfb_14 e, main_iff check_4568229a5cfb_14 e⟩
example : tests check_4568229a5cfb_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十一条（节选）　专业技术人员根据需要，可以自主选择继续教育的内容和形式，但是法律、法规有明确规定以及本单位组织的培训除外。
可选事项明示除外核对
-/
def check_b2caf5d37421_11 : Rule :=
  ⟨"专业技术人员根据需要，", .option, "自主选择继续教育的内容和形式", "法律、法规有明确规定以及本单位组织的培训"⟩
theorem rule_b2caf5d37421_11 (e : Evidence) :
    (review check_b2caf5d37421_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b2caf5d37421_11.exception = .yes) ∧
    (review check_b2caf5d37421_11 e = ordinary check_b2caf5d37421_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b2caf5d37421_11.exception = .no ∧ e.happened check_b2caf5d37421_11.action = .yes) :=
  ⟨exception_iff check_b2caf5d37421_11 e, main_iff check_b2caf5d37421_11 e⟩
example : tests check_b2caf5d37421_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十二条（节选）　陈述人应当回答听证人的询问，但是与听证事项无关的问题除外。
义务事项明示除外核对
-/
def check_a853768c455c_22 : Rule :=
  ⟨"陈述人", .duty, "回答听证人的询问", "与听证事项无关的问题"⟩
theorem rule_a853768c455c_22 (e : Evidence) :
    (review check_a853768c455c_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a853768c455c_22.exception = .yes) ∧
    (review check_a853768c455c_22 e = ordinary check_a853768c455c_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a853768c455c_22.exception = .no ∧ e.happened check_a853768c455c_22.action = .yes) :=
  ⟨exception_iff check_a853768c455c_22 e, main_iff check_a853768c455c_22 e⟩
example : tests check_a853768c455c_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十四条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入一体化政务服务平台办理。
义务事项明示除外核对
-/
def check_6c39065599ce_34 : Rule :=
  ⟨"政务服务事项", .duty, "纳入一体化政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_6c39065599ce_34 (e : Evidence) :
    (review check_6c39065599ce_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6c39065599ce_34.exception = .yes) ∧
    (review check_6c39065599ce_34 e = ordinary check_6c39065599ce_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6c39065599ce_34.exception = .no ∧ e.happened check_6c39065599ce_34.action = .yes) :=
  ⟨exception_iff check_6c39065599ce_34 e, main_iff check_6c39065599ce_34 e⟩
example : tests check_6c39065599ce_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十三条（节选）　获得绿色、有机等认证的农产品，应当在包装物上标注相应标志、发证机构和认证期限；但是，鲜活畜禽、水产品除外。
义务事项明示除外核对
-/
def check_f1aa2e44d4e4_43 : Rule :=
  ⟨"获得绿色、有机等认证的农产品，", .duty, "在包装物上标注相应标志、发证机构和认证期限", "鲜活畜禽、水产品"⟩
theorem rule_f1aa2e44d4e4_43 (e : Evidence) :
    (review check_f1aa2e44d4e4_43 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f1aa2e44d4e4_43.exception = .yes) ∧
    (review check_f1aa2e44d4e4_43 e = ordinary check_f1aa2e44d4e4_43.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f1aa2e44d4e4_43.exception = .no ∧ e.happened check_f1aa2e44d4e4_43.action = .yes) :=
  ⟨exception_iff check_f1aa2e44d4e4_43 e, main_iff check_f1aa2e44d4e4_43 e⟩
example : tests check_f1aa2e44d4e4_43 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十三条（节选）　女方在怀孕期间、分娩后一年内或者终止妊娠后六个月内，男方不得提出离婚；但是女方提出离婚或者人民法院认为确有必要受理男方离婚请求的除外。
禁止事项明示除外核对
-/
def check_4a21d4f72ac0_53 : Rule :=
  ⟨"女方在怀孕期间、分娩后一年内或者终止妊娠后六个月内，男方", .ban, "提出离婚", "女方提出离婚或者人民法院认为确有必要受理男方离婚请求的"⟩
theorem rule_4a21d4f72ac0_53 (e : Evidence) :
    (review check_4a21d4f72ac0_53 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4a21d4f72ac0_53.exception = .yes) ∧
    (review check_4a21d4f72ac0_53 e = ordinary check_4a21d4f72ac0_53.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4a21d4f72ac0_53.exception = .no ∧ e.happened check_4a21d4f72ac0_53.action = .yes) :=
  ⟨exception_iff check_4a21d4f72ac0_53 e, main_iff check_4a21d4f72ac0_53 e⟩
example : tests check_4a21d4f72ac0_53 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十三条（节选）　除法律、行政法规规定外，不得要求旅游者提供其他证明。
禁止事项明示除外核对
-/
def check_09bd5585ebde_43 : Rule :=
  ⟨"", .ban, "要求旅游者提供其他证明", "法律、行政法规规定"⟩
theorem rule_09bd5585ebde_43 (e : Evidence) :
    (review check_09bd5585ebde_43 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_09bd5585ebde_43.exception = .yes) ∧
    (review check_09bd5585ebde_43 e = ordinary check_09bd5585ebde_43.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_09bd5585ebde_43.exception = .no ∧ e.happened check_09bd5585ebde_43.action = .yes) :=
  ⟨exception_iff check_09bd5585ebde_43 e, main_iff check_09bd5585ebde_43 e⟩
example : tests check_09bd5585ebde_43 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十九条（节选）　直接从河流、湖泊、水库、地下取用水资源的，应当申请办理取水许可。法律、法规规定不需要办理取水许可的除外。
义务事项明示除外核对
-/
def check_c2914e3a6f34_39 : Rule :=
  ⟨"直接从河流、湖泊、水库、地下取用水资源的，", .duty, "申请办理取水许可", "法律、法规规定不需要办理取水许可的"⟩
theorem rule_c2914e3a6f34_39 (e : Evidence) :
    (review check_c2914e3a6f34_39 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c2914e3a6f34_39.exception = .yes) ∧
    (review check_c2914e3a6f34_39 e = ordinary check_c2914e3a6f34_39.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c2914e3a6f34_39.exception = .no ∧ e.happened check_c2914e3a6f34_39.action = .yes) :=
  ⟨exception_iff check_c2914e3a6f34_39 e, main_iff check_c2914e3a6f34_39 e⟩
example : tests check_c2914e3a6f34_39 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第二十条（节选）　除国家重大项目外，禁止任何单位和个人进行围填海活动。
禁止事项明示除外核对
-/
def check_f5922f2417db_20 : Rule :=
  ⟨"", .ban, "任何单位和个人进行围填海活动", "国家重大项目"⟩
theorem rule_f5922f2417db_20 (e : Evidence) :
    (review check_f5922f2417db_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f5922f2417db_20.exception = .yes) ∧
    (review check_f5922f2417db_20 e = ordinary check_f5922f2417db_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f5922f2417db_20.exception = .no ∧ e.happened check_f5922f2417db_20.action = .yes) :=
  ⟨exception_iff check_f5922f2417db_20 e, main_iff check_f5922f2417db_20 e⟩
example : tests check_f5922f2417db_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
