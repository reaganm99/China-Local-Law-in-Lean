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

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第七条（节选）　任何单位和个人不得在街道两侧建筑物、构筑物的阳台、窗外、外廊、平台等处吊挂、放置影响市容的物品。
普遍禁止
-/
def check_4ca2e7861668_7 : Rule := ⟨.publicActors, "任何单位和个人", "在街道两侧建筑物、构筑物的阳台、窗外、外廊、平台等处吊挂、放置影响市容的物品", true⟩
theorem rule_4ca2e7861668_7 (xs : List Entry) :
    review check_4ca2e7861668_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca2e7861668_7 x :=
  witness _ _
example : tests check_4ca2e7861668_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第九条（节选）　任何单位和个人不得擅自占用城市道路、桥梁、地下通道、广场、公园以及其他公共场地从事摆摊设点、兜售物品等经营活动。
普遍禁止
-/
def check_4ca2e7861668_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市道路、桥梁、地下通道、广场、公园以及其他公共场地从事摆摊设点、兜售物品等经营活动", true⟩
theorem rule_4ca2e7861668_9 (xs : List Entry) :
    review check_4ca2e7861668_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca2e7861668_9 x :=
  witness _ _
example : tests check_4ca2e7861668_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十条（节选）　任何单位和个人不得在城市建筑物、构筑物以及城市道路、护栏、路牌、电线杆等公共设施、树木、居住区墙面、楼道等处涂写、刻画或者悬挂、张贴宣传品。
普遍禁止
-/
def check_4ca2e7861668_10 : Rule := ⟨.publicActors, "任何单位和个人", "在城市建筑物、构筑物以及城市道路、护栏、路牌、电线杆等公共设施、树木、居住区墙面、楼道等处涂写、刻画或者悬挂、张贴宣传品", true⟩
theorem rule_4ca2e7861668_10 (xs : List Entry) :
    review check_4ca2e7861668_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca2e7861668_10 x :=
  witness _ _
example : tests check_4ca2e7861668_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十二条（节选）　任何单位和个人不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行。
普遍禁止
-/
def check_4ca2e7861668_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行", true⟩
theorem rule_4ca2e7861668_12 (xs : List Entry) :
    review check_4ca2e7861668_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca2e7861668_12 x :=
  witness _ _
example : tests check_4ca2e7861668_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十五条（节选）　任何单位和个人不得损坏、妨碍或者擅自移动、拆除城市景观照明设施。
普遍禁止
-/
def check_4ca2e7861668_15 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、妨碍或者擅自移动、拆除城市景观照明设施", true⟩
theorem rule_4ca2e7861668_15 (xs : List Entry) :
    review check_4ca2e7861668_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca2e7861668_15 x :=
  witness _ _
example : tests check_4ca2e7861668_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十四条（节选）　任何单位和个人不得损毁、破坏海岸带防护设施。
普遍禁止
-/
def check_305e53522c2a_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、破坏海岸带防护设施", true⟩
theorem rule_305e53522c2a_14 (xs : List Entry) :
    review check_305e53522c2a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_305e53522c2a_14 x :=
  witness _ _
example : tests check_305e53522c2a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责做好生活垃圾分类管理相关工作。
乡镇和街道职责
-/
def check_ca5b42bc3595_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好生活垃圾分类管理相关工作", false⟩
theorem rule_ca5b42bc3595_3 (xs : List Entry) :
    review check_ca5b42bc3595_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5b42bc3595_3 x :=
  witness _ _
example : tests check_ca5b42bc3595_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第七条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_ca5b42bc3595_7 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_ca5b42bc3595_7 (xs : List Entry) :
    review check_ca5b42bc3595_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5b42bc3595_7 x :=
  witness _ _
example : tests check_ca5b42bc3595_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
