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

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当协助开展养犬管理工作，配合做好犬只狂犬病免疫、养犬登记、流浪犬控制及处置、养犬管理电子档案等。
乡镇和街道职责
-/
def check_04aa9fbc68e8_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "协助开展养犬管理工作，配合做好犬只狂犬病免疫、养犬登记、流浪犬控制及处置、养犬管理电子档案等", false⟩
theorem rule_04aa9fbc68e8_4 (xs : List Entry) :
    review check_04aa9fbc68e8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04aa9fbc68e8_4 x :=
  witness _ _
example : tests check_04aa9fbc68e8_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第六条（节选）　居（村）民委员会应当加强文明行为的宣传、教育和引导，将文明行为基本要求纳入居民公约、村规民约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_f4bd6b296c9f_6 : Rule := ⟨.committees, "居（村）民委员会", "加强文明行为的宣传、教育和引导，将文明行为基本要求纳入居民公约、村规民约，协助做好文明行为促进工作", false⟩
theorem rule_f4bd6b296c9f_6 (xs : List Entry) :
    review check_f4bd6b296c9f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4bd6b296c9f_6 x :=
  witness _ _
example : tests check_f4bd6b296c9f_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合做好社会信用相关工作，指导居（村）民委员会开展诚信建设。
乡镇和街道职责
-/
def check_7d8aeb5944ad_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好社会信用相关工作，指导居（村）民委员会开展诚信建设", false⟩
theorem rule_7d8aeb5944ad_5 (xs : List Entry) :
    review check_7d8aeb5944ad_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d8aeb5944ad_5 x :=
  witness _ _
example : tests check_7d8aeb5944ad_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
