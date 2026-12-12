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

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第八条（节选）　任何单位和个人不得损毁、侵占、盗窃地下管线。
普遍禁止
-/
def check_cb9c55c4cc90_8 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、侵占、盗窃地下管线", true⟩
theorem rule_cb9c55c4cc90_8 (xs : List Entry) :
    review check_cb9c55c4cc90_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb9c55c4cc90_8 x :=
  witness _ _
example : tests check_cb9c55c4cc90_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三十三条（节选）　县级以上人民政府应当结合新城区建设、旧城区改造和道路建设，稳步推进综合管廊建设。
县级以上职责
-/
def check_cb9c55c4cc90_33 : Rule := ⟨.countyUp, "县级以上人民政府", "结合新城区建设、旧城区改造和道路建设，稳步推进综合管廊建设", false⟩
theorem rule_cb9c55c4cc90_33 (xs : List Entry) :
    review check_cb9c55c4cc90_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb9c55c4cc90_33 x :=
  witness _ _
example : tests check_cb9c55c4cc90_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者损坏保护界桩、保护责任牌等标志。
普遍禁止
-/
def check_01a0ac92ed24_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损坏保护界桩、保护责任牌等标志", true⟩
theorem rule_01a0ac92ed24_15 (xs : List Entry) :
    review check_01a0ac92ed24_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a0ac92ed24_15 x :=
  witness _ _
example : tests check_01a0ac92ed24_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第五条（节选）　村（居）民委员会应当加强对文明行为的宣传教育和引导，协助开展文明行为促进工作。
村居委员会职责
-/
def check_1a007cf594d0_5 : Rule := ⟨.committees, "村（居）民委员会", "加强对文明行为的宣传教育和引导，协助开展文明行为促进工作", false⟩
theorem rule_1a007cf594d0_5 (xs : List Entry) :
    review check_1a007cf594d0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a007cf594d0_5 x :=
  witness _ _
example : tests check_1a007cf594d0_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县（市、区）人民政府的要求，组织开展本辖区的烟花爆竹燃放管理工作。
乡镇和街道职责
-/
def check_6c6e73124e11_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（市、区）人民政府的要求，组织开展本辖区的烟花爆竹燃放管理工作", false⟩
theorem rule_6c6e73124e11_6 (xs : List Entry) :
    review check_6c6e73124e11_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c6e73124e11_6 x :=
  witness _ _
example : tests check_6c6e73124e11_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当加强本辖区内道路交通安全隐患排查治理，协助完善道路交通安全设施，协助改善道路交通安全通行条件。
乡镇和街道职责
-/
def check_25e421d70eb8_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "加强本辖区内道路交通安全隐患排查治理，协助完善道路交通安全设施，协助改善道路交通安全通行条件", false⟩
theorem rule_25e421d70eb8_4 (xs : List Entry) :
    review check_25e421d70eb8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25e421d70eb8_4 x :=
  witness _ _
example : tests check_25e421d70eb8_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者破坏、损毁风景名胜区的界碑、界桩。
普遍禁止
-/
def check_c261f9d6802e_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏、损毁风景名胜区的界碑、界桩", true⟩
theorem rule_c261f9d6802e_15 (xs : List Entry) :
    review check_c261f9d6802e_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c261f9d6802e_15 x :=
  witness _ _
example : tests check_c261f9d6802e_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十一条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_c261f9d6802e_21 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_c261f9d6802e_21 (xs : List Entry) :
    review check_c261f9d6802e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c261f9d6802e_21 x :=
  witness _ _
example : tests check_c261f9d6802e_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
