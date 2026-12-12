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

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第三十八条（节选）　各级人民政府应当建立常态化管理和应急处置相衔接的基层治理机制，构建网格化管理、精细化服务、信息化支撑的基层管理服务平台，拓展乡村治理与服务数字化应用，提高乡村治理社会化、法治化、智能化、专业化水平。
各级职责
-/
def check_bf45ff4b7389_38 : Rule := ⟨.localLevels, "各级人民政府", "建立常态化管理和应急处置相衔接的基层治理机制，构建网格化管理、精细化服务、信息化支撑的基层管理服务平台，拓展乡村治理与服务数字化应用，提高乡村治理社会化、法治化、智能化、专业化水平", false⟩
theorem rule_bf45ff4b7389_38 (xs : List Entry) :
    review check_bf45ff4b7389_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf45ff4b7389_38 x :=
  witness _ _
example : tests check_bf45ff4b7389_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五十八条（节选）　县级以上人民政府应当对所属部门和下级人民政府履行乡村振兴职责情况，实施年度考核及绩效评价，并实施层级监督。
县级以上职责
-/
def check_bf45ff4b7389_58 : Rule := ⟨.countyUp, "县级以上人民政府", "对所属部门和下级人民政府履行乡村振兴职责情况，实施年度考核及绩效评价，并实施层级监督", false⟩
theorem rule_bf45ff4b7389_58 (xs : List Entry) :
    review check_bf45ff4b7389_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf45ff4b7389_58 x :=
  witness _ _
example : tests check_bf45ff4b7389_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当做好民族团结进步创建相关工作。
乡镇和街道职责
-/
def check_4959a571f2ad_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好民族团结进步创建相关工作", false⟩
theorem rule_4959a571f2ad_11 (xs : List Entry) :
    review check_4959a571f2ad_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4959a571f2ad_11 x :=
  witness _ _
example : tests check_4959a571f2ad_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十三条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的产生。
各级职责
-/
def check_ddd6bba47abd_23 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的产生", false⟩
theorem rule_ddd6bba47abd_23 (xs : List Entry) :
    review check_ddd6bba47abd_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddd6bba47abd_23 x :=
  witness _ _
example : tests check_ddd6bba47abd_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十七条（节选）　县级以上人民政府及有关部门应当完善科技园区建设保障措施，在土地使用、产业项目、基础设施、人才队伍、公共服务配套以及资金投入等方面给予支持。
县级以上职责
-/
def check_a983a44f3999_47 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "完善科技园区建设保障措施，在土地使用、产业项目、基础设施、人才队伍、公共服务配套以及资金投入等方面给予支持", false⟩
theorem rule_a983a44f3999_47 (xs : List Entry) :
    review check_a983a44f3999_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a983a44f3999_47 x :=
  witness _ _
example : tests check_a983a44f3999_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十六条（节选）　县级以上人民政府科学技术主管部门应当加强科学技术计划项目申报、评审、立项、执行和验收全过程管理。
县级以上职责
-/
def check_a983a44f3999_56 : Rule := ⟨.countyUp, "县级以上人民政府科学技术主管部门", "加强科学技术计划项目申报、评审、立项、执行和验收全过程管理", false⟩
theorem rule_a983a44f3999_56 (xs : List Entry) :
    review check_a983a44f3999_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a983a44f3999_56 x :=
  witness _ _
example : tests check_a983a44f3999_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十五条（节选）　县级以上人民政府财政、科学技术等部门应当建立健全财政性科学技术资金绩效评价制度，改进财政性科学技术资金使用方式，提高资金配置效率和使用效益。
县级以上职责
-/
def check_a983a44f3999_65 : Rule := ⟨.countyUp, "县级以上人民政府财政、科学技术等部门", "建立健全财政性科学技术资金绩效评价制度，改进财政性科学技术资金使用方式，提高资金配置效率和使用效益", false⟩
theorem rule_a983a44f3999_65 (xs : List Entry) :
    review check_a983a44f3999_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a983a44f3999_65 x :=
  witness _ _
example : tests check_a983a44f3999_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
