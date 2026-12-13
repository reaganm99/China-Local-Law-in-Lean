import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二十一条（节选）　禁止非管理人员操作河道上的拦河闸、涵闸闸门等专用设备设施，禁止任何单位和个人干扰河道管理工作。
禁令和禁令分句分别核对
-/
def check_e9fe6c53d35b_21 : Rule :=
  ⟨⟨"", .ban, "非管理人员操作河道上的拦河闸、涵闸闸门等专用设备设施"⟩, ⟨"", .ban, "任何单位和个人干扰河道管理工作"⟩⟩
theorem rule_e9fe6c53d35b_21 (a b : Evidence) :
    verified check_e9fe6c53d35b_21.first a (review check_e9fe6c53d35b_21 a b).1 ∧
    verified check_e9fe6c53d35b_21.second b (review check_e9fe6c53d35b_21 a b).2 :=
  verified_pair check_e9fe6c53d35b_21 a b
example : tests check_e9fe6c53d35b_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第五条（节选）　住房公积金应当用于职工购买、建造、翻建、大修自住住房，任何单位和个人不得挪作他用。
义务和禁令分句分别核对
-/
def check_d5befb561a8b_5 : Rule :=
  ⟨⟨"住房公积金", .duty, "用于职工购买、建造、翻建、大修自住住房"⟩, ⟨"任何单位和个人", .ban, "挪作他用"⟩⟩
theorem rule_d5befb561a8b_5 (a b : Evidence) :
    verified check_d5befb561a8b_5.first a (review check_d5befb561a8b_5 a b).1 ∧
    verified check_d5befb561a8b_5.second b (review check_d5befb561a8b_5 a b).2 :=
  verified_pair check_d5befb561a8b_5 a b
example : tests check_d5befb561a8b_5 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十五条（节选）　学校体育工作应当作为考核学校工作的重要内容，各级政府及相关部门、教育行政部门应当加强对学校体育工作的督导和检查。
义务和义务分句分别核对
-/
def check_a12901c45cbf_25 : Rule :=
  ⟨⟨"学校体育工作", .duty, "作为考核学校工作的重要内容"⟩, ⟨"各级政府及相关部门、教育行政部门", .duty, "加强对学校体育工作的督导和检查"⟩⟩
theorem rule_a12901c45cbf_25 (a b : Evidence) :
    verified check_a12901c45cbf_25.first a (review check_a12901c45cbf_25 a b).1 ∧
    verified check_a12901c45cbf_25.second b (review check_a12901c45cbf_25 a b).2 :=
  verified_pair check_a12901c45cbf_25 a b
example : tests check_a12901c45cbf_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二条（节选）　养犬重点管理区内的农村地区，经市、县（市）、双阳区、九台区人民政府决定，可以按养犬一般管理区进行管理；养犬一般管理区内城镇和人口聚集的特殊区域，经市、县（市）、双阳区、九台区人民政府决定，可以按养犬重点管理区进行管理。
选项和选项分句分别核对
-/
def check_f608e370159b_2 : Rule :=
  ⟨⟨"养犬重点管理区内的农村地区，经市、县（市）、双阳区、九台区人民政府决定，", .option, "按养犬一般管理区进行管理"⟩, ⟨"养犬一般管理区内城镇和人口聚集的特殊区域，经市、县（市）、双阳区、九台区人民政府决定，", .option, "按养犬重点管理区进行管理"⟩⟩
theorem rule_f608e370159b_2 (a b : Evidence) :
    verified check_f608e370159b_2.first a (review check_f608e370159b_2 a b).1 ∧
    verified check_f608e370159b_2.second b (review check_f608e370159b_2 a b).2 :=
  verified_pair check_f608e370159b_2 a b
example : tests check_f608e370159b_2 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十七条（节选）　社区服务应当坚持政府主导、社会参与、市场运作，可以采取政府和社会资本合作、公建民营、民办公助、政府购买服务、居民志愿服务、社会捐赠捐助等多种方式。
义务和选项分句分别核对
-/
def check_913c11d90d70_17 : Rule :=
  ⟨⟨"社区服务", .duty, "坚持政府主导、社会参与、市场运作"⟩, ⟨"", .option, "采取政府和社会资本合作、公建民营、民办公助、政府购买服务、居民志愿服务、社会捐赠捐助等多种方式"⟩⟩
theorem rule_913c11d90d70_17 (a b : Evidence) :
    verified check_913c11d90d70_17.first a (review check_913c11d90d70_17 a b).1 ∧
    verified check_913c11d90d70_17.second b (review check_913c11d90d70_17 a b).2 :=
  verified_pair check_913c11d90d70_17 a b
example : tests check_913c11d90d70_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五十九条（节选）　有关机构在依法处置未附有规划条件的国有土地使用权或者未经规划核实的建设项目前应当向城乡规划主管部门了解有关规划情况，城乡规划主管部门应当予以配合。
义务和义务分句分别核对
-/
def check_5152916e18a2_59 : Rule :=
  ⟨⟨"有关机构在依法处置未附有规划条件的国有土地使用权或者未经规划核实的建设项目前", .duty, "向城乡规划主管部门了解有关规划情况"⟩, ⟨"城乡规划主管部门", .duty, "予以配合"⟩⟩
theorem rule_5152916e18a2_59 (a b : Evidence) :
    verified check_5152916e18a2_59.first a (review check_5152916e18a2_59 a b).1 ∧
    verified check_5152916e18a2_59.second b (review check_5152916e18a2_59 a b).2 :=
  verified_pair check_5152916e18a2_59 a b
example : tests check_5152916e18a2_59 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十二条（节选）　市、县（市）区人民政府依法征收、筹集和社会捐助的市政设施维修养护和建设资金应当专款专用，任何单位和个人不得挪作他用。
义务和禁令分句分别核对
-/
def check_232aed0c9b24_12 : Rule :=
  ⟨⟨"市、县（市）区人民政府依法征收、筹集和社会捐助的市政设施维修养护和建设资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "挪作他用"⟩⟩
theorem rule_232aed0c9b24_12 (a b : Evidence) :
    verified check_232aed0c9b24_12.first a (review check_232aed0c9b24_12 a b).1 ∧
    verified check_232aed0c9b24_12.second b (review check_232aed0c9b24_12 a b).2 :=
  verified_pair check_232aed0c9b24_12 a b
example : tests check_232aed0c9b24_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十四条（节选）　市、县（市）区人民政府及文化、体育等部门和残疾人联合会应当组织和扶持残疾人开展群众性文化、体育活动，举办残疾人文艺演出和残疾人体育运动会，培养残疾人文艺、体育人才，残疾人所在单位应当给予支持。
义务和义务分句分别核对
-/
def check_173809891173_14 : Rule :=
  ⟨⟨"市、县（市）区人民政府及文化、体育等部门和残疾人联合会", .duty, "组织和扶持残疾人开展群众性文化、体育活动，举办残疾人文艺演出和残疾人体育运动会，培养残疾人文艺、体育人才"⟩, ⟨"残疾人所在单位", .duty, "给予支持"⟩⟩
theorem rule_173809891173_14 (a b : Evidence) :
    verified check_173809891173_14.first a (review check_173809891173_14 a b).1 ∧
    verified check_173809891173_14.second b (review check_173809891173_14 a b).2 :=
  verified_pair check_173809891173_14 a b
example : tests check_173809891173_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十四条（节选）　车辆和行人应当按照轨道交通信号指示通行，服从平交道口管理人员指挥；在无信号情况下，非轨道交通车辆和行人应当避让轨道交通列车。
义务和义务分句分别核对
-/
def check_2ed894ca30c5_34 : Rule :=
  ⟨⟨"车辆和行人", .duty, "按照轨道交通信号指示通行，服从平交道口管理人员指挥"⟩, ⟨"在无信号情况下，非轨道交通车辆和行人", .duty, "避让轨道交通列车"⟩⟩
theorem rule_2ed894ca30c5_34 (a b : Evidence) :
    verified check_2ed894ca30c5_34.first a (review check_2ed894ca30c5_34 a b).1 ∧
    verified check_2ed894ca30c5_34.second b (review check_2ed894ca30c5_34 a b).2 :=
  verified_pair check_2ed894ca30c5_34 a b
example : tests check_2ed894ca30c5_34 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十二条（节选）　在高新区设立企业，凡具备设立条件的，工商行政管理部门应当予以核准登记；需要办理前置审批的，有关部门应当限时完成。
义务和义务分句分别核对
-/
def check_4604e8b75234_22 : Rule :=
  ⟨⟨"在高新区设立企业，凡具备设立条件的，工商行政管理部门", .duty, "予以核准登记"⟩, ⟨"需要办理前置审批的，有关部门", .duty, "限时完成"⟩⟩
theorem rule_4604e8b75234_22 (a b : Evidence) :
    verified check_4604e8b75234_22.first a (review check_4604e8b75234_22 a b).1 ∧
    verified check_4604e8b75234_22.second b (review check_4604e8b75234_22 a b).2 :=
  verified_pair check_4604e8b75234_22 a b
example : tests check_4604e8b75234_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
