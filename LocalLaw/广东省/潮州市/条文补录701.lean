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

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当加强对本行政区域内茶叶生产、加工、销售等活动的指导、服务、监督，落实茶叶质量安全属地管理的责任，协助上级人民政府及其有关主管部门做好茶叶质量安全监督管理工作。
乡镇和街道职责
-/
def check_11821b26a3c3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对本行政区域内茶叶生产、加工、销售等活动的指导、服务、监督，落实茶叶质量安全属地管理的责任，协助上级人民政府及其有关主管部门做好茶叶质量安全监督管理工作", false⟩
theorem rule_11821b26a3c3_4 (xs : List Entry) :
    review check_11821b26a3c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11821b26a3c3_4 x :=
  witness _ _
example : tests check_11821b26a3c3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、破坏古茶树保护标志和保护设施。
普遍禁止
-/
def check_c1244ccf90f3_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、破坏古茶树保护标志和保护设施", true⟩
theorem rule_c1244ccf90f3_11 (xs : List Entry) :
    review check_c1244ccf90f3_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1244ccf90f3_11 x :=
  witness _ _
example : tests check_c1244ccf90f3_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十四条（节选）　任何单位和个人不得占用、损坏和擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途。
普遍禁止
-/
def check_33d3ab6c70fc_34 : Rule := ⟨.publicActors, "任何单位和个人", "占用、损坏和擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途", true⟩
theorem rule_33d3ab6c70fc_34 (xs : List Entry) :
    review check_33d3ab6c70fc_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33d3ab6c70fc_34 x :=
  witness _ _
example : tests check_33d3ab6c70fc_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十三条（节选）　任何单位和个人不得占用城市道路、人行步道或者绿化带等公共场地从事经营性机动车车辆维修或者清洗等业务。
普遍禁止
-/
def check_33d3ab6c70fc_43 : Rule := ⟨.publicActors, "任何单位和个人", "占用城市道路、人行步道或者绿化带等公共场地从事经营性机动车车辆维修或者清洗等业务", true⟩
theorem rule_33d3ab6c70fc_43 (xs : List Entry) :
    review check_33d3ab6c70fc_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33d3ab6c70fc_43 x :=
  witness _ _
example : tests check_33d3ab6c70fc_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十一条（节选）　任何单位和个人不得假冒使用各级工艺美术大师的署名或者个人标识。
普遍禁止
-/
def check_bf899bf67042_11 : Rule := ⟨.publicActors, "任何单位和个人", "假冒使用各级工艺美术大师的署名或者个人标识", true⟩
theorem rule_bf899bf67042_11 (xs : List Entry) :
    review check_bf899bf67042_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf899bf67042_11 x :=
  witness _ _
example : tests check_bf899bf67042_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第八条（节选）　任何单位和个人不得擅自变更电网专项规划。
普遍禁止
-/
def check_741c424fed92_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更电网专项规划", true⟩
theorem rule_741c424fed92_8 (xs : List Entry) :
    review check_741c424fed92_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741c424fed92_8 x :=
  witness _ _
example : tests check_741c424fed92_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十条（节选）　任何单位和个人不得擅自改变畲族公共文化设施性质、功能、用途。
普遍禁止
-/
def check_87f4c2b0d161_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变畲族公共文化设施性质、功能、用途", true⟩
theorem rule_87f4c2b0d161_20 (xs : List Entry) :
    review check_87f4c2b0d161_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87f4c2b0d161_20 x :=
  witness _ _
example : tests check_87f4c2b0d161_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第五条（节选）　村民委员会、居民委员会应当协助镇人民政府、街道办事处做好红色文化资源保护利用工作。
村居委员会职责
-/
def check_c27a8ab3f674_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助镇人民政府、街道办事处做好红色文化资源保护利用工作", false⟩
theorem rule_c27a8ab3f674_5 (xs : List Entry) :
    review check_c27a8ab3f674_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c27a8ab3f674_5 x :=
  witness _ _
example : tests check_c27a8ab3f674_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十六条（节选）　任何单位和个人不得损毁、涂改或者擅自移动地理界标、警示标志或者隔离设施。
普遍禁止
-/
def check_2c098f55f5e7_16 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动地理界标、警示标志或者隔离设施", true⟩
theorem rule_2c098f55f5e7_16 (xs : List Entry) :
    review check_2c098f55f5e7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c098f55f5e7_16 x :=
  witness _ _
example : tests check_2c098f55f5e7_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
