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

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四条（节选）　居（村）民委员会应当协助街道办事处（乡镇人民政府）做好物业管理相关工作。
村居委员会职责
-/
def check_9df7081475d8_4 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处（乡镇人民政府）做好物业管理相关工作", false⟩
theorem rule_9df7081475d8_4 (xs : List Entry) :
    review check_9df7081475d8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df7081475d8_4 x :=
  witness _ _
example : tests check_9df7081475d8_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、损毁重要农村水体管护标志。
普遍禁止
-/
def check_29418b13b1a1_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁重要农村水体管护标志", true⟩
theorem rule_29418b13b1a1_11 (xs : List Entry) :
    review check_29418b13b1a1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29418b13b1a1_11 x :=
  witness _ _
example : tests check_29418b13b1a1_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当加强农村生活垃圾收集、运输和处理，防止生活垃圾污染农村水体。
乡镇和街道职责
-/
def check_29418b13b1a1_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强农村生活垃圾收集、运输和处理，防止生活垃圾污染农村水体", false⟩
theorem rule_29418b13b1a1_19 (xs : List Entry) :
    review check_29418b13b1a1_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29418b13b1a1_19 x :=
  witness _ _
example : tests check_29418b13b1a1_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第八条（节选）　任何单位和个人都不得损毁、侵占、破坏管线。
普遍禁止
-/
def check_2321b96cf4fd_8 : Rule := ⟨.publicActors, "任何单位和个人都", "损毁、侵占、破坏管线", true⟩
theorem rule_2321b96cf4fd_8 (xs : List Entry) :
    review check_2321b96cf4fd_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2321b96cf4fd_8 x :=
  witness _ _
example : tests check_2321b96cf4fd_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当明确安全生产监督管理机构，配备执法检查人员和必要的装备，依法对本辖区内的安全生产工作进行监督管理，指导村民委员会、居民委员会做好安全生产工作。
乡镇和街道职责
-/
def check_e7605cb52c4c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确安全生产监督管理机构，配备执法检查人员和必要的装备，依法对本辖区内的安全生产工作进行监督管理，指导村民委员会、居民委员会做好安全生产工作", false⟩
theorem rule_e7605cb52c4c_5 (xs : List Entry) :
    review check_e7605cb52c4c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7605cb52c4c_5 x :=
  witness _ _
example : tests check_e7605cb52c4c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照有关规定做好工业固体废物污染环境防治工作。
乡镇和街道职责
-/
def check_ba91a7143633_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定做好工业固体废物污染环境防治工作", false⟩
theorem rule_ba91a7143633_4 (xs : List Entry) :
    review check_ba91a7143633_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba91a7143633_4 x :=
  witness _ _
example : tests check_ba91a7143633_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照有关规定，做好文明行为促进工作。
乡镇和街道职责
-/
def check_8c9cd573149f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定，做好文明行为促进工作", false⟩
theorem rule_8c9cd573149f_5 (xs : List Entry) :
    review check_8c9cd573149f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c9cd573149f_5 x :=
  witness _ _
example : tests check_8c9cd573149f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第九条（节选）　任何单位和个人都应当学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力。
普遍义务
-/
def check_f98c956b8467_9 : Rule := ⟨.publicActors, "任何单位和个人都", "学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力", false⟩
theorem rule_f98c956b8467_9 (xs : List Entry) :
    review check_f98c956b8467_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f98c956b8467_9 x :=
  witness _ _
example : tests check_f98c956b8467_9 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、涂改或者破坏湿地保护标志。
普遍禁止
-/
def check_9c2b30aeec61_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、涂改或者破坏湿地保护标志", true⟩
theorem rule_9c2b30aeec61_14 (xs : List Entry) :
    review check_9c2b30aeec61_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c2b30aeec61_14 x :=
  witness _ _
example : tests check_9c2b30aeec61_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十七条（节选）　本市各级人民政府及其农业农村、文化广电和旅游、交通运输、商务等部门应当推动电子商务与休闲农业、乡村旅游以及农村特色产业深度融合，支持标准化、品牌化农产品电子商务供应链基地建设，建立健全适应农产品网络销售的供应链、运营服务和支撑保障体系。
各级职责
-/
def check_6b46de890ed9_27 : Rule := ⟨.localLevels, "本市各级人民政府及其农业农村、文化广电和旅游、交通运输、商务等部门", "推动电子商务与休闲农业、乡村旅游以及农村特色产业深度融合，支持标准化、品牌化农产品电子商务供应链基地建设，建立健全适应农产品网络销售的供应链、运营服务和支撑保障体系", false⟩
theorem rule_6b46de890ed9_27 (xs : List Entry) :
    review check_6b46de890ed9_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b46de890ed9_27 x :=
  witness _ _
example : tests check_6b46de890ed9_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
