import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第六条（节选）　村民委员会负责组织村民开展清洁家园、清洁水源、清洁田园、绿化美化村容村貌等乡村清洁活动。
直接负责事项
-/
def check_72bb4eca39cd_6 : Rule := ⟨.direct, "村民委员会", "组织村民开展清洁家园、清洁水源、清洁田园、绿化美化村容村貌等乡村清洁活动"⟩
theorem rule_72bb4eca39cd_6 (x : Record) :
    assess check_72bb4eca39cd_6 x = .missing ↔
      x.inScope check_72bb4eca39cd_6.office check_72bb4eca39cd_6.matter = .yes ∧
      allocation check_72bb4eca39cd_6 x = .yes ∧ x.performed check_72bb4eca39cd_6.office check_72bb4eca39cd_6.matter = .no :=
  missing_iff _ _
example : tests check_72bb4eca39cd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第二十八条（节选）　乡镇人民政府负责本行政区域内乡道及其用地范围的保洁工作。
直接负责事项
-/
def check_72bb4eca39cd_28 : Rule := ⟨.direct, "乡镇人民政府", "本行政区域内乡道及其用地范围的保洁工作"⟩
theorem rule_72bb4eca39cd_28 (x : Record) :
    assess check_72bb4eca39cd_28 x = .missing ↔
      x.inScope check_72bb4eca39cd_28.office check_72bb4eca39cd_28.matter = .yes ∧
      allocation check_72bb4eca39cd_28 x = .yes ∧ x.performed check_72bb4eca39cd_28.office check_72bb4eca39cd_28.matter = .no :=
  missing_iff _ _
example : tests check_72bb4eca39cd_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第五条（节选）　自治区人民政府交通运输主管部门负责平陆运河航道的保护与管理工作。
直接负责事项
-/
def check_f953ef1d4022_5 : Rule := ⟨.direct, "自治区人民政府交通运输主管部门", "平陆运河航道的保护与管理工作"⟩
theorem rule_f953ef1d4022_5 (x : Record) :
    assess check_f953ef1d4022_5 x = .missing ↔
      x.inScope check_f953ef1d4022_5.office check_f953ef1d4022_5.matter = .yes ∧
      allocation check_f953ef1d4022_5 x = .yes ∧ x.performed check_f953ef1d4022_5.office check_f953ef1d4022_5.matter = .no :=
  missing_iff _ _
example : tests check_f953ef1d4022_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第四条（节选）　县级以上人民政府发展改革部门负责统筹协调本行政区域粮食安全工作。
直接负责事项
-/
def check_81ffe1dcd294_4 : Rule := ⟨.direct, "县级以上人民政府发展改革部门", "统筹协调本行政区域粮食安全工作"⟩
theorem rule_81ffe1dcd294_4 (x : Record) :
    assess check_81ffe1dcd294_4 x = .missing ↔
      x.inScope check_81ffe1dcd294_4.office check_81ffe1dcd294_4.matter = .yes ∧
      allocation check_81ffe1dcd294_4 x = .yes ∧ x.performed check_81ffe1dcd294_4.office check_81ffe1dcd294_4.matter = .no :=
  missing_iff _ _
example : tests check_81ffe1dcd294_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第八条（节选）　县级以上人民政府食品安全监督管理部门负责本行政区域的食品生产经营活动的监督管理。
直接负责事项
-/
def check_17b6ffb4d880_8 : Rule := ⟨.direct, "县级以上人民政府食品安全监督管理部门", "本行政区域的食品生产经营活动的监督管理"⟩
theorem rule_17b6ffb4d880_8 (x : Record) :
    assess check_17b6ffb4d880_8 x = .missing ↔
      x.inScope check_17b6ffb4d880_8.office check_17b6ffb4d880_8.matter = .yes ∧
      allocation check_17b6ffb4d880_8 x = .yes ∧ x.performed check_17b6ffb4d880_8.office check_17b6ffb4d880_8.matter = .no :=
  missing_iff _ _
example : tests check_17b6ffb4d880_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
