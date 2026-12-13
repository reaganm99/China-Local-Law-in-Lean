import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十七条（节选）　推广农业技术应当根据自愿的原则，任何单位和个人不得强迫农业劳动者和农业生产经营组织应用农业技术。
义务和禁令分句分别核对
-/
def check_d819d76c342a_27 : Rule :=
  ⟨⟨"推广农业技术", .duty, "根据自愿的原则"⟩, ⟨"任何单位和个人", .ban, "强迫农业劳动者和农业生产经营组织应用农业技术"⟩⟩
theorem rule_d819d76c342a_27 (a b : Evidence) :
    verified check_d819d76c342a_27.first a (review check_d819d76c342a_27 a b).1 ∧
    verified check_d819d76c342a_27.second b (review check_d819d76c342a_27 a b).2 :=
  verified_pair check_d819d76c342a_27 a b
example : tests check_d819d76c342a_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第七条（节选）　新建建筑建设单位应当在建筑工程项目报建审批前向供热主管部门提出供热负荷配套申请，供热主管部门应当根据供热专项规划确定供热方案。
义务和义务分句分别核对
-/
def check_8f69590cdc44_7 : Rule :=
  ⟨⟨"新建建筑建设单位", .duty, "在建筑工程项目报建审批前向供热主管部门提出供热负荷配套申请"⟩, ⟨"供热主管部门", .duty, "根据供热专项规划确定供热方案"⟩⟩
theorem rule_8f69590cdc44_7 (a b : Evidence) :
    verified check_8f69590cdc44_7.first a (review check_8f69590cdc44_7 a b).1 ∧
    verified check_8f69590cdc44_7.second b (review check_8f69590cdc44_7 a b).2 :=
  verified_pair check_8f69590cdc44_7 a b
example : tests check_8f69590cdc44_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第九条（节选）　遗体的运送业务应当由民政部门的殡仪服务机构承办，禁止其他单位和个人经营遗体运送业务。
义务和禁令分句分别核对
-/
def check_4c6156388635_9 : Rule :=
  ⟨⟨"遗体的运送业务", .duty, "由民政部门的殡仪服务机构承办"⟩, ⟨"", .ban, "其他单位和个人经营遗体运送业务"⟩⟩
theorem rule_4c6156388635_9 (a b : Evidence) :
    verified check_4c6156388635_9.first a (review check_4c6156388635_9 a b).1 ∧
    verified check_4c6156388635_9.second b (review check_4c6156388635_9 a b).2 :=
  verified_pair check_4c6156388635_9 a b
example : tests check_4c6156388635_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
