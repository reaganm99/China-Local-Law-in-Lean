import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第七条（节选）　市、县级人民政府人力资源和社会保障部门应当完善公共就业服务体系，
健全或完善事项
-/
def check_cca7a7a95ac1_7 : Rule := ⟨.improve, "市、县级人民政府人力资源和社会保障部门", "公共就业服务体系"⟩
theorem rule_cca7a7a95ac1_7 (e : Evidence) :
    review check_cca7a7a95ac1_7 e = .missing ↔ gap check_cca7a7a95ac1_7 e :=
  gap_iff check_cca7a7a95ac1_7 e
example : tests check_cca7a7a95ac1_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第八条（节选）　市、县级人民政府应当建立健全合同订立审查、履行监督和诚信履约机制。
建立与健全事项
-/
def check_cca7a7a95ac1_8 : Rule := ⟨.both, "市、县级人民政府", "合同订立审查、履行监督和诚信履约机制"⟩
theorem rule_cca7a7a95ac1_8 (e : Evidence) :
    review check_cca7a7a95ac1_8 e = .missing ↔ gap check_cca7a7a95ac1_8 e :=
  gap_iff check_cca7a7a95ac1_8 e
example : tests check_cca7a7a95ac1_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十条（节选）　市、县级人民政府及其有关部门应当制定扶持政策，
制定文件
-/
def check_cca7a7a95ac1_10 : Rule := ⟨.formulate, "市、县级人民政府及其有关部门", "扶持政策"⟩
theorem rule_cca7a7a95ac1_10 (e : Evidence) :
    review check_cca7a7a95ac1_10 e = .missing ↔ gap check_cca7a7a95ac1_10 e :=
  gap_iff check_cca7a7a95ac1_10 e
example : tests check_cca7a7a95ac1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十六条（节选）　市、县级人民政府应当将农村留守儿童关爱服务纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_7e40c4a6a930_16 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市、县级人民政府", "农村留守儿童关爱服务"⟩
theorem rule_7e40c4a6a930_16 (e : Evidence) :
    review check_7e40c4a6a930_16 e = .missing ↔ gap check_7e40c4a6a930_16 e :=
  gap_iff check_7e40c4a6a930_16 e
example : tests check_7e40c4a6a930_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十二条（节选）　中小学校、幼儿园应当建立健全学生欺凌防控制度，
建立与健全事项
-/
def check_7e40c4a6a930_22 : Rule := ⟨.both, "中小学校、幼儿园", "学生欺凌防控制度"⟩
theorem rule_7e40c4a6a930_22 (e : Evidence) :
    review check_7e40c4a6a930_22 e = .missing ↔ gap check_7e40c4a6a930_22 e :=
  gap_iff check_7e40c4a6a930_22 e
example : tests check_7e40c4a6a930_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第三条（节选）　市、县级人民政府应当建立建筑垃圾管理协调机制，
建立或设立事项
-/
def check_7f7b2673f39b_3 : Rule := ⟨.establish, "市、县级人民政府", "建筑垃圾管理协调机制"⟩
theorem rule_7f7b2673f39b_3 (e : Evidence) :
    review check_7f7b2673f39b_3 e = .missing ↔ gap check_7f7b2673f39b_3 e :=
  gap_iff check_7f7b2673f39b_3 e
example : tests check_7f7b2673f39b_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第二十三条（节选）　市、县级人民政府应当建立有住房城乡建设、城市管理执法、公安、自然资源、生态环境、交通运输等有关部门参与的联动执法机制，
建立或设立事项
-/
def check_7f7b2673f39b_23 : Rule := ⟨.establish, "市、县级人民政府", "有住房城乡建设、城市管理执法、公安、自然资源、生态环境、交通运输等有关部门参与的联动执法机制"⟩
theorem rule_7f7b2673f39b_23 (e : Evidence) :
    review check_7f7b2673f39b_23 e = .missing ↔ gap check_7f7b2673f39b_23 e :=
  gap_iff check_7f7b2673f39b_23 e
example : tests check_7f7b2673f39b_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十三条（节选）　市、县级人民政府应当制定壮族天琴艺术人才培养激励政策，
制定文件
-/
def check_5f4d92354701_23 : Rule := ⟨.formulate, "市、县级人民政府", "壮族天琴艺术人才培养激励政策"⟩
theorem rule_5f4d92354701_23 (e : Evidence) :
    review check_5f4d92354701_23 e = .missing ↔ gap check_5f4d92354701_23 e :=
  gap_iff check_5f4d92354701_23 e
example : tests check_5f4d92354701_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第十条（节选）　市、县级人民政府应当制定有利于左江花山岩画文化景观保护可持续发展的产业政策。
制定文件
-/
def check_99fabc6ed951_10 : Rule := ⟨.formulate, "市、县级人民政府", "有利于左江花山岩画文化景观保护可持续发展的产业政策"⟩
theorem rule_99fabc6ed951_10 (e : Evidence) :
    review check_99fabc6ed951_10 e = .missing ↔ gap check_99fabc6ed951_10 e :=
  gap_iff check_99fabc6ed951_10 e
example : tests check_99fabc6ed951_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十五条（节选）　市、县级人民政府应当制定左江花山岩画文化景观保护突发事件应急预案，
制定文件
-/
def check_99fabc6ed951_25 : Rule := ⟨.formulate, "市、县级人民政府", "左江花山岩画文化景观保护突发事件应急预案"⟩
theorem rule_99fabc6ed951_25 (e : Evidence) :
    review check_99fabc6ed951_25 e = .missing ↔ gap check_99fabc6ed951_25 e :=
  gap_iff check_99fabc6ed951_25 e
example : tests check_99fabc6ed951_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十五条（节选）　市、县级人民政府文化旅游主管部门应当将旅游民宿宣传推介纳入年度旅游宣传计划，
纳入或列入事项
-/
def check_9d97705d184e_15 : Rule := ⟨.includeIn "年度旅游宣传计划", "市、县级人民政府文化旅游主管部门", "旅游民宿宣传推介"⟩
theorem rule_9d97705d184e_15 (e : Evidence) :
    review check_9d97705d184e_15 e = .missing ↔ gap check_9d97705d184e_15 e :=
  gap_iff check_9d97705d184e_15 e
example : tests check_9d97705d184e_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十六条（节选）　市、县级人民政府应当建立健全旅游民宿消费维权网络和咨询服务、调查、调解等工作机制，
建立与健全事项
-/
def check_9d97705d184e_16 : Rule := ⟨.both, "市、县级人民政府", "旅游民宿消费维权网络和咨询服务、调查、调解等工作机制"⟩
theorem rule_9d97705d184e_16 (e : Evidence) :
    review check_9d97705d184e_16 e = .missing ↔ gap check_9d97705d184e_16 e :=
  gap_iff check_9d97705d184e_16 e
example : tests check_9d97705d184e_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
