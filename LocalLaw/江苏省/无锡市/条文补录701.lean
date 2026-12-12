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

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十条（节选）　任何单位和个人不得擅自占用公共交通设施用地或者改变用途。
普遍禁止
-/
def check_2d1b19d5a5cd_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用公共交通设施用地或者改变用途", true⟩
theorem rule_2d1b19d5a5cd_10 (xs : List Entry) :
    review check_2d1b19d5a5cd_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d1b19d5a5cd_10 x :=
  witness _ _
example : tests check_2d1b19d5a5cd_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十九条（节选）　任何单位和个人不得擅自增设、变更或者撤销站点、站牌。
普遍禁止
-/
def check_2d1b19d5a5cd_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自增设、变更或者撤销站点、站牌", true⟩
theorem rule_2d1b19d5a5cd_29 (xs : List Entry) :
    review check_2d1b19d5a5cd_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d1b19d5a5cd_29 x :=
  witness _ _
example : tests check_2d1b19d5a5cd_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五十条（节选）　任何单位和个人不得侵占或者挪用治理资金。
普遍禁止
-/
def check_3f1138a69e6d_50 : Rule := ⟨.publicActors, "任何单位和个人", "侵占或者挪用治理资金", true⟩
theorem rule_3f1138a69e6d_50 (xs : List Entry) :
    review check_3f1138a69e6d_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f1138a69e6d_50 x :=
  witness _ _
example : tests check_3f1138a69e6d_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五十七条（节选）　村民委员会、居民委员会应当协助镇人民政府、街道办事处，做好安全生产宣传、教育、监督检查和生产安全事故善后处理工作，并及时向当地人民政府或者有关部门报告发现的安全生产违法行为和事故隐患。
村居委员会职责
-/
def check_3f1138a69e6d_57 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助镇人民政府、街道办事处，做好安全生产宣传、教育、监督检查和生产安全事故善后处理工作，并及时向当地人民政府或者有关部门报告发现的安全生产违法行为和事故隐患", false⟩
theorem rule_3f1138a69e6d_57 (xs : List Entry) :
    review check_3f1138a69e6d_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f1138a69e6d_57 x :=
  witness _ _
example : tests check_3f1138a69e6d_57 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十五条（节选）　任何组织、个人不得编造、传播安全生产虚假信息或者为制作、复制、发布、传播虚假信息提供技术、设备支持或者其他帮助。
普遍禁止
-/
def check_3f1138a69e6d_75 : Rule := ⟨.publicActors, "任何组织、个人", "编造、传播安全生产虚假信息或者为制作、复制、发布、传播虚假信息提供技术、设备支持或者其他帮助", true⟩
theorem rule_3f1138a69e6d_75 (xs : List Entry) :
    review check_3f1138a69e6d_75 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f1138a69e6d_75 x :=
  witness _ _
example : tests check_3f1138a69e6d_75 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第六条（节选）　村民委员会、居民委员会应当发挥基层群众自治组织作用，协助镇人民政府、街道办事处做好居家养老服务工作。
村居委员会职责
-/
def check_61d4f2868fa2_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众自治组织作用，协助镇人民政府、街道办事处做好居家养老服务工作", false⟩
theorem rule_61d4f2868fa2_6 (xs : List Entry) :
    review check_61d4f2868fa2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61d4f2868fa2_6 x :=
  witness _ _
example : tests check_61d4f2868fa2_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十四条（节选）　村民委员会、居民委员会应当协助登记居家老年人健康状况、家庭情况等基本信息，调查反映老年人的服务需求，收集处理村民、居民对居家养老服务的意见建议。
村居委员会职责
-/
def check_61d4f2868fa2_24 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助登记居家老年人健康状况、家庭情况等基本信息，调查反映老年人的服务需求，收集处理村民、居民对居家养老服务的意见建议", false⟩
theorem rule_61d4f2868fa2_24 (xs : List Entry) :
    review check_61d4f2868fa2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61d4f2868fa2_24 x :=
  witness _ _
example : tests check_61d4f2868fa2_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第六条（节选）　任何单位和个人都应当自觉维护市容和环境卫生，尊重市容环卫工作人员及其劳动。
普遍义务
-/
def check_c19bf90261c5_6 : Rule := ⟨.publicActors, "任何单位和个人都", "自觉维护市容和环境卫生，尊重市容环卫工作人员及其劳动", false⟩
theorem rule_c19bf90261c5_6 (xs : List Entry) :
    review check_c19bf90261c5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c19bf90261c5_6 x :=
  witness _ _
example : tests check_c19bf90261c5_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十条（节选）　村民委员会、居民委员会应当组织村（居）民制定村规民约、居民公约，弘扬新乡贤文化，倡导诚实守信、崇德向善、邻里守望，培育低碳、环保、健康、文明的生活方式。
村居委员会职责
-/
def check_f8e4ccbfedfb_40 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织村（居）民制定村规民约、居民公约，弘扬新乡贤文化，倡导诚实守信、崇德向善、邻里守望，培育低碳、环保、健康、文明的生活方式", false⟩
theorem rule_f8e4ccbfedfb_40 (xs : List Entry) :
    review check_f8e4ccbfedfb_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8e4ccbfedfb_40 x :=
  witness _ _
example : tests check_f8e4ccbfedfb_40 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十八条（节选）　任何单位和个人不得妨碍和阻挠测绘人员依法从事测绘活动。
普遍禁止
-/
def check_e4502911af3b_18 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍和阻挠测绘人员依法从事测绘活动", true⟩
theorem rule_e4502911af3b_18 (xs : List Entry) :
    review check_e4502911af3b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4502911af3b_18 x :=
  witness _ _
example : tests check_e4502911af3b_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十九条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_9e42d22ba14c_19 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_9e42d22ba14c_19 (xs : List Entry) :
    review check_9e42d22ba14c_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e42d22ba14c_19 x :=
  witness _ _
example : tests check_9e42d22ba14c_19 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第二十二条（节选）　各级人民政府应当加强对生活垃圾分类指导员的培训，提高生活垃圾分类指导员的业务能力。
各级职责
-/
def check_9e42d22ba14c_22 : Rule := ⟨.localLevels, "各级人民政府", "加强对生活垃圾分类指导员的培训，提高生活垃圾分类指导员的业务能力", false⟩
theorem rule_9e42d22ba14c_22 (xs : List Entry) :
    review check_9e42d22ba14c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e42d22ba14c_22 x :=
  witness _ _
example : tests check_9e42d22ba14c_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十一条（节选）　各级人民政府应当创造公平就业环境。
各级职责
-/
def check_1b9d89d6a25f_31 : Rule := ⟨.localLevels, "各级人民政府", "创造公平就业环境", false⟩
theorem rule_1b9d89d6a25f_31 (xs : List Entry) :
    review check_1b9d89d6a25f_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b9d89d6a25f_31 x :=
  witness _ _
example : tests check_1b9d89d6a25f_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十二条（节选）　各级人民政府应当在财政预算中安排资金，扶持蔬菜基地开发和建设，并制定特殊政策，引导、鼓励生产经营者对蔬菜基地建设增加投入。
各级职责
-/
def check_94962c93f18d_12 : Rule := ⟨.localLevels, "各级人民政府", "在财政预算中安排资金，扶持蔬菜基地开发和建设，并制定特殊政策，引导、鼓励生产经营者对蔬菜基地建设增加投入", false⟩
theorem rule_94962c93f18d_12 (xs : List Entry) :
    review check_94962c93f18d_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94962c93f18d_12 x :=
  witness _ _
example : tests check_94962c93f18d_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
