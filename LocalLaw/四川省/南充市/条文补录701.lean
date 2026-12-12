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

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十四条（节选）　任何单位和个人不得擅自移植或者砍伐桂花树、梧桐树、黄葛树、银杏树等具有历史、文化和科学价值或者具有重要纪念意义的树木。
普遍禁止
-/
def check_cff42ec3936d_44 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移植或者砍伐桂花树、梧桐树、黄葛树、银杏树等具有历史、文化和科学价值或者具有重要纪念意义的树木", true⟩
theorem rule_cff42ec3936d_44 (xs : List Entry) :
    review check_cff42ec3936d_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cff42ec3936d_44 x :=
  witness _ _
example : tests check_cff42ec3936d_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第五条（节选）　居（村）民委员会应当组织、动员辖区内机关、企业事业单位、居（村）民等参与环境卫生治理，及时发现反映存在的问题，并配合有关部门进行处理。
村居委员会职责
-/
def check_421bb1e539e8_5 : Rule := ⟨.committees, "居（村）民委员会", "组织、动员辖区内机关、企业事业单位、居（村）民等参与环境卫生治理，及时发现反映存在的问题，并配合有关部门进行处理", false⟩
theorem rule_421bb1e539e8_5 (xs : List Entry) :
    review check_421bb1e539e8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_421bb1e539e8_5 x :=
  witness _ _
example : tests check_421bb1e539e8_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二十一条（节选）　任何单位和个人不得挪用、侵占、擅自使用业主共有资金。
普遍禁止
-/
def check_9f4dbcbcf9e2_21 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、侵占、擅自使用业主共有资金", true⟩
theorem rule_9f4dbcbcf9e2_21 (xs : List Entry) :
    review check_9f4dbcbcf9e2_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f4dbcbcf9e2_21 x :=
  witness _ _
example : tests check_9f4dbcbcf9e2_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第五条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好生活垃圾管理工作，推动将生活垃圾管理要求纳入村规民约、居民公约。
村居委员会职责
-/
def check_5c8363c90964_5 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处做好生活垃圾管理工作，推动将生活垃圾管理要求纳入村规民约、居民公约", false⟩
theorem rule_5c8363c90964_5 (xs : List Entry) :
    review check_5c8363c90964_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c8363c90964_5 x :=
  witness _ _
example : tests check_5c8363c90964_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第二十八条（节选）　乡（镇）人民政府、街道办事处应当建立健全村（居）民委员会、业主委员会、物业服务人、业主等共同参与生活垃圾分类的工作机制。
乡镇和街道职责
-/
def check_5c8363c90964_28 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全村（居）民委员会、业主委员会、物业服务人、业主等共同参与生活垃圾分类的工作机制", false⟩
theorem rule_5c8363c90964_28 (xs : List Entry) :
    review check_5c8363c90964_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c8363c90964_28 x :=
  witness _ _
example : tests check_5c8363c90964_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
