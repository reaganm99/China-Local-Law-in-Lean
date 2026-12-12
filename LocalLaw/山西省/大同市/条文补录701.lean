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

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当整合农村村民自建房屋规划许可和用地审批服务流程，建立一个窗口受理、一次申请一次办结的农村自建房屋联审联办制度。
乡镇和街道职责
-/
def check_ffef50bce652_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "整合农村村民自建房屋规划许可和用地审批服务流程，建立一个窗口受理、一次申请一次办结的农村自建房屋联审联办制度", false⟩
theorem rule_ffef50bce652_5 (xs : List Entry) :
    review check_ffef50bce652_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffef50bce652_5 x :=
  witness _ _
example : tests check_ffef50bce652_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当对本区域内的老旧住房及空置房进行安全排查，重点排查煤炭采空区、地质灾害易发区和早期坑道地道式人防工程等区域的自建房屋，并将排查结果报告县（区）人民政府住房和城乡建设主管部门。
乡镇和街道职责
-/
def check_ffef50bce652_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对本区域内的老旧住房及空置房进行安全排查，重点排查煤炭采空区、地质灾害易发区和早期坑道地道式人防工程等区域的自建房屋，并将排查结果报告县（区）人民政府住房和城乡建设主管部门", false⟩
theorem rule_ffef50bce652_13 (xs : List Entry) :
    review check_ffef50bce652_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffef50bce652_13 x :=
  witness _ _
example : tests check_ffef50bce652_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十二条（节选）　任何单位和个人不得擅自进行建设，影响城市规划的实施。
普遍禁止
-/
def check_f61218c63b89_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自进行建设，影响城市规划的实施", true⟩
theorem rule_f61218c63b89_32 (xs : List Entry) :
    review check_f61218c63b89_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f61218c63b89_32 x :=
  witness _ _
example : tests check_f61218c63b89_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第二十二条（节选）　任何单位和个人不得擅自制定或者变更水价标准。
普遍禁止
-/
def check_5134dad0058b_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自制定或者变更水价标准", true⟩
theorem rule_5134dad0058b_22 (xs : List Entry) :
    review check_5134dad0058b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5134dad0058b_22 x :=
  witness _ _
example : tests check_5134dad0058b_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_5432534a8641_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好养犬管理工作", false⟩
theorem rule_5432534a8641_5 (xs : List Entry) :
    review check_5432534a8641_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5432534a8641_5 x :=
  witness _ _
example : tests check_5432534a8641_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第十六条（节选）　任何组织和个人均应当维护学校教学秩序，保护教育环境。
普遍义务
-/
def check_ad8cd816021b_16 : Rule := ⟨.publicActors, "任何组织和个人均", "维护学校教学秩序，保护教育环境", false⟩
theorem rule_ad8cd816021b_16 (xs : List Entry) :
    review check_ad8cd816021b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad8cd816021b_16 x :=
  witness _ _
example : tests check_ad8cd816021b_16 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第二十二条（节选）　任何组织和个人不得强制或变相强制学生购买任何物品。
普遍禁止
-/
def check_ad8cd816021b_22 : Rule := ⟨.publicActors, "任何组织和个人", "强制或变相强制学生购买任何物品", true⟩
theorem rule_ad8cd816021b_22 (xs : List Entry) :
    review check_ad8cd816021b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad8cd816021b_22 x :=
  witness _ _
example : tests check_ad8cd816021b_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十三条（节选）　任何单位和个人不得擅自移动井盖或者圈占圈压井盖。
普遍禁止
-/
def check_945a181b61ed_33 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动井盖或者圈占圈压井盖", true⟩
theorem rule_945a181b61ed_33 (xs : List Entry) :
    review check_945a181b61ed_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_945a181b61ed_33 x :=
  witness _ _
example : tests check_945a181b61ed_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好本辖区内文明行为促进的相关工作。
乡镇和街道职责
-/
def check_bfb042dda410_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好本辖区内文明行为促进的相关工作", false⟩
theorem rule_bfb042dda410_5 (xs : List Entry) :
    review check_bfb042dda410_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfb042dda410_5 x :=
  witness _ _
example : tests check_bfb042dda410_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第七条（节选）　任何单位和个人不得生产、销售和进口超过国家规定的污染物排放标准的机动车。
普遍禁止
-/
def check_cdff58aa8f4d_7 : Rule := ⟨.publicActors, "任何单位和个人", "生产、销售和进口超过国家规定的污染物排放标准的机动车", true⟩
theorem rule_cdff58aa8f4d_7 (xs : List Entry) :
    review check_cdff58aa8f4d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdff58aa8f4d_7 x :=
  witness _ _
example : tests check_cdff58aa8f4d_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第五条（节选）　村（居）民委员会应当指定人员负责档案工作。
村居委员会职责
-/
def check_ce4ce292a7cb_5 : Rule := ⟨.committees, "村（居）民委员会", "指定人员负责档案工作", false⟩
theorem rule_ce4ce292a7cb_5 (xs : List Entry) :
    review check_ce4ce292a7cb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce4ce292a7cb_5 x :=
  witness _ _
example : tests check_ce4ce292a7cb_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十七条（节选）　任何单位和个人不得擅自改变档案馆馆舍的建筑功能和用途。
普遍禁止
-/
def check_ce4ce292a7cb_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变档案馆馆舍的建筑功能和用途", true⟩
theorem rule_ce4ce292a7cb_17 (xs : List Entry) :
    review check_ce4ce292a7cb_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce4ce292a7cb_17 x :=
  witness _ _
example : tests check_ce4ce292a7cb_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十条（节选）　任何单位和个人都不得制作销售封建迷信丧葬用品。
普遍禁止
-/
def check_4282971dfe6b_10 : Rule := ⟨.publicActors, "任何单位和个人都", "制作销售封建迷信丧葬用品", true⟩
theorem rule_4282971dfe6b_10 (xs : List Entry) :
    review check_4282971dfe6b_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4282971dfe6b_10 x :=
  witness _ _
example : tests check_4282971dfe6b_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内饮用水安全、农业和农村水污染防治、环境基础设施建设运行等水污染防治工作。
乡镇和街道职责
-/
def check_e3b261dde8e6_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内饮用水安全、农业和农村水污染防治、环境基础设施建设运行等水污染防治工作", false⟩
theorem rule_e3b261dde8e6_4 (xs : List Entry) :
    review check_e3b261dde8e6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3b261dde8e6_4 x :=
  witness _ _
example : tests check_e3b261dde8e6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合水行政主管部门和有关部门做好本辖区水资源管理的相关工作。
乡镇和街道职责
-/
def check_479b0ee48358_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合水行政主管部门和有关部门做好本辖区水资源管理的相关工作", false⟩
theorem rule_479b0ee48358_5 (xs : List Entry) :
    review check_479b0ee48358_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_479b0ee48358_5 x :=
  witness _ _
example : tests check_479b0ee48358_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十八条（节选）　任何单位或者个人不得擅自启用已封闭的矿井和取水工程。
普遍禁止
-/
def check_0d75c8bb2881_18 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自启用已封闭的矿井和取水工程", true⟩
theorem rule_0d75c8bb2881_18 (xs : List Entry) :
    review check_0d75c8bb2881_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d75c8bb2881_18 x :=
  witness _ _
example : tests check_0d75c8bb2881_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第六条（节选）　村民委员会、居民委员会应当组织制定防火安全公约，确定消防安全管理人，进行防火安全检查，协助开展消防宣传教育活动。
村居委员会职责
-/
def check_117594f21418_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织制定防火安全公约，确定消防安全管理人，进行防火安全检查，协助开展消防宣传教育活动", false⟩
theorem rule_117594f21418_6 (xs : List Entry) :
    review check_117594f21418_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_117594f21418_6 x :=
  witness _ _
example : tests check_117594f21418_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第七条（节选）　村民委员会、居民委员会应当协助人民政府以及有关部门开展群众性消防安全宣传教育工作，普及家庭防火知识。
村居委员会职责
-/
def check_117594f21418_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助人民政府以及有关部门开展群众性消防安全宣传教育工作，普及家庭防火知识", false⟩
theorem rule_117594f21418_7 (xs : List Entry) :
    review check_117594f21418_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_117594f21418_7 x :=
  witness _ _
example : tests check_117594f21418_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十九条（节选）　任何单位和个人不得占用、堵塞、封闭消防车通道和消防车登高操作场地，妨碍消防车通行或者登高操作。
普遍禁止
-/
def check_117594f21418_19 : Rule := ⟨.publicActors, "任何单位和个人", "占用、堵塞、封闭消防车通道和消防车登高操作场地，妨碍消防车通行或者登高操作", true⟩
theorem rule_117594f21418_19 (xs : List Entry) :
    review check_117594f21418_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_117594f21418_19 x :=
  witness _ _
example : tests check_117594f21418_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当督促电梯使用单位落实电梯安全管理制度，协助有关部门做好电梯安全日常检查、隐患整改、事故处理等工作。
乡镇和街道职责
-/
def check_939d1fcd30ea_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促电梯使用单位落实电梯安全管理制度，协助有关部门做好电梯安全日常检查、隐患整改、事故处理等工作", false⟩
theorem rule_939d1fcd30ea_3 (xs : List Entry) :
    review check_939d1fcd30ea_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_939d1fcd30ea_3 x :=
  witness _ _
example : tests check_939d1fcd30ea_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第二十一条（节选）　任何组织和个人不得干预、阻挠行政执法机关和执法人员依法履行职责。
普遍禁止
-/
def check_5fe93e8bc769_21 : Rule := ⟨.publicActors, "任何组织和个人", "干预、阻挠行政执法机关和执法人员依法履行职责", true⟩
theorem rule_5fe93e8bc769_21 (xs : List Entry) :
    review check_5fe93e8bc769_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fe93e8bc769_21 x :=
  witness _ _
example : tests check_5fe93e8bc769_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十条（节选）　任何单位和个人不得擅自移动、变更、损毁界标。
普遍禁止
-/
def check_1fa4be074cf1_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、变更、损毁界标", true⟩
theorem rule_1fa4be074cf1_10 (xs : List Entry) :
    review check_1fa4be074cf1_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fa4be074cf1_10 x :=
  witness _ _
example : tests check_1fa4be074cf1_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
