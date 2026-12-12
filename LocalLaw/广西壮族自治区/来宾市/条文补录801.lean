import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第六条（节选）　发展和改革、生态环境、交通运输、市场监督管理、政务服务和大数据、税务、消防救援等主管部门在各自职责范围内做好停车场管理工作。
职责分工事项
-/
def check_e272a4ac54cd_6 : Rule := ⟨.allocated, "发展和改革、生态环境、交通运输、市场监督管理、政务服务和大数据、税务、消防救援等主管部门", "做好停车场管理工作"⟩
theorem rule_e272a4ac54cd_6 (x : Record) :
    assess check_e272a4ac54cd_6 x = .missing ↔
      x.inScope check_e272a4ac54cd_6.office check_e272a4ac54cd_6.matter = .yes ∧
      allocation check_e272a4ac54cd_6 x = .yes ∧ x.performed check_e272a4ac54cd_6.office check_e272a4ac54cd_6.matter = .no :=
  missing_iff _ _
example : tests check_e272a4ac54cd_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十二条（节选）　乡镇人民政府组织村（居）民委员会负责消防取水平台、消防水池等农村消防水源的维护管理。
直接负责事项
-/
def check_db3a414dc42e_12 : Rule := ⟨.direct, "乡镇人民政府组织村（居）民委员会", "消防取水平台、消防水池等农村消防水源的维护管理"⟩
theorem rule_db3a414dc42e_12 (x : Record) :
    assess check_db3a414dc42e_12 x = .missing ↔
      x.inScope check_db3a414dc42e_12.office check_db3a414dc42e_12.matter = .yes ∧
      allocation check_db3a414dc42e_12 x = .yes ∧ x.performed check_db3a414dc42e_12.office check_db3a414dc42e_12.matter = .no :=
  missing_iff _ _
example : tests check_db3a414dc42e_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第六条（节选）　市人民政府水行政主管部门负责北之江流域水资源保护工作的组织实施和统一监督管理。
直接负责事项
-/
def check_657404751534_6 : Rule := ⟨.direct, "市人民政府水行政主管部门", "北之江流域水资源保护工作的组织实施和统一监督管理"⟩
theorem rule_657404751534_6 (x : Record) :
    assess check_657404751534_6 x = .missing ↔
      x.inScope check_657404751534_6.office check_657404751534_6.matter = .yes ∧
      allocation check_657404751534_6 x = .yes ∧ x.performed check_657404751534_6.office check_657404751534_6.matter = .no :=
  missing_iff _ _
example : tests check_657404751534_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第五条（节选）　市人民政府生态环境主管部门及其派出机构负责本级行政区域内的秸秆露天禁烧的统一监督管理工作。
直接负责事项
-/
def check_cc5b01ca839c_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "本级行政区域内的秸秆露天禁烧的统一监督管理工作"⟩
theorem rule_cc5b01ca839c_5 (x : Record) :
    assess check_cc5b01ca839c_5 x = .missing ↔
      x.inScope check_cc5b01ca839c_5.office check_cc5b01ca839c_5.matter = .yes ∧
      allocation check_cc5b01ca839c_5 x = .yes ∧ x.performed check_cc5b01ca839c_5.office check_cc5b01ca839c_5.matter = .no :=
  missing_iff _ _
example : tests check_cc5b01ca839c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十七条（节选）　市、县（市、区）人民政府负责建立健全本行政区域内的甘蔗种植台账、甘蔗秸秆存量台账；
直接负责事项
-/
def check_cc5b01ca839c_27 : Rule := ⟨.direct, "市、县（市、区）人民政府", "建立健全本行政区域内的甘蔗种植台账、甘蔗秸秆存量台账"⟩
theorem rule_cc5b01ca839c_27 (x : Record) :
    assess check_cc5b01ca839c_27 x = .missing ↔
      x.inScope check_cc5b01ca839c_27.office check_cc5b01ca839c_27.matter = .yes ∧
      allocation check_cc5b01ca839c_27 x = .yes ∧ x.performed check_cc5b01ca839c_27.office check_cc5b01ca839c_27.matter = .no :=
  missing_iff _ _
example : tests check_cc5b01ca839c_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十三条（节选）　常务委员会法制工作机构负责立法规划和立法计划编制的具体工作。
直接负责事项
-/
def check_7e25c278474b_13 : Rule := ⟨.direct, "常务委员会法制工作机构", "立法规划和立法计划编制的具体工作"⟩
theorem rule_7e25c278474b_13 (x : Record) :
    assess check_7e25c278474b_13 x = .missing ↔
      x.inScope check_7e25c278474b_13.office check_7e25c278474b_13.matter = .yes ∧
      allocation check_7e25c278474b_13 x = .yes ∧ x.performed check_7e25c278474b_13.office check_7e25c278474b_13.matter = .no :=
  missing_iff _ _
example : tests check_7e25c278474b_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
