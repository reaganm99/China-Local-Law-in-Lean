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

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第九条（节选）　县级以上人民政府渔业行政主管部门应当自收到申请之日起10个工作日内，做出是否批准的决定。
县级以上职责
-/
def check_671a464ead47_9 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "自收到申请之日起10个工作日内，做出是否批准的决定", false⟩
theorem rule_671a464ead47_9 (xs : List Entry) :
    review check_671a464ead47_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_671a464ead47_9 x :=
  witness _ _
example : tests check_671a464ead47_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十八条（节选）　县级以上人民政府农业农村、市场监督管理、粮食和储备行政管理等部门应当监督、指导粮食生产经营者建立健全质量追溯管理体系，督促粮食生产者、经营者严格执行产品质量标准，依法打击制售假冒伪劣粮食产品的行为。
县级以上职责
-/
def check_66cf3fe83bc4_38 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理、粮食和储备行政管理等部门", "监督、指导粮食生产经营者建立健全质量追溯管理体系，督促粮食生产者、经营者严格执行产品质量标准，依法打击制售假冒伪劣粮食产品的行为", false⟩
theorem rule_66cf3fe83bc4_38 (xs : List Entry) :
    review check_66cf3fe83bc4_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66cf3fe83bc4_38 x :=
  witness _ _
example : tests check_66cf3fe83bc4_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
