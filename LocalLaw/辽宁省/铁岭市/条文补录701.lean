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

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十一条（节选）　任何单位和个人不得阻止或者妨害垃圾收集、运输、处理设施的建设及正常运行。
普遍禁止
-/
def check_50c6c4896d6c_11 : Rule := ⟨.publicActors, "任何单位和个人", "阻止或者妨害垃圾收集、运输、处理设施的建设及正常运行", true⟩
theorem rule_50c6c4896d6c_11 (xs : List Entry) :
    review check_50c6c4896d6c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50c6c4896d6c_11 x :=
  witness _ _
example : tests check_50c6c4896d6c_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第二十二条（节选）　任何单位和个人不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行。
普遍禁止
-/
def check_833ce8ac83b0_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行", true⟩
theorem rule_833ce8ac83b0_22 (xs : List Entry) :
    review check_833ce8ac83b0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_833ce8ac83b0_22 x :=
  witness _ _
example : tests check_833ce8ac83b0_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十一条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_833ce8ac83b0_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_833ce8ac83b0_31 (xs : List Entry) :
    review check_833ce8ac83b0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_833ce8ac83b0_31 x :=
  witness _ _
example : tests check_833ce8ac83b0_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好新能源发展相关工作。
乡镇和街道职责
-/
def check_4799a4c8793f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好新能源发展相关工作", false⟩
theorem rule_4799a4c8793f_4 (xs : List Entry) :
    review check_4799a4c8793f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4799a4c8793f_4 x :=
  witness _ _
example : tests check_4799a4c8793f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十条（节选）　任何单位或者个人不得从事危害新能源基础设施安全的行为。
普遍禁止
-/
def check_4799a4c8793f_30 : Rule := ⟨.publicActors, "任何单位或者个人", "从事危害新能源基础设施安全的行为", true⟩
theorem rule_4799a4c8793f_30 (xs : List Entry) :
    review check_4799a4c8793f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4799a4c8793f_30 x :=
  witness _ _
example : tests check_4799a4c8793f_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府、有关部门做好气象灾害防御的宣传动员、应急演练、信息传递等工作。
村居委员会职责
-/
def check_fb081004fcea_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府、有关部门做好气象灾害防御的宣传动员、应急演练、信息传递等工作", false⟩
theorem rule_fb081004fcea_4 (xs : List Entry) :
    review check_fb081004fcea_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb081004fcea_4 x :=
  witness _ _
example : tests check_fb081004fcea_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十九条（节选）　任何单位和个人不得妨碍气象灾害救助活动。
普遍禁止
-/
def check_fb081004fcea_19 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍气象灾害救助活动", true⟩
theorem rule_fb081004fcea_19 (xs : List Entry) :
    review check_fb081004fcea_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb081004fcea_19 x :=
  witness _ _
example : tests check_fb081004fcea_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七条（节选）　居（村）民委员会应当协助街道办事处（乡镇人民政府）做好与物业管理有关的工作。
村居委员会职责
-/
def check_834934156f6d_7 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处（乡镇人民政府）做好与物业管理有关的工作", false⟩
theorem rule_834934156f6d_7 (xs : List Entry) :
    review check_834934156f6d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_834934156f6d_7 x :=
  witness _ _
example : tests check_834934156f6d_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第十二条（节选）　任何单位或者个人不得伪造、变造电动车号牌、行驶证和临时号牌、临时行驶证。
普遍禁止
-/
def check_9eb4f95aee79_12 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造电动车号牌、行驶证和临时号牌、临时行驶证", true⟩
theorem rule_9eb4f95aee79_12 (xs : List Entry) :
    review check_9eb4f95aee79_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eb4f95aee79_12 x :=
  witness _ _
example : tests check_9eb4f95aee79_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
