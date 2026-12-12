import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十九条（节选）　市、县（市、区）人民政府及其相关部门应当加强金华两头乌民风民俗、故事传说等历史文化的挖掘、研究和利用，
加强工作
-/
def check_97f0a9cbc776_19 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "金华两头乌民风民俗、故事传说等历史文化的挖掘、研究和利用"⟩
theorem rule_97f0a9cbc776_19 (e : Evidence) :
    review check_97f0a9cbc776_19 e = .missing ↔ gap check_97f0a9cbc776_19 e :=
  gap_iff check_97f0a9cbc776_19 e
example : tests check_97f0a9cbc776_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第三条（节选）　市人民政府应当加强对金华双龙风景名胜区工作的领导，
加强工作
-/
def check_acbe2022b5f8_3 : Rule := ⟨"市人民政府", .strengthen, "对金华双龙风景名胜区工作的领导"⟩
theorem rule_acbe2022b5f8_3 (e : Evidence) :
    review check_acbe2022b5f8_3 e = .missing ↔ gap check_acbe2022b5f8_3 e :=
  gap_iff check_acbe2022b5f8_3 e
example : tests check_acbe2022b5f8_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对大气污染防治工作的领导，
加强工作
-/
def check_ff0cf2901f4f_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对大气污染防治工作的领导"⟩
theorem rule_ff0cf2901f4f_3 (e : Evidence) :
    review check_ff0cf2901f4f_3 e = .missing ↔ gap check_ff0cf2901f4f_3 e :=
  gap_iff check_ff0cf2901f4f_3 e
example : tests check_ff0cf2901f4f_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对居家养老服务工作的领导，
加强工作
-/
def check_1c4d12b4644d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对居家养老服务工作的领导"⟩
theorem rule_1c4d12b4644d_4 (e : Evidence) :
    review check_1c4d12b4644d_4 e = .missing ↔ gap check_1c4d12b4644d_4 e :=
  gap_iff check_1c4d12b4644d_4 e
example : tests check_1c4d12b4644d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第十七条（节选）　交通运输主管部门、渔业主管部门、海事管理机构应当加强船舶污染的监管。
加强工作
-/
def check_9e23f9250b2d_17 : Rule := ⟨"交通运输主管部门、渔业主管部门、海事管理机构", .strengthen, "船舶污染的监管"⟩
theorem rule_9e23f9250b2d_17 (e : Evidence) :
    review check_9e23f9250b2d_17 e = .missing ↔ gap check_9e23f9250b2d_17 e :=
  gap_iff check_9e23f9250b2d_17 e
example : tests check_9e23f9250b2d_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十六条（节选）　各级人民政府应当加强流域水生态功能的保护和修复，
加强工作
-/
def check_9e23f9250b2d_26 : Rule := ⟨"各级人民政府", .strengthen, "流域水生态功能的保护和修复"⟩
theorem rule_9e23f9250b2d_26 (e : Evidence) :
    review check_9e23f9250b2d_26 e = .missing ↔ gap check_9e23f9250b2d_26 e :=
  gap_iff check_9e23f9250b2d_26 e
example : tests check_9e23f9250b2d_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强环境保护监管能力建设。
加强工作
-/
def check_9e23f9250b2d_31 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "环境保护监管能力建设"⟩
theorem rule_9e23f9250b2d_31 (e : Evidence) :
    review check_9e23f9250b2d_31 e = .missing ↔ gap check_9e23f9250b2d_31 e :=
  gap_iff check_9e23f9250b2d_31 e
example : tests check_9e23f9250b2d_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强金华火腿传统制作工艺的保护与传承。
加强工作
-/
def check_35b2ebe6b803_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "金华火腿传统制作工艺的保护与传承"⟩
theorem rule_35b2ebe6b803_22 (e : Evidence) :
    review check_35b2ebe6b803_22 e = .missing ↔ gap check_35b2ebe6b803_22 e :=
  gap_iff check_35b2ebe6b803_22 e
example : tests check_35b2ebe6b803_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十六条（节选）　市场监督管理部门应当加强对区域公用品牌使用情况的监督管理，
加强工作
-/
def check_35b2ebe6b803_26 : Rule := ⟨"市场监督管理部门", .strengthen, "对区域公用品牌使用情况的监督管理"⟩
theorem rule_35b2ebe6b803_26 (e : Evidence) :
    review check_35b2ebe6b803_26 e = .missing ↔ gap check_35b2ebe6b803_26 e :=
  gap_iff check_35b2ebe6b803_26 e
example : tests check_35b2ebe6b803_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强红色资源保护利用工作，
加强工作
-/
def check_c75a32c3a4b7_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "红色资源保护利用工作"⟩
theorem rule_c75a32c3a4b7_5 (e : Evidence) :
    review check_c75a32c3a4b7_5 e = .missing ↔ gap check_c75a32c3a4b7_5 e :=
  gap_iff check_c75a32c3a4b7_5 e
example : tests check_c75a32c3a4b7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强红色资源志愿者队伍建设。
加强工作
-/
def check_c75a32c3a4b7_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "红色资源志愿者队伍建设"⟩
theorem rule_c75a32c3a4b7_8 (e : Evidence) :
    review check_c75a32c3a4b7_8 e = .missing ↔ gap check_c75a32c3a4b7_8 e :=
  gap_iff check_c75a32c3a4b7_8 e
example : tests check_c75a32c3a4b7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
