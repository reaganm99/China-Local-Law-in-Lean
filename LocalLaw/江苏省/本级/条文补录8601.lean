import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十二条（节选）　外商投资试验性政策措施经实践证明可行的，可以依法在自贸试验区以外更大地域范围内适用，但国家明确仅适用于自贸试验区的除外。
可选事项明示除外核对
-/
def check_1c670f310d5c_12 : Rule :=
  ⟨"外商投资试验性政策措施经实践证明可行的，", .option, "依法在自贸试验区以外更大地域范围内适用", "国家明确仅适用于自贸试验区的"⟩
theorem rule_1c670f310d5c_12 (e : Evidence) :
    (review check_1c670f310d5c_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1c670f310d5c_12.exception = .yes) ∧
    (review check_1c670f310d5c_12 e = ordinary check_1c670f310d5c_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1c670f310d5c_12.exception = .no ∧ e.happened check_1c670f310d5c_12.action = .yes) :=
  ⟨exception_iff check_1c670f310d5c_12 e, main_iff check_1c670f310d5c_12 e⟩
example : tests check_1c670f310d5c_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十一条（节选）　制定与外商投资企业生产经营活动密切相关的规范性文件，应当为外商投资企业留出必要的适应调整期，但是国家另有规定或者公布后不立即施行将有碍施行的除外。
义务事项明示除外核对
-/
def check_1c670f310d5c_21 : Rule :=
  ⟨"制定与外商投资企业生产经营活动密切相关的规范性文件，", .duty, "为外商投资企业留出必要的适应调整期", "国家另有规定或者公布后不立即施行将有碍施行的"⟩
theorem rule_1c670f310d5c_21 (e : Evidence) :
    (review check_1c670f310d5c_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1c670f310d5c_21.exception = .yes) ∧
    (review check_1c670f310d5c_21 e = ordinary check_1c670f310d5c_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1c670f310d5c_21.exception = .no ∧ e.happened check_1c670f310d5c_21.action = .yes) :=
  ⟨exception_iff check_1c670f310d5c_21 e, main_iff check_1c670f310d5c_21 e⟩
example : tests check_1c670f310d5c_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十二条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，行政机关应当通过一体化在线政务服务平台对政务服务事项提供不见面办理。
义务事项明示除外核对
-/
def check_7f9882335c0b_12 : Rule :=
  ⟨"行政机关", .duty, "通过一体化在线政务服务平台对政务服务事项提供不见面办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_7f9882335c0b_12 (e : Evidence) :
    (review check_7f9882335c0b_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7f9882335c0b_12.exception = .yes) ∧
    (review check_7f9882335c0b_12 e = ordinary check_7f9882335c0b_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7f9882335c0b_12.exception = .no ∧ e.happened check_7f9882335c0b_12.action = .yes) :=
  ⟨exception_iff check_7f9882335c0b_12 e, main_iff check_7f9882335c0b_12 e⟩
example : tests check_7f9882335c0b_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十三条（节选）　经公证的民事法律行为、有法律意义的事实和文书，应当作为认定事实的根据，但有相反证据足以推翻该项公证的除外。
义务事项明示除外核对
-/
def check_0b7b3c3720a4_23 : Rule :=
  ⟨"经公证的民事法律行为、有法律意义的事实和文书，", .duty, "作为认定事实的根据", "有相反证据足以推翻该项公证的"⟩
theorem rule_0b7b3c3720a4_23 (e : Evidence) :
    (review check_0b7b3c3720a4_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0b7b3c3720a4_23.exception = .yes) ∧
    (review check_0b7b3c3720a4_23 e = ordinary check_0b7b3c3720a4_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0b7b3c3720a4_23.exception = .no ∧ e.happened check_0b7b3c3720a4_23.action = .yes) :=
  ⟨exception_iff check_0b7b3c3720a4_23 e, main_iff check_0b7b3c3720a4_23 e⟩
example : tests check_0b7b3c3720a4_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十六条（节选）　直接从地下取用水资源的单位和个人应当依法取得取水许可，但是法律、行政法规规定不需要办理取水许可的情形除外。
义务事项明示除外核对
-/
def check_3aa230e66e8c_16 : Rule :=
  ⟨"直接从地下取用水资源的单位和个人", .duty, "依法取得取水许可", "法律、行政法规规定不需要办理取水许可的情形"⟩
theorem rule_3aa230e66e8c_16 (e : Evidence) :
    (review check_3aa230e66e8c_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3aa230e66e8c_16.exception = .yes) ∧
    (review check_3aa230e66e8c_16 e = ordinary check_3aa230e66e8c_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3aa230e66e8c_16.exception = .no ∧ e.happened check_3aa230e66e8c_16.action = .yes) :=
  ⟨exception_iff check_3aa230e66e8c_16 e, main_iff check_3aa230e66e8c_16 e⟩
example : tests check_3aa230e66e8c_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十三条（节选）　地方志工作机构和承编单位可以对有关资料进行查阅、摘抄、复制，但涉及国家秘密、商业秘密和个人隐私以及不符合档案开放条件的除外。
可选事项明示除外核对
-/
def check_d1b8ff1eb0d5_13 : Rule :=
  ⟨"地方志工作机构和承编单位", .option, "对有关资料进行查阅、摘抄、复制", "涉及国家秘密、商业秘密和个人隐私以及不符合档案开放条件的"⟩
theorem rule_d1b8ff1eb0d5_13 (e : Evidence) :
    (review check_d1b8ff1eb0d5_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d1b8ff1eb0d5_13.exception = .yes) ∧
    (review check_d1b8ff1eb0d5_13 e = ordinary check_d1b8ff1eb0d5_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d1b8ff1eb0d5_13.exception = .no ∧ e.happened check_d1b8ff1eb0d5_13.action = .yes) :=
  ⟨exception_iff check_d1b8ff1eb0d5_13 e, main_iff check_d1b8ff1eb0d5_13 e⟩
example : tests check_d1b8ff1eb0d5_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十五条（节选）　禁止在设市城市和县城的建成区内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_1761c1f1f33c_35 : Rule :=
  ⟨"", .ban, "在设市城市和县城的建成区内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_1761c1f1f33c_35 (e : Evidence) :
    (review check_1761c1f1f33c_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1761c1f1f33c_35.exception = .yes) ∧
    (review check_1761c1f1f33c_35 e = ordinary check_1761c1f1f33c_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1761c1f1f33c_35.exception = .no ∧ e.happened check_1761c1f1f33c_35.action = .yes) :=
  ⟨exception_iff check_1761c1f1f33c_35 e, main_iff check_1761c1f1f33c_35 e⟩
example : tests check_1761c1f1f33c_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十八条（节选）　除丧事活动场所外，禁止在公共场所举办丧事活动。
禁止事项明示除外核对
-/
def check_13b1277af2ef_38 : Rule :=
  ⟨"", .ban, "在公共场所举办丧事活动", "丧事活动场所"⟩
theorem rule_13b1277af2ef_38 (e : Evidence) :
    (review check_13b1277af2ef_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_13b1277af2ef_38.exception = .yes) ∧
    (review check_13b1277af2ef_38 e = ordinary check_13b1277af2ef_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_13b1277af2ef_38.exception = .no ∧ e.happened check_13b1277af2ef_38.action = .yes) :=
  ⟨exception_iff check_13b1277af2ef_38 e, main_iff check_13b1277af2ef_38 e⟩
example : tests check_13b1277af2ef_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第四十条（节选）　禁止销售棺材等土葬用品，但向境外、省外土葬区和省内有土葬习俗的少数民族居民销售土葬用品的除外。
禁止事项明示除外核对
-/
def check_13b1277af2ef_40 : Rule :=
  ⟨"", .ban, "销售棺材等土葬用品", "向境外、省外土葬区和省内有土葬习俗的少数民族居民销售土葬用品的"⟩
theorem rule_13b1277af2ef_40 (e : Evidence) :
    (review check_13b1277af2ef_40 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_13b1277af2ef_40.exception = .yes) ∧
    (review check_13b1277af2ef_40 e = ordinary check_13b1277af2ef_40.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_13b1277af2ef_40.exception = .no ∧ e.happened check_13b1277af2ef_40.action = .yes) :=
  ⟨exception_iff check_13b1277af2ef_40 e, main_iff check_13b1277af2ef_40 e⟩
example : tests check_13b1277af2ef_40 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十八条（节选）　生态公益林内原有的坟墓应当限期迁出或者就地深埋，但受国家保护的除外。
义务事项明示除外核对
-/
def check_d0f5e6a79d4f_18 : Rule :=
  ⟨"生态公益林内原有的坟墓", .duty, "限期迁出或者就地深埋", "受国家保护的"⟩
theorem rule_d0f5e6a79d4f_18 (e : Evidence) :
    (review check_d0f5e6a79d4f_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d0f5e6a79d4f_18.exception = .yes) ∧
    (review check_d0f5e6a79d4f_18 e = ordinary check_d0f5e6a79d4f_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d0f5e6a79d4f_18.exception = .no ∧ e.happened check_d0f5e6a79d4f_18.action = .yes) :=
  ⟨exception_iff check_d0f5e6a79d4f_18 e, main_iff check_d0f5e6a79d4f_18 e⟩
example : tests check_d0f5e6a79d4f_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十一条（节选）　除涉及国家秘密的以外，地方统计调查项目及其统计调查制度，应当及时向社会公布。
义务事项明示除外核对
-/
def check_b2af5621c42d_11 : Rule :=
  ⟨"地方统计调查项目及其统计调查制度，", .duty, "及时向社会公布", "涉及国家秘密的"⟩
theorem rule_b2af5621c42d_11 (e : Evidence) :
    (review check_b2af5621c42d_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b2af5621c42d_11.exception = .yes) ∧
    (review check_b2af5621c42d_11 e = ordinary check_b2af5621c42d_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b2af5621c42d_11.exception = .no ∧ e.happened check_b2af5621c42d_11.action = .yes) :=
  ⟨exception_iff check_b2af5621c42d_11 e, main_iff check_b2af5621c42d_11 e⟩
example : tests check_b2af5621c42d_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十五条（节选）　除国家和省人民政府另有规定外，禁止在开发区和工业集中区外新建、扩建化工类项目。
禁止事项明示除外核对
-/
def check_0da37261e464_15 : Rule :=
  ⟨"", .ban, "在开发区和工业集中区外新建、扩建化工类项目", "国家和省人民政府另有规定"⟩
theorem rule_0da37261e464_15 (e : Evidence) :
    (review check_0da37261e464_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0da37261e464_15.exception = .yes) ∧
    (review check_0da37261e464_15 e = ordinary check_0da37261e464_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0da37261e464_15.exception = .no ∧ e.happened check_0da37261e464_15.action = .yes) :=
  ⟨exception_iff check_0da37261e464_15 e, main_iff check_0da37261e464_15 e⟩
example : tests check_0da37261e464_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十四条（节选）　具备岸电使用条件的船舶靠港，应当按照国家有关规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_f7c43b52ef60_34 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港，", .duty, "按照国家有关规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_f7c43b52ef60_34 (e : Evidence) :
    (review check_f7c43b52ef60_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f7c43b52ef60_34.exception = .yes) ∧
    (review check_f7c43b52ef60_34 e = ordinary check_f7c43b52ef60_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f7c43b52ef60_34.exception = .no ∧ e.happened check_f7c43b52ef60_34.action = .yes) :=
  ⟨exception_iff check_f7c43b52ef60_34 e, main_iff check_f7c43b52ef60_34 e⟩
example : tests check_f7c43b52ef60_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十五条（节选）　除经批准运载不可解体物品的超限运输车辆外，其他超限运输车辆不得上高速公路行驶。
禁止事项明示除外核对
-/
def check_c88e4faede7c_25 : Rule :=
  ⟨"其他超限运输车辆", .ban, "上高速公路行驶", "经批准运载不可解体物品的超限运输车辆"⟩
theorem rule_c88e4faede7c_25 (e : Evidence) :
    (review check_c88e4faede7c_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c88e4faede7c_25.exception = .yes) ∧
    (review check_c88e4faede7c_25 e = ordinary check_c88e4faede7c_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c88e4faede7c_25.exception = .no ∧ e.happened check_c88e4faede7c_25.action = .yes) :=
  ⟨exception_iff check_c88e4faede7c_25 e, main_iff check_c88e4faede7c_25 e⟩
example : tests check_c88e4faede7c_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十六条（节选）　除道口关闭或者收费设备故障等情况外，不得变更车道。
禁止事项明示除外核对
-/
def check_c88e4faede7c_36 : Rule :=
  ⟨"", .ban, "变更车道", "道口关闭或者收费设备故障等情况"⟩
theorem rule_c88e4faede7c_36 (e : Evidence) :
    (review check_c88e4faede7c_36 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c88e4faede7c_36.exception = .yes) ∧
    (review check_c88e4faede7c_36 e = ordinary check_c88e4faede7c_36.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c88e4faede7c_36.exception = .no ∧ e.happened check_c88e4faede7c_36.action = .yes) :=
  ⟨exception_iff check_c88e4faede7c_36 e, main_iff check_c88e4faede7c_36 e⟩
example : tests check_c88e4faede7c_36 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
