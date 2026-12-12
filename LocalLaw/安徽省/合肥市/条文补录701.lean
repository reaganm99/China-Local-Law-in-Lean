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

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十九条（节选）　任何单位和个人不得违反规定设立条件，限制或者排斥从本地区、本系统以外确定评审专家。
普遍禁止
-/
def check_8d9ba4f5e1fb_19 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定设立条件，限制或者排斥从本地区、本系统以外确定评审专家", true⟩
theorem rule_8d9ba4f5e1fb_19 (xs : List Entry) :
    review check_8d9ba4f5e1fb_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d9ba4f5e1fb_19 x :=
  witness _ _
example : tests check_8d9ba4f5e1fb_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当收集本区域养犬信息，配合有关部门做好养犬管理工作，组织协调居民委员会、村民委员会，做好本区域流浪犬的控制和处置。
乡镇和街道职责
-/
def check_0ed234e1bec3_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "收集本区域养犬信息，配合有关部门做好养犬管理工作，组织协调居民委员会、村民委员会，做好本区域流浪犬的控制和处置", false⟩
theorem rule_0ed234e1bec3_6 (xs : List Entry) :
    review check_0ed234e1bec3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed234e1bec3_6 x :=
  witness _ _
example : tests check_0ed234e1bec3_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当将倡导厉行节约、制止餐饮浪费宣传纳入日常工作。
乡镇和街道职责
-/
def check_19c55b744c7d_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将倡导厉行节约、制止餐饮浪费宣传纳入日常工作", false⟩
theorem rule_19c55b744c7d_4 (xs : List Entry) :
    review check_19c55b744c7d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19c55b744c7d_4 x :=
  witness _ _
example : tests check_19c55b744c7d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区城乡网格化服务管理工作。
乡镇和街道职责
-/
def check_82f0cc302c97_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区城乡网格化服务管理工作", false⟩
theorem rule_82f0cc302c97_5 (xs : List Entry) :
    review check_82f0cc302c97_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82f0cc302c97_5 x :=
  witness _ _
example : tests check_82f0cc302c97_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十六条（节选）　任何单位或者个人不得擅自启用消火栓。
普遍禁止
-/
def check_26073ceee461_36 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自启用消火栓", true⟩
theorem rule_26073ceee461_36 (xs : List Entry) :
    review check_26073ceee461_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26073ceee461_36 x :=
  witness _ _
example : tests check_26073ceee461_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好城市更新有关工作。
乡镇和街道职责
-/
def check_efbf6f3cbffc_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好城市更新有关工作", false⟩
theorem rule_efbf6f3cbffc_4 (xs : List Entry) :
    review check_efbf6f3cbffc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efbf6f3cbffc_4 x :=
  witness _ _
example : tests check_efbf6f3cbffc_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十四条（节选）　任何单位和个人不得擅自改变河湖形态、实施明河改暗渠等违反河道管理规定和防汛安全的行为。
普遍禁止
-/
def check_efbf6f3cbffc_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变河湖形态、实施明河改暗渠等违反河道管理规定和防汛安全的行为", true⟩
theorem rule_efbf6f3cbffc_24 (xs : List Entry) :
    review check_efbf6f3cbffc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efbf6f3cbffc_24 x :=
  witness _ _
example : tests check_efbf6f3cbffc_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第九条（节选）　居（村）民委员会应当组织、动员辖区内机关、企事业单位和居民参与相关城市管理工作，及时发现、报告城市管理中存在的问题，并配合有关部门进行处理。
村居委员会职责
-/
def check_c30e87c6a164_9 : Rule := ⟨.committees, "居（村）民委员会", "组织、动员辖区内机关、企事业单位和居民参与相关城市管理工作，及时发现、报告城市管理中存在的问题，并配合有关部门进行处理", false⟩
theorem rule_c30e87c6a164_9 (xs : List Entry) :
    review check_c30e87c6a164_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c30e87c6a164_9 x :=
  witness _ _
example : tests check_c30e87c6a164_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十二条（节选）　县级以上人民政府应当合理规划能源发展布局，控制煤炭产能和消费总量。
县级以上职责
-/
def check_efcd18cdaea5_12 : Rule := ⟨.countyUp, "县级以上人民政府", "合理规划能源发展布局，控制煤炭产能和消费总量", false⟩
theorem rule_efcd18cdaea5_12 (xs : List Entry) :
    review check_efcd18cdaea5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efcd18cdaea5_12 x :=
  witness _ _
example : tests check_efcd18cdaea5_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处应当加强农村养老服务设施建设，建设综合养老服务中心，提供综合性养老服务，并按照每百名老年人使用面积不少于一百平方米的标准配置居家养老服务设施。
乡镇和街道职责
-/
def check_de787ca0874e_21 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强农村养老服务设施建设，建设综合养老服务中心，提供综合性养老服务，并按照每百名老年人使用面积不少于一百平方米的标准配置居家养老服务设施", false⟩
theorem rule_de787ca0874e_21 (xs : List Entry) :
    review check_de787ca0874e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de787ca0874e_21 x :=
  witness _ _
example : tests check_de787ca0874e_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十三条（节选）　任何组织和个人不得擅自拆除配套建设的居家养老服务设施或者改变其用途。
普遍禁止
-/
def check_de787ca0874e_23 : Rule := ⟨.publicActors, "任何组织和个人", "擅自拆除配套建设的居家养老服务设施或者改变其用途", true⟩
theorem rule_de787ca0874e_23 (xs : List Entry) :
    review check_de787ca0874e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de787ca0874e_23 x :=
  witness _ _
example : tests check_de787ca0874e_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十五条（节选）　任何单位和个人不得侵占、截留、挪用。
普遍禁止
-/
def check_86919fe9a9e0_15 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留、挪用", true⟩
theorem rule_86919fe9a9e0_15 (xs : List Entry) :
    review check_86919fe9a9e0_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86919fe9a9e0_15 x :=
  witness _ _
example : tests check_86919fe9a9e0_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十八条（节选）　任何单位和个人应当按照规定的时间、地点、方式将垃圾投入指定的生活垃圾收集容器。
普遍义务
-/
def check_de04d8fbddfd_38 : Rule := ⟨.publicActors, "任何单位和个人", "按照规定的时间、地点、方式将垃圾投入指定的生活垃圾收集容器", false⟩
theorem rule_de04d8fbddfd_38 (xs : List Entry) :
    review check_de04d8fbddfd_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de04d8fbddfd_38 x :=
  witness _ _
example : tests check_de04d8fbddfd_38 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内建筑垃圾日常管理工作。
乡镇和街道职责
-/
def check_5a8f058c4f93_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内建筑垃圾日常管理工作", false⟩
theorem rule_5a8f058c4f93_4 (xs : List Entry) :
    review check_5a8f058c4f93_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a8f058c4f93_4 x :=
  witness _ _
example : tests check_5a8f058c4f93_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置建筑垃圾处理场所。
普遍禁止
-/
def check_5a8f058c4f93_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置建筑垃圾处理场所", true⟩
theorem rule_5a8f058c4f93_22 (xs : List Entry) :
    review check_5a8f058c4f93_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a8f058c4f93_22 x :=
  witness _ _
example : tests check_5a8f058c4f93_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十六条（节选）　各级人民政府以及公安、工商、文化行政部门或者其他有关部门应当加强社会治安综合治理，依法净化校园周边环境。
各级职责
-/
def check_0ae5cfdd4786_16 : Rule := ⟨.localLevels, "各级人民政府以及公安、工商、文化行政部门或者其他有关部门", "加强社会治安综合治理，依法净化校园周边环境", false⟩
theorem rule_0ae5cfdd4786_16 (xs : List Entry) :
    review check_0ae5cfdd4786_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ae5cfdd4786_16 x :=
  witness _ _
example : tests check_0ae5cfdd4786_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入日常工作。
乡镇和街道职责
-/
def check_78a127bf9176_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入日常工作", false⟩
theorem rule_78a127bf9176_6 (xs : List Entry) :
    review check_78a127bf9176_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78a127bf9176_6 x :=
  witness _ _
example : tests check_78a127bf9176_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内做好机动车公共停车场管理、资源共享、秩序维护等工作。
乡镇和街道职责
-/
def check_f48c7f0b6012_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内做好机动车公共停车场管理、资源共享、秩序维护等工作", false⟩
theorem rule_f48c7f0b6012_4 (xs : List Entry) :
    review check_f48c7f0b6012_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f48c7f0b6012_4 x :=
  witness _ _
example : tests check_f48c7f0b6012_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、撤除机动车路内停车泊位。
普遍禁止
-/
def check_f48c7f0b6012_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、撤除机动车路内停车泊位", true⟩
theorem rule_f48c7f0b6012_14 (xs : List Entry) :
    review check_f48c7f0b6012_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f48c7f0b6012_14 x :=
  witness _ _
example : tests check_f48c7f0b6012_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当将停车场纳入网格化管理，指导居民委员会、村民委员会、业主委员会和物业服务企业等开展停车自治和停车资源管理与利用工作。
乡镇和街道职责
-/
def check_f48c7f0b6012_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将停车场纳入网格化管理，指导居民委员会、村民委员会、业主委员会和物业服务企业等开展停车自治和停车资源管理与利用工作", false⟩
theorem rule_f48c7f0b6012_26 (xs : List Entry) :
    review check_f48c7f0b6012_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f48c7f0b6012_26 x :=
  witness _ _
example : tests check_f48c7f0b6012_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十八条（节选）　任何单位和个人不得占用机动车公共停车场和路内停车泊位停放废弃机动车辆。
普遍禁止
-/
def check_f48c7f0b6012_28 : Rule := ⟨.publicActors, "任何单位和个人", "占用机动车公共停车场和路内停车泊位停放废弃机动车辆", true⟩
theorem rule_f48c7f0b6012_28 (xs : List Entry) :
    review check_f48c7f0b6012_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f48c7f0b6012_28 x :=
  witness _ _
example : tests check_f48c7f0b6012_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十四条（节选）　任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。
普遍禁止
-/
def check_9fa3009e1518_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置或者更改油气回收装置", true⟩
theorem rule_9fa3009e1518_14 (xs : List Entry) :
    review check_9fa3009e1518_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fa3009e1518_14 x :=
  witness _ _
example : tests check_9fa3009e1518_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在各自职责范围内，做好河道的维护、巡查等工作。
乡镇和街道职责
-/
def check_537a7c9d3a5a_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在各自职责范围内，做好河道的维护、巡查等工作", false⟩
theorem rule_537a7c9d3a5a_4 (xs : List Entry) :
    review check_537a7c9d3a5a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_537a7c9d3a5a_4 x :=
  witness _ _
example : tests check_537a7c9d3a5a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内，加强对本行政区域内燃气安全生产状况的监督检查，协助有关部门依法履行监督管理职责。
乡镇和街道职责
-/
def check_4025f028eb97_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，加强对本行政区域内燃气安全生产状况的监督检查，协助有关部门依法履行监督管理职责", false⟩
theorem rule_4025f028eb97_4 (xs : List Entry) :
    review check_4025f028eb97_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4025f028eb97_4 x :=
  witness _ _
example : tests check_4025f028eb97_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好本辖区生活垃圾分类的有关管理工作，协调解决分类投放、分类收集、分类运输和分类处理过程中的具体问题，督促、指导村民委员会、居民委员会、社区开展生活垃圾分类。
乡镇和街道职责
-/
def check_e29b95f24a95_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好本辖区生活垃圾分类的有关管理工作，协调解决分类投放、分类收集、分类运输和分类处理过程中的具体问题，督促、指导村民委员会、居民委员会、社区开展生活垃圾分类", false⟩
theorem rule_e29b95f24a95_5 (xs : List Entry) :
    review check_e29b95f24a95_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e29b95f24a95_5 x :=
  witness _ _
example : tests check_e29b95f24a95_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当制定科普工作计划，开展科普宣传，有计划地建设科普设施，指导、支持居民委员会、村民委员会开展科普工作。
乡镇和街道职责
-/
def check_b98b59b26b32_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "制定科普工作计划，开展科普宣传，有计划地建设科普设施，指导、支持居民委员会、村民委员会开展科普工作", false⟩
theorem rule_b98b59b26b32_5 (xs : List Entry) :
    review check_b98b59b26b32_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b98b59b26b32_5 x :=
  witness _ _
example : tests check_b98b59b26b32_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第八条（节选）　村民委员会、居民委员会应当指定专人负责统计工作，统计业务受乡（镇）、街道统计人员的指导。
村居委员会职责
-/
def check_5a98621ecafb_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "指定专人负责统计工作，统计业务受乡（镇）、街道统计人员的指导", false⟩
theorem rule_5a98621ecafb_8 (xs : List Entry) :
    review check_5a98621ecafb_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a98621ecafb_8 x :=
  witness _ _
example : tests check_5a98621ecafb_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十二条（节选）　乡镇人民政府以及街道办事处应当建立地震群测群防信息站，配备防震减灾助理员，负责宏观异常观测、地震灾害速报、防震减灾宣传工作。
乡镇和街道职责
-/
def check_4c977261ece8_12 : Rule := ⟨.townAndStreet, "乡镇人民政府以及街道办事处", "建立地震群测群防信息站，配备防震减灾助理员，负责宏观异常观测、地震灾害速报、防震减灾宣传工作", false⟩
theorem rule_4c977261ece8_12 (xs : List Entry) :
    review check_4c977261ece8_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c977261ece8_12 x :=
  witness _ _
example : tests check_4c977261ece8_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当组织落实辖区内非机动车安全宣传教育和规范停放、安全充电换电等管理工作，推动社区参与非机动车综合治理。
乡镇和街道职责
-/
def check_a761f4bb454d_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实辖区内非机动车安全宣传教育和规范停放、安全充电换电等管理工作，推动社区参与非机动车综合治理", false⟩
theorem rule_a761f4bb454d_3 (xs : List Entry) :
    review check_a761f4bb454d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a761f4bb454d_3 x :=
  witness _ _
example : tests check_a761f4bb454d_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作。
乡镇和街道职责
-/
def check_a377b3df02c0_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作", false⟩
theorem rule_a377b3df02c0_6 (xs : List Entry) :
    review check_a377b3df02c0_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a377b3df02c0_6 x :=
  witness _ _
example : tests check_a377b3df02c0_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_a377b3df02c0_10 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施", true⟩
theorem rule_a377b3df02c0_10 (xs : List Entry) :
    review check_a377b3df02c0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a377b3df02c0_10 x :=
  witness _ _
example : tests check_a377b3df02c0_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
