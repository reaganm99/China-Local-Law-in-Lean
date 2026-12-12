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

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十七条（节选）　任何单位和个人不得利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害经营主体及其经营者的人格权益。
普遍禁止
-/
def check_1b1079f1390b_57 : Rule := ⟨.publicActors, "任何单位和个人", "利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害经营主体及其经营者的人格权益", true⟩
theorem rule_1b1079f1390b_57 (xs : List Entry) :
    review check_1b1079f1390b_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b1079f1390b_57 x :=
  witness _ _
example : tests check_1b1079f1390b_57 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十一条（节选）　本市各级人民政府应当结合实际，定期组织本地区学生运动会。
各级职责
-/
def check_d3c245e3de8e_31 : Rule := ⟨.localLevels, "本市各级人民政府", "结合实际，定期组织本地区学生运动会", false⟩
theorem rule_d3c245e3de8e_31 (xs : List Entry) :
    review check_d3c245e3de8e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3c245e3de8e_31 x :=
  witness _ _
example : tests check_d3c245e3de8e_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十九条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_b939f66f4944_39 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_b939f66f4944_39 (xs : List Entry) :
    review check_b939f66f4944_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b939f66f4944_39 x :=
  witness _ _
example : tests check_b939f66f4944_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十八条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁标志、标识。
普遍禁止
-/
def check_b939f66f4944_48 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁标志、标识", true⟩
theorem rule_b939f66f4944_48 (xs : List Entry) :
    review check_b939f66f4944_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b939f66f4944_48 x :=
  witness _ _
example : tests check_b939f66f4944_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第七条（节选）　村民委员会、居民委员会应当发挥基层群众自治组织作用，反映老年人的要求，维护老年人合法权益，为老年人服务。
村居委员会职责
-/
def check_6849e1409f67_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众自治组织作用，反映老年人的要求，维护老年人合法权益，为老年人服务", false⟩
theorem rule_6849e1409f67_7 (xs : List Entry) :
    review check_6849e1409f67_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6849e1409f67_7 x :=
  witness _ _
example : tests check_6849e1409f67_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十八条（节选）　各级人民政府及其有关部门应当发挥老年人在咨询建言方面的作用。
各级职责
-/
def check_6849e1409f67_28 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "发挥老年人在咨询建言方面的作用", false⟩
theorem rule_6849e1409f67_28 (xs : List Entry) :
    review check_6849e1409f67_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6849e1409f67_28 x :=
  witness _ _
example : tests check_6849e1409f67_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十四条（节选）　各级人民政府及有关部门应当促进居家养老优质产品应用推广，推动在有条件的街道、社区发展嵌入式康复辅助器具销售和租赁网点，提供用品展示、预约使用、指导教学、售后维修、回收利用等服务。
各级职责
-/
def check_6849e1409f67_44 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "促进居家养老优质产品应用推广，推动在有条件的街道、社区发展嵌入式康复辅助器具销售和租赁网点，提供用品展示、预约使用、指导教学、售后维修、回收利用等服务", false⟩
theorem rule_6849e1409f67_44 (xs : List Entry) :
    review check_6849e1409f67_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6849e1409f67_44 x :=
  witness _ _
example : tests check_6849e1409f67_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四条（节选）　村民委员会、居民委员会应当依法做好居民住宅区消防安全相关工作，协助镇人民政府、街道办事处、有关部门和单位开展相关工作。
村居委员会职责
-/
def check_245a87d91a38_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法做好居民住宅区消防安全相关工作，协助镇人民政府、街道办事处、有关部门和单位开展相关工作", false⟩
theorem rule_245a87d91a38_4 (xs : List Entry) :
    review check_245a87d91a38_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_245a87d91a38_4 x :=
  witness _ _
example : tests check_245a87d91a38_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十条（节选）　村民委员会、居民委员会应当组织对无人抚养、赡养、扶养或者监护的儿童、老年人、残疾人、精神障碍患者等特殊人群实施消防安全登记，开展针对性的消防安全教育，加强消防安全帮扶。
村居委员会职责
-/
def check_245a87d91a38_30 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织对无人抚养、赡养、扶养或者监护的儿童、老年人、残疾人、精神障碍患者等特殊人群实施消防安全登记，开展针对性的消防安全教育，加强消防安全帮扶", false⟩
theorem rule_245a87d91a38_30 (xs : List Entry) :
    review check_245a87d91a38_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_245a87d91a38_30 x :=
  witness _ _
example : tests check_245a87d91a38_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四十一条（节选）　村民委员会、居民委员会应当在镇人民政府、街道办事处的指导下，确定消防安全管理人，进行防火安全检查。
村居委员会职责
-/
def check_245a87d91a38_41 : Rule := ⟨.committees, "村民委员会、居民委员会", "在镇人民政府、街道办事处的指导下，确定消防安全管理人，进行防火安全检查", false⟩
theorem rule_245a87d91a38_41 (xs : List Entry) :
    review check_245a87d91a38_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_245a87d91a38_41 x :=
  witness _ _
example : tests check_245a87d91a38_41 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第六条（节选）　村（居）民委员会应当加强文明行为的宣传和引导，开展多种形式的精神文明建设活动。
村居委员会职责
-/
def check_7972025b1b45_6 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传和引导，开展多种形式的精神文明建设活动", false⟩
theorem rule_7972025b1b45_6 (xs : List Entry) :
    review check_7972025b1b45_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7972025b1b45_6 x :=
  witness _ _
example : tests check_7972025b1b45_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第八条（节选）　各级人民政府、有关部门应当加强水生态环境保护的宣传教育，倡导绿色低碳的生产生活方式。
各级职责
-/
def check_16696d088346_8 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "加强水生态环境保护的宣传教育，倡导绿色低碳的生产生活方式", false⟩
theorem rule_16696d088346_8 (xs : List Entry) :
    review check_16696d088346_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16696d088346_8 x :=
  witness _ _
example : tests check_16696d088346_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五条（节选）　村民委员会、居民委员会应当做好生活垃圾分类的宣传，动员、指导和督促村民、居民开展生活垃圾分类投放，推动将生活垃圾分类要求纳入村规民约、居民公约，协助镇人民政府、街道办事处做好生活垃圾分类管理工作。
村居委员会职责
-/
def check_677d81819e91_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "做好生活垃圾分类的宣传，动员、指导和督促村民、居民开展生活垃圾分类投放，推动将生活垃圾分类要求纳入村规民约、居民公约，协助镇人民政府、街道办事处做好生活垃圾分类管理工作", false⟩
theorem rule_677d81819e91_5 (xs : List Entry) :
    review check_677d81819e91_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_677d81819e91_5 x :=
  witness _ _
example : tests check_677d81819e91_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第十六条（节选）　任何单位和个人不得使用地桩、地锁、锥筒等障碍物擅自设置、占用道路停车泊位。
普遍禁止
-/
def check_924585373bff_16 : Rule := ⟨.publicActors, "任何单位和个人", "使用地桩、地锁、锥筒等障碍物擅自设置、占用道路停车泊位", true⟩
theorem rule_924585373bff_16 (xs : List Entry) :
    review check_924585373bff_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_924585373bff_16 x :=
  witness _ _
example : tests check_924585373bff_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
