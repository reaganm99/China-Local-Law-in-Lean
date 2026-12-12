import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_72594047bd5b_13 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_72594047bd5b_13 (x : Record) :
    assess check_72594047bd5b_13 x = .missing ↔
      x.inScope check_72594047bd5b_13.office check_72594047bd5b_13.matter = .yes ∧
      allocation check_72594047bd5b_13 x = .yes ∧ x.performed check_72594047bd5b_13.office check_72594047bd5b_13.matter = .no :=
  missing_iff _ _
example : tests check_72594047bd5b_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理的综合协调、指导和监督检查。
直接负责事项
-/
def check_6b618fdf92f3_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "本行政区域内农村人居环境治理的综合协调、指导和监督检查"⟩
theorem rule_6b618fdf92f3_5 (x : Record) :
    assess check_6b618fdf92f3_5 x = .missing ↔
      x.inScope check_6b618fdf92f3_5.office check_6b618fdf92f3_5.matter = .yes ∧
      allocation check_6b618fdf92f3_5 x = .yes ∧ x.performed check_6b618fdf92f3_5.office check_6b618fdf92f3_5.matter = .no :=
  missing_iff _ _
example : tests check_6b618fdf92f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第五条（节选）　住房和城乡建设主管部门负责历史建筑和历史文化街区的保护和监督管理工作。
直接负责事项
-/
def check_08d775fd3901_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "历史建筑和历史文化街区的保护和监督管理工作"⟩
theorem rule_08d775fd3901_5 (x : Record) :
    assess check_08d775fd3901_5 x = .missing ↔
      x.inScope check_08d775fd3901_5.office check_08d775fd3901_5.matter = .yes ∧
      allocation check_08d775fd3901_5 x = .yes ∧ x.performed check_08d775fd3901_5.office check_08d775fd3901_5.matter = .no :=
  missing_iff _ _
example : tests check_08d775fd3901_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十二条（节选）　县（市）人民政府住房和城乡建设主管部门负责报送本行政区域内历史建筑和历史文化街区的相关信息资料。
直接负责事项
-/
def check_08d775fd3901_22 : Rule := ⟨.direct, "县（市）人民政府住房和城乡建设主管部门", "报送本行政区域内历史建筑和历史文化街区的相关信息资料"⟩
theorem rule_08d775fd3901_22 (x : Record) :
    assess check_08d775fd3901_22 x = .missing ↔
      x.inScope check_08d775fd3901_22.office check_08d775fd3901_22.matter = .yes ∧
      allocation check_08d775fd3901_22 x = .yes ∧ x.performed check_08d775fd3901_22.office check_08d775fd3901_22.matter = .no :=
  missing_iff _ _
example : tests check_08d775fd3901_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第五条（节选）　市人民政府文物主管部门负责历史文化遗址保护的指导、协调和监督管理等工作。
直接负责事项
-/
def check_c2bddb678f07_5 : Rule := ⟨.direct, "市人民政府文物主管部门", "历史文化遗址保护的指导、协调和监督管理等工作"⟩
theorem rule_c2bddb678f07_5 (x : Record) :
    assess check_c2bddb678f07_5 x = .missing ↔
      x.inScope check_c2bddb678f07_5.office check_c2bddb678f07_5.matter = .yes ∧
      allocation check_c2bddb678f07_5 x = .yes ∧ x.performed check_c2bddb678f07_5.office check_c2bddb678f07_5.matter = .no :=
  missing_iff _ _
example : tests check_c2bddb678f07_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第五条（节选）　公安机关交通管理、城市管理、自然资源和规划、发展改革、经济和信息化、财政、市场监管、消防救援、人民防空等有关部门按照各自职责，负责停车管理有关工作。
职责分工事项
-/
def check_cf3157517ad5_5 : Rule := ⟨.allocated, "公安机关交通管理、城市管理、自然资源和规划、发展改革、经济和信息化、财政、市场监管、消防救援、人民防空等有关部门", "负责停车管理有关工作"⟩
theorem rule_cf3157517ad5_5 (x : Record) :
    assess check_cf3157517ad5_5 x = .missing ↔
      x.inScope check_cf3157517ad5_5.office check_cf3157517ad5_5.matter = .yes ∧
      allocation check_cf3157517ad5_5 x = .yes ∧ x.performed check_cf3157517ad5_5.office check_cf3157517ad5_5.matter = .no :=
  missing_iff _ _
example : tests check_cf3157517ad5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第二十七条（节选）　市场监管部门负责对机动车停车收费行为进行监督检查。
直接负责事项
-/
def check_cf3157517ad5_27 : Rule := ⟨.direct, "市场监管部门", "对机动车停车收费行为进行监督检查"⟩
theorem rule_cf3157517ad5_27 (x : Record) :
    assess check_cf3157517ad5_27 x = .missing ↔
      x.inScope check_cf3157517ad5_27.office check_cf3157517ad5_27.matter = .yes ∧
      allocation check_cf3157517ad5_27 x = .yes ∧ x.performed check_cf3157517ad5_27.office check_cf3157517ad5_27.matter = .no :=
  missing_iff _ _
example : tests check_cf3157517ad5_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、林业、卫生健康、市场监管等行政主管部门按照各自职责，共同做好市容和环境卫生管理相关工作。
职责分工事项
-/
def check_76429ab315e3_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、林业、卫生健康、市场监管等行政主管部门", "共同做好市容和环境卫生管理相关工作"⟩
theorem rule_76429ab315e3_5 (x : Record) :
    assess check_76429ab315e3_5 x = .missing ↔
      x.inScope check_76429ab315e3_5.office check_76429ab315e3_5.matter = .yes ∧
      allocation check_76429ab315e3_5 x = .yes ∧ x.performed check_76429ab315e3_5.office check_76429ab315e3_5.matter = .no :=
  missing_iff _ _
example : tests check_76429ab315e3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第五条（节选）　市、县（市、区）社区治理主管部门负责本行政区域内社区治理的统筹协调和综合指导等工作。
直接负责事项
-/
def check_e431ec3760cc_5 : Rule := ⟨.direct, "市、县（市、区）社区治理主管部门", "本行政区域内社区治理的统筹协调和综合指导等工作"⟩
theorem rule_e431ec3760cc_5 (x : Record) :
    assess check_e431ec3760cc_5 x = .missing ↔
      x.inScope check_e431ec3760cc_5.office check_e431ec3760cc_5.matter = .yes ∧
      allocation check_e431ec3760cc_5 x = .yes ∧ x.performed check_e431ec3760cc_5.office check_e431ec3760cc_5.matter = .no :=
  missing_iff _ _
example : tests check_e431ec3760cc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
