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

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第六条（节选）　村（居）民委员会应当加强饮用水水源保护的宣传，鼓励依法将保护城市饮用水水源纳入村规民约或者居民公约，引导村（居）民落实饮用水水源保护措施。
村居委员会职责
-/
def check_c5f5dd99b720_6 : Rule := ⟨.committees, "村（居）民委员会", "加强饮用水水源保护的宣传，鼓励依法将保护城市饮用水水源纳入村规民约或者居民公约，引导村（居）民落实饮用水水源保护措施", false⟩
theorem rule_c5f5dd99b720_6 (xs : List Entry) :
    review check_c5f5dd99b720_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5f5dd99b720_6 x :=
  witness _ _
example : tests check_c5f5dd99b720_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府和精神文明建设委员会的要求，推动文明行为促进工作具体落实。
乡镇和街道职责
-/
def check_fcefaa2f431f_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府和精神文明建设委员会的要求，推动文明行为促进工作具体落实", false⟩
theorem rule_fcefaa2f431f_5 (xs : List Entry) :
    review check_fcefaa2f431f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fcefaa2f431f_5 x :=
  witness _ _
example : tests check_fcefaa2f431f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第三条（节选）　社区居民委员会、村民委员会应当配合有关部门做好辖区内烟花爆竹燃放的教育管理工作，鼓励纳入居民公约、村规民约进行规定。
村居委员会职责
-/
def check_7226f18ca2a7_3 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "配合有关部门做好辖区内烟花爆竹燃放的教育管理工作，鼓励纳入居民公约、村规民约进行规定", false⟩
theorem rule_7226f18ca2a7_3 (xs : List Entry) :
    review check_7226f18ca2a7_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7226f18ca2a7_3 x :=
  witness _ _
example : tests check_7226f18ca2a7_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
