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

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十六条（节选）　居民委员会、村民委员会应当协助开展对社区老年人家庭情况、健康状况和服务需求的调查统计工作，协助做好政府购买居家养老服务和养老服务评估公示等相关工作，组织开展文化娱乐、志愿服务等活动。
村居委员会职责
-/
def check_f9d788f9021c_26 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助开展对社区老年人家庭情况、健康状况和服务需求的调查统计工作，协助做好政府购买居家养老服务和养老服务评估公示等相关工作，组织开展文化娱乐、志愿服务等活动", false⟩
theorem rule_f9d788f9021c_26 (xs : List Entry) :
    review check_f9d788f9021c_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9d788f9021c_26 x :=
  witness _ _
example : tests check_f9d788f9021c_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_7605d4e0e6dc_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_7605d4e0e6dc_6 (xs : List Entry) :
    review check_7605d4e0e6dc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7605d4e0e6dc_6 x :=
  witness _ _
example : tests check_7605d4e0e6dc_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十七条（节选）　任何单位和个人不得对文登西洋参及其产品的质量、性能、功效等作虚假、夸大宣传。
普遍禁止
-/
def check_f1b72052fde5_37 : Rule := ⟨.publicActors, "任何单位和个人", "对文登西洋参及其产品的质量、性能、功效等作虚假、夸大宣传", true⟩
theorem rule_f1b72052fde5_37 (xs : List Entry) :
    review check_f1b72052fde5_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1b72052fde5_37 x :=
  witness _ _
example : tests check_f1b72052fde5_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十三条（节选）　任何单位和个人不得阻碍正在执行扑救森林火灾任务的森林防火车辆通过村道、村内街巷、机耕路等。
普遍禁止
-/
def check_58940e2b3e6b_23 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍正在执行扑救森林火灾任务的森林防火车辆通过村道、村内街巷、机耕路等", true⟩
theorem rule_58940e2b3e6b_23 (xs : List Entry) :
    review check_58940e2b3e6b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58940e2b3e6b_23 x :=
  witness _ _
example : tests check_58940e2b3e6b_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十六条（节选）　任何单位和个人不得编造、散布有关海上险情或者搜寻救助的虚假信息。
普遍禁止
-/
def check_8fc48d1f0467_46 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布有关海上险情或者搜寻救助的虚假信息", true⟩
theorem rule_8fc48d1f0467_46 (xs : List Entry) :
    review check_8fc48d1f0467_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fc48d1f0467_46 x :=
  witness _ _
example : tests check_8fc48d1f0467_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十五条（节选）　任何单位和个人不得损毁或者破坏海岸带防灾减灾设施设备。
普遍禁止
-/
def check_329ec2c4b1d8_25 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者破坏海岸带防灾减灾设施设备", true⟩
theorem rule_329ec2c4b1d8_25 (xs : List Entry) :
    review check_329ec2c4b1d8_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_329ec2c4b1d8_25 x :=
  witness _ _
example : tests check_329ec2c4b1d8_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十一条（节选）　任何单位和个人都应当遵守城市容貌标准和城市管理规范。
普遍义务
-/
def check_a351da003a05_31 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守城市容貌标准和城市管理规范", false⟩
theorem rule_a351da003a05_31 (xs : List Entry) :
    review check_a351da003a05_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a351da003a05_31 x :=
  witness _ _
example : tests check_a351da003a05_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
