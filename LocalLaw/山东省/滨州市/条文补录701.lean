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

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好本辖区内为学生提供集中就餐服务的中小学校、校外配餐机构、校外托管机构的监督管理工作。
乡镇和街道职责
-/
def check_04e56690c44c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好本辖区内为学生提供集中就餐服务的中小学校、校外配餐机构、校外托管机构的监督管理工作", false⟩
theorem rule_04e56690c44c_4 (xs : List Entry) :
    review check_04e56690c44c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04e56690c44c_4 x :=
  witness _ _
example : tests check_04e56690c44c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内的停车场管理工作，指导村民委员会、居民委员会、业主委员会开展停车自治。
乡镇和街道职责
-/
def check_7656ce213235_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内的停车场管理工作，指导村民委员会、居民委员会、业主委员会开展停车自治", false⟩
theorem rule_7656ce213235_4 (xs : List Entry) :
    review check_7656ce213235_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7656ce213235_4 x :=
  witness _ _
example : tests check_7656ce213235_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第九条（节选）　任何单位和个人不得擅自变更停车场专项规划。
普遍禁止
-/
def check_7656ce213235_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更停车场专项规划", true⟩
theorem rule_7656ce213235_9 (xs : List Entry) :
    review check_7656ce213235_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7656ce213235_9 x :=
  witness _ _
example : tests check_7656ce213235_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当加强对建设行为的日常巡查，并协助配合城乡规划执法部门依法查处违法建设行为。
乡镇和街道职责
-/
def check_0c9ba6bfcf7f_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对建设行为的日常巡查，并协助配合城乡规划执法部门依法查处违法建设行为", false⟩
theorem rule_0c9ba6bfcf7f_30 (xs : List Entry) :
    review check_0c9ba6bfcf7f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c9ba6bfcf7f_30 x :=
  witness _ _
example : tests check_0c9ba6bfcf7f_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十五条（节选）　任何单位和个人不得擅自搭建建筑物、构筑物。
普遍禁止
-/
def check_2db1b8a357d7_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自搭建建筑物、构筑物", true⟩
theorem rule_2db1b8a357d7_15 (xs : List Entry) :
    review check_2db1b8a357d7_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2db1b8a357d7_15 x :=
  witness _ _
example : tests check_2db1b8a357d7_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_381d90849260_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_381d90849260_5 (xs : List Entry) :
    review check_381d90849260_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_381d90849260_5 x :=
  witness _ _
example : tests check_381d90849260_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十三条（节选）　任何单位和个人不得擅自新增水产养殖项目、改变养殖方式或者扩大养殖规模。
普遍禁止
-/
def check_f21cdff5701b_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自新增水产养殖项目、改变养殖方式或者扩大养殖规模", true⟩
theorem rule_f21cdff5701b_23 (xs : List Entry) :
    review check_f21cdff5701b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f21cdff5701b_23 x :=
  witness _ _
example : tests check_f21cdff5701b_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第十三条（节选）　任何单位或者个人不得涂划、损毁或者擅自移动、拆除革命遗址遗迹保护单位标志。
普遍禁止
-/
def check_c429629f25af_13 : Rule := ⟨.publicActors, "任何单位或者个人", "涂划、损毁或者擅自移动、拆除革命遗址遗迹保护单位标志", true⟩
theorem rule_c429629f25af_13 (xs : List Entry) :
    review check_c429629f25af_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c429629f25af_13 x :=
  witness _ _
example : tests check_c429629f25af_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助有关部门依法履行电梯安全监督管理职责。
乡镇和街道职责
-/
def check_292afea25931_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门依法履行电梯安全监督管理职责", false⟩
theorem rule_292afea25931_3 (xs : List Entry) :
    review check_292afea25931_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_292afea25931_3 x :=
  witness _ _
example : tests check_292afea25931_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门和组织做好社会心理服务工作。
乡镇和街道职责
-/
def check_c22166a9042d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门和组织做好社会心理服务工作", false⟩
theorem rule_c22166a9042d_5 (xs : List Entry) :
    review check_c22166a9042d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c22166a9042d_5 x :=
  witness _ _
example : tests check_c22166a9042d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
