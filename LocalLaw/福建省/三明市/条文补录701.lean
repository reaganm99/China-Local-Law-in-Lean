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

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好辖区公共文明行为促进工作。
乡镇和街道职责
-/
def check_1ad5a704dfeb_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好辖区公共文明行为促进工作", false⟩
theorem rule_1ad5a704dfeb_5 (xs : List Entry) :
    review check_1ad5a704dfeb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ad5a704dfeb_5 x :=
  witness _ _
example : tests check_1ad5a704dfeb_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当引导农村居民及时更换户内老化电气线路，安装电器保护装置，科学使用电器。
乡镇和街道职责
-/
def check_5ce5789478fa_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "引导农村居民及时更换户内老化电气线路，安装电器保护装置，科学使用电器", false⟩
theorem rule_5ce5789478fa_9 (xs : List Entry) :
    review check_5ce5789478fa_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ce5789478fa_9 x :=
  witness _ _
example : tests check_5ce5789478fa_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当加强针对农村独居老人、留守儿童、残疾人等特殊人群的消防安全巡护。
乡镇和街道职责
-/
def check_5ce5789478fa_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强针对农村独居老人、留守儿童、残疾人等特殊人群的消防安全巡护", false⟩
theorem rule_5ce5789478fa_13 (xs : List Entry) :
    review check_5ce5789478fa_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ce5789478fa_13 x :=
  witness _ _
example : tests check_5ce5789478fa_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第二十条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识、监测预警装置。
普遍禁止
-/
def check_53a1c2d03c6e_20 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识、监测预警装置", true⟩
theorem rule_53a1c2d03c6e_20 (xs : List Entry) :
    review check_53a1c2d03c6e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53a1c2d03c6e_20 x :=
  witness _ _
example : tests check_53a1c2d03c6e_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
