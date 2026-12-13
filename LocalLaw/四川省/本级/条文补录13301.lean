import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，保障在法治轨道上全面建设社会主义现代化四川。
同一义务下的连续要求记录
-/
def check_1760ab9b4aa8_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "保障在法治轨道上全面建设社会主义现代化四川"]⟩
theorem rule_1760ab9b4aa8_3 (e : Evidence) :
    complete check_1760ab9b4aa8_3 e = true ↔ e.sameCase = true ∧ e.context check_1760ab9b4aa8_3.subject = .yes ∧
      (∃ a ∈ check_1760ab9b4aa8_3.actions, documented check_1760ab9b4aa8_3 e a = true) ∧
      ∀ a ∈ check_1760ab9b4aa8_3.actions, e.applicable a = .no ∨ documented check_1760ab9b4aa8_3 e a = true :=
  complete_iff check_1760ab9b4aa8_3 e
set_option maxRecDepth 4096 in
example : tests check_1760ab9b4aa8_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十条（节选）　工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等应当结合自身工作，积极开展家庭教育工作，为家庭教育提供社会支持。
同一义务下的连续要求记录
-/
def check_d190300b76ac_20 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等", ["结合自身工作", "积极开展家庭教育工作", "为家庭教育提供社会支持"]⟩
theorem rule_d190300b76ac_20 (e : Evidence) :
    complete check_d190300b76ac_20 e = true ↔ e.sameCase = true ∧ e.context check_d190300b76ac_20.subject = .yes ∧
      (∃ a ∈ check_d190300b76ac_20.actions, documented check_d190300b76ac_20 e a = true) ∧
      ∀ a ∈ check_d190300b76ac_20.actions, e.applicable a = .no ∨ documented check_d190300b76ac_20 e a = true :=
  complete_iff check_d190300b76ac_20 e
set_option maxRecDepth 4096 in
example : tests check_d190300b76ac_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十条（节选）　各现代农业园区应当聚焦农业主导产业集聚发展，合理确定地域范围，科学布局种植、养殖、加工、流通、研发、服务等功能板块，编制园区建设规划。
同一义务下的连续要求记录
-/
def check_2bb447e90871_10 : Rule :=
  ⟨"各现代农业园区", ["聚焦农业主导产业集聚发展", "合理确定地域范围", "科学布局种植、养殖、加工、流通、研发、服务等功能板块", "编制园区建设规划"]⟩
theorem rule_2bb447e90871_10 (e : Evidence) :
    complete check_2bb447e90871_10 e = true ↔ e.sameCase = true ∧ e.context check_2bb447e90871_10.subject = .yes ∧
      (∃ a ∈ check_2bb447e90871_10.actions, documented check_2bb447e90871_10 e a = true) ∧
      ∀ a ∈ check_2bb447e90871_10.actions, e.applicable a = .no ∨ documented check_2bb447e90871_10 e a = true :=
  complete_iff check_2bb447e90871_10 e
set_option maxRecDepth 4096 in
example : tests check_2bb447e90871_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第四条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持以人民为中心，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
同一义务下的连续要求记录
-/
def check_3198c03cb11b_4 : Rule :=
  ⟨"职业教育", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持以人民为中心", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_3198c03cb11b_4 (e : Evidence) :
    complete check_3198c03cb11b_4 e = true ↔ e.sameCase = true ∧ e.context check_3198c03cb11b_4.subject = .yes ∧
      (∃ a ∈ check_3198c03cb11b_4.actions, documented check_3198c03cb11b_4 e a = true) ∧
      ∀ a ∈ check_3198c03cb11b_4.actions, e.applicable a = .no ∨ documented check_3198c03cb11b_4 e a = true :=
  complete_iff check_3198c03cb11b_4 e
set_option maxRecDepth 4096 in
example : tests check_3198c03cb11b_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三条（节选）　东部新区应当以习近平新时代中国特色社会主义思想为指导，以成渝地区双城经济圈建设为总牵引，围绕建设践行新发展理念的公园城市示范区，发挥“一带一路”、长江经济带、西部陆海新通道联动发展重要枢纽优势和成渝相向发展重要支点作用，建设国家向西向南开放新门户、成渝地区双城经济圈建设新平台、成德眉资同城化新支撑、新经济发展新引擎和彰显公园城市理念新家园。
同一义务下的连续要求记录
-/
def check_422eb1c415b2_3 : Rule :=
  ⟨"东部新区", ["以习近平新时代中国特色社会主义思想为指导", "以成渝地区双城经济圈建设为总牵引", "围绕建设践行新发展理念的公园城市示范区", "发挥“一带一路”、长江经济带、西部陆海新通道联动发展重要枢纽优势和成渝相向发展重要支点作用", "建设国家向西向南开放新门户、成渝地区双城经济圈建设新平台、成德眉资同城化新支撑、新经济发展新引擎和彰显公园城市理念新家园"]⟩
theorem rule_422eb1c415b2_3 (e : Evidence) :
    complete check_422eb1c415b2_3 e = true ↔ e.sameCase = true ∧ e.context check_422eb1c415b2_3.subject = .yes ∧
      (∃ a ∈ check_422eb1c415b2_3.actions, documented check_422eb1c415b2_3 e a = true) ∧
      ∀ a ∈ check_422eb1c415b2_3.actions, e.applicable a = .no ∨ documented check_422eb1c415b2_3 e a = true :=
  complete_iff check_422eb1c415b2_3 e
set_option maxRecDepth 4096 in
example : tests check_422eb1c415b2_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
