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

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四条（节选）　各级人民政府应当根据本地经济社会发展水平和资源环境承载力，统筹兼顾城乡居民的生产、生活需要，有计划、分步骤地组织实施城乡规划。
各级职责
-/
def check_0ad143170747_4 : Rule := ⟨.localLevels, "各级人民政府", "根据本地经济社会发展水平和资源环境承载力，统筹兼顾城乡居民的生产、生活需要，有计划、分步骤地组织实施城乡规划", false⟩
theorem rule_0ad143170747_4 (xs : List Entry) :
    review check_0ad143170747_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ad143170747_4 x :=
  witness _ _
example : tests check_0ad143170747_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第七条（节选）　任何单位和个人都应当爱护公共设施，保护公共环境，维护公共秩序。
普遍义务
-/
def check_1dd3474418d0_7 : Rule := ⟨.publicActors, "任何单位和个人都", "爱护公共设施，保护公共环境，维护公共秩序", false⟩
theorem rule_1dd3474418d0_7 (xs : List Entry) :
    review check_1dd3474418d0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dd3474418d0_7 x :=
  witness _ _
example : tests check_1dd3474418d0_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三十七条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_1dd3474418d0_37 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_1dd3474418d0_37 (xs : List Entry) :
    review check_1dd3474418d0_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dd3474418d0_37 x :=
  witness _ _
example : tests check_1dd3474418d0_37 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合相关部门做好辖区内城镇排水与污水处理工作。
乡镇和街道职责
-/
def check_923ae85274b8_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合相关部门做好辖区内城镇排水与污水处理工作", false⟩
theorem rule_923ae85274b8_4 (xs : List Entry) :
    review check_923ae85274b8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_923ae85274b8_4 x :=
  witness _ _
example : tests check_923ae85274b8_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照职责，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_70d7f58dc077_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责，做好本辖区内的文明行为促进工作", false⟩
theorem rule_70d7f58dc077_6 (xs : List Entry) :
    review check_70d7f58dc077_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70d7f58dc077_6 x :=
  witness _ _
example : tests check_70d7f58dc077_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第二十六条（节选）　任何单位和个人不得采取威胁、侮辱、殴打等方式打击、报复劝阻人、制止人、投诉人、举报人。
普遍禁止
-/
def check_70d7f58dc077_26 : Rule := ⟨.publicActors, "任何单位和个人", "采取威胁、侮辱、殴打等方式打击、报复劝阻人、制止人、投诉人、举报人", true⟩
theorem rule_70d7f58dc077_26 (xs : List Entry) :
    review check_70d7f58dc077_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70d7f58dc077_26 x :=
  witness _ _
example : tests check_70d7f58dc077_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助相关部门做好辖区内河道采砂管理工作。
乡镇和街道职责
-/
def check_014df20eb905_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助相关部门做好辖区内河道采砂管理工作", false⟩
theorem rule_014df20eb905_5 (xs : List Entry) :
    review check_014df20eb905_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_014df20eb905_5 x :=
  witness _ _
example : tests check_014df20eb905_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十九条（节选）　任何单位或者个人不得擅自拆除或者损坏采砂现场的监控设备。
普遍禁止
-/
def check_014df20eb905_29 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自拆除或者损坏采砂现场的监控设备", true⟩
theorem rule_014df20eb905_29 (xs : List Entry) :
    review check_014df20eb905_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_014df20eb905_29 x :=
  witness _ _
example : tests check_014df20eb905_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助相关部门做好本辖区内的犬只管理工作。
乡镇和街道职责
-/
def check_9595ac088bfd_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助相关部门做好本辖区内的犬只管理工作", false⟩
theorem rule_9595ac088bfd_4 (xs : List Entry) :
    review check_9595ac088bfd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9595ac088bfd_4 x :=
  witness _ _
example : tests check_9595ac088bfd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第六条（节选）　居（村）民委员会应当协助有关部门和街道办事处、乡（镇）人民政府做好租赁住房信息采集、安全隐患排查等工作。
村居委员会职责
-/
def check_9213a3460b02_6 : Rule := ⟨.committees, "居（村）民委员会", "协助有关部门和街道办事处、乡（镇）人民政府做好租赁住房信息采集、安全隐患排查等工作", false⟩
theorem rule_9213a3460b02_6 (xs : List Entry) :
    review check_9213a3460b02_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9213a3460b02_6 x :=
  witness _ _
example : tests check_9213a3460b02_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当明确非物质文化遗产专职或者兼职工作人员，配合文化主管部门做好非物质文化遗产保护相关工作。
乡镇和街道职责
-/
def check_42c965811658_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确非物质文化遗产专职或者兼职工作人员，配合文化主管部门做好非物质文化遗产保护相关工作", false⟩
theorem rule_42c965811658_5 (xs : List Entry) :
    review check_42c965811658_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42c965811658_5 x :=
  witness _ _
example : tests check_42c965811658_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
