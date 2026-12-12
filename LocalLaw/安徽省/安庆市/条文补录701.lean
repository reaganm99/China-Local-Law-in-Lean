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

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当对乡村民宿履行属地管理职责。
乡镇和街道职责
-/
def check_f379102c28b8_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对乡村民宿履行属地管理职责", false⟩
theorem rule_f379102c28b8_4 (xs : List Entry) :
    review check_f379102c28b8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f379102c28b8_4 x :=
  witness _ _
example : tests check_f379102c28b8_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_1e79e6de61e2_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_1e79e6de61e2_12 (xs : List Entry) :
    review check_1e79e6de61e2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e79e6de61e2_12 x :=
  witness _ _
example : tests check_1e79e6de61e2_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第八条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处开展物业管理相关工作。
村居委员会职责
-/
def check_469875f9e9c1_8 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处开展物业管理相关工作", false⟩
theorem rule_469875f9e9c1_8 (xs : List Entry) :
    review check_469875f9e9c1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_469875f9e9c1_8 x :=
  witness _ _
example : tests check_469875f9e9c1_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当协助开展物业服务企业信用信息的征集和核查工作。
乡镇和街道职责
-/
def check_469875f9e9c1_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助开展物业服务企业信用信息的征集和核查工作", false⟩
theorem rule_469875f9e9c1_25 (xs : List Entry) :
    review check_469875f9e9c1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_469875f9e9c1_25 x :=
  witness _ _
example : tests check_469875f9e9c1_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当定期组织排查危旧房屋、楼道堆放、高空坠物、非机动车违规充电、违规群租等安全隐患，加强对住宅小区内违法行为的巡查，并对有关情况依法处理，并在物业管理区域内显著位置公布执法责任单位和责任人的联系方式。
乡镇和街道职责
-/
def check_469875f9e9c1_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期组织排查危旧房屋、楼道堆放、高空坠物、非机动车违规充电、违规群租等安全隐患，加强对住宅小区内违法行为的巡查，并对有关情况依法处理，并在物业管理区域内显著位置公布执法责任单位和责任人的联系方式", false⟩
theorem rule_469875f9e9c1_31 (xs : List Entry) :
    review check_469875f9e9c1_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_469875f9e9c1_31 x :=
  witness _ _
example : tests check_469875f9e9c1_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照各自职责，并根据上级人民政府及有关部门的要求做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_85609d084b91_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，并根据上级人民政府及有关部门的要求做好本辖区内的文明行为促进工作", false⟩
theorem rule_85609d084b91_6 (xs : List Entry) :
    review check_85609d084b91_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85609d084b91_6 x :=
  witness _ _
example : tests check_85609d084b91_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内无废城市建设工作。
乡镇和街道职责
-/
def check_2460bbe74fb5_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内无废城市建设工作", false⟩
theorem rule_2460bbe74fb5_5 (xs : List Entry) :
    review check_2460bbe74fb5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2460bbe74fb5_5 x :=
  witness _ _
example : tests check_2460bbe74fb5_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十七条（节选）　任何单位和个人都应当采取措施，防止和减少固体废物对环境的污染，促进固体废物的回收和循环利用，降低固体废物的危害性。
普遍义务
-/
def check_2460bbe74fb5_17 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，防止和减少固体废物对环境的污染，促进固体废物的回收和循环利用，降低固体废物的危害性", false⟩
theorem rule_2460bbe74fb5_17 (xs : List Entry) :
    review check_2460bbe74fb5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2460bbe74fb5_17 x :=
  witness _ _
example : tests check_2460bbe74fb5_17 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十四条（节选）　任何单位和个人不得擅自设置建筑垃圾消纳场所或非法倾倒建筑垃圾。
普遍禁止
-/
def check_2460bbe74fb5_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置建筑垃圾消纳场所或非法倾倒建筑垃圾", true⟩
theorem rule_2460bbe74fb5_24 (xs : List Entry) :
    review check_2460bbe74fb5_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2460bbe74fb5_24 x :=
  witness _ _
example : tests check_2460bbe74fb5_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当配合做好本辖区内机动车船和非道路移动机械排气污染防治和监督管理工作。
乡镇和街道职责
-/
def check_610e69c3c7a6_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好本辖区内机动车船和非道路移动机械排气污染防治和监督管理工作", false⟩
theorem rule_610e69c3c7a6_3 (xs : List Entry) :
    review check_610e69c3c7a6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_610e69c3c7a6_3 x :=
  witness _ _
example : tests check_610e69c3c7a6_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
