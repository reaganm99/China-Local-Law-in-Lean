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

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十九条（节选）　各级人民政府应当加强行政执法人员培训，提高行政执法水平，强化行政执法监督，促进严格规范公正文明执法。
各级职责
-/
def check_5f37970b3d5d_49 : Rule := ⟨.localLevels, "各级人民政府", "加强行政执法人员培训，提高行政执法水平，强化行政执法监督，促进严格规范公正文明执法", false⟩
theorem rule_5f37970b3d5d_49 (xs : List Entry) :
    review check_5f37970b3d5d_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f37970b3d5d_49 x :=
  witness _ _
example : tests check_5f37970b3d5d_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁历史建筑保护标志。
普遍禁止
-/
def check_80df0ed8ef3c_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁历史建筑保护标志", true⟩
theorem rule_80df0ed8ef3c_11 (xs : List Entry) :
    review check_80df0ed8ef3c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80df0ed8ef3c_11 x :=
  witness _ _
example : tests check_80df0ed8ef3c_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、镇人民政府开展市容和环境卫生管理工作，及时发现、报告辖区内市容和环境卫生工作中存在的问题，并配合有关部门进行处理。
村居委员会职责
-/
def check_da9342de2aa1_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、镇人民政府开展市容和环境卫生管理工作，及时发现、报告辖区内市容和环境卫生工作中存在的问题，并配合有关部门进行处理", false⟩
theorem rule_da9342de2aa1_5 (xs : List Entry) :
    review check_da9342de2aa1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da9342de2aa1_5 x :=
  witness _ _
example : tests check_da9342de2aa1_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十四条（节选）　任何单位和个人不得擅自占用、损坏环境卫生设施。
普遍禁止
-/
def check_da9342de2aa1_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、损坏环境卫生设施", true⟩
theorem rule_da9342de2aa1_34 (xs : List Entry) :
    review check_da9342de2aa1_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da9342de2aa1_34 x :=
  witness _ _
example : tests check_da9342de2aa1_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十一条（节选）　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾。
普遍禁止
-/
def check_da9342de2aa1_41 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、抛撒或者堆放建筑垃圾", true⟩
theorem rule_da9342de2aa1_41 (xs : List Entry) :
    review check_da9342de2aa1_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da9342de2aa1_41 x :=
  witness _ _
example : tests check_da9342de2aa1_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府及其有关部门、精神文明建设委员会办事机构的要求，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_ac42e859a8df_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府及其有关部门、精神文明建设委员会办事机构的要求，负责本辖区内的文明行为促进工作", false⟩
theorem rule_ac42e859a8df_4 (xs : List Entry) :
    review check_ac42e859a8df_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac42e859a8df_4 x :=
  witness _ _
example : tests check_ac42e859a8df_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第五条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_ac42e859a8df_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_ac42e859a8df_5 (xs : List Entry) :
    review check_ac42e859a8df_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac42e859a8df_5 x :=
  witness _ _
example : tests check_ac42e859a8df_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
