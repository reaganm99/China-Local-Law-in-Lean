import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十九条（节选）　三苏遗址遗迹保护管理机构应当加强对三苏遗址遗迹的知识产权保护，
加强工作
-/
def check_75ab04cb9e41_29 : Rule := ⟨"三苏遗址遗迹保护管理机构", .strengthen, "对三苏遗址遗迹的知识产权保护"⟩
theorem rule_75ab04cb9e41_29 (e : Evidence) :
    review check_75ab04cb9e41_29 e = .missing ↔ gap check_75ab04cb9e41_29 e :=
  gap_iff check_75ab04cb9e41_29 e
example : tests check_75ab04cb9e41_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五条（节选）　市、县（区）人民政府应当加强本辖区优化营商环境工作的组织领导，
加强工作
-/
def check_3d593e3ad18e_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "本辖区优化营商环境工作的组织领导"⟩
theorem rule_3d593e3ad18e_5 (e : Evidence) :
    review check_3d593e3ad18e_5 e = .missing ↔ gap check_3d593e3ad18e_5 e :=
  gap_iff check_3d593e3ad18e_5 e
example : tests check_3d593e3ad18e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强政务诚信建设，
加强工作
-/
def check_3d593e3ad18e_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "政务诚信建设"⟩
theorem rule_3d593e3ad18e_23 (e : Evidence) :
    review check_3d593e3ad18e_23 e = .missing ↔ gap check_3d593e3ad18e_23 e :=
  gap_iff check_3d593e3ad18e_23 e
example : tests check_3d593e3ad18e_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第九条（节选）　地方各级人民政府以及机关、团体、企业事业单位应当加强农村人居环境治理宣传教育，
加强工作
-/
def check_e94d9ca5beb4_9 : Rule := ⟨"地方各级人民政府以及机关、团体、企业事业单位", .strengthen, "农村人居环境治理宣传教育"⟩
theorem rule_e94d9ca5beb4_9 (e : Evidence) :
    review check_e94d9ca5beb4_9 e = .missing ↔ gap check_e94d9ca5beb4_9 e :=
  gap_iff check_e94d9ca5beb4_9 e
example : tests check_e94d9ca5beb4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十八条（节选）　市、县（区）人民代表大会常务委员会和镇、乡人民代表大会应当加强对本级人民政府贯彻实施城乡规划情况的监督。
加强工作
-/
def check_adfa622165bf_48 : Rule := ⟨"市、县（区）人民代表大会常务委员会和镇、乡人民代表大会", .strengthen, "对本级人民政府贯彻实施城乡规划情况的监督"⟩
theorem rule_adfa622165bf_48 (e : Evidence) :
    review check_adfa622165bf_48 e = .missing ↔ gap check_adfa622165bf_48 e :=
  gap_iff check_adfa622165bf_48 e
example : tests check_adfa622165bf_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十六条（节选）　市、县（区）人民政府生态环境主管部门和其他负有大气污染防治监督管理职责的部门应当加强移动源、固定源等大气污染防治信息化建设，
加强工作
-/
def check_5ab7482024a3_16 : Rule := ⟨"市、县（区）人民政府生态环境主管部门和其他负有大气污染防治监督管理职责的部门", .strengthen, "移动源、固定源等大气污染防治信息化建设"⟩
theorem rule_5ab7482024a3_16 (e : Evidence) :
    review check_5ab7482024a3_16 e = .missing ↔ gap check_5ab7482024a3_16 e :=
  gap_iff check_5ab7482024a3_16 e
example : tests check_5ab7482024a3_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十八条（节选）　集贸市场责任区的责任人应当加强市场内部管理，
加强工作
-/
def check_97d3876da6a5_18 : Rule := ⟨"集贸市场责任区的责任人", .strengthen, "市场内部管理"⟩
theorem rule_97d3876da6a5_18 (e : Evidence) :
    review check_97d3876da6a5_18 e = .missing ↔ gap check_97d3876da6a5_18 e :=
  gap_iff check_97d3876da6a5_18 e
example : tests check_97d3876da6a5_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十七条（节选）　市、区县人民政府应当加强餐厨废弃物无害化处理场所规划和建设；
加强工作
-/
def check_97d3876da6a5_47 : Rule := ⟨"市、区县人民政府", .strengthen, "餐厨废弃物无害化处理场所规划和建设"⟩
theorem rule_97d3876da6a5_47 (e : Evidence) :
    review check_97d3876da6a5_47 e = .missing ↔ gap check_97d3876da6a5_47 e :=
  gap_iff check_97d3876da6a5_47 e
example : tests check_97d3876da6a5_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十九条（节选）　市、区县人民政府应当加强爱国主义教育基地、国防教育基地和革命纪念设施建设保护利用，
加强工作
-/
def check_35ace803d647_19 : Rule := ⟨"市、区县人民政府", .strengthen, "爱国主义教育基地、国防教育基地和革命纪念设施建设保护利用"⟩
theorem rule_35ace803d647_19 (e : Evidence) :
    review check_35ace803d647_19 e = .missing ↔ gap check_35ace803d647_19 e :=
  gap_iff check_35ace803d647_19 e
example : tests check_35ace803d647_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十三条（节选）　市、区县精神文明建设工作机构应当组织开展文明行为规范、礼仪的宣传工作，
组织开展活动
-/
def check_35ace803d647_23 : Rule := ⟨"市、区县精神文明建设工作机构", .organizeConduct, "文明行为规范、礼仪的宣传工作"⟩
theorem rule_35ace803d647_23 (e : Evidence) :
    review check_35ace803d647_23 e = .missing ↔ gap check_35ace803d647_23 e :=
  gap_iff check_35ace803d647_23 e
example : tests check_35ace803d647_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第四条（节选）　市、仁寿县人民政府应当加强黑龙滩水库生态环境保护工作，
加强工作
-/
def check_1b8df62c3d2f_4 : Rule := ⟨"市、仁寿县人民政府", .strengthen, "黑龙滩水库生态环境保护工作"⟩
theorem rule_1b8df62c3d2f_4 (e : Evidence) :
    review check_1b8df62c3d2f_4 e = .missing ↔ gap check_1b8df62c3d2f_4 e :=
  gap_iff check_1b8df62c3d2f_4 e
example : tests check_1b8df62c3d2f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
