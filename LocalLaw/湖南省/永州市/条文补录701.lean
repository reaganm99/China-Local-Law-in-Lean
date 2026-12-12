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

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第八条（节选）　县级以上人民政府应当公布举报方式和电话。
县级以上职责
-/
def check_916ea3522b27_8 : Rule := ⟨.countyUp, "县级以上人民政府", "公布举报方式和电话", false⟩
theorem rule_916ea3522b27_8 (xs : List Entry) :
    review check_916ea3522b27_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_916ea3522b27_8 x :=
  witness _ _
example : tests check_916ea3522b27_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第三条（节选）　村（居）民委员会应当组织村（居）民保护古树名木，引导村（居）民在村规民约、居民公约、土地承包合同中规定古树名木保护相关内容。
村居委员会职责
-/
def check_73df2149e8f0_3 : Rule := ⟨.committees, "村（居）民委员会", "组织村（居）民保护古树名木，引导村（居）民在村规民约、居民公约、土地承包合同中规定古树名木保护相关内容", false⟩
theorem rule_73df2149e8f0_3 (xs : List Entry) :
    review check_73df2149e8f0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73df2149e8f0_3 x :=
  witness _ _
example : tests check_73df2149e8f0_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第十二条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌和保护设施。
普遍禁止
-/
def check_73df2149e8f0_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌和保护设施", true⟩
theorem rule_73df2149e8f0_12 (xs : List Entry) :
    review check_73df2149e8f0_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73df2149e8f0_12 x :=
  witness _ _
example : tests check_73df2149e8f0_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十五条（节选）　任何单位和个人不得损坏、挪动城市道路上设置的井（沟）盖、人行道板。
普遍禁止
-/
def check_4d364b380e72_15 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、挪动城市道路上设置的井（沟）盖、人行道板", true⟩
theorem rule_4d364b380e72_15 (xs : List Entry) :
    review check_4d364b380e72_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d364b380e72_15 x :=
  witness _ _
example : tests check_4d364b380e72_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十二条（节选）　任何单位和个人不得损坏、妨碍或者擅自移动、拆除城市照明设施。
普遍禁止
-/
def check_4d364b380e72_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、妨碍或者擅自移动、拆除城市照明设施", true⟩
theorem rule_4d364b380e72_22 (xs : List Entry) :
    review check_4d364b380e72_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d364b380e72_22 x :=
  witness _ _
example : tests check_4d364b380e72_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在职责范围内，落实各项文明行为促进措施。
乡镇和街道职责
-/
def check_3ac8cd2d41a5_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，落实各项文明行为促进措施", false⟩
theorem rule_3ac8cd2d41a5_5 (xs : List Entry) :
    review check_3ac8cd2d41a5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ac8cd2d41a5_5 x :=
  witness _ _
example : tests check_3ac8cd2d41a5_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第五条（节选）　居（村）民委员会应当协助乡镇人民政府（街道办事处）做好生活垃圾分类相关工作，将生活垃圾分类要求纳入居民公约和村规民约。
村居委员会职责
-/
def check_e5618af11904_5 : Rule := ⟨.committees, "居（村）民委员会", "协助乡镇人民政府（街道办事处）做好生活垃圾分类相关工作，将生活垃圾分类要求纳入居民公约和村规民约", false⟩
theorem rule_e5618af11904_5 (xs : List Entry) :
    review check_e5618af11904_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5618af11904_5 x :=
  witness _ _
example : tests check_e5618af11904_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第三条（节选）　村（居）民委员会应当协助做好饮用水水源地保护的有关工作。
村居委员会职责
-/
def check_0c2142efe1a9_3 : Rule := ⟨.committees, "村（居）民委员会", "协助做好饮用水水源地保护的有关工作", false⟩
theorem rule_0c2142efe1a9_3 (xs : List Entry) :
    review check_0c2142efe1a9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c2142efe1a9_3 x :=
  witness _ _
example : tests check_0c2142efe1a9_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
