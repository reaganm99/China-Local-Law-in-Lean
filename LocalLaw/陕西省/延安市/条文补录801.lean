import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第五条（节选）　市、县（市、区）水行政主管部门负责本行政区域内农村供水工程规划建设、供水行业管理与监督等工作。
直接负责事项
-/
def check_0f646405c291_5 : Rule := ⟨.direct, "市、县（市、区）水行政主管部门", "本行政区域内农村供水工程规划建设、供水行业管理与监督等工作"⟩
theorem rule_0f646405c291_5 (x : Record) :
    assess check_0f646405c291_5 x = .missing ↔
      x.inScope check_0f646405c291_5.office check_0f646405c291_5.matter = .yes ∧
      allocation check_0f646405c291_5 x = .yes ∧ x.performed check_0f646405c291_5.office check_0f646405c291_5.matter = .no :=
  missing_iff _ _
example : tests check_0f646405c291_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第四条（节选）　市、县（市、区）人民政府有关部门在各自职责范围内做好农村集体聚餐食品安全监督管理工作。
职责分工事项
-/
def check_0cfe4cb3aca7_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好农村集体聚餐食品安全监督管理工作"⟩
theorem rule_0cfe4cb3aca7_4 (x : Record) :
    assess check_0cfe4cb3aca7_4 x = .missing ↔
      x.inScope check_0cfe4cb3aca7_4.office check_0cfe4cb3aca7_4.matter = .yes ∧
      allocation check_0cfe4cb3aca7_4 x = .yes ∧ x.performed check_0cfe4cb3aca7_4.office check_0cfe4cb3aca7_4.matter = .no :=
  missing_iff _ _
example : tests check_0cfe4cb3aca7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四条（节选）　公安、民政、财政、自然资源、生态环境、住建、交通、水务、商务、卫健、人民防空、市场监管、文物等相关部门按照各自职责，协同做好城市市容市貌管理工作。
职责分工事项
-/
def check_acb4bdf41d93_4 : Rule := ⟨.allocated, "公安、民政、财政、自然资源、生态环境、住建、交通、水务、商务、卫健、人民防空、市场监管、文物等相关部门", "协同做好城市市容市貌管理工作"⟩
theorem rule_acb4bdf41d93_4 (x : Record) :
    assess check_acb4bdf41d93_4 x = .missing ↔
      x.inScope check_acb4bdf41d93_4.office check_acb4bdf41d93_4.matter = .yes ∧
      allocation check_acb4bdf41d93_4 x = .yes ∧ x.performed check_acb4bdf41d93_4.office check_acb4bdf41d93_4.matter = .no :=
  missing_iff _ _
example : tests check_acb4bdf41d93_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第五条（节选）　市、县（市、区）人民政府文化和旅游主管部门负责本行政区域内安塞腰鼓的保护传承发展工作。
直接负责事项
-/
def check_dc808ef86621_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游主管部门", "本行政区域内安塞腰鼓的保护传承发展工作"⟩
theorem rule_dc808ef86621_5 (x : Record) :
    assess check_dc808ef86621_5 x = .missing ↔
      x.inScope check_dc808ef86621_5.office check_dc808ef86621_5.matter = .yes ∧
      allocation check_dc808ef86621_5 x = .yes ∧ x.performed check_dc808ef86621_5.office check_dc808ef86621_5.matter = .no :=
  missing_iff _ _
example : tests check_dc808ef86621_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第四条（节选）　市人民政府负责宝塔山的保护、管理和利用工作。
直接负责事项
-/
def check_f598022aefb8_4 : Rule := ⟨.direct, "市人民政府", "宝塔山的保护、管理和利用工作"⟩
theorem rule_f598022aefb8_4 (x : Record) :
    assess check_f598022aefb8_4 x = .missing ↔
      x.inScope check_f598022aefb8_4.office check_f598022aefb8_4.matter = .yes ∧
      allocation check_f598022aefb8_4 x = .yes ∧ x.performed check_f598022aefb8_4.office check_f598022aefb8_4.matter = .no :=
  missing_iff _ _
example : tests check_f598022aefb8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第五条（节选）　市人民政府负责编制宝塔山保护利用规划并组织实施。
直接负责事项
-/
def check_f598022aefb8_5 : Rule := ⟨.direct, "市人民政府", "编制宝塔山保护利用规划并组织实施"⟩
theorem rule_f598022aefb8_5 (x : Record) :
    assess check_f598022aefb8_5 x = .missing ↔
      x.inScope check_f598022aefb8_5.office check_f598022aefb8_5.matter = .yes ∧
      allocation check_f598022aefb8_5 x = .yes ∧ x.performed check_f598022aefb8_5.office check_f598022aefb8_5.matter = .no :=
  missing_iff _ _
example : tests check_f598022aefb8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十六条（节选）　县（市、区）文物主管部门负责对本行政区域内革命旧址活化利用工作实施监督、管理。
直接负责事项
-/
def check_424ec1f04578_36 : Rule := ⟨.direct, "县（市、区）文物主管部门", "对本行政区域内革命旧址活化利用工作实施监督、管理"⟩
theorem rule_424ec1f04578_36 (x : Record) :
    assess check_424ec1f04578_36 x = .missing ↔
      x.inScope check_424ec1f04578_36.office check_424ec1f04578_36.matter = .yes ∧
      allocation check_424ec1f04578_36 x = .yes ∧ x.performed check_424ec1f04578_36.office check_424ec1f04578_36.matter = .no :=
  missing_iff _ _
example : tests check_424ec1f04578_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第五条（节选）　市、县（区）水行政主管部门负责水资源配置、河道管理（河道汽车清洗）、水土保持等工作。
直接负责事项
-/
def check_58458c5574c3_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "水资源配置、河道管理（河道汽车清洗）、水土保持等工作"⟩
theorem rule_58458c5574c3_5 (x : Record) :
    assess check_58458c5574c3_5 x = .missing ↔
      x.inScope check_58458c5574c3_5.office check_58458c5574c3_5.matter = .yes ∧
      allocation check_58458c5574c3_5 x = .yes ∧ x.performed check_58458c5574c3_5.office check_58458c5574c3_5.matter = .no :=
  missing_iff _ _
example : tests check_58458c5574c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十五条（节选）　公安、市场监督管理、城市管理等部门应当按照各自职责处理因宠物饲养、经营活动引发的不文明行为。
职责分工事项
-/
def check_ba56def81081_35 : Rule := ⟨.allocated, "公安、市场监督管理、城市管理等部门", "处理因宠物饲养、经营活动引发的不文明行为"⟩
theorem rule_ba56def81081_35 (x : Record) :
    assess check_ba56def81081_35 x = .missing ↔
      x.inScope check_ba56def81081_35.office check_ba56def81081_35.matter = .yes ∧
      allocation check_ba56def81081_35 x = .yes ∧ x.performed check_ba56def81081_35.office check_ba56def81081_35.matter = .no :=
  missing_iff _ _
example : tests check_ba56def81081_35 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第五条（节选）　市、县（市、区）发展改革、财政、审计、水务、生态环境、自然资源、城市管理、林业、交通运输、行政审批、气象等部门按照各自职责共同做好海绵城市建设相关工作。
职责分工事项
-/
def check_4c81fa3ef5d0_5 : Rule := ⟨.allocated, "市、县（市、区）发展改革、财政、审计、水务、生态环境、自然资源、城市管理、林业、交通运输、行政审批、气象等部门", "共同做好海绵城市建设相关工作"⟩
theorem rule_4c81fa3ef5d0_5 (x : Record) :
    assess check_4c81fa3ef5d0_5 x = .missing ↔
      x.inScope check_4c81fa3ef5d0_5.office check_4c81fa3ef5d0_5.matter = .yes ∧
      allocation check_4c81fa3ef5d0_5 x = .yes ∧ x.performed check_4c81fa3ef5d0_5.office check_4c81fa3ef5d0_5.matter = .no :=
  missing_iff _ _
example : tests check_4c81fa3ef5d0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第五条（节选）　市、县（市、区）苹果产业主管部门负责本行政区域内苹果产业高质量发展的统筹协调、指导服务、监督管理等工作。
直接负责事项
-/
def check_3cef652fa6bf_5 : Rule := ⟨.direct, "市、县（市、区）苹果产业主管部门", "本行政区域内苹果产业高质量发展的统筹协调、指导服务、监督管理等工作"⟩
theorem rule_3cef652fa6bf_5 (x : Record) :
    assess check_3cef652fa6bf_5 x = .missing ↔
      x.inScope check_3cef652fa6bf_5.office check_3cef652fa6bf_5.matter = .yes ∧
      allocation check_3cef652fa6bf_5 x = .yes ∧ x.performed check_3cef652fa6bf_5.office check_3cef652fa6bf_5.matter = .no :=
  missing_iff _ _
example : tests check_3cef652fa6bf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第五条（节选）　市、县（市、区）行政审批服务部门负责组织实施本规定。
直接负责事项
-/
def check_46148f3ee559_5 : Rule := ⟨.direct, "市、县（市、区）行政审批服务部门", "组织实施本规定"⟩
theorem rule_46148f3ee559_5 (x : Record) :
    assess check_46148f3ee559_5 x = .missing ↔
      x.inScope check_46148f3ee559_5.office check_46148f3ee559_5.matter = .yes ∧
      allocation check_46148f3ee559_5 x = .yes ∧ x.performed check_46148f3ee559_5.office check_46148f3ee559_5.matter = .no :=
  missing_iff _ _
example : tests check_46148f3ee559_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第五条（节选）　市、县（市、区）文化和旅游主管部门负责本行政区域内陕北民歌保护传承发展工作。
直接负责事项
-/
def check_b33a8b7e0bf3_5 : Rule := ⟨.direct, "市、县（市、区）文化和旅游主管部门", "本行政区域内陕北民歌保护传承发展工作"⟩
theorem rule_b33a8b7e0bf3_5 (x : Record) :
    assess check_b33a8b7e0bf3_5 x = .missing ↔
      x.inScope check_b33a8b7e0bf3_5.office check_b33a8b7e0bf3_5.matter = .yes ∧
      allocation check_b33a8b7e0bf3_5 x = .yes ∧ x.performed check_b33a8b7e0bf3_5.office check_b33a8b7e0bf3_5.matter = .no :=
  missing_iff _ _
example : tests check_b33a8b7e0bf3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产保护工作。
直接负责事项
-/
def check_1a8d9de1585a_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产保护工作"⟩
theorem rule_1a8d9de1585a_6 (x : Record) :
    assess check_1a8d9de1585a_6 x = .missing ↔
      x.inScope check_1a8d9de1585a_6.office check_1a8d9de1585a_6.matter = .yes ∧
      allocation check_1a8d9de1585a_6 x = .yes ∧ x.performed check_1a8d9de1585a_6.office check_1a8d9de1585a_6.matter = .no :=
  missing_iff _ _
example : tests check_1a8d9de1585a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第四条（节选）　市人民政府文物主管部门负责魏长城保护工作的统筹协调和监督管理、指导。
直接负责事项
-/
def check_e7cd2e14b1ae_4 : Rule := ⟨.direct, "市人民政府文物主管部门", "魏长城保护工作的统筹协调和监督管理、指导"⟩
theorem rule_e7cd2e14b1ae_4 (x : Record) :
    assess check_e7cd2e14b1ae_4 x = .missing ↔
      x.inScope check_e7cd2e14b1ae_4.office check_e7cd2e14b1ae_4.matter = .yes ∧
      allocation check_e7cd2e14b1ae_4 x = .yes ∧ x.performed check_e7cd2e14b1ae_4.office check_e7cd2e14b1ae_4.matter = .no :=
  missing_iff _ _
example : tests check_e7cd2e14b1ae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
