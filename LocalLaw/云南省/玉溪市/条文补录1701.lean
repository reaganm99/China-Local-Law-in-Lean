import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十七条（节选）　市人民政府住房城乡建设、自然资源等有关部门应当加强对城市更新活动中规划编制、项目实施方案审查、项目实施、信息公开等情况的监督指导。
加强工作
-/
def check_bf961083adc0_37 : Rule := ⟨"市人民政府住房城乡建设、自然资源等有关部门", .strengthen, "对城市更新活动中规划编制、项目实施方案审查、项目实施、信息公开等情况的监督指导"⟩
theorem rule_bf961083adc0_37 (e : Evidence) :
    review check_bf961083adc0_37 e = .missing ↔ gap check_bf961083adc0_37 e :=
  gap_iff check_bf961083adc0_37 e
example : tests check_bf961083adc0_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城镇绿化工作的领导，
加强工作
-/
def check_841d63c6c2e1_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城镇绿化工作的领导"⟩
theorem rule_841d63c6c2e1_4 (e : Evidence) :
    review check_841d63c6c2e1_4 e = .missing ↔ gap check_841d63c6c2e1_4 e :=
  gap_iff check_841d63c6c2e1_4 e
example : tests check_841d63c6c2e1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第六条（节选）　市、县（区）人民政府城镇绿化行政主管部门应当加强城镇绿化科学研究，
加强工作
-/
def check_841d63c6c2e1_6 : Rule := ⟨"市、县（区）人民政府城镇绿化行政主管部门", .strengthen, "城镇绿化科学研究"⟩
theorem rule_841d63c6c2e1_6 (e : Evidence) :
    review check_841d63c6c2e1_6 e = .missing ↔ gap check_841d63c6c2e1_6 e :=
  gap_iff check_841d63c6c2e1_6 e
example : tests check_841d63c6c2e1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十三条（节选）　市、县（市、区）人民政府农业农村、生态环境等有关部门应当加强保护区农业面源污染防治和养殖业污染治理，
加强工作
-/
def check_db6e3f0fe175_23 : Rule := ⟨"市、县（市、区）人民政府农业农村、生态环境等有关部门", .strengthen, "保护区农业面源污染防治和养殖业污染治理"⟩
theorem rule_db6e3f0fe175_23 (e : Evidence) :
    review check_db6e3f0fe175_23 e = .missing ↔ gap check_db6e3f0fe175_23 e :=
  gap_iff check_db6e3f0fe175_23 e
example : tests check_db6e3f0fe175_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织编制集中式饮用水安全突发事件应急预案。
组织活动
-/
def check_db6e3f0fe175_29 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制集中式饮用水安全突发事件应急预案"⟩
theorem rule_db6e3f0fe175_29 (e : Evidence) :
    review check_db6e3f0fe175_29 e = .missing ↔ gap check_db6e3f0fe175_29 e :=
  gap_iff check_db6e3f0fe175_29 e
example : tests check_db6e3f0fe175_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强对革命遗址保护的宣传。
加强工作
-/
def check_5db6512e4cd0_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对革命遗址保护的宣传"⟩
theorem rule_5db6512e4cd0_8 (e : Evidence) :
    review check_5db6512e4cd0_8 e = .missing ↔ gap check_5db6512e4cd0_8 e :=
  gap_iff check_5db6512e4cd0_8 e
example : tests check_5db6512e4cd0_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
