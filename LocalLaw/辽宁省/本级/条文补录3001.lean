import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_645dd113abd4_17 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_645dd113abd4_17 (e : Evidence) :
    review check_645dd113abd4_17 e = .unmet ↔ deficient check_645dd113abd4_17 e :=
  gap_iff check_645dd113abd4_17 e
example : tests check_645dd113abd4_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十五条（节选）　省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_98337048664b_55 : Rule := ⟨"省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_98337048664b_55 (e : Evidence) :
    review check_98337048664b_55 e = .unmet ↔ deficient check_98337048664b_55 e :=
  gap_iff check_98337048664b_55 e
example : tests check_98337048664b_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十三条（节选）　提出立法建议项目，应当同时提供法规草案草稿和立法的必要性、可行性报告。
文书及材料核对
-/
def check_98337048664b_73 : Rule := ⟨"提出立法建议项目，", .submit, some "同时", "提供", "法规草案草稿和立法的必要性、可行性报告", []⟩
theorem rule_98337048664b_73 (e : Evidence) :
    review check_98337048664b_73 e = .unmet ↔ deficient check_98337048664b_73 e :=
  gap_iff check_98337048664b_73 e
example : tests check_98337048664b_73 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十五条（节选）　问题查清后，提请机关应当提出书面报告，
文书及材料核对
-/
def check_8b1f4985a375_15 : Rule := ⟨"问题查清后，提请机关", .submit, none, "提出", "书面报告", []⟩
theorem rule_8b1f4985a375_15 (e : Evidence) :
    review check_8b1f4985a375_15 e = .unmet ↔ deficient check_8b1f4985a375_15 e :=
  gap_iff check_8b1f4985a375_15 e
example : tests check_8b1f4985a375_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十条（节选）　罢免案应当写明罢免的理由。
明示记载内容核对
-/
def check_fce6857bffaa_30 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_fce6857bffaa_30 (e : Evidence) :
    review check_fce6857bffaa_30 e = .unmet ↔ deficient check_fce6857bffaa_30 e :=
  gap_iff check_fce6857bffaa_30 e
example : tests check_fce6857bffaa_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_fce6857bffaa_38 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_fce6857bffaa_38 (e : Evidence) :
    review check_fce6857bffaa_38 e = .unmet ↔ deficient check_fce6857bffaa_38 e :=
  gap_iff check_fce6857bffaa_38 e
example : tests check_fce6857bffaa_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十一条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_43e1d2b81e64_51 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_43e1d2b81e64_51 (e : Evidence) :
    review check_43e1d2b81e64_51 e = .unmet ↔ deficient check_43e1d2b81e64_51 e :=
  gap_iff check_43e1d2b81e64_51 e
example : tests check_43e1d2b81e64_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_43e1d2b81e64_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_43e1d2b81e64_55 (e : Evidence) :
    review check_43e1d2b81e64_55 e = .unmet ↔ deficient check_43e1d2b81e64_55 e :=
  gap_iff check_43e1d2b81e64_55 e
example : tests check_43e1d2b81e64_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第十四条（节选）　对中小企业以资产抵押办理银行贷款，登记部门应当公示收费标准、办事程序和时限，
公示材料内容核对
-/
def check_4a38d5e67beb_14 : Rule := ⟨"对中小企业以资产抵押办理银行贷款，登记部门", .publish, none, "公示", "收费标准、办事程序和时限", []⟩
theorem rule_4a38d5e67beb_14 (e : Evidence) :
    review check_4a38d5e67beb_14 e = .unmet ↔ deficient check_4a38d5e67beb_14 e :=
  gap_iff check_4a38d5e67beb_14 e
example : tests check_4a38d5e67beb_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十条（节选）　农村集体经济组织对直接经营的集体资产，必须明确经营责任，
明确事项核对
-/
def check_5695f3c00412_10 : Rule := ⟨"农村集体经济组织对直接经营的集体资产，", .specify, none, "明确", "经营责任", []⟩
theorem rule_5695f3c00412_10 (e : Evidence) :
    review check_5695f3c00412_10 e = .unmet ↔ deficient check_5695f3c00412_10 e :=
  gap_iff check_5695f3c00412_10 e
example : tests check_5695f3c00412_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十九条（节选）　征地主管部门根据发包方和承包方的申请组织听证的，在报批拟征地项目的补偿标准和安置方案时，应当附具听证笔录。
附件内容核对
-/
def check_06a8b8388e5b_19 : Rule := ⟨"征地主管部门根据发包方和承包方的申请组织听证的，在报批拟征地项目的补偿标准和安置方案时，", .attach, none, "附具", "听证笔录", []⟩
theorem rule_06a8b8388e5b_19 (e : Evidence) :
    review check_06a8b8388e5b_19 e = .unmet ↔ deficient check_06a8b8388e5b_19 e :=
  gap_iff check_06a8b8388e5b_19 e
example : tests check_06a8b8388e5b_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十六条（节选）　执法检查方案应当包括执法检查的目的和要求、重点内容、时间、地点以及执法检查组的组成等事项。
明确事项核对
-/
def check_2f9819b82902_36 : Rule := ⟨"执法检查方案", .specify, none, "包括", "执法检查的目的和要求、重点内容、时间、地点以及执法检查组的组成等事项", []⟩
theorem rule_2f9819b82902_36 (e : Evidence) :
    review check_2f9819b82902_36 e = .unmet ↔ deficient check_2f9819b82902_36 e :=
  gap_iff check_2f9819b82902_36 e
example : tests check_2f9819b82902_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十五条（节选）　质询案应当写明质询对象、质询的问题和内容，
明示记载内容核对
-/
def check_2f9819b82902_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_2f9819b82902_55 (e : Evidence) :
    review check_2f9819b82902_55 e = .unmet ↔ deficient check_2f9819b82902_55 e :=
  gap_iff check_2f9819b82902_55 e
example : tests check_2f9819b82902_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十四条（节选）　涉及农用地转为建设用地和征收农民集体所有土地的，市、县（区）人民政府应当提出申请，
文书及材料核对
-/
def check_95eea9813571_14 : Rule := ⟨"涉及农用地转为建设用地和征收农民集体所有土地的，市、县（区）人民政府", .submit, none, "提出", "申请", []⟩
theorem rule_95eea9813571_14 (e : Evidence) :
    review check_95eea9813571_14 e = .unmet ↔ deficient check_95eea9813571_14 e :=
  gap_iff check_95eea9813571_14 e
example : tests check_95eea9813571_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三十四条（节选）　汽车租赁双方应当签订书面合同。
签署事项核对
-/
def check_88b55be550a7_34 : Rule := ⟨"汽车租赁双方", .sign, none, "签订", "书面合同", []⟩
theorem rule_88b55be550a7_34 (e : Evidence) :
    review check_88b55be550a7_34 e = .unmet ↔ deficient check_88b55be550a7_34 e :=
  gap_iff check_88b55be550a7_34 e
example : tests check_88b55be550a7_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十五条（节选）　执行罚款和没收非法所得，应当出具财政部门统一印制的罚没票据。
文书及材料核对
-/
def check_e4c371b8f299_45 : Rule := ⟨"执行罚款和没收非法所得，", .submit, none, "出具", "财政部门统一印制的罚没票据", []⟩
theorem rule_e4c371b8f299_45 (e : Evidence) :
    review check_e4c371b8f299_45 e = .unmet ↔ deficient check_e4c371b8f299_45 e :=
  gap_iff check_e4c371b8f299_45 e
example : tests check_e4c371b8f299_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十三条（节选）　通过加盟等形式从事商业特许经营的经营者，应当标明特许人和被特许人的真实名称和标记。
明示记载内容核对
-/
def check_7a9adcfda7c8_13 : Rule := ⟨"通过加盟等形式从事商业特许经营的经营者，", .record, none, "标明", "特许人和被特许人的真实名称和标记", []⟩
theorem rule_7a9adcfda7c8_13 (e : Evidence) :
    review check_7a9adcfda7c8_13 e = .unmet ↔ deficient check_7a9adcfda7c8_13 e :=
  gap_iff check_7a9adcfda7c8_13 e
example : tests check_7a9adcfda7c8_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十四条（节选）　制定、更新失信惩戒措施补充清单时，应当明确惩戒实施对象、实施方式、实施主体等内容，
明确事项核对
-/
def check_3605e77d032a_24 : Rule := ⟨"制定、更新失信惩戒措施补充清单时，", .specify, none, "明确", "惩戒实施对象、实施方式、实施主体等内容", []⟩
theorem rule_3605e77d032a_24 (e : Evidence) :
    review check_3605e77d032a_24 e = .unmet ↔ deficient check_3605e77d032a_24 e :=
  gap_iff check_3605e77d032a_24 e
example : tests check_3605e77d032a_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第九条（节选）　建立劳动关系，应当订立书面劳动合同。
签署事项核对
-/
def check_8c9a21e0286c_9 : Rule := ⟨"建立劳动关系，", .sign, none, "订立", "书面劳动合同", []⟩
theorem rule_8c9a21e0286c_9 (e : Evidence) :
    review check_8c9a21e0286c_9 e = .unmet ↔ deficient check_8c9a21e0286c_9 e :=
  gap_iff check_8c9a21e0286c_9 e
example : tests check_8c9a21e0286c_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第二十六条（节选）　采用加盟方式建立经营网络的快递企业，加盟双方应当以书面形式订立合法的加盟协议。
签署事项核对
-/
def check_d654b16c1caf_26 : Rule := ⟨"采用加盟方式建立经营网络的快递企业，加盟双方", .sign, some "以书面形式", "订立", "合法的加盟协议", []⟩
theorem rule_d654b16c1caf_26 (e : Evidence) :
    review check_d654b16c1caf_26 e = .unmet ↔ deficient check_d654b16c1caf_26 e :=
  gap_iff check_d654b16c1caf_26 e
example : tests check_d654b16c1caf_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十五条（节选）　预算调整方案应当说明预算调整的理由、项目和数额。
说明与告知内容核对
-/
def check_1310e570443d_25 : Rule := ⟨"预算调整方案", .explain, none, "说明", "预算调整的理由、项目和数额", []⟩
theorem rule_1310e570443d_25 (e : Evidence) :
    review check_1310e570443d_25 e = .unmet ↔ deficient check_1310e570443d_25 e :=
  gap_iff check_1310e570443d_25 e
example : tests check_1310e570443d_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
