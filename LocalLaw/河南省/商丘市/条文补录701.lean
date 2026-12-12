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

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责分工做好本行政区域内城区河道保护管理工作。
乡镇和街道职责
-/
def check_dc52aa856450_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责分工做好本行政区域内城区河道保护管理工作", false⟩
theorem rule_dc52aa856450_3 (xs : List Entry) :
    review check_dc52aa856450_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc52aa856450_3 x :=
  witness _ _
example : tests check_dc52aa856450_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内，做好优化营商环境工作。
乡镇和街道职责
-/
def check_fb1d9cc573bc_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内，做好优化营商环境工作", false⟩
theorem rule_fb1d9cc573bc_4 (xs : List Entry) :
    review check_fb1d9cc573bc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb1d9cc573bc_4 x :=
  witness _ _
example : tests check_fb1d9cc573bc_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十八条（节选）　任何单位和个人不得擅自在城市道路和公共场地设置地桩、地锁等障碍物或者禁停、禁行标识标牌。
普遍禁止
-/
def check_a6c9aa1e22f1_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城市道路和公共场地设置地桩、地锁等障碍物或者禁停、禁行标识标牌", true⟩
theorem rule_a6c9aa1e22f1_18 (xs : List Entry) :
    review check_a6c9aa1e22f1_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6c9aa1e22f1_18 x :=
  witness _ _
example : tests check_a6c9aa1e22f1_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十一条（节选）　任何单位和个人不得擅自占用城市道路、公共场地从事经营活动。
普遍禁止
-/
def check_a6c9aa1e22f1_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市道路、公共场地从事经营活动", true⟩
theorem rule_a6c9aa1e22f1_21 (xs : List Entry) :
    review check_a6c9aa1e22f1_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6c9aa1e22f1_21 x :=
  witness _ _
example : tests check_a6c9aa1e22f1_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十五条（节选）　任何单位和个人应当按照规定的时间、地点、方式倾倒和投放、清运生活垃圾。
普遍义务
-/
def check_a6c9aa1e22f1_35 : Rule := ⟨.publicActors, "任何单位和个人", "按照规定的时间、地点、方式倾倒和投放、清运生活垃圾", false⟩
theorem rule_a6c9aa1e22f1_35 (xs : List Entry) :
    review check_a6c9aa1e22f1_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6c9aa1e22f1_35 x :=
  witness _ _
example : tests check_a6c9aa1e22f1_35 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第六条（节选）　居民委员会、村民委员会应当积极组织社区（村）和辖区单位开展文明共建，构建和谐社会关系。
村居委员会职责
-/
def check_441ce5c388cc_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "积极组织社区（村）和辖区单位开展文明共建，构建和谐社会关系", false⟩
theorem rule_441ce5c388cc_6 (xs : List Entry) :
    review check_441ce5c388cc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_441ce5c388cc_6 x :=
  witness _ _
example : tests check_441ce5c388cc_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当明确承担气象灾害防御职责的机构和人员，将气象灾害防御纳入网格化管理，及时传递预警信息，落实气象灾害防御措施。
乡镇和街道职责
-/
def check_ee5e55183f5b_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确承担气象灾害防御职责的机构和人员，将气象灾害防御纳入网格化管理，及时传递预警信息，落实气象灾害防御措施", false⟩
theorem rule_ee5e55183f5b_3 (xs : List Entry) :
    review check_ee5e55183f5b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee5e55183f5b_3 x :=
  witness _ _
example : tests check_ee5e55183f5b_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好灾情调查和报告等工作。
乡镇和街道职责
-/
def check_ee5e55183f5b_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好灾情调查和报告等工作", false⟩
theorem rule_ee5e55183f5b_23 (xs : List Entry) :
    review check_ee5e55183f5b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee5e55183f5b_23 x :=
  witness _ _
example : tests check_ee5e55183f5b_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂污、篡改、损毁纪念标识或者保护标识。
普遍禁止
-/
def check_797cf8e6ff6f_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、篡改、损毁纪念标识或者保护标识", true⟩
theorem rule_797cf8e6ff6f_11 (xs : List Entry) :
    review check_797cf8e6ff6f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_797cf8e6ff6f_11 x :=
  witness _ _
example : tests check_797cf8e6ff6f_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
