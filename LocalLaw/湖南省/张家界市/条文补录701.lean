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

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四条（节选）　村（居）民委员会应当协助有关部门做好全域旅游促进工作，维护旅游资源开发建设秩序，监督旅游规划实施，教育、引导居民遵守法律法规，提高居民文明素质。
村居委员会职责
-/
def check_3511dabcf897_4 : Rule := ⟨.committees, "村（居）民委员会", "协助有关部门做好全域旅游促进工作，维护旅游资源开发建设秩序，监督旅游规划实施，教育、引导居民遵守法律法规，提高居民文明素质", false⟩
theorem rule_3511dabcf897_4 (xs : List Entry) :
    review check_3511dabcf897_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3511dabcf897_4 x :=
  witness _ _
example : tests check_3511dabcf897_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好辖区内的古树名木巡查、上报等相关保护工作。
乡镇和街道职责
-/
def check_2a9fef91f002_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好辖区内的古树名木巡查、上报等相关保护工作", false⟩
theorem rule_2a9fef91f002_5 (xs : List Entry) :
    review check_2a9fef91f002_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9fef91f002_5 x :=
  witness _ _
example : tests check_2a9fef91f002_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十七条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌和保护设施。
普遍禁止
-/
def check_2a9fef91f002_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌和保护设施", true⟩
theorem rule_2a9fef91f002_17 (xs : List Entry) :
    review check_2a9fef91f002_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9fef91f002_17 x :=
  witness _ _
example : tests check_2a9fef91f002_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十九条（节选）　各级人民政府应当加强对重点工程扬尘污染防治的监督管理，督促落实扬尘污染防治措施。
各级职责
-/
def check_9cc4ad6b4b80_29 : Rule := ⟨.localLevels, "各级人民政府", "加强对重点工程扬尘污染防治的监督管理，督促落实扬尘污染防治措施", false⟩
theorem rule_9cc4ad6b4b80_29 (xs : List Entry) :
    review check_9cc4ad6b4b80_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9cc4ad6b4b80_29 x :=
  witness _ _
example : tests check_9cc4ad6b4b80_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传和引导，积极开展文明行为促进工作。
村居委员会职责
-/
def check_6ec67b33b8f9_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，积极开展文明行为促进工作", false⟩
theorem rule_6ec67b33b8f9_5 (xs : List Entry) :
    review check_6ec67b33b8f9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ec67b33b8f9_5 x :=
  witness _ _
example : tests check_6ec67b33b8f9_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县（区）人民政府规定的职责，做好本区域内的机动车停车管理工作。
乡镇和街道职责
-/
def check_ccf69c6c2aaf_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）人民政府规定的职责，做好本区域内的机动车停车管理工作", false⟩
theorem rule_ccf69c6c2aaf_6 (xs : List Entry) :
    review check_ccf69c6c2aaf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccf69c6c2aaf_6 x :=
  witness _ _
example : tests check_ccf69c6c2aaf_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第四条（节选）　村（居）民委员会应当引导生活垃圾分类投放，倡导将生活垃圾源头减量和分类要求纳入村（居）民公约、小区管理规约。
村居委员会职责
-/
def check_c0c05191171b_4 : Rule := ⟨.committees, "村（居）民委员会", "引导生活垃圾分类投放，倡导将生活垃圾源头减量和分类要求纳入村（居）民公约、小区管理规约", false⟩
theorem rule_c0c05191171b_4 (xs : List Entry) :
    review check_c0c05191171b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0c05191171b_4 x :=
  witness _ _
example : tests check_c0c05191171b_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
