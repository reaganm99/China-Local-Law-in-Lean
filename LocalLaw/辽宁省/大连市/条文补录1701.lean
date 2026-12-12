import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第三十九条（节选）　市、县（市）人民政府自然资源主管部门应当组织编制国土空间生态修复专项规划，
组织活动
-/
def check_a10de80f26eb_39 : Rule := ⟨"市、县（市）人民政府自然资源主管部门", .organize, "编制国土空间生态修复专项规划"⟩
theorem rule_a10de80f26eb_39 (e : Evidence) :
    review check_a10de80f26eb_39 e = .missing ↔ gap check_a10de80f26eb_39 e :=
  gap_iff check_a10de80f26eb_39 e
example : tests check_a10de80f26eb_39 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二十七条（节选）　市及区（市）县人民政府公安机关应当加强社会治安风险预警平台建设，
加强工作
-/
def check_39094a5725f9_27 : Rule := ⟨"市及区（市）县人民政府公安机关", .strengthen, "社会治安风险预警平台建设"⟩
theorem rule_39094a5725f9_27 (e : Evidence) :
    review check_39094a5725f9_27 e = .missing ↔ gap check_39094a5725f9_27 e :=
  gap_iff check_39094a5725f9_27 e
example : tests check_39094a5725f9_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第四条（节选）　市及区（市）、县人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_d7e5847b1a5c_4 : Rule := ⟨"市及区（市）、县人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_d7e5847b1a5c_4 (e : Evidence) :
    review check_d7e5847b1a5c_4 e = .missing ↔ gap check_d7e5847b1a5c_4 e :=
  gap_iff check_d7e5847b1a5c_4 e
example : tests check_d7e5847b1a5c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十四条（节选）　林业主管部门应当加强防护林的建设和维护。
加强工作
-/
def check_d349e684a890_14 : Rule := ⟨"林业主管部门", .strengthen, "防护林的建设和维护"⟩
theorem rule_d349e684a890_14 (e : Evidence) :
    review check_d349e684a890_14 e = .missing ↔ gap check_d349e684a890_14 e :=
  gap_iff check_d349e684a890_14 e
example : tests check_d349e684a890_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十八条（节选）　市及有关区（市）县人民政府水行政主管部门应当开展水土流失动态监测，
开展活动
-/
def check_fe93f5db987d_38 : Rule := ⟨"市及有关区（市）县人民政府水行政主管部门", .conduct, "水土流失动态监测"⟩
theorem rule_fe93f5db987d_38 (e : Evidence) :
    review check_fe93f5db987d_38 e = .missing ↔ gap check_fe93f5db987d_38 e :=
  gap_iff check_fe93f5db987d_38 e
example : tests check_fe93f5db987d_38 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第十七条（节选）　市及区（市）县人民政府应当加强滨海湿地保护，
加强工作
-/
def check_417873be954a_17 : Rule := ⟨"市及区（市）县人民政府", .strengthen, "滨海湿地保护"⟩
theorem rule_417873be954a_17 (e : Evidence) :
    review check_417873be954a_17 e = .missing ↔ gap check_417873be954a_17 e :=
  gap_iff check_417873be954a_17 e
example : tests check_417873be954a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第六条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_282d85aeb833_6 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_282d85aeb833_6 (e : Evidence) :
    review check_282d85aeb833_6 e = .missing ↔ gap check_282d85aeb833_6 e :=
  gap_iff check_282d85aeb833_6 e
example : tests check_282d85aeb833_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第二十六条（节选）　地震工作主管部门应当加强地震专业救援队伍及志愿者队伍的业务指导。
加强工作
-/
def check_ed5be2a05b62_26 : Rule := ⟨"地震工作主管部门", .strengthen, "地震专业救援队伍及志愿者队伍的业务指导"⟩
theorem rule_ed5be2a05b62_26 (e : Evidence) :
    review check_ed5be2a05b62_26 e = .missing ↔ gap check_ed5be2a05b62_26 e :=
  gap_iff check_ed5be2a05b62_26 e
example : tests check_ed5be2a05b62_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
