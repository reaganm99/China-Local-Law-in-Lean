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

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第三条（节选）　各级人民政府有关行政部门应当按照各自职责，做好全民健身活动的管理工作。
各级职责
-/
def check_30e8f663053d_3 : Rule := ⟨.localLevels, "各级人民政府有关行政部门", "按照各自职责，做好全民健身活动的管理工作", false⟩
theorem rule_30e8f663053d_3 (xs : List Entry) :
    review check_30e8f663053d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30e8f663053d_3 x :=
  witness _ _
example : tests check_30e8f663053d_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十条（节选）　乡镇人民政府和街道办事处应当确定人员，组织开展和协调乡镇、街道的全民健身活动。
乡镇和街道职责
-/
def check_30e8f663053d_10 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "确定人员，组织开展和协调乡镇、街道的全民健身活动", false⟩
theorem rule_30e8f663053d_10 (xs : List Entry) :
    review check_30e8f663053d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30e8f663053d_10 x :=
  witness _ _
example : tests check_30e8f663053d_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十四条（节选）　各级人民政府应当在全民健身日举行一次市民广泛参与的大型健身活动。
各级职责
-/
def check_30e8f663053d_14 : Rule := ⟨.localLevels, "各级人民政府", "在全民健身日举行一次市民广泛参与的大型健身活动", false⟩
theorem rule_30e8f663053d_14 (xs : List Entry) :
    review check_30e8f663053d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30e8f663053d_14 x :=
  witness _ _
example : tests check_30e8f663053d_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十条（节选）　各级人民政府应当把国民体质监测工作纳入社会发展目标，建立健全国民体质监测体系和监测网络，并在经费上予以保障。
各级职责
-/
def check_30e8f663053d_20 : Rule := ⟨.localLevels, "各级人民政府", "把国民体质监测工作纳入社会发展目标，建立健全国民体质监测体系和监测网络，并在经费上予以保障", false⟩
theorem rule_30e8f663053d_20 (xs : List Entry) :
    review check_30e8f663053d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30e8f663053d_20 x :=
  witness _ _
example : tests check_30e8f663053d_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十一条（节选）　任何单位和个人不得在公园内新建、扩建与公园功能无关的建筑物和构筑物。
普遍禁止
-/
def check_f8c0ebd8656b_11 : Rule := ⟨.publicActors, "任何单位和个人", "在公园内新建、扩建与公园功能无关的建筑物和构筑物", true⟩
theorem rule_f8c0ebd8656b_11 (xs : List Entry) :
    review check_f8c0ebd8656b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8c0ebd8656b_11 x :=
  witness _ _
example : tests check_f8c0ebd8656b_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_f480ea87c881_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_f480ea87c881_30 (xs : List Entry) :
    review check_f480ea87c881_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f480ea87c881_30 x :=
  witness _ _
example : tests check_f480ea87c881_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十四条（节选）　任何单位和个人不得损坏传统风貌建筑的主要外部风貌、特色构件。
普遍禁止
-/
def check_f480ea87c881_34 : Rule := ⟨.publicActors, "任何单位和个人", "损坏传统风貌建筑的主要外部风貌、特色构件", true⟩
theorem rule_f480ea87c881_34 (xs : List Entry) :
    review check_f480ea87c881_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f480ea87c881_34 x :=
  witness _ _
example : tests check_f480ea87c881_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当按照预保护通知要求及时设立预保护标志，开展日常巡查。
乡镇和街道职责
-/
def check_f480ea87c881_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照预保护通知要求及时设立预保护标志，开展日常巡查", false⟩
theorem rule_f480ea87c881_35 (xs : List Entry) :
    review check_f480ea87c881_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f480ea87c881_35 x :=
  witness _ _
example : tests check_f480ea87c881_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第五条（节选）　各级人民政府应当采取措施扶持民办学前教育机构，引导和支持民办学前教育机构提供普惠性服务。
各级职责
-/
def check_6414920be96c_5 : Rule := ⟨.localLevels, "各级人民政府", "采取措施扶持民办学前教育机构，引导和支持民办学前教育机构提供普惠性服务", false⟩
theorem rule_6414920be96c_5 (xs : List Entry) :
    review check_6414920be96c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6414920be96c_5 x :=
  witness _ _
example : tests check_6414920be96c_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处应当支持社区和行政村为本行政区域内学龄前儿童园外活动提供非营利性服务。
乡镇和街道职责
-/
def check_6414920be96c_35 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "支持社区和行政村为本行政区域内学龄前儿童园外活动提供非营利性服务", false⟩
theorem rule_6414920be96c_35 (xs : List Entry) :
    review check_6414920be96c_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6414920be96c_35 x :=
  witness _ _
example : tests check_6414920be96c_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十五条（节选）　乡（镇）人民政府和街道办事处应当根据安全生产监督管理工作的需要，建立安全生产监督管理机构，配备专职安全生产监督管理人员，加强安全生产监督管理工作。
乡镇和街道职责
-/
def check_818fff0eb814_35 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "根据安全生产监督管理工作的需要，建立安全生产监督管理机构，配备专职安全生产监督管理人员，加强安全生产监督管理工作", false⟩
theorem rule_818fff0eb814_35 (xs : List Entry) :
    review check_818fff0eb814_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_818fff0eb814_35 x :=
  witness _ _
example : tests check_818fff0eb814_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当按照一定比例安排居家养老服务工作人员，为居家老年人及其家庭提供养老政策、养老方案等方面咨询和指导服务。
乡镇和街道职责
-/
def check_c8036594617d_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照一定比例安排居家养老服务工作人员，为居家老年人及其家庭提供养老政策、养老方案等方面咨询和指导服务", false⟩
theorem rule_c8036594617d_33 (xs : List Entry) :
    review check_c8036594617d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8036594617d_33 x :=
  witness _ _
example : tests check_c8036594617d_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定做好本辖区内建筑垃圾日常管理工作。
乡镇和街道职责
-/
def check_e93747391600_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定做好本辖区内建筑垃圾日常管理工作", false⟩
theorem rule_e93747391600_4 (xs : List Entry) :
    review check_e93747391600_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e93747391600_4 x :=
  witness _ _
example : tests check_e93747391600_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当加强对辖区内建筑垃圾处理活动的日常巡查，及时发现、制止违反建筑垃圾管理规定的行为，并按照规定向有关部门报告。
乡镇和街道职责
-/
def check_e93747391600_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对辖区内建筑垃圾处理活动的日常巡查，及时发现、制止违反建筑垃圾管理规定的行为，并按照规定向有关部门报告", false⟩
theorem rule_e93747391600_40 (xs : List Entry) :
    review check_e93747391600_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e93747391600_40 x :=
  witness _ _
example : tests check_e93747391600_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十六条（节选）　任何单位和个人不得利用志愿服务组织或者志愿者的名义、标志进行商业或非法活动。
普遍禁止
-/
def check_1798c800d825_26 : Rule := ⟨.publicActors, "任何单位和个人", "利用志愿服务组织或者志愿者的名义、标志进行商业或非法活动", true⟩
theorem rule_1798c800d825_26 (xs : List Entry) :
    review check_1798c800d825_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1798c800d825_26 x :=
  witness _ _
example : tests check_1798c800d825_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第六条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处开展房屋使用安全管理相关工作。
村居委员会职责
-/
def check_f55caa1537d5_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处开展房屋使用安全管理相关工作", false⟩
theorem rule_f55caa1537d5_6 (xs : List Entry) :
    review check_f55caa1537d5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f55caa1537d5_6 x :=
  witness _ _
example : tests check_f55caa1537d5_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当配备档案工作人员负责管理本机关的档案，并对所属单位和村（居）民委员会的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_36b6f5904303_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配备档案工作人员负责管理本机关的档案，并对所属单位和村（居）民委员会的档案工作实行监督和指导", false⟩
theorem rule_36b6f5904303_5 (xs : List Entry) :
    review check_36b6f5904303_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b6f5904303_5 x :=
  witness _ _
example : tests check_36b6f5904303_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第六条（节选）　各级人民政府应当创造条件，逐步将综合档案馆和专门档案馆进行资源整合，统一为社会提供服务。
各级职责
-/
def check_36b6f5904303_6 : Rule := ⟨.localLevels, "各级人民政府", "创造条件，逐步将综合档案馆和专门档案馆进行资源整合，统一为社会提供服务", false⟩
theorem rule_36b6f5904303_6 (xs : List Entry) :
    review check_36b6f5904303_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b6f5904303_6 x :=
  witness _ _
example : tests check_36b6f5904303_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十条（节选）　任何单位或者个人不得据为己有或者拒绝归档。
普遍禁止
-/
def check_36b6f5904303_10 : Rule := ⟨.publicActors, "任何单位或者个人", "据为己有或者拒绝归档", true⟩
theorem rule_36b6f5904303_10 (xs : List Entry) :
    review check_36b6f5904303_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b6f5904303_10 x :=
  witness _ _
example : tests check_36b6f5904303_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照有关规定做好流动人口居住登记和服务管理相关工作。
乡镇和街道职责
-/
def check_d2bfdacd0b66_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定做好流动人口居住登记和服务管理相关工作", false⟩
theorem rule_d2bfdacd0b66_4 (xs : List Entry) :
    review check_d2bfdacd0b66_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2bfdacd0b66_4 x :=
  witness _ _
example : tests check_d2bfdacd0b66_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织群众做好湿地保护工作，开展日常巡查，及时制止非法侵占、破坏湿地的行为。
乡镇和街道职责
-/
def check_c2bb5514f5c1_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织群众做好湿地保护工作，开展日常巡查，及时制止非法侵占、破坏湿地的行为", false⟩
theorem rule_c2bb5514f5c1_4 (xs : List Entry) :
    review check_c2bb5514f5c1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2bb5514f5c1_4 x :=
  witness _ _
example : tests check_c2bb5514f5c1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_c2bb5514f5c1_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_c2bb5514f5c1_15 (xs : List Entry) :
    review check_c2bb5514f5c1_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2bb5514f5c1_15 x :=
  witness _ _
example : tests check_c2bb5514f5c1_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第五条（节选）　各级人民政府应当把爱国卫生工作经费列入同级财政预算，实行专款专用。
各级职责
-/
def check_e7f66d2f8b24_5 : Rule := ⟨.localLevels, "各级人民政府", "把爱国卫生工作经费列入同级财政预算，实行专款专用", false⟩
theorem rule_e7f66d2f8b24_5 (xs : List Entry) :
    review check_e7f66d2f8b24_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7f66d2f8b24_5 x :=
  witness _ _
example : tests check_e7f66d2f8b24_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当加强对辖区内小微水体的日常巡查，及时发现和制止违法行为，并向负有监督管理职责的部门报告。
乡镇和街道职责
-/
def check_f0b4232fc984_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对辖区内小微水体的日常巡查，及时发现和制止违法行为，并向负有监督管理职责的部门报告", false⟩
theorem rule_f0b4232fc984_34 (xs : List Entry) :
    review check_f0b4232fc984_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0b4232fc984_34 x :=
  witness _ _
example : tests check_f0b4232fc984_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当组织开展生活垃圾分类投放宣传、教育、培训工作，指导村民委员会、居民委员会、业主委员会、物业服务人开展生活垃圾分类投放宣传教育活动。
乡镇和街道职责
-/
def check_29d522835563_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展生活垃圾分类投放宣传、教育、培训工作，指导村民委员会、居民委员会、业主委员会、物业服务人开展生活垃圾分类投放宣传教育活动", false⟩
theorem rule_29d522835563_30 (xs : List Entry) :
    review check_29d522835563_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29d522835563_30 x :=
  witness _ _
example : tests check_29d522835563_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第四条（节选）　县级以上人民政府应当统筹兼顾、综合平衡，逐步建立流域和区域生态保护补偿机制，确保饮用水源安全。
县级以上职责
-/
def check_12a0eb08ee46_4 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹兼顾、综合平衡，逐步建立流域和区域生态保护补偿机制，确保饮用水源安全", false⟩
theorem rule_12a0eb08ee46_4 (xs : List Entry) :
    review check_12a0eb08ee46_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12a0eb08ee46_4 x :=
  witness _ _
example : tests check_12a0eb08ee46_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助有关行政管理部门做好本辖区内的电梯安全管理工作。
乡镇和街道职责
-/
def check_def53be66664_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关行政管理部门做好本辖区内的电梯安全管理工作", false⟩
theorem rule_def53be66664_3 (xs : List Entry) :
    review check_def53be66664_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_def53be66664_3 x :=
  witness _ _
example : tests check_def53be66664_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第五条（节选）　任何单位和个人不得以科普名义传播违背科学原则和科学精神的内容，从事有损社会公共利益、道德风尚和公民身心健康的活动。
普遍禁止
-/
def check_beb278225c00_5 : Rule := ⟨.publicActors, "任何单位和个人", "以科普名义传播违背科学原则和科学精神的内容，从事有损社会公共利益、道德风尚和公民身心健康的活动", true⟩
theorem rule_beb278225c00_5 (xs : List Entry) :
    review check_beb278225c00_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_beb278225c00_5 x :=
  witness _ _
example : tests check_beb278225c00_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第六条（节选）　各级人民政府应当在科技活动周、科普宣传周和社科普及周期间组织开展各项主题科普活动。
各级职责
-/
def check_beb278225c00_6 : Rule := ⟨.localLevels, "各级人民政府", "在科技活动周、科普宣传周和社科普及周期间组织开展各项主题科普活动", false⟩
theorem rule_beb278225c00_6 (xs : List Entry) :
    review check_beb278225c00_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_beb278225c00_6 x :=
  witness _ _
example : tests check_beb278225c00_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十条（节选）　各级人民政府应当根据本地区经济社会发展水平和精神卫生工作需要，将精神卫生工作经费纳入年度财政预算，并逐年有所增长。
各级职责
-/
def check_75bf4d77c42c_40 : Rule := ⟨.localLevels, "各级人民政府", "根据本地区经济社会发展水平和精神卫生工作需要，将精神卫生工作经费纳入年度财政预算，并逐年有所增长", false⟩
theorem rule_75bf4d77c42c_40 (xs : List Entry) :
    review check_75bf4d77c42c_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75bf4d77c42c_40 x :=
  witness _ _
example : tests check_75bf4d77c42c_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十三条（节选）　任何单位和个人不得擅自改变良渚古城遗址保护区域内的水体、山体、土墩等地形地貌与历史风貌。
普遍禁止
-/
def check_89cebb83f849_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变良渚古城遗址保护区域内的水体、山体、土墩等地形地貌与历史风貌", true⟩
theorem rule_89cebb83f849_13 (xs : List Entry) :
    review check_89cebb83f849_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89cebb83f849_13 x :=
  witness _ _
example : tests check_89cebb83f849_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十一条（节选）　任何单位或者个人不得哄抢、私分、藏匿出土文物。
普遍禁止
-/
def check_89cebb83f849_21 : Rule := ⟨.publicActors, "任何单位或者个人", "哄抢、私分、藏匿出土文物", true⟩
theorem rule_89cebb83f849_21 (xs : List Entry) :
    review check_89cebb83f849_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89cebb83f849_21 x :=
  witness _ _
example : tests check_89cebb83f849_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十三条（节选）　任何单位和个人不得在湘湖度假区商业网点外揽客、兜售商品。
普遍禁止
-/
def check_88206e577cde_23 : Rule := ⟨.publicActors, "任何单位和个人", "在湘湖度假区商业网点外揽客、兜售商品", true⟩
theorem rule_88206e577cde_23 (xs : List Entry) :
    review check_88206e577cde_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88206e577cde_23 x :=
  witness _ _
example : tests check_88206e577cde_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十九条（节选）　任何单位和个人不得违反风景区规划擅自占用风景区林地、湿地或改变林地、湿地性质。
普遍禁止
-/
def check_c7039608f55f_19 : Rule := ⟨.publicActors, "任何单位和个人", "违反风景区规划擅自占用风景区林地、湿地或改变林地、湿地性质", true⟩
theorem rule_c7039608f55f_19 (xs : List Entry) :
    review check_c7039608f55f_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7039608f55f_19 x :=
  witness _ _
example : tests check_c7039608f55f_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第九条（节选）　任何单位和个人不得擅自移动或者破坏天目山保护区的界标和保护设施。
普遍禁止
-/
def check_8ae7a8bb0dd5_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏天目山保护区的界标和保护设施", true⟩
theorem rule_8ae7a8bb0dd5_9 (xs : List Entry) :
    review check_8ae7a8bb0dd5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ae7a8bb0dd5_9 x :=
  witness _ _
example : tests check_8ae7a8bb0dd5_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
