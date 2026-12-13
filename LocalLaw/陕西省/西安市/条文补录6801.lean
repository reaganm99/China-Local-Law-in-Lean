import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第六条（节选）　水行政主管部门负责本行政区域内地下水的统一管理和监督工作，
分工和明示地域核对
-/
def check_c565a1d273ee_6 : Rule :=
  ⟨"水行政主管部门", "", .responsible, (some "本行政区域内"), "地下水的统一管理和监督工作"⟩
theorem rule_c565a1d273ee_6 (e : Evidence) :
    review check_c565a1d273ee_6 e = .matched ↔ confirmed check_c565a1d273ee_6 e :=
  matched_iff check_c565a1d273ee_6 e
example : tests check_c565a1d273ee_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十一条（节选）　水行政主管部门负责编制本行政区域地下水保护与利用规划，
分工和事项分别核对
-/
def check_c565a1d273ee_11 : Rule :=
  ⟨"水行政主管部门", "", .responsible, none, "编制本行政区域地下水保护与利用规划"⟩
theorem rule_c565a1d273ee_11 (e : Evidence) :
    review check_c565a1d273ee_11 e = .matched ↔ confirmed check_c565a1d273ee_11 e :=
  matched_iff check_c565a1d273ee_11 e
example : tests check_c565a1d273ee_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十条（节选）　市水行政主管部门负责组织编制本市城市污水处理和再生水利用规划，
分工和事项分别核对
-/
def check_c71cad8116bb_10 : Rule :=
  ⟨"市水行政主管部门", "", .responsible, none, "组织编制本市城市污水处理和再生水利用规划"⟩
theorem rule_c71cad8116bb_10 (e : Evidence) :
    review check_c71cad8116bb_10 e = .matched ↔ confirmed check_c71cad8116bb_10 e :=
  matched_iff check_c71cad8116bb_10 e
example : tests check_c71cad8116bb_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第十八条（节选）　水行政管理部门负责水资源及河道、湖泊、水库的管理和水土保持工作，
分工和事项分别核对
-/
def check_db0e6432d667_18 : Rule :=
  ⟨"水行政管理部门", "", .responsible, none, "水资源及河道、湖泊、水库的管理和水土保持工作"⟩
theorem rule_db0e6432d667_18 (e : Evidence) :
    review check_db0e6432d667_18 e = .matched ↔ confirmed check_db0e6432d667_18 e :=
  matched_iff check_db0e6432d667_18 e
example : tests check_db0e6432d667_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十条（节选）　卫生行政管理部门负责监督检查生活饮用水卫生标准的执行情况，
分工和事项分别核对
-/
def check_db0e6432d667_20 : Rule :=
  ⟨"卫生行政管理部门", "", .responsible, none, "监督检查生活饮用水卫生标准的执行情况"⟩
theorem rule_db0e6432d667_20 (e : Evidence) :
    review check_db0e6432d667_20 e = .matched ↔ confirmed check_db0e6432d667_20 e :=
  matched_iff check_db0e6432d667_20 e
example : tests check_db0e6432d667_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第六条（节选）　市生态环境主管部门负责组织实施本条例。
分工和事项分别核对
-/
def check_725e4391ea74_6 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, none, "组织实施本条例"⟩
theorem rule_725e4391ea74_6 (e : Evidence) :
    review check_725e4391ea74_6 e = .matched ↔ confirmed check_725e4391ea74_6 e :=
  matched_iff check_725e4391ea74_6 e
example : tests check_725e4391ea74_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十九条（节选）　城市管理综合执法主管部门负责城市绿化工程、绿地养护和城市道路清扫保洁，
分工和事项分别核对
-/
def check_725e4391ea74_29 : Rule :=
  ⟨"城市管理综合执法主管部门", "", .responsible, none, "城市绿化工程、绿地养护和城市道路清扫保洁"⟩
theorem rule_725e4391ea74_29 (e : Evidence) :
    review check_725e4391ea74_29 e = .matched ↔ confirmed check_725e4391ea74_29 e :=
  matched_iff check_725e4391ea74_29 e
example : tests check_725e4391ea74_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五条（节选）　区县人民政府具体负责本行政区域内机动车停车工作，
分工和明示地域核对
-/
def check_e298ba20766e_5 : Rule :=
  ⟨"区县人民政府", "具体", .responsible, (some "本行政区域内"), "机动车停车工作"⟩
theorem rule_e298ba20766e_5 (e : Evidence) :
    review check_e298ba20766e_5 e = .matched ↔ confirmed check_e298ba20766e_5 e :=
  matched_iff check_e298ba20766e_5 e
example : tests check_e298ba20766e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十二条（节选）　建设单位负责选聘物业服务企业实行前期物业管理，
分工和事项分别核对
-/
def check_299bd6a0a564_42 : Rule :=
  ⟨"建设单位", "", .responsible, none, "选聘物业服务企业实行前期物业管理"⟩
theorem rule_299bd6a0a564_42 (e : Evidence) :
    review check_299bd6a0a564_42 e = .matched ↔ confirmed check_299bd6a0a564_42 e :=
  matched_iff check_299bd6a0a564_42 e
example : tests check_299bd6a0a564_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五条（节选）　市秦岭生态环境保护委员会负责秦岭生态环境保护的统筹规划、综合协调和监督检查，
分工和事项分别核对
-/
def check_d3c2dd0ec7f5_5 : Rule :=
  ⟨"市秦岭生态环境保护委员会", "", .responsible, none, "秦岭生态环境保护的统筹规划、综合协调和监督检查"⟩
theorem rule_d3c2dd0ec7f5_5 (e : Evidence) :
    review check_d3c2dd0ec7f5_5 e = .matched ↔ confirmed check_d3c2dd0ec7f5_5 e :=
  matched_iff check_d3c2dd0ec7f5_5 e
example : tests check_d3c2dd0ec7f5_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
