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

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处应当通过改造提升或者新建老年食堂、设置社区助餐服务点以及委托社会餐饮企业送餐上门等方式，为居家老年人提供就餐、送餐服务。
乡镇和街道职责
-/
def check_30d928cca349_20 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "通过改造提升或者新建老年食堂、设置社区助餐服务点以及委托社会餐饮企业送餐上门等方式，为居家老年人提供就餐、送餐服务", false⟩
theorem rule_30d928cca349_20 (xs : List Entry) :
    review check_30d928cca349_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30d928cca349_20 x :=
  witness _ _
example : tests check_30d928cca349_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第四条（节选）　村（居）民委员会应当协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_dcc52cd1a220_4 : Rule := ⟨.committees, "村（居）民委员会", "协助开展扬尘污染防治工作", false⟩
theorem rule_dcc52cd1a220_4 (xs : List Entry) :
    review check_dcc52cd1a220_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcc52cd1a220_4 x :=
  witness _ _
example : tests check_dcc52cd1a220_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡（镇）人民政府做好物业管理有关工作。
村居委员会职责
-/
def check_515ba591fc22_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡（镇）人民政府做好物业管理有关工作", false⟩
theorem rule_515ba591fc22_5 (xs : List Entry) :
    review check_515ba591fc22_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_515ba591fc22_5 x :=
  witness _ _
example : tests check_515ba591fc22_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十五条（节选）　各级人民政府应当给予红色文化名村、名乡（镇）在日常管理、基础设施、产业培育、人才培养等方面政策和资金支持。
各级职责
-/
def check_73fbb7c1012e_15 : Rule := ⟨.localLevels, "各级人民政府", "给予红色文化名村、名乡（镇）在日常管理、基础设施、产业培育、人才培养等方面政策和资金支持", false⟩
theorem rule_73fbb7c1012e_15 (xs : List Entry) :
    review check_73fbb7c1012e_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73fbb7c1012e_15 x :=
  witness _ _
example : tests check_73fbb7c1012e_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
