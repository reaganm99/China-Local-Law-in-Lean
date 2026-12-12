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

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十二条（节选）　任何单位和个人不得擅自移动、损毁山体界桩以及其他保护标识。
普遍禁止
-/
def check_351d3dfb8959_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁山体界桩以及其他保护标识", true⟩
theorem rule_351d3dfb8959_22 (xs : List Entry) :
    review check_351d3dfb8959_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_351d3dfb8959_22 x :=
  witness _ _
example : tests check_351d3dfb8959_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当统筹基层力量，协调工作事项，推动网格化服务管理工作落实。
乡镇和街道职责
-/
def check_d6dd2227706e_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "统筹基层力量，协调工作事项，推动网格化服务管理工作落实", false⟩
theorem rule_d6dd2227706e_4 (xs : List Entry) :
    review check_d6dd2227706e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6dd2227706e_4 x :=
  witness _ _
example : tests check_d6dd2227706e_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第十三条（节选）　任何单位和个人不得擅自在农贸市场设立活禽宰杀点。
普遍禁止
-/
def check_1ad7fd2212c1_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在农贸市场设立活禽宰杀点", true⟩
theorem rule_1ad7fd2212c1_13 (xs : List Entry) :
    review check_1ad7fd2212c1_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ad7fd2212c1_13 x :=
  witness _ _
example : tests check_1ad7fd2212c1_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好辖区内文化旅游发展相关工作。
乡镇和街道职责
-/
def check_7794bf47bbd3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好辖区内文化旅游发展相关工作", false⟩
theorem rule_7794bf47bbd3_4 (xs : List Entry) :
    review check_7794bf47bbd3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7794bf47bbd3_4 x :=
  witness _ _
example : tests check_7794bf47bbd3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_7271edafc76c_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的文明行为促进工作", false⟩
theorem rule_7271edafc76c_6 (xs : List Entry) :
    review check_7271edafc76c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7271edafc76c_6 x :=
  witness _ _
example : tests check_7271edafc76c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十一条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_23566d75acb0_21 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_23566d75acb0_21 (xs : List Entry) :
    review check_23566d75acb0_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23566d75acb0_21 x :=
  witness _ _
example : tests check_23566d75acb0_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十五条（节选）　任何单位和个人不得侵占、非法损毁海绵城市设施配套监测设备。
普遍禁止
-/
def check_23566d75acb0_25 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、非法损毁海绵城市设施配套监测设备", true⟩
theorem rule_23566d75acb0_25 (xs : List Entry) :
    review check_23566d75acb0_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23566d75acb0_25 x :=
  witness _ _
example : tests check_23566d75acb0_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（区）人民政府的安排，负责违法建设治理工作。
乡镇和街道职责
-/
def check_c33ddbb2cd12_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（区）人民政府的安排，负责违法建设治理工作", false⟩
theorem rule_c33ddbb2cd12_5 (xs : List Entry) :
    review check_c33ddbb2cd12_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c33ddbb2cd12_5 x :=
  witness _ _
example : tests check_c33ddbb2cd12_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
