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

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当对辖区内保护的山体水体进行巡查，及时发现、制止侵占和破坏山体水体的违法行为，并报告上级人民政府有关部门依法进行查处。
乡镇和街道职责
-/
def check_0aa0c0866e5c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对辖区内保护的山体水体进行巡查，及时发现、制止侵占和破坏山体水体的违法行为，并报告上级人民政府有关部门依法进行查处", false⟩
theorem rule_0aa0c0866e5c_4 (xs : List Entry) :
    review check_0aa0c0866e5c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0aa0c0866e5c_4 x :=
  witness _ _
example : tests check_0aa0c0866e5c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第七条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好本辖区内山体水体保护的有关工作。
村居委员会职责
-/
def check_0aa0c0866e5c_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好本辖区内山体水体保护的有关工作", false⟩
theorem rule_0aa0c0866e5c_7 (xs : List Entry) :
    review check_0aa0c0866e5c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0aa0c0866e5c_7 x :=
  witness _ _
example : tests check_0aa0c0866e5c_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当落实县（市、区）人民政府制定的扬尘污染防治具体实施方案，根据职责组织开展扬尘污染防治工作。
乡镇和街道职责
-/
def check_729396205fcc_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实县（市、区）人民政府制定的扬尘污染防治具体实施方案，根据职责组织开展扬尘污染防治工作", false⟩
theorem rule_729396205fcc_7 (xs : List Entry) :
    review check_729396205fcc_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_729396205fcc_7 x :=
  witness _ _
example : tests check_729396205fcc_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照县（市、区）精神文明建设指导委员会的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_9c19719dea49_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（市、区）精神文明建设指导委员会的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_9c19719dea49_5 (xs : List Entry) :
    review check_9c19719dea49_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c19719dea49_5 x :=
  witness _ _
example : tests check_9c19719dea49_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当协助相关部门做好本辖区内机动车停车管理工作，指导村（居）民委员会、业主委员会和物业服务企业等开展停车管理和服务工作。
乡镇和街道职责
-/
def check_107252bc72e6_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助相关部门做好本辖区内机动车停车管理工作，指导村（居）民委员会、业主委员会和物业服务企业等开展停车管理和服务工作", false⟩
theorem rule_107252bc72e6_2 (xs : List Entry) :
    review check_107252bc72e6_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_107252bc72e6_2 x :=
  witness _ _
example : tests check_107252bc72e6_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当对本辖区内的畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者建立养殖环保台账。
乡镇和街道职责
-/
def check_dde632f7bb66_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对本辖区内的畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者建立养殖环保台账", false⟩
theorem rule_dde632f7bb66_31 (xs : List Entry) :
    review check_dde632f7bb66_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dde632f7bb66_31 x :=
  witness _ _
example : tests check_dde632f7bb66_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第十条（节选）　任何单位和个人不得侵占、损毁或者擅自移动、改变餐饮业油烟在线监测设备。
普遍禁止
-/
def check_adc1c9c70277_10 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁或者擅自移动、改变餐饮业油烟在线监测设备", true⟩
theorem rule_adc1c9c70277_10 (xs : List Entry) :
    review check_adc1c9c70277_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_adc1c9c70277_10 x :=
  witness _ _
example : tests check_adc1c9c70277_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
