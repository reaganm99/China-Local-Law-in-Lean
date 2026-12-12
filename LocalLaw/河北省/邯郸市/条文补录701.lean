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

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处应当采取多种方式开展日常巡查，及时发现和制止破坏保护对象的行为，并向县级建设行政主管部门和公安机关报告。
乡镇和街道职责
-/
def check_35a9ae37604f_25 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "采取多种方式开展日常巡查，及时发现和制止破坏保护对象的行为，并向县级建设行政主管部门和公安机关报告", false⟩
theorem rule_35a9ae37604f_25 (xs : List Entry) :
    review check_35a9ae37604f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35a9ae37604f_25 x :=
  witness _ _
example : tests check_35a9ae37604f_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十六条（节选）　任何单位和个人不得阻挠按照规划进行的城市供水工程项目的施工。
普遍禁止
-/
def check_fa176c358cbc_26 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠按照规划进行的城市供水工程项目的施工", true⟩
theorem rule_fa176c358cbc_26 (xs : List Entry) :
    review check_fa176c358cbc_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa176c358cbc_26 x :=
  witness _ _
example : tests check_fa176c358cbc_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合上级人民政府及有关部门做好城市更新相关工作，维护辖区内城市更新活动的正常秩序。
乡镇和街道职责
-/
def check_6e7ba13f4f1d_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合上级人民政府及有关部门做好城市更新相关工作，维护辖区内城市更新活动的正常秩序", false⟩
theorem rule_6e7ba13f4f1d_6 (xs : List Entry) :
    review check_6e7ba13f4f1d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e7ba13f4f1d_6 x :=
  witness _ _
example : tests check_6e7ba13f4f1d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当明确负责妇女权益保障工作的人员，指导城乡基层群众性自治组织做好妇女权益保障工作。
乡镇和街道职责
-/
def check_b5fa0ed35a9c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确负责妇女权益保障工作的人员，指导城乡基层群众性自治组织做好妇女权益保障工作", false⟩
theorem rule_b5fa0ed35a9c_4 (xs : List Entry) :
    review check_b5fa0ed35a9c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5fa0ed35a9c_4 x :=
  witness _ _
example : tests check_b5fa0ed35a9c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第二十条（节选）　任何单位和个人不得妨碍执法人员依法执行职务。
普遍禁止
-/
def check_77b68d9072af_20 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍执法人员依法执行职务", true⟩
theorem rule_77b68d9072af_20 (xs : List Entry) :
    review check_77b68d9072af_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77b68d9072af_20 x :=
  witness _ _
example : tests check_77b68d9072af_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十九条（节选）　任何单位和个人不得向城市饮用水水源地一、二级保护区及供水渠道内排放污水。
普遍禁止
-/
def check_f0d16e0372f3_29 : Rule := ⟨.publicActors, "任何单位和个人", "向城市饮用水水源地一、二级保护区及供水渠道内排放污水", true⟩
theorem rule_f0d16e0372f3_29 (xs : List Entry) :
    review check_f0d16e0372f3_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0d16e0372f3_29 x :=
  witness _ _
example : tests check_f0d16e0372f3_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十六条（节选）　任何单位和个人不得截留、侵占、挪用水资源费。
普遍禁止
-/
def check_f0d16e0372f3_36 : Rule := ⟨.publicActors, "任何单位和个人", "截留、侵占、挪用水资源费", true⟩
theorem rule_f0d16e0372f3_36 (xs : List Entry) :
    review check_f0d16e0372f3_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0d16e0372f3_36 x :=
  witness _ _
example : tests check_f0d16e0372f3_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第七条（节选）　任何单位和个人都应当积极参加爱国卫生活动，开展和接受健康教育，爱护公共卫生设施，自觉维护公共环境卫生，遵守社会卫生规范。
普遍义务
-/
def check_6106e8ddad70_7 : Rule := ⟨.publicActors, "任何单位和个人都", "积极参加爱国卫生活动，开展和接受健康教育，爱护公共卫生设施，自觉维护公共环境卫生，遵守社会卫生规范", false⟩
theorem rule_6106e8ddad70_7 (xs : List Entry) :
    review check_6106e8ddad70_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6106e8ddad70_7 x :=
  witness _ _
example : tests check_6106e8ddad70_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当组织落实本辖区内电动自行车规范停放、安全充电等督促指导工作。
乡镇和街道职责
-/
def check_780e22bf05d0_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实本辖区内电动自行车规范停放、安全充电等督促指导工作", false⟩
theorem rule_780e22bf05d0_3 (xs : List Entry) :
    review check_780e22bf05d0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_780e22bf05d0_3 x :=
  witness _ _
example : tests check_780e22bf05d0_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门依法履行电梯安全监督管理职责，组织和协调住宅小区业主、业主委员会筹措电梯日常运行维护、检验和修理、改造、更新资金，调解因电梯使用安全引发的矛盾纠纷。
乡镇和街道职责
-/
def check_27b225a0a9f6_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门依法履行电梯安全监督管理职责，组织和协调住宅小区业主、业主委员会筹措电梯日常运行维护、检验和修理、改造、更新资金，调解因电梯使用安全引发的矛盾纠纷", false⟩
theorem rule_27b225a0a9f6_4 (xs : List Entry) :
    review check_27b225a0a9f6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27b225a0a9f6_4 x :=
  witness _ _
example : tests check_27b225a0a9f6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当予以配合。
乡镇和街道职责
-/
def check_caa4d2abf55d_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "予以配合", false⟩
theorem rule_caa4d2abf55d_14 (xs : List Entry) :
    review check_caa4d2abf55d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_caa4d2abf55d_14 x :=
  witness _ _
example : tests check_caa4d2abf55d_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
