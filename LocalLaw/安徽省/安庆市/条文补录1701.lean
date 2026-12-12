import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十四条（节选）　市、县（市）、区人民政府应当加强乡村民宿人才队伍建设，
加强工作
-/
def check_f379102c28b8_14 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "乡村民宿人才队伍建设"⟩
theorem rule_f379102c28b8_14 (e : Evidence) :
    review check_f379102c28b8_14 e = .missing ↔ gap check_f379102c28b8_14 e :=
  gap_iff check_f379102c28b8_14 e
example : tests check_f379102c28b8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十九条（节选）　市、县人民政府应当组织建设犬尸的无害化处理设施。
组织活动
-/
def check_0c9fa7fb8606_19 : Rule := ⟨"市、县人民政府", .organize, "建设犬尸的无害化处理设施"⟩
theorem rule_0c9fa7fb8606_19 (e : Evidence) :
    review check_0c9fa7fb8606_19 e = .missing ↔ gap check_0c9fa7fb8606_19 e :=
  gap_iff check_0c9fa7fb8606_19 e
example : tests check_0c9fa7fb8606_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第五条（节选）　安庆市人民政府、潜山县人民政府应当加强对风景名胜区保护和管理工作的领导，
加强工作
-/
def check_1477b432ceba_5 : Rule := ⟨"安庆市人民政府、潜山县人民政府", .strengthen, "对风景名胜区保护和管理工作的领导"⟩
theorem rule_1477b432ceba_5 (e : Evidence) :
    review check_1477b432ceba_5 e = .missing ↔ gap check_1477b432ceba_5 e :=
  gap_iff check_1477b432ceba_5 e
example : tests check_1477b432ceba_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十七条（节选）　市、县（市、区）人民政府及有关部门应当加强优秀传统文化传承体系建设，
加强工作
-/
def check_85609d084b91_37 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "优秀传统文化传承体系建设"⟩
theorem rule_85609d084b91_37 (e : Evidence) :
    review check_85609d084b91_37 e = .missing ↔ gap check_85609d084b91_37 e :=
  gap_iff check_85609d084b91_37 e
example : tests check_85609d084b91_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十八条（节选）　市、县（市、区）人民政府及有关部门应当加强爱国主义、国家安全、国防、科普等教育基地和图书馆、文化馆、博物馆、纪念馆、青少年活动中心、全民健身设施等公共文化体育设施的建设、保护，
加强工作
-/
def check_85609d084b91_38 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "爱国主义、国家安全、国防、科普等教育基地和图书馆、文化馆、博物馆、纪念馆、青少年活动中心、全民健身设施等公共文化体育设施的建设、保护"⟩
theorem rule_85609d084b91_38 (e : Evidence) :
    review check_85609d084b91_38 e = .missing ↔ gap check_85609d084b91_38 e :=
  gap_iff check_85609d084b91_38 e
example : tests check_85609d084b91_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第九条（节选）　发展改革、工业和信息化、生态环境等部门应当加强产业园区循环化改造的指导和监督。
加强工作
-/
def check_2460bbe74fb5_9 : Rule := ⟨"发展改革、工业和信息化、生态环境等部门", .strengthen, "产业园区循环化改造的指导和监督"⟩
theorem rule_2460bbe74fb5_9 (e : Evidence) :
    review check_2460bbe74fb5_9 e = .missing ↔ gap check_2460bbe74fb5_9 e :=
  gap_iff check_2460bbe74fb5_9 e
example : tests check_2460bbe74fb5_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第五条（节选）　安庆市人民政府、太湖县人民政府应当加强对风景区保护和管理工作的领导，
加强工作
-/
def check_d08131d3167d_5 : Rule := ⟨"安庆市人民政府、太湖县人民政府", .strengthen, "对风景区保护和管理工作的领导"⟩
theorem rule_d08131d3167d_5 (e : Evidence) :
    review check_d08131d3167d_5 e = .missing ↔ gap check_d08131d3167d_5 e :=
  gap_iff check_d08131d3167d_5 e
example : tests check_d08131d3167d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第五条（节选）　市和县(市)、区人民政府应当加强对黄梅戏保护传承工作的领导，
加强工作
-/
def check_73100aae5da5_5 : Rule := ⟨"市和县(市)、区人民政府", .strengthen, "对黄梅戏保护传承工作的领导"⟩
theorem rule_73100aae5da5_5 (e : Evidence) :
    review check_73100aae5da5_5 e = .missing ↔ gap check_73100aae5da5_5 e :=
  gap_iff check_73100aae5da5_5 e
example : tests check_73100aae5da5_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
