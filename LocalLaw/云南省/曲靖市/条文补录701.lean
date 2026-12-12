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

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当建立乡村清洁违法行为的举报、受理、处理等制度。
乡镇和街道职责
-/
def check_7eb5eaa6fd6e_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立乡村清洁违法行为的举报、受理、处理等制度", false⟩
theorem rule_7eb5eaa6fd6e_14 (xs : List Entry) :
    review check_7eb5eaa6fd6e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7eb5eaa6fd6e_14 x :=
  witness _ _
example : tests check_7eb5eaa6fd6e_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当建立综合养老服务中心，发挥平台作用，整合日间照料、短期托养、社区（村）助餐、医养结合、养老顾问等养老服务资源，提供综合性养老服务支持。
乡镇和街道职责
-/
def check_05e5cb713eb2_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立综合养老服务中心，发挥平台作用，整合日间照料、短期托养、社区（村）助餐、医养结合、养老顾问等养老服务资源，提供综合性养老服务支持", false⟩
theorem rule_05e5cb713eb2_18 (xs : List Entry) :
    review check_05e5cb713eb2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05e5cb713eb2_18 x :=
  witness _ _
example : tests check_05e5cb713eb2_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十三条（节选）　村（居）民委员会应当健全人民调解组织，组织人民调解员、网格管理员、社区（村）工作者、法律顾问等，就地预防、排查、化解纠纷。
村居委员会职责
-/
def check_4a84919ae7a7_13 : Rule := ⟨.committees, "村（居）民委员会", "健全人民调解组织，组织人民调解员、网格管理员、社区（村）工作者、法律顾问等，就地预防、排查、化解纠纷", false⟩
theorem rule_4a84919ae7a7_13 (xs : List Entry) :
    review check_4a84919ae7a7_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a84919ae7a7_13 x :=
  witness _ _
example : tests check_4a84919ae7a7_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第九条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助开展文明行为促进工作。
村居委员会职责
-/
def check_d9f392250866_9 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助开展文明行为促进工作", false⟩
theorem rule_d9f392250866_9 (xs : List Entry) :
    review check_d9f392250866_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9f392250866_9 x :=
  witness _ _
example : tests check_d9f392250866_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十六条（节选）　任何单位和个人不得擅自移动、损坏、掩盖界桩或者标识牌。
普遍禁止
-/
def check_619024c77c1d_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损坏、掩盖界桩或者标识牌", true⟩
theorem rule_619024c77c1d_16 (xs : List Entry) :
    review check_619024c77c1d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_619024c77c1d_16 x :=
  witness _ _
example : tests check_619024c77c1d_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十四条（节选）　任何组织和个人不得涂污、损毁，擅自设置、移动红色资源纪念标识或者保护标识。
普遍禁止
-/
def check_aa0101900a5b_14 : Rule := ⟨.publicActors, "任何组织和个人", "涂污、损毁，擅自设置、移动红色资源纪念标识或者保护标识", true⟩
theorem rule_aa0101900a5b_14 (xs : List Entry) :
    review check_aa0101900a5b_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa0101900a5b_14 x :=
  witness _ _
example : tests check_aa0101900a5b_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十六条（节选）　任何单位和个人不得擅自损毁、改变或者移动集中式饮用水水源保护区的地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_d30f74bd1776_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自损毁、改变或者移动集中式饮用水水源保护区的地理界标、警示标志和隔离防护设施", true⟩
theorem rule_d30f74bd1776_16 (xs : List Entry) :
    review check_d30f74bd1776_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d30f74bd1776_16 x :=
  witness _ _
example : tests check_d30f74bd1776_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
