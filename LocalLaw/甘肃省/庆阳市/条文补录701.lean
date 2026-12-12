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

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十三条（节选）　任何单位和个人不得擅自挪移、破坏或者拆除停车电子收费设备设施。
普遍禁止
-/
def check_75c11ec3df8f_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自挪移、破坏或者拆除停车电子收费设备设施", true⟩
theorem rule_75c11ec3df8f_23 (xs : List Entry) :
    review check_75c11ec3df8f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75c11ec3df8f_23 x :=
  witness _ _
example : tests check_75c11ec3df8f_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助县（区）住房和城乡建设部门做好监督管理工作。
乡镇和街道职责
-/
def check_a9765f70e928_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助县（区）住房和城乡建设部门做好监督管理工作", false⟩
theorem rule_a9765f70e928_3 (xs : List Entry) :
    review check_a9765f70e928_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9765f70e928_3 x :=
  witness _ _
example : tests check_a9765f70e928_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当指导和协助村民委员会、居民委员会根据实际需要，建立禁牧管护组织，配备或者聘用专职、兼职管护人员，明确管护的义务和责任，实行禁牧承包责任制。
乡镇和街道职责
-/
def check_bfba18517205_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导和协助村民委员会、居民委员会根据实际需要，建立禁牧管护组织，配备或者聘用专职、兼职管护人员，明确管护的义务和责任，实行禁牧承包责任制", false⟩
theorem rule_bfba18517205_9 (xs : List Entry) :
    review check_bfba18517205_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfba18517205_9 x :=
  witness _ _
example : tests check_bfba18517205_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
