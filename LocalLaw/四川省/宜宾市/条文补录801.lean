import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十四条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_6debdb6cee23_14 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_6debdb6cee23_14 (x : Record) :
    assess check_6debdb6cee23_14 x = .missing ↔
      x.inScope check_6debdb6cee23_14.office check_6debdb6cee23_14.matter = .yes ∧
      allocation check_6debdb6cee23_14 x = .yes ∧ x.performed check_6debdb6cee23_14.office check_6debdb6cee23_14.matter = .no :=
  missing_iff _ _
example : tests check_6debdb6cee23_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第五条（节选）　市、县级人民政府有关部门按照各自职责，做好农村生活环境保护管理相关工作。
职责分工事项
-/
def check_b4f1c5c264b9_5 : Rule := ⟨.allocated, "市、县级人民政府有关部门", "做好农村生活环境保护管理相关工作"⟩
theorem rule_b4f1c5c264b9_5 (x : Record) :
    assess check_b4f1c5c264b9_5 x = .missing ↔
      x.inScope check_b4f1c5c264b9_5.office check_b4f1c5c264b9_5.matter = .yes ∧
      allocation check_b4f1c5c264b9_5 x = .yes ∧ x.performed check_b4f1c5c264b9_5.office check_b4f1c5c264b9_5.matter = .no :=
  missing_iff _ _
example : tests check_b4f1c5c264b9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第五条（节选）　县级以上人民政府城乡规划主管部门负责地下管线的规划和档案信息管理工作。
直接负责事项
-/
def check_5791222809b9_5 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "地下管线的规划和档案信息管理工作"⟩
theorem rule_5791222809b9_5 (x : Record) :
    assess check_5791222809b9_5 x = .missing ↔
      x.inScope check_5791222809b9_5.office check_5791222809b9_5.matter = .yes ∧
      allocation check_5791222809b9_5 x = .yes ∧ x.performed check_5791222809b9_5.office check_5791222809b9_5.matter = .no :=
  missing_iff _ _
example : tests check_5791222809b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十二条（节选）　城建档案管理机构负责地下管线工程档案的收集、保管、运用等日常管理工作。
直接负责事项
-/
def check_5791222809b9_32 : Rule := ⟨.direct, "城建档案管理机构", "地下管线工程档案的收集、保管、运用等日常管理工作"⟩
theorem rule_5791222809b9_32 (x : Record) :
    assess check_5791222809b9_32 x = .missing ↔
      x.inScope check_5791222809b9_32.office check_5791222809b9_32.matter = .yes ∧
      allocation check_5791222809b9_32 x = .yes ∧ x.performed check_5791222809b9_32.office check_5791222809b9_32.matter = .no :=
  missing_iff _ _
example : tests check_5791222809b9_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第五条（节选）　市、县级人民政府城镇绿化建设管理主管部门负责本行政区域城镇绿化建设、保护、管理工作。
直接负责事项
-/
def check_861b96fa9ff0_5 : Rule := ⟨.direct, "市、县级人民政府城镇绿化建设管理主管部门", "本行政区域城镇绿化建设、保护、管理工作"⟩
theorem rule_861b96fa9ff0_5 (x : Record) :
    assess check_861b96fa9ff0_5 x = .missing ↔
      x.inScope check_861b96fa9ff0_5.office check_861b96fa9ff0_5.matter = .yes ∧
      allocation check_861b96fa9ff0_5 x = .yes ∧ x.performed check_861b96fa9ff0_5.office check_861b96fa9ff0_5.matter = .no :=
  missing_iff _ _
example : tests check_861b96fa9ff0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第五条（节选）　翠屏区人民政府负责李庄古镇保护的具体工作。
直接负责事项
-/
def check_d25f127fa427_5 : Rule := ⟨.direct, "翠屏区人民政府", "李庄古镇保护的具体工作"⟩
theorem rule_d25f127fa427_5 (x : Record) :
    assess check_d25f127fa427_5 x = .missing ↔
      x.inScope check_d25f127fa427_5.office check_d25f127fa427_5.matter = .yes ∧
      allocation check_d25f127fa427_5 x = .yes ∧ x.performed check_d25f127fa427_5.office check_d25f127fa427_5.matter = .no :=
  missing_iff _ _
example : tests check_d25f127fa427_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第五条（节选）　市、县级人民政府住房城乡建设主管部门负责海绵城市建设管理的综合协调、技术指导、监督管理等工作。
直接负责事项
-/
def check_bc812ecb41d5_5 : Rule := ⟨.direct, "市、县级人民政府住房城乡建设主管部门", "海绵城市建设管理的综合协调、技术指导、监督管理等工作"⟩
theorem rule_bc812ecb41d5_5 (x : Record) :
    assess check_bc812ecb41d5_5 x = .missing ↔
      x.inScope check_bc812ecb41d5_5.office check_bc812ecb41d5_5.matter = .yes ∧
      allocation check_bc812ecb41d5_5 x = .yes ∧ x.performed check_bc812ecb41d5_5.office check_bc812ecb41d5_5.matter = .no :=
  missing_iff _ _
example : tests check_bc812ecb41d5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十六条（节选）　市、县级人民政府发展改革主管部门负责组织对政府投资的建设项目初步设计的海绵城市专篇进行审查。
直接负责事项
-/
def check_bc812ecb41d5_16 : Rule := ⟨.direct, "市、县级人民政府发展改革主管部门", "组织对政府投资的建设项目初步设计的海绵城市专篇进行审查"⟩
theorem rule_bc812ecb41d5_16 (x : Record) :
    assess check_bc812ecb41d5_16 x = .missing ↔
      x.inScope check_bc812ecb41d5_16.office check_bc812ecb41d5_16.matter = .yes ∧
      allocation check_bc812ecb41d5_16 x = .yes ∧ x.performed check_bc812ecb41d5_16.office check_bc812ecb41d5_16.matter = .no :=
  missing_iff _ _
example : tests check_bc812ecb41d5_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第四条（节选）　市、县级人民政府公安机关交通管理部门负责电动自行车的登记和道路通行管理。
直接负责事项
-/
def check_9c7c73fd3ca0_4 : Rule := ⟨.direct, "市、县级人民政府公安机关交通管理部门", "电动自行车的登记和道路通行管理"⟩
theorem rule_9c7c73fd3ca0_4 (x : Record) :
    assess check_9c7c73fd3ca0_4 x = .missing ↔
      x.inScope check_9c7c73fd3ca0_4.office check_9c7c73fd3ca0_4.matter = .yes ∧
      allocation check_9c7c73fd3ca0_4 x = .yes ∧ x.performed check_9c7c73fd3ca0_4.office check_9c7c73fd3ca0_4.matter = .no :=
  missing_iff _ _
example : tests check_9c7c73fd3ca0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第六条（节选）　市、县级人民政府文化旅游主管部门负责白酒历史文化保护的综合管理和协调工作。
直接负责事项
-/
def check_bfd71880517c_6 : Rule := ⟨.direct, "市、县级人民政府文化旅游主管部门", "白酒历史文化保护的综合管理和协调工作"⟩
theorem rule_bfd71880517c_6 (x : Record) :
    assess check_bfd71880517c_6 x = .missing ↔
      x.inScope check_bfd71880517c_6.office check_bfd71880517c_6.matter = .yes ∧
      allocation check_bfd71880517c_6 x = .yes ∧ x.performed check_bfd71880517c_6.office check_bfd71880517c_6.matter = .no :=
  missing_iff _ _
example : tests check_bfd71880517c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第四条（节选）　市、县级人民政府农业农村主管部门负责茶文化保护的统筹协调工作。
直接负责事项
-/
def check_e092c89d0bea_4 : Rule := ⟨.direct, "市、县级人民政府农业农村主管部门", "茶文化保护的统筹协调工作"⟩
theorem rule_e092c89d0bea_4 (x : Record) :
    assess check_e092c89d0bea_4 x = .missing ↔
      x.inScope check_e092c89d0bea_4.office check_e092c89d0bea_4.matter = .yes ∧
      allocation check_e092c89d0bea_4 x = .yes ∧ x.performed check_e092c89d0bea_4.office check_e092c89d0bea_4.matter = .no :=
  missing_iff _ _
example : tests check_e092c89d0bea_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第十条（节选）　蜀南竹海风景名胜区管理机构负责组织蜀南竹海风景名胜区规划实施。
直接负责事项
-/
def check_f07a1a038f03_10 : Rule := ⟨.direct, "蜀南竹海风景名胜区管理机构", "组织蜀南竹海风景名胜区规划实施"⟩
theorem rule_f07a1a038f03_10 (x : Record) :
    assess check_f07a1a038f03_10 x = .missing ↔
      x.inScope check_f07a1a038f03_10.office check_f07a1a038f03_10.matter = .yes ∧
      allocation check_f07a1a038f03_10 x = .yes ∧ x.performed check_f07a1a038f03_10.office check_f07a1a038f03_10.matter = .no :=
  missing_iff _ _
example : tests check_f07a1a038f03_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第五条（节选）　乡（镇）人民政府负责本辖区内违法建设的防控以及乡、村规划区内违法建设查处工作。
直接负责事项
-/
def check_dbf9364c4ded_5 : Rule := ⟨.direct, "乡（镇）人民政府", "本辖区内违法建设的防控以及乡、村规划区内违法建设查处工作"⟩
theorem rule_dbf9364c4ded_5 (x : Record) :
    assess check_dbf9364c4ded_5 x = .missing ↔
      x.inScope check_dbf9364c4ded_5.office check_dbf9364c4ded_5.matter = .yes ∧
      allocation check_dbf9364c4ded_5 x = .yes ∧ x.performed check_dbf9364c4ded_5.office check_dbf9364c4ded_5.matter = .no :=
  missing_iff _ _
example : tests check_dbf9364c4ded_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
