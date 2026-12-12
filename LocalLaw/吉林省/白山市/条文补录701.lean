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

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处应当科学管控农村生产生活用火。
乡镇和街道职责
-/
def check_1b4b68a579c9_19 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "科学管控农村生产生活用火", false⟩
theorem rule_1b4b68a579c9_19 (xs : List Entry) :
    review check_1b4b68a579c9_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b4b68a579c9_19 x :=
  witness _ _
example : tests check_1b4b68a579c9_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第四条（节选）　村民委员会、居民委员会应当协助做好室外公共体育设施相关工作。
村居委员会职责
-/
def check_c542d4b2f023_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好室外公共体育设施相关工作", false⟩
theorem rule_c542d4b2f023_4 (xs : List Entry) :
    review check_c542d4b2f023_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c542d4b2f023_4 x :=
  witness _ _
example : tests check_c542d4b2f023_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助开展文明行为促进工作。
村居委员会职责
-/
def check_bc323a212755_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助开展文明行为促进工作", false⟩
theorem rule_bc323a212755_5 (xs : List Entry) :
    review check_bc323a212755_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc323a212755_5 x :=
  witness _ _
example : tests check_bc323a212755_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强本行政区域内浑江流域水环境保护工作。
乡镇和街道职责
-/
def check_d69535dbb2d1_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强本行政区域内浑江流域水环境保护工作", false⟩
theorem rule_d69535dbb2d1_4 (xs : List Entry) :
    review check_d69535dbb2d1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d69535dbb2d1_4 x :=
  witness _ _
example : tests check_d69535dbb2d1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本行政区域内燃放烟花爆竹管理工作。
乡镇和街道职责
-/
def check_847742aa417b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本行政区域内燃放烟花爆竹管理工作", false⟩
theorem rule_847742aa417b_4 (xs : List Entry) :
    review check_847742aa417b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_847742aa417b_4 x :=
  witness _ _
example : tests check_847742aa417b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十二条（节选）　各级人民政府应当引导和鼓励企业、个人和其他经济组织开展大宗工业固体废物综合利用。
各级职责
-/
def check_5aec7c0eed10_12 : Rule := ⟨.localLevels, "各级人民政府", "引导和鼓励企业、个人和其他经济组织开展大宗工业固体废物综合利用", false⟩
theorem rule_5aec7c0eed10_12 (xs : List Entry) :
    review check_5aec7c0eed10_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5aec7c0eed10_12 x :=
  witness _ _
example : tests check_5aec7c0eed10_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第九条（节选）　任何单位和个人不得移动、占用、损毁、涂改水源保护区防护网、监控设备、界桩、界碑和警示标志。
普遍禁止
-/
def check_4c3cfbd4396d_9 : Rule := ⟨.publicActors, "任何单位和个人", "移动、占用、损毁、涂改水源保护区防护网、监控设备、界桩、界碑和警示标志", true⟩
theorem rule_4c3cfbd4396d_9 (xs : List Entry) :
    review check_4c3cfbd4396d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c3cfbd4396d_9 x :=
  witness _ _
example : tests check_4c3cfbd4396d_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第六条（节选）　任何单位和个人不得擅自从事餐厨垃圾收运、处理活动。
普遍禁止
-/
def check_807655db570e_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自从事餐厨垃圾收运、处理活动", true⟩
theorem rule_807655db570e_6 (xs : List Entry) :
    review check_807655db570e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_807655db570e_6 x :=
  witness _ _
example : tests check_807655db570e_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
