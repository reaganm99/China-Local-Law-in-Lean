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

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十六条（节选）　任何单位和个人不得在道路、广场、绿地等公共场所擅自划设道路临时停车泊位。
普遍禁止
-/
def check_845971afebf1_16 : Rule := ⟨.publicActors, "任何单位和个人", "在道路、广场、绿地等公共场所擅自划设道路临时停车泊位", true⟩
theorem rule_845971afebf1_16 (xs : List Entry) :
    review check_845971afebf1_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_845971afebf1_16 x :=
  witness _ _
example : tests check_845971afebf1_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第九条（节选）　任何单位和个人不得擅自占用城市公共汽车客运设施用地或者改变土地用途。
普遍禁止
-/
def check_a1349aab887a_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市公共汽车客运设施用地或者改变土地用途", true⟩
theorem rule_a1349aab887a_9 (xs : List Entry) :
    review check_a1349aab887a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1349aab887a_9 x :=
  witness _ _
example : tests check_a1349aab887a_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十四条（节选）　任何单位和个人不得阻碍站台（点）设置。
普遍禁止
-/
def check_a1349aab887a_14 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍站台（点）设置", true⟩
theorem rule_a1349aab887a_14 (xs : List Entry) :
    review check_a1349aab887a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1349aab887a_14 x :=
  witness _ _
example : tests check_a1349aab887a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助市、县级人民政府文物主管部门及其他有关部门，依法做好本行政区域内巴遗址遗迹的保护、管理和利用工作。
乡镇和街道职责
-/
def check_0938bb995836_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助市、县级人民政府文物主管部门及其他有关部门，依法做好本行政区域内巴遗址遗迹的保护、管理和利用工作", false⟩
theorem rule_0938bb995836_4 (xs : List Entry) :
    review check_0938bb995836_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0938bb995836_4 x :=
  witness _ _
example : tests check_0938bb995836_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十三条（节选）　任何单位和个人不得擅自占用城市公共区域设置停车场、停放点（亭、棚）或者施划停车位。
普遍禁止
-/
def check_efa1d446a626_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市公共区域设置停车场、停放点（亭、棚）或者施划停车位", true⟩
theorem rule_efa1d446a626_23 (xs : List Entry) :
    review check_efa1d446a626_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efa1d446a626_23 x :=
  witness _ _
example : tests check_efa1d446a626_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十七条（节选）　任何单位和个人不得阻碍经批准建设的环境卫生设施施工。
普遍禁止
-/
def check_efa1d446a626_37 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍经批准建设的环境卫生设施施工", true⟩
theorem rule_efa1d446a626_37 (xs : List Entry) :
    review check_efa1d446a626_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efa1d446a626_37 x :=
  witness _ _
example : tests check_efa1d446a626_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十六条（节选）　任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
普遍禁止
-/
def check_efa1d446a626_46 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", true⟩
theorem rule_efa1d446a626_46 (xs : List Entry) :
    review check_efa1d446a626_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efa1d446a626_46 x :=
  witness _ _
example : tests check_efa1d446a626_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设工作机构要求，做好辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_18b744163704_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设工作机构要求，做好辖区内的文明行为促进工作", false⟩
theorem rule_18b744163704_6 (xs : List Entry) :
    review check_18b744163704_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b744163704_6 x :=
  witness _ _
example : tests check_18b744163704_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内污水处理站设施运行、监管和保护区巡查工作，发现违法行为，及时制止并依法上报。
乡镇和街道职责
-/
def check_2e4ec1da35e5_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内污水处理站设施运行、监管和保护区巡查工作，发现违法行为，及时制止并依法上报", false⟩
theorem rule_2e4ec1da35e5_32 (xs : List Entry) :
    review check_2e4ec1da35e5_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e4ec1da35e5_32 x :=
  witness _ _
example : tests check_2e4ec1da35e5_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
