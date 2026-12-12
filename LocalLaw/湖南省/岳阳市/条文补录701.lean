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

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二十七条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_6327cbbf263b_27 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_6327cbbf263b_27 (xs : List Entry) :
    review check_6327cbbf263b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6327cbbf263b_27 x :=
  witness _ _
example : tests check_6327cbbf263b_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二十九条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
普遍禁止
-/
def check_6327cbbf263b_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志", true⟩
theorem rule_6327cbbf263b_29 (xs : List Entry) :
    review check_6327cbbf263b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6327cbbf263b_29 x :=
  witness _ _
example : tests check_6327cbbf263b_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第五条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好本辖区内山体水体保护的相关工作。
村居委员会职责
-/
def check_0a46cba3cfdc_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好本辖区内山体水体保护的相关工作", false⟩
theorem rule_0a46cba3cfdc_5 (xs : List Entry) :
    review check_0a46cba3cfdc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a46cba3cfdc_5 x :=
  witness _ _
example : tests check_0a46cba3cfdc_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第二条（节选）　任何单位和个人不得审批没有进入年度投资计划的项目。
普遍禁止
-/
def check_6c7936260416_2 : Rule := ⟨.publicActors, "任何单位和个人", "审批没有进入年度投资计划的项目", true⟩
theorem rule_6c7936260416_2 (xs : List Entry) :
    review check_6c7936260416_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7936260416_2 x :=
  witness _ _
example : tests check_6c7936260416_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第五条（节选）　村（居）民委员会应当宣传和引导文明行为，劝阻不文明行为，协助开展文明行为促进工作。
村居委员会职责
-/
def check_b11a3c6d4e53_5 : Rule := ⟨.committees, "村（居）民委员会", "宣传和引导文明行为，劝阻不文明行为，协助开展文明行为促进工作", false⟩
theorem rule_b11a3c6d4e53_5 (xs : List Entry) :
    review check_b11a3c6d4e53_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b11a3c6d4e53_5 x :=
  witness _ _
example : tests check_b11a3c6d4e53_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十四条（节选）　村（居）民委员会应当将文明行为规范纳入市民学校、农民学校、道德讲堂等宣传培训内容，培育和引导公民养成文明行为习惯。
村居委员会职责
-/
def check_b11a3c6d4e53_24 : Rule := ⟨.committees, "村（居）民委员会", "将文明行为规范纳入市民学校、农民学校、道德讲堂等宣传培训内容，培育和引导公民养成文明行为习惯", false⟩
theorem rule_b11a3c6d4e53_24 (xs : List Entry) :
    review check_b11a3c6d4e53_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b11a3c6d4e53_24 x :=
  witness _ _
example : tests check_b11a3c6d4e53_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第八条（节选）　任何单位和个人不得擅自移动、占用、损毁地理界标、警示标志和水源保护宣传牌。
普遍禁止
-/
def check_827314f744c9_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、占用、损毁地理界标、警示标志和水源保护宣传牌", true⟩
theorem rule_827314f744c9_8 (xs : List Entry) :
    review check_827314f744c9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_827314f744c9_8 x :=
  witness _ _
example : tests check_827314f744c9_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
