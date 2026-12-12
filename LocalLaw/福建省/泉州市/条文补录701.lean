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

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十七条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除。
普遍禁止
-/
def check_b690f3e35f83_27 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除", true⟩
theorem rule_b690f3e35f83_27 (xs : List Entry) :
    review check_b690f3e35f83_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b690f3e35f83_27 x :=
  witness _ _
example : tests check_b690f3e35f83_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十八条（节选）　任何单位和个人不得利用骑楼建筑从事危及公共安全、污染环境和破坏历史风貌的生产经营活动。
普遍禁止
-/
def check_b690f3e35f83_28 : Rule := ⟨.publicActors, "任何单位和个人", "利用骑楼建筑从事危及公共安全、污染环境和破坏历史风貌的生产经营活动", true⟩
theorem rule_b690f3e35f83_28 (xs : List Entry) :
    review check_b690f3e35f83_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b690f3e35f83_28 x :=
  witness _ _
example : tests check_b690f3e35f83_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_5233eeaf1b03_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_5233eeaf1b03_15 (xs : List Entry) :
    review check_5233eeaf1b03_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5233eeaf1b03_15 x :=
  witness _ _
example : tests check_5233eeaf1b03_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十五条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_5233eeaf1b03_25 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_5233eeaf1b03_25 (xs : List Entry) :
    review check_5233eeaf1b03_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5233eeaf1b03_25 x :=
  witness _ _
example : tests check_5233eeaf1b03_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十三条（节选）　任何单位和个人不得擅自在其他内沟河的管理范围内新建、改建或者扩建排污口。
普遍禁止
-/
def check_e0bd56d29013_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在其他内沟河的管理范围内新建、改建或者扩建排污口", true⟩
theorem rule_e0bd56d29013_23 (xs : List Entry) :
    review check_e0bd56d29013_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0bd56d29013_23 x :=
  witness _ _
example : tests check_e0bd56d29013_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第四条（节选）　居（村）民委员会应当协助街道办事处（乡镇人民政府）开展市容和环境卫生日常管理工作，动员居（村）民维护市容和环境卫生。
村居委员会职责
-/
def check_b6387b71898a_4 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处（乡镇人民政府）开展市容和环境卫生日常管理工作，动员居（村）民维护市容和环境卫生", false⟩
theorem rule_b6387b71898a_4 (xs : List Entry) :
    review check_b6387b71898a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b6387b71898a_4 x :=
  witness _ _
example : tests check_b6387b71898a_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十七条（节选）　任何单位和个人不得建设和经营不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染流域水生态环境的生产项目。
普遍禁止
-/
def check_4a1070bdf27d_17 : Rule := ⟨.publicActors, "任何单位和个人", "建设和经营不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染流域水生态环境的生产项目", true⟩
theorem rule_4a1070bdf27d_17 (xs : List Entry) :
    review check_4a1070bdf27d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a1070bdf27d_17 x :=
  witness _ _
example : tests check_4a1070bdf27d_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助开展安全检查等相关工作，做好海丝史迹的保护工作。
乡镇和街道职责
-/
def check_65606d3832da_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助开展安全检查等相关工作，做好海丝史迹的保护工作", false⟩
theorem rule_65606d3832da_4 (xs : List Entry) :
    review check_65606d3832da_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65606d3832da_4 x :=
  witness _ _
example : tests check_65606d3832da_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
