import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十八条（节选）　市、县（区）文化行政管理部门应当对区域内具有特殊历史背景和文化内涵的街区、建（构）筑物设置统一的说明标牌，介绍有关历史文化内容。
义务履行逐份记录核对
-/
def check_81282ad65c31_18 : Rule :=
  ⟨"市、县（区）文化行政管理部门", .duty, "对区域内具有特殊历史背景和文化内涵的街区、建（构）筑物设置统一的说明标牌，介绍有关历史文化内容"⟩
theorem rule_81282ad65c31_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_81282ad65c31_18 s allSeen xs = positive check_81282ad65c31_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81282ad65c31_18 x) ∧
    (review check_81282ad65c31_18 s allSeen xs = negative check_81282ad65c31_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81282ad65c31_18 xs = .no) :=
  ⟨positive_iff check_81282ad65c31_18 s allSeen xs, negative_iff check_81282ad65c31_18 s allSeen xs⟩
example : tests check_81282ad65c31_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第四条（节选）　各级人民政府应把殡葬工作列入社会发展计划和城乡建设规划，重视殡葬工作的改革。
义务履行逐份记录核对
-/
def check_7540a8dd8169_4 : Rule :=
  ⟨"各级人民政府", .duty, "把殡葬工作列入社会发展计划和城乡建设规划，重视殡葬工作的改革"⟩
theorem rule_7540a8dd8169_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_7540a8dd8169_4 s allSeen xs = positive check_7540a8dd8169_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7540a8dd8169_4 x) ∧
    (review check_7540a8dd8169_4 s allSeen xs = negative check_7540a8dd8169_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7540a8dd8169_4 xs = .no) :=
  ⟨positive_iff check_7540a8dd8169_4 s allSeen xs, negative_iff check_7540a8dd8169_4 s allSeen xs⟩
example : tests check_7540a8dd8169_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十五条（节选）　建设单位选聘物业服务人，应当在发布招标公告或者发出投标邀请书10日前，向市物业管理主管部门办理招标备案。
义务履行逐份记录核对
-/
def check_59f22f234ef8_25 : Rule :=
  ⟨"建设单位选聘物业服务人", .duty, "在发布招标公告或者发出投标邀请书10日前，向市物业管理主管部门办理招标备案"⟩
theorem rule_59f22f234ef8_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_59f22f234ef8_25 s allSeen xs = positive check_59f22f234ef8_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59f22f234ef8_25 x) ∧
    (review check_59f22f234ef8_25 s allSeen xs = negative check_59f22f234ef8_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59f22f234ef8_25 xs = .no) :=
  ⟨positive_iff check_59f22f234ef8_25 s allSeen xs, negative_iff check_59f22f234ef8_25 s allSeen xs⟩
example : tests check_59f22f234ef8_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十二条（节选）　业主委员会可以根据物业服务合同向物业服务人收取履约保证金，收取标准及管理方式由双方协商确定。
可选行为逐份记录核对
-/
def check_59f22f234ef8_42 : Rule :=
  ⟨"业主委员会", .permission, "根据物业服务合同向物业服务人收取履约保证金，收取标准及管理方式由双方协商确定"⟩
theorem rule_59f22f234ef8_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_59f22f234ef8_42 s allSeen xs = positive check_59f22f234ef8_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59f22f234ef8_42 x) ∧
    (review check_59f22f234ef8_42 s allSeen xs = negative check_59f22f234ef8_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59f22f234ef8_42 xs = .no) :=
  ⟨positive_iff check_59f22f234ef8_42 s allSeen xs, negative_iff check_59f22f234ef8_42 s allSeen xs⟩
example : tests check_59f22f234ef8_42 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十三条（节选）　市、县（区）发展改革、交通运输部门应当会同文化和旅游部门合理布局红色旅游交通线路，推进旅游景区、精品线路与高速公路、主要交通干线的连接，完善红色旅游交通专线的设置。
义务履行逐份记录核对
-/
def check_b828ce1a951d_33 : Rule :=
  ⟨"市、县（区）发展改革、交通运输部门", .duty, "会同文化和旅游部门合理布局红色旅游交通线路，推进旅游景区、精品线路与高速公路、主要交通干线的连接，完善红色旅游交通专线的设置"⟩
theorem rule_b828ce1a951d_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_b828ce1a951d_33 s allSeen xs = positive check_b828ce1a951d_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b828ce1a951d_33 x) ∧
    (review check_b828ce1a951d_33 s allSeen xs = negative check_b828ce1a951d_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b828ce1a951d_33 xs = .no) :=
  ⟨positive_iff check_b828ce1a951d_33 s allSeen xs, negative_iff check_b828ce1a951d_33 s allSeen xs⟩
example : tests check_b828ce1a951d_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第十六条（节选）　生产或者销售用能产品的单位和个人应当在产品说明书和产品标识上如实标明能耗指标。
义务履行逐份记录核对
-/
def check_8cf206011961_16 : Rule :=
  ⟨"生产或者销售用能产品的单位和个人", .duty, "在产品说明书和产品标识上如实标明能耗指标"⟩
theorem rule_8cf206011961_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_8cf206011961_16 s allSeen xs = positive check_8cf206011961_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8cf206011961_16 x) ∧
    (review check_8cf206011961_16 s allSeen xs = negative check_8cf206011961_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8cf206011961_16 xs = .no) :=
  ⟨positive_iff check_8cf206011961_16 s allSeen xs, negative_iff check_8cf206011961_16 s allSeen xs⟩
example : tests check_8cf206011961_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
