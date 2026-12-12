import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第九条（节选）　市、县（区）人民政府应当按照国家有关规定，结合本地区实际情况，合理确定首期住宅专项维修资金的交存标准，公布执行并适时调整。
层级履行核对
-/
def check_28d1f0f418bf_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照国家有关规定，结合本地区实际情况，合理确定首期住宅专项维修资金的交存标准，公布执行并适时调整"⟩
theorem rule_28d1f0f418bf_9 (e : Evidence) :
    review check_28d1f0f418bf_9 e = .differentLevel ↔
    (e check_28d1f0f418bf_9).area = .yes ∧ ∃ k, (e check_28d1f0f418bf_9).category = some k ∧
      k ∉ check_28d1f0f418bf_9.named := other_level_iff check_28d1f0f418bf_9 e
example : tests check_28d1f0f418bf_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第二十三条（节选）　市、县（区）人民政府应当在本办法实施后，制定相关配套办法和实施细则。
层级履行核对
-/
def check_853157b2be41_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在本办法实施后，制定相关配套办法和实施细则"⟩
theorem rule_853157b2be41_23 (e : Evidence) :
    review check_853157b2be41_23 e = .differentLevel ↔
    (e check_853157b2be41_23).area = .yes ∧ ∃ k, (e check_853157b2be41_23).category = some k ∧
      k ∉ check_853157b2be41_23.named := other_level_iff check_853157b2be41_23 e
example : tests check_853157b2be41_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四条（节选）　市、县（区）人民政府应当把城市绿化建设作为城市基础设施和生态环境建设的重要组成部分，列入国民经济和社会发展计划，建立目标责任制，加强组织实施。
层级履行核对
-/
def check_6b9dbf899700_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "把城市绿化建设作为城市基础设施和生态环境建设的重要组成部分，列入国民经济和社会发展计划，建立目标责任制，加强组织实施"⟩
theorem rule_6b9dbf899700_4 (e : Evidence) :
    review check_6b9dbf899700_4 e = .differentLevel ↔
    (e check_6b9dbf899700_4).area = .yes ∧ ∃ k, (e check_6b9dbf899700_4).category = some k ∧
      k ∉ check_6b9dbf899700_4.named := other_level_iff check_6b9dbf899700_4 e
example : tests check_6b9dbf899700_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第七条（节选）　市、县（区）人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息。
层级职责核对
-/
def check_e7df511470a1_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息"⟩
theorem rule_e7df511470a1_7 (e : Evidence) :
    review check_e7df511470a1_7 e = .differentLevel ↔
    (e check_e7df511470a1_7).area = .yes ∧ ∃ k, (e check_e7df511470a1_7).category = some k ∧
      k ∉ check_e7df511470a1_7.named := other_level_iff check_e7df511470a1_7 e
example : tests check_e7df511470a1_7 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十四条（节选）　市、县（区）人民政府可以制定具体的奖励和补贴政策，推广供应和使用优质煤炭、洁净型煤和节能环保型炉灶，限期淘汰不符合规定的燃煤锅炉。
层级权限核对
-/
def check_e7df511470a1_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "制定具体的奖励和补贴政策，推广供应和使用优质煤炭、洁净型煤和节能环保型炉灶，限期淘汰不符合规定的燃煤锅炉"⟩
theorem rule_e7df511470a1_14 (e : Evidence) :
    review check_e7df511470a1_14 e = .differentLevel ↔
    (e check_e7df511470a1_14).area = .yes ∧ ∃ k, (e check_e7df511470a1_14).category = some k ∧
      k ∉ check_e7df511470a1_14.named := other_level_iff check_e7df511470a1_14 e
example : tests check_e7df511470a1_14 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第五条（节选）　市、县（区）人民政府农业农村主管部门负责本行政区域内的富硒农业发展具体工作，并协调有关部门做好富硒农业发展相关工作。
层级职责核对
-/
def check_ae9c86965c4f_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "农业农村主管部门"), false, .assignment, "本行政区域内的富硒农业发展具体工作，并协调有关部门做好富硒农业发展相关工作"⟩
theorem rule_ae9c86965c4f_5 (e : Evidence) :
    review check_ae9c86965c4f_5 e = .differentLevel ↔
    (e check_ae9c86965c4f_5).area = .yes ∧ ∃ k, (e check_ae9c86965c4f_5).category = some k ∧
      k ∉ check_ae9c86965c4f_5.named := other_level_iff check_ae9c86965c4f_5 e
example : tests check_ae9c86965c4f_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当根据国土空间规划，结合功能定位，在乡镇国土空间总体规划和村庄规划中科学布局富硒农业用地，创新土地管理和供应方式，保障富硒农业生产、加工、附属设施和配套设施用地需求。
层级履行核对
-/
def check_ae9c86965c4f_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据国土空间规划，结合功能定位，在乡镇国土空间总体规划和村庄规划中科学布局富硒农业用地，创新土地管理和供应方式，保障富硒农业生产、加工、附属设施和配套设施用地需求"⟩
theorem rule_ae9c86965c4f_15 (e : Evidence) :
    review check_ae9c86965c4f_15 e = .differentLevel ↔
    (e check_ae9c86965c4f_15).area = .yes ∧ ∃ k, (e check_ae9c86965c4f_15).category = some k ∧
      k ∉ check_ae9c86965c4f_15.named := other_level_iff check_ae9c86965c4f_15 e
example : tests check_ae9c86965c4f_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当引进相关高层次人才，培育实用技能型人才，加强农业相关专业人才和实用人才队伍建设，为富硒农业发展提供人才支撑。
层级履行核对
-/
def check_ae9c86965c4f_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "引进相关高层次人才，培育实用技能型人才，加强农业相关专业人才和实用人才队伍建设，为富硒农业发展提供人才支撑"⟩
theorem rule_ae9c86965c4f_18 (e : Evidence) :
    review check_ae9c86965c4f_18 e = .differentLevel ↔
    (e check_ae9c86965c4f_18).area = .yes ∧ ∃ k, (e check_ae9c86965c4f_18).category = some k ∧
      k ∉ check_ae9c86965c4f_18.named := other_level_iff check_ae9c86965c4f_18 e
example : tests check_ae9c86965c4f_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十六条（节选）　市、县（区）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_206f65518703_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_206f65518703_16 (e : Evidence) :
    review check_206f65518703_16 e = .differentLevel ↔
    (e check_206f65518703_16).area = .yes ∧ ∃ k, (e check_206f65518703_16).category = some k ∧
      k ∉ check_206f65518703_16.named := other_level_iff check_206f65518703_16 e
example : tests check_206f65518703_16 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第八条（节选）　市、县（区）人民政府应当表彰和奖励在红色文化资源保护传承工作中做出突出贡献的单位和个人。
层级履行核对
-/
def check_c71f2b232db9_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "表彰和奖励在红色文化资源保护传承工作中做出突出贡献的单位和个人"⟩
theorem rule_c71f2b232db9_8 (e : Evidence) :
    review check_c71f2b232db9_8 e = .differentLevel ↔
    (e check_c71f2b232db9_8).area = .yes ∧ ∃ k, (e check_c71f2b232db9_8).category = some k ∧
      k ∉ check_c71f2b232db9_8.named := other_level_iff check_c71f2b232db9_8 e
example : tests check_c71f2b232db9_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第五条（节选）　市、县（区）人民政府及其有关部门应当利用电视、广播、报刊及新媒体等形式，加强野外用火防火宣传，普及野外用火防火安全常识，在防火区设置防火警示标志，提高公民防火意识。
层级履行核对
-/
def check_f817f495db3f_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "利用电视、广播、报刊及新媒体等形式，加强野外用火防火宣传，普及野外用火防火安全常识，在防火区设置防火警示标志，提高公民防火意识"⟩
theorem rule_f817f495db3f_5 (e : Evidence) :
    review check_f817f495db3f_5 e = .differentLevel ↔
    (e check_f817f495db3f_5).area = .yes ∧ ∃ k, (e check_f817f495db3f_5).category = some k ∧
      k ∉ check_f817f495db3f_5.named := other_level_iff check_f817f495db3f_5 e
example : tests check_f817f495db3f_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十六条（节选）　市、县（区）人民政府文化和旅游主管部门应当支持、指导非物质文化遗产代表性项目保护单位和代表性传承人，将涉及知识产权的传统技艺、传统美术、艺术表现形式等依法申请专利、注册商标、登记著作权、申报地理标志。
层级履行核对
-/
def check_3fc70492ab2d_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化和旅游主管部门"), false, .duty, "支持、指导非物质文化遗产代表性项目保护单位和代表性传承人，将涉及知识产权的传统技艺、传统美术、艺术表现形式等依法申请专利、注册商标、登记著作权、申报地理标志"⟩
theorem rule_3fc70492ab2d_16 (e : Evidence) :
    review check_3fc70492ab2d_16 e = .differentLevel ↔
    (e check_3fc70492ab2d_16).area = .yes ∧ ∃ k, (e check_3fc70492ab2d_16).category = some k ∧
      k ∉ check_3fc70492ab2d_16.named := other_level_iff check_3fc70492ab2d_16 e
example : tests check_3fc70492ab2d_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
