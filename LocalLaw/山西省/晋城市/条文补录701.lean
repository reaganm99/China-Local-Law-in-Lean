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

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好全域旅游发展相关工作。
乡镇和街道职责
-/
def check_97b272618250_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好全域旅游发展相关工作", false⟩
theorem rule_97b272618250_4 (xs : List Entry) :
    review check_97b272618250_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97b272618250_4 x :=
  witness _ _
example : tests check_97b272618250_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照规定职责做好辖区内体育场地设施管理工作。
乡镇和街道职责
-/
def check_3d0e9796345c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责做好辖区内体育场地设施管理工作", false⟩
theorem rule_3d0e9796345c_5 (xs : List Entry) :
    review check_3d0e9796345c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d0e9796345c_5 x :=
  witness _ _
example : tests check_3d0e9796345c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当依照国家建设档案管理的规定，建立农村自建房建设档案，做到一户一档，管理规范，永久保存。
乡镇和街道职责
-/
def check_f22978287496_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依照国家建设档案管理的规定，建立农村自建房建设档案，做到一户一档，管理规范，永久保存", false⟩
theorem rule_f22978287496_31 (xs : List Entry) :
    review check_f22978287496_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f22978287496_31 x :=
  witness _ _
example : tests check_f22978287496_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十七条（节选）　乡（镇）人民政府、街道办事处应当对排查时初步判断存在安全隐患的农村房屋，采取委托第三方机构、组织专家组或者部门工作组等多种方式，及时开展房屋安全性评估或者鉴定。
乡镇和街道职责
-/
def check_f22978287496_37 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对排查时初步判断存在安全隐患的农村房屋，采取委托第三方机构、组织专家组或者部门工作组等多种方式，及时开展房屋安全性评估或者鉴定", false⟩
theorem rule_f22978287496_37 (xs : List Entry) :
    review check_f22978287496_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f22978287496_37 x :=
  witness _ _
example : tests check_f22978287496_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在职责范围内做好基层医疗卫生相关工作，支持基层医疗卫生机构提供基层医疗卫生服务。
乡镇和街道职责
-/
def check_e566fd6e885a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内做好基层医疗卫生相关工作，支持基层医疗卫生机构提供基层医疗卫生服务", false⟩
theorem rule_e566fd6e885a_5 (xs : List Entry) :
    review check_e566fd6e885a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e566fd6e885a_5 x :=
  witness _ _
example : tests check_e566fd6e885a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好本行政区域内的机动车停车管理工作，指导村（居）民委员会、业主委员会开展停车自治，创新停车场共建共管共享模式，保障基本停车需求。
乡镇和街道职责
-/
def check_75f9b2eea2da_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好本行政区域内的机动车停车管理工作，指导村（居）民委员会、业主委员会开展停车自治，创新停车场共建共管共享模式，保障基本停车需求", false⟩
theorem rule_75f9b2eea2da_5 (xs : List Entry) :
    review check_75f9b2eea2da_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75f9b2eea2da_5 x :=
  witness _ _
example : tests check_75f9b2eea2da_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第九条（节选）　各级人民政府、村民委员会应当加强对村庄规划的宣传，引导村民参与村庄规划编制和建设工作。
各级职责
-/
def check_f1fafba5e8d3_9 : Rule := ⟨.localLevels, "各级人民政府、村民委员会", "加强对村庄规划的宣传，引导村民参与村庄规划编制和建设工作", false⟩
theorem rule_f1fafba5e8d3_9 (xs : List Entry) :
    review check_f1fafba5e8d3_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1fafba5e8d3_9 x :=
  witness _ _
example : tests check_f1fafba5e8d3_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十四条（节选）　任何单位或者个人不得擅自对经批准的村庄规划进行调整或者变更。
普遍禁止
-/
def check_f1fafba5e8d3_14 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自对经批准的村庄规划进行调整或者变更", true⟩
theorem rule_f1fafba5e8d3_14 (xs : List Entry) :
    review check_f1fafba5e8d3_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1fafba5e8d3_14 x :=
  witness _ _
example : tests check_f1fafba5e8d3_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第六条（节选）　村（居）民委员会应当将生活垃圾分类投放要求纳入村规民约、居民公约，组织动员辖区内单位和个人参与生活垃圾减量、分类工作。
村居委员会职责
-/
def check_f9da8cd4ec11_6 : Rule := ⟨.committees, "村（居）民委员会", "将生活垃圾分类投放要求纳入村规民约、居民公约，组织动员辖区内单位和个人参与生活垃圾减量、分类工作", false⟩
theorem rule_f9da8cd4ec11_6 (xs : List Entry) :
    review check_f9da8cd4ec11_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9da8cd4ec11_6 x :=
  witness _ _
example : tests check_f9da8cd4ec11_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当及时将数据汇总录入生活垃圾管理信息系统。
乡镇和街道职责
-/
def check_f9da8cd4ec11_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "及时将数据汇总录入生活垃圾管理信息系统", false⟩
theorem rule_f9da8cd4ec11_31 (xs : List Entry) :
    review check_f9da8cd4ec11_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9da8cd4ec11_31 x :=
  witness _ _
example : tests check_f9da8cd4ec11_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当制定生活垃圾定时定点集中投放实施计划，公示后组织实施。
乡镇和街道职责
-/
def check_f9da8cd4ec11_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "制定生活垃圾定时定点集中投放实施计划，公示后组织实施", false⟩
theorem rule_f9da8cd4ec11_32 (xs : List Entry) :
    review check_f9da8cd4ec11_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9da8cd4ec11_32 x :=
  witness _ _
example : tests check_f9da8cd4ec11_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当督促辖区单位落实电动车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_148d9875ddd9_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促辖区单位落实电动车的交通安全和消防安全责任", false⟩
theorem rule_148d9875ddd9_5 (xs : List Entry) :
    review check_148d9875ddd9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_148d9875ddd9_5 x :=
  witness _ _
example : tests check_148d9875ddd9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好电梯安全管理工作。
乡镇和街道职责
-/
def check_902c95b2f951_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好电梯安全管理工作", false⟩
theorem rule_902c95b2f951_4 (xs : List Entry) :
    review check_902c95b2f951_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_902c95b2f951_4 x :=
  witness _ _
example : tests check_902c95b2f951_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
