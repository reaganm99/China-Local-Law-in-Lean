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

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第六条（节选）　各级人民政府应当制定优惠和激励措施，引导鼓励社会资本参与农村牧区人居环境治理，鼓励社会各界向农村牧区人居环境治理事业捐赠资金和设施设备。
各级职责
-/
def check_8447f03c27c9_6 : Rule := ⟨.localLevels, "各级人民政府", "制定优惠和激励措施，引导鼓励社会资本参与农村牧区人居环境治理，鼓励社会各界向农村牧区人居环境治理事业捐赠资金和设施设备", false⟩
theorem rule_8447f03c27c9_6 (xs : List Entry) :
    review check_8447f03c27c9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8447f03c27c9_6 x :=
  witness _ _
example : tests check_8447f03c27c9_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十一条（节选）　任何组织和个人不得擅自设立旅游景点从事经营活动。
普遍禁止
-/
def check_d778c271d5ab_11 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设立旅游景点从事经营活动", true⟩
theorem rule_d778c271d5ab_11 (xs : List Entry) :
    review check_d778c271d5ab_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d778c271d5ab_11 x :=
  witness _ _
example : tests check_d778c271d5ab_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第八条（节选）　任何单位和个人不得擅自投放共享电动自行车。
普遍禁止
-/
def check_0519e3739ad1_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自投放共享电动自行车", true⟩
theorem rule_0519e3739ad1_8 (xs : List Entry) :
    review check_0519e3739ad1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0519e3739ad1_8 x :=
  witness _ _
example : tests check_0519e3739ad1_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第五条（节选）　各级人民政府应当实行禁牧休牧和草畜平衡工作目标责任考核制度。
各级职责
-/
def check_eb9d6bd10dd5_5 : Rule := ⟨.localLevels, "各级人民政府", "实行禁牧休牧和草畜平衡工作目标责任考核制度", false⟩
theorem rule_eb9d6bd10dd5_5 (xs : List Entry) :
    review check_eb9d6bd10dd5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb9d6bd10dd5_5 x :=
  witness _ _
example : tests check_eb9d6bd10dd5_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
