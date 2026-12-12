import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好停车场规划、建设和管理工作，指导社区居民委员会、业主委员会等有关单位进行停车自治。
乡镇和街道职责
-/
def check_6c355f97f29f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好停车场规划、建设和管理工作，指导社区居民委员会、业主委员会等有关单位进行停车自治", false⟩
theorem rule_6c355f97f29f_5 (xs : List Entry) :
    review check_6c355f97f29f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c355f97f29f_5 x :=
  witness _ _
example : tests check_6c355f97f29f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合有关管理部门做好养犬管理工作。
乡镇和街道职责
-/
def check_78121957ff9c_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关管理部门做好养犬管理工作", false⟩
theorem rule_78121957ff9c_6 (xs : List Entry) :
    review check_78121957ff9c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78121957ff9c_6 x :=
  witness _ _
example : tests check_78121957ff9c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当依法做好本辖区内反餐饮浪费工作。
乡镇和街道职责
-/
def check_6d7eafdbf981_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本辖区内反餐饮浪费工作", false⟩
theorem rule_6d7eafdbf981_3 (xs : List Entry) :
    review check_6d7eafdbf981_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d7eafdbf981_3 x :=
  witness _ _
example : tests check_6d7eafdbf981_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第五条（节选）　村民委员会、居民委员会应当将反餐饮浪费纳入村规民约、居民公约，推进移风易俗，倡导婚丧嫁娶活动节俭用餐，抵制相互攀比、铺张浪费。
村居委员会职责
-/
def check_6d7eafdbf981_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "将反餐饮浪费纳入村规民约、居民公约，推进移风易俗，倡导婚丧嫁娶活动节俭用餐，抵制相互攀比、铺张浪费", false⟩
theorem rule_6d7eafdbf981_5 (xs : List Entry) :
    review check_6d7eafdbf981_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d7eafdbf981_5 x :=
  witness _ _
example : tests check_6d7eafdbf981_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十七条（节选）　任何单位或者个人不得擅自设置城市道路临时停车泊位。
普遍禁止
-/
def check_060a05c4725d_37 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置城市道路临时停车泊位", true⟩
theorem rule_060a05c4725d_37 (xs : List Entry) :
    review check_060a05c4725d_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_060a05c4725d_37 x :=
  witness _ _
example : tests check_060a05c4725d_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织开展扬尘污染隐患排查，按照职责做好本辖区内扬尘污染防治工作。
乡镇和街道职责
-/
def check_a2f3a4273e43_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织开展扬尘污染隐患排查，按照职责做好本辖区内扬尘污染防治工作", false⟩
theorem rule_a2f3a4273e43_4 (xs : List Entry) :
    review check_a2f3a4273e43_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2f3a4273e43_4 x :=
  witness _ _
example : tests check_a2f3a4273e43_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处应当结合文明创建工作，推进基层文明行为促进工作。
乡镇和街道职责
-/
def check_8331c10064b1_24 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "结合文明创建工作，推进基层文明行为促进工作", false⟩
theorem rule_8331c10064b1_24 (xs : List Entry) :
    review check_8331c10064b1_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8331c10064b1_24 x :=
  witness _ _
example : tests check_8331c10064b1_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十五条（节选）　任何单位和个人不得要求机动车所有人或者使用人到指定的检验机构进行环保检验。
普遍禁止
-/
def check_f7d4b1485ddf_15 : Rule := ⟨.publicActors, "任何单位和个人", "要求机动车所有人或者使用人到指定的检验机构进行环保检验", true⟩
theorem rule_f7d4b1485ddf_15 (xs : List Entry) :
    review check_f7d4b1485ddf_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d4b1485ddf_15 x :=
  witness _ _
example : tests check_f7d4b1485ddf_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当为基层自治组织开展法治宣传教育提供指导和支持。
乡镇和街道职责
-/
def check_ab71613475ed_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为基层自治组织开展法治宣传教育提供指导和支持", false⟩
theorem rule_ab71613475ed_6 (xs : List Entry) :
    review check_ab71613475ed_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab71613475ed_6 x :=
  witness _ _
example : tests check_ab71613475ed_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当落实消防安全网格化管理的措施和要求，开展消防安全检查、消防宣传教育和应急疏散演练，负责专职消防队的日常管理，督促整改火灾隐患，指导、支持和帮助村（居）民委员会开展群众性的消防工作。
乡镇和街道职责
-/
def check_27fbc8545fb0_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实消防安全网格化管理的措施和要求，开展消防安全检查、消防宣传教育和应急疏散演练，负责专职消防队的日常管理，督促整改火灾隐患，指导、支持和帮助村（居）民委员会开展群众性的消防工作", false⟩
theorem rule_27fbc8545fb0_3 (xs : List Entry) :
    review check_27fbc8545fb0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27fbc8545fb0_3 x :=
  witness _ _
example : tests check_27fbc8545fb0_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好电梯安全监督管理工作。
乡镇和街道职责
-/
def check_36bb9d6bc32e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好电梯安全监督管理工作", false⟩
theorem rule_36bb9d6bc32e_3 (xs : List Entry) :
    review check_36bb9d6bc32e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36bb9d6bc32e_3 x :=
  witness _ _
example : tests check_36bb9d6bc32e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
