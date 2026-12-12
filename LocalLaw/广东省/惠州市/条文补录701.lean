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

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织协调居民委员会、村民委员会等做好本辖区流浪犬只的控制和处置工作，配合有关部门开展养犬登记、免疫等工作。
乡镇和街道职责
-/
def check_88a671645e71_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调居民委员会、村民委员会等做好本辖区流浪犬只的控制和处置工作，配合有关部门开展养犬登记、免疫等工作", false⟩
theorem rule_88a671645e71_4 (xs : List Entry) :
    review check_88a671645e71_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88a671645e71_4 x :=
  witness _ _
example : tests check_88a671645e71_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第六条（节选）　居民委员会、村民委员会应当监督公约的执行。
村居委员会职责
-/
def check_88a671645e71_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "监督公约的执行", false⟩
theorem rule_88a671645e71_6 (xs : List Entry) :
    review check_88a671645e71_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88a671645e71_6 x :=
  witness _ _
example : tests check_88a671645e71_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十九条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
普遍禁止
-/
def check_635bac02ae35_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志", true⟩
theorem rule_635bac02ae35_29 (xs : List Entry) :
    review check_635bac02ae35_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_635bac02ae35_29 x :=
  witness _ _
example : tests check_635bac02ae35_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第三十条（节选）　县级以上人民政府应当依据保护规划的要求，组织建设和完善历史城区、历史文化街区、历史建筑相关道路、供水、排水、供电、环卫、消防等基础设施。
县级以上职责
-/
def check_635bac02ae35_30 : Rule := ⟨.countyUp, "县级以上人民政府", "依据保护规划的要求，组织建设和完善历史城区、历史文化街区、历史建筑相关道路、供水、排水、供电、环卫、消防等基础设施", false⟩
theorem rule_635bac02ae35_30 (xs : List Entry) :
    review check_635bac02ae35_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_635bac02ae35_30 x :=
  witness _ _
example : tests check_635bac02ae35_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第三条（节选）　村（居）民委员会应当及时劝阻、报告区域内扬尘污染行为，协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_48f6f62d7d98_3 : Rule := ⟨.committees, "村（居）民委员会", "及时劝阻、报告区域内扬尘污染行为，协助开展扬尘污染防治工作", false⟩
theorem rule_48f6f62d7d98_3 (xs : List Entry) :
    review check_48f6f62d7d98_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48f6f62d7d98_3 x :=
  witness _ _
example : tests check_48f6f62d7d98_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_43dc1652ebf3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区的文明行为促进工作", false⟩
theorem rule_43dc1652ebf3_4 (xs : List Entry) :
    review check_43dc1652ebf3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43dc1652ebf3_4 x :=
  witness _ _
example : tests check_43dc1652ebf3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第九条（节选）　各级人民政府以及气象主管机构、有关部门应当采取多种形式，向社会宣传、普及暴雨灾害防御和气候变化知识，增强公众防灾避险意识和自救互救能力。
各级职责
-/
def check_827649f3ef20_9 : Rule := ⟨.localLevels, "各级人民政府以及气象主管机构、有关部门", "采取多种形式，向社会宣传、普及暴雨灾害防御和气候变化知识，增强公众防灾避险意识和自救互救能力", false⟩
theorem rule_827649f3ef20_9 (xs : List Entry) :
    review check_827649f3ef20_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_827649f3ef20_9 x :=
  witness _ _
example : tests check_827649f3ef20_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当迅速开展指挥、调度和现场应急处置工作，并报告上级防汛防旱防风指挥部。
乡镇和街道职责
-/
def check_827649f3ef20_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "迅速开展指挥、调度和现场应急处置工作，并报告上级防汛防旱防风指挥部", false⟩
theorem rule_827649f3ef20_19 (xs : List Entry) :
    review check_827649f3ef20_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_827649f3ef20_19 x :=
  witness _ _
example : tests check_827649f3ef20_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
