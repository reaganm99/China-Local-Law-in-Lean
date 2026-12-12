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

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文节选
第一条（节选）　乡镇人民政府、街道办事处应当落实消防安全网格化管理措施，组织开展住宅小区电动车充电和停放安全检查等工作，并依法受托开展相关行政执法工作。
乡镇和街道职责
-/
def check_dbb88ad2360d_1 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实消防安全网格化管理措施，组织开展住宅小区电动车充电和停放安全检查等工作，并依法受托开展相关行政执法工作", false⟩
theorem rule_dbb88ad2360d_1 (xs : List Entry) :
    review check_dbb88ad2360d_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbb88ad2360d_1 x :=
  witness _ _
example : tests check_dbb88ad2360d_1 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_082a4fa46c50_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_082a4fa46c50_25 (xs : List Entry) :
    review check_082a4fa46c50_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_082a4fa46c50_25 x :=
  witness _ _
example : tests check_082a4fa46c50_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第五条（节选）　任何单位和个人应当遵守韶山风景名胜区规划，服从规划管理。
普遍义务
-/
def check_56c02e8356cb_5 : Rule := ⟨.publicActors, "任何单位和个人", "遵守韶山风景名胜区规划，服从规划管理", false⟩
theorem rule_56c02e8356cb_5 (xs : List Entry) :
    review check_56c02e8356cb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56c02e8356cb_5 x :=
  witness _ _
example : tests check_56c02e8356cb_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照国家和省有关规定，实行党建引领网格化服务管理，开展社会保障、综合治理、国家安全、应急管理、社会救助、民生服务、矛盾纠纷化解等工作。
乡镇和街道职责
-/
def check_12f1d109c61f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照国家和省有关规定，实行党建引领网格化服务管理，开展社会保障、综合治理、国家安全、应急管理、社会救助、民生服务、矛盾纠纷化解等工作", false⟩
theorem rule_12f1d109c61f_5 (xs : List Entry) :
    review check_12f1d109c61f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12f1d109c61f_5 x :=
  witness _ _
example : tests check_12f1d109c61f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第四条（节选）　村民委员会、居民委员会应当加强文明行为的宣传引导，制定村规民约、居民公约，协助做好本辖区文明行为促进工作。
村居委员会职责
-/
def check_d06fbeb054ee_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传引导，制定村规民约、居民公约，协助做好本辖区文明行为促进工作", false⟩
theorem rule_d06fbeb054ee_4 (xs : List Entry) :
    review check_d06fbeb054ee_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d06fbeb054ee_4 x :=
  witness _ _
example : tests check_d06fbeb054ee_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第二条（节选）　乡（镇）人民政府、街道办事处应当配合相关部门落实本辖区内机动车停车管理、设施共享等工作，指导居（村）民委员会、业主委员会、物业服务企业等协同开展停车管理和服务工作。
乡镇和街道职责
-/
def check_64764830dd78_2 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合相关部门落实本辖区内机动车停车管理、设施共享等工作，指导居（村）民委员会、业主委员会、物业服务企业等协同开展停车管理和服务工作", false⟩
theorem rule_64764830dd78_2 (xs : List Entry) :
    review check_64764830dd78_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64764830dd78_2 x :=
  witness _ _
example : tests check_64764830dd78_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第八条（节选）　任何单位和个人不得通过互联网、移动通信网络等方式销售烟花爆竹制品及烟花爆竹生产原材料。
普遍禁止
-/
def check_cd34bf5e2784_8 : Rule := ⟨.publicActors, "任何单位和个人", "通过互联网、移动通信网络等方式销售烟花爆竹制品及烟花爆竹生产原材料", true⟩
theorem rule_cd34bf5e2784_8 (xs : List Entry) :
    review check_cd34bf5e2784_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd34bf5e2784_8 x :=
  witness _ _
example : tests check_cd34bf5e2784_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当协助有关职能部门做好本辖区内的监管工作。
乡镇和街道职责
-/
def check_8e4e9413bee0_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关职能部门做好本辖区内的监管工作", false⟩
theorem rule_8e4e9413bee0_2 (xs : List Entry) :
    review check_8e4e9413bee0_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e4e9413bee0_2 x :=
  witness _ _
example : tests check_8e4e9413bee0_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
