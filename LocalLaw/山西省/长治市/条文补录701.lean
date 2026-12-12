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

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当协助公安机关等部门做好养犬管理工作。
乡镇和街道职责
-/
def check_9dc1ad2a1490_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "协助公安机关等部门做好养犬管理工作", false⟩
theorem rule_9dc1ad2a1490_5 (xs : List Entry) :
    review check_9dc1ad2a1490_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9dc1ad2a1490_5 x :=
  witness _ _
example : tests check_9dc1ad2a1490_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织的功能和优势，做好养老服务工作。
村居委员会职责
-/
def check_2a31c16b0e0b_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织的功能和优势，做好养老服务工作", false⟩
theorem rule_2a31c16b0e0b_4 (xs : List Entry) :
    review check_2a31c16b0e0b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a31c16b0e0b_4 x :=
  witness _ _
example : tests check_2a31c16b0e0b_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处应当按照规定协助建设社区综合养老服务中心，在社区（村）建设养老服务站（点）等嵌入式养老服务设施，满足社区老年人基本需求。
乡镇和街道职责
-/
def check_2a31c16b0e0b_21 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定协助建设社区综合养老服务中心，在社区（村）建设养老服务站（点）等嵌入式养老服务设施，满足社区老年人基本需求", false⟩
theorem rule_2a31c16b0e0b_21 (xs : List Entry) :
    review check_2a31c16b0e0b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a31c16b0e0b_21 x :=
  witness _ _
example : tests check_2a31c16b0e0b_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定相关部门和人员负责文明行为促进工作。
乡镇和街道职责
-/
def check_44829883b391_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定相关部门和人员负责文明行为促进工作", false⟩
theorem rule_44829883b391_7 (xs : List Entry) :
    review check_44829883b391_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44829883b391_7 x :=
  witness _ _
example : tests check_44829883b391_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第六条（节选）　居民委员会、村民委员会应当将生活垃圾分类投放要求纳入居民公约、村规民约，协助督促辖区内居民做好生活垃圾分类管理工作。
村居委员会职责
-/
def check_49cfae28f287_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "将生活垃圾分类投放要求纳入居民公约、村规民约，协助督促辖区内居民做好生活垃圾分类管理工作", false⟩
theorem rule_49cfae28f287_6 (xs : List Entry) :
    review check_49cfae28f287_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49cfae28f287_6 x :=
  witness _ _
example : tests check_49cfae28f287_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当督促辖区内有关单位落实电动车的交通安全和消防安全管理责任。
乡镇和街道职责
-/
def check_f3ddab4cf500_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促辖区内有关单位落实电动车的交通安全和消防安全管理责任", false⟩
theorem rule_f3ddab4cf500_5 (xs : List Entry) :
    review check_f3ddab4cf500_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3ddab4cf500_5 x :=
  witness _ _
example : tests check_f3ddab4cf500_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好电梯安全管理工作。
乡镇和街道职责
-/
def check_c8d1b7493e21_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好电梯安全管理工作", false⟩
theorem rule_c8d1b7493e21_4 (xs : List Entry) :
    review check_c8d1b7493e21_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8d1b7493e21_4 x :=
  witness _ _
example : tests check_c8d1b7493e21_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
