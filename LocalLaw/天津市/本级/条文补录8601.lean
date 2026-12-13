import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十二条（节选）　公园应当向社会免费开放，但经市人民政府批准收费的除外。
义务事项明示除外核对
-/
def check_f36e820925ef_22 : Rule :=
  ⟨"公园", .duty, "向社会免费开放", "经市人民政府批准收费的"⟩
theorem rule_f36e820925ef_22 (e : Evidence) :
    (review check_f36e820925ef_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f36e820925ef_22.exception = .yes) ∧
    (review check_f36e820925ef_22 e = ordinary check_f36e820925ef_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f36e820925ef_22.exception = .no ∧ e.happened check_f36e820925ef_22.action = .yes) :=
  ⟨exception_iff check_f36e820925ef_22 e, main_iff check_f36e820925ef_22 e⟩
example : tests check_f36e820925ef_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八条（节选）　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，但建设单位编制的修建性详细规划除外。
义务事项明示除外核对
-/
def check_c2f1437f4504_8 : Rule :=
  ⟨"各级人民政府", .duty, "将城乡规划的编制和管理经费纳入本级财政预算", "建设单位编制的修建性详细规划"⟩
theorem rule_c2f1437f4504_8 (e : Evidence) :
    (review check_c2f1437f4504_8 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c2f1437f4504_8.exception = .yes) ∧
    (review check_c2f1437f4504_8 e = ordinary check_c2f1437f4504_8.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c2f1437f4504_8.exception = .no ∧ e.happened check_c2f1437f4504_8.action = .yes) :=
  ⟨exception_iff check_c2f1437f4504_8 e, main_iff check_c2f1437f4504_8 e⟩
example : tests check_c2f1437f4504_8 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十八条（节选）　供水企业因自身责任造成供水管道跑水，给当事人造成直接损失的，应当承担民事责任；但因不可抗力造成供水管道跑水的除外。
义务事项明示除外核对
-/
def check_bbd99c4fbf77_38 : Rule :=
  ⟨"供水企业因自身责任造成供水管道跑水，给当事人造成直接损失的，", .duty, "承担民事责任", "因不可抗力造成供水管道跑水的"⟩
theorem rule_bbd99c4fbf77_38 (e : Evidence) :
    (review check_bbd99c4fbf77_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bbd99c4fbf77_38.exception = .yes) ∧
    (review check_bbd99c4fbf77_38 e = ordinary check_bbd99c4fbf77_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bbd99c4fbf77_38.exception = .no ∧ e.happened check_bbd99c4fbf77_38.action = .yes) :=
  ⟨exception_iff check_bbd99c4fbf77_38 e, main_iff check_bbd99c4fbf77_38 e⟩
example : tests check_bbd99c4fbf77_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十四条（节选）　采伐林木实行采伐许可证制度，采伐林木的单位和个人必须持证采伐。农村村民采伐自留地和房前屋后个人所有的零星林木除外。
义务事项明示除外核对
-/
def check_2e2c415bb730_34 : Rule :=
  ⟨"采伐林木实行采伐许可证制度，采伐林木的单位和个人", .duty, "持证采伐", "农村村民采伐自留地和房前屋后个人所有的零星林木"⟩
theorem rule_2e2c415bb730_34 (e : Evidence) :
    (review check_2e2c415bb730_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2e2c415bb730_34.exception = .yes) ∧
    (review check_2e2c415bb730_34 e = ordinary check_2e2c415bb730_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2e2c415bb730_34.exception = .no ∧ e.happened check_2e2c415bb730_34.action = .yes) :=
  ⟨exception_iff check_2e2c415bb730_34 e, main_iff check_2e2c415bb730_34 e⟩
example : tests check_2e2c415bb730_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十五条（节选）　设置、使用无线电台（站）应当依法向国家无线电管理机构或者市无线电管理部门申请取得无线电台执照。法律、行政法规规定不需要取得无线电台执照的除外。
义务事项明示除外核对
-/
def check_a9f4e770646b_15 : Rule :=
  ⟨"设置、使用无线电台（站）", .duty, "依法向国家无线电管理机构或者市无线电管理部门申请取得无线电台执照", "法律、行政法规规定不需要取得无线电台执照的"⟩
theorem rule_a9f4e770646b_15 (e : Evidence) :
    (review check_a9f4e770646b_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a9f4e770646b_15.exception = .yes) ∧
    (review check_a9f4e770646b_15 e = ordinary check_a9f4e770646b_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a9f4e770646b_15.exception = .no ∧ e.happened check_a9f4e770646b_15.action = .yes) :=
  ⟨exception_iff check_a9f4e770646b_15 e, main_iff check_a9f4e770646b_15 e⟩
example : tests check_a9f4e770646b_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十九条（节选）　除法律、法规或者国务院决定另有规定外，行政机关不得强制或者变相强制民营经济组织接受中介服务。
禁止事项明示除外核对
-/
def check_faf73ea8e947_59 : Rule :=
  ⟨"行政机关", .ban, "强制或者变相强制民营经济组织接受中介服务", "法律、法规或者国务院决定另有规定"⟩
theorem rule_faf73ea8e947_59 (e : Evidence) :
    (review check_faf73ea8e947_59 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_faf73ea8e947_59.exception = .yes) ∧
    (review check_faf73ea8e947_59 e = ordinary check_faf73ea8e947_59.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_faf73ea8e947_59.exception = .no ∧ e.happened check_faf73ea8e947_59.action = .yes) :=
  ⟨exception_iff check_faf73ea8e947_59 e, main_iff check_faf73ea8e947_59 e⟩
example : tests check_faf73ea8e947_59 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十八条（节选）　除根据公共利益或者国家安全需要收回海域使用权的外，原批准用海的人民政府应当批准续期。
义务事项明示除外核对
-/
def check_8d1b01266d62_18 : Rule :=
  ⟨"原批准用海的人民政府", .duty, "批准续期", "根据公共利益或者国家安全需要收回海域使用权的"⟩
theorem rule_8d1b01266d62_18 (e : Evidence) :
    (review check_8d1b01266d62_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8d1b01266d62_18.exception = .yes) ∧
    (review check_8d1b01266d62_18 e = ordinary check_8d1b01266d62_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8d1b01266d62_18.exception = .no ∧ e.happened check_8d1b01266d62_18.action = .yes) :=
  ⟨exception_iff check_8d1b01266d62_18 e, main_iff check_8d1b01266d62_18 e⟩
example : tests check_8d1b01266d62_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十九条（节选）　从事食品生产、食品销售、餐饮服务，应当依法取得许可，但是，销售食用农产品和仅销售预包装食品的除外。
义务事项明示除外核对
-/
def check_19272fb95564_19 : Rule :=
  ⟨"从事食品生产、食品销售、餐饮服务，", .duty, "依法取得许可", "销售食用农产品和仅销售预包装食品的"⟩
theorem rule_19272fb95564_19 (e : Evidence) :
    (review check_19272fb95564_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_19272fb95564_19.exception = .yes) ∧
    (review check_19272fb95564_19 e = ordinary check_19272fb95564_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_19272fb95564_19.exception = .no ∧ e.happened check_19272fb95564_19.action = .yes) :=
  ⟨exception_iff check_19272fb95564_19 e, main_iff check_19272fb95564_19 e⟩
example : tests check_19272fb95564_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
