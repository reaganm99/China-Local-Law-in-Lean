import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十五条（节选）　市、洛龙区人民政府应当依照关林保护规划，完善周边道路交通、停车场所等旅游基础设施和公共服务设施。
依明示要求办理
-/
def check_d1fe0527a545_15 : Rule := ⟨"市、洛龙区人民政府", .instruction, "依照关林保护规划", "完善周边道路交通、停车场所等旅游基础设施和公共服务设施"⟩
theorem rule_d1fe0527a545_15 (e : Evidence) :
    review check_d1fe0527a545_15 e = .missing ↔ gap check_d1fe0527a545_15 e :=
  gap_iff check_d1fe0527a545_15 e
example : tests check_d1fe0527a545_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十六条（节选）　城市区的村庄和村民住宅建设，应当按照城市规划的要求，鼓励集中建设符合国家规定占地面积和建筑面积的村民住宅小区，
依明示要求办理
-/
def check_a3a759068a4b_46 : Rule := ⟨"城市区的村庄和村民住宅建设，", .instruction, "按照城市规划的要求", "鼓励集中建设符合国家规定占地面积和建筑面积的村民住宅小区"⟩
theorem rule_a3a759068a4b_46 (e : Evidence) :
    review check_a3a759068a4b_46 e = .missing ↔ gap check_a3a759068a4b_46 e :=
  gap_iff check_a3a759068a4b_46 e
example : tests check_a3a759068a4b_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第四条（节选）　城市公共交通是社会公益性事业，应当按照设施用地优先、资金安排优先、路权分配优先、财税扶持优先的原则，建设、完善城市公共交通体系。
依明示要求办理
-/
def check_f26ccb379476_4 : Rule := ⟨"城市公共交通是社会公益性事业，", .instruction, "按照设施用地优先、资金安排优先、路权分配优先、财税扶持优先的原则", "建设、完善城市公共交通体系"⟩
theorem rule_f26ccb379476_4 (e : Evidence) :
    review check_f26ccb379476_4 e = .missing ↔ gap check_f26ccb379476_4 e :=
  gap_iff check_f26ccb379476_4 e
example : tests check_f26ccb379476_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十三条（节选）　市、县（市）应当根据城市公交服务的公益性特点，建立职工工资增长与其产生的社会效益相联系的机制。
根据实际情况办理
-/
def check_f26ccb379476_23 : Rule := ⟨"市、县（市）", .circumstance, "根据城市公交服务的公益性特点", "建立职工工资增长与其产生的社会效益相联系的机制"⟩
theorem rule_f26ccb379476_23 (e : Evidence) :
    review check_f26ccb379476_23 e = .missing ↔ gap check_f26ccb379476_23 e :=
  gap_iff check_f26ccb379476_23 e
example : tests check_f26ccb379476_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十九条（节选）　市、县（市）人民政府应当按照国家、省、市优先发展城市公共交通方面的优惠政策，严格执行税费减免。
依明示要求办理
-/
def check_f26ccb379476_29 : Rule := ⟨"市、县（市）人民政府", .instruction, "按照国家、省、市优先发展城市公共交通方面的优惠政策", "严格执行税费减免"⟩
theorem rule_f26ccb379476_29 (e : Evidence) :
    review check_f26ccb379476_29 e = .missing ↔ gap check_f26ccb379476_29 e :=
  gap_iff check_f26ccb379476_29 e
example : tests check_f26ccb379476_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第四条（节选）　公安、市场监督管理、规划、城市管理、文化广电和旅游、卫生健康、水行政等有关部门和单位应当按照各自的职责，做好市容和环境卫生工作。
依明示要求办理
-/
def check_093afb1bf54f_4 : Rule := ⟨"公安、市场监督管理、规划、城市管理、文化广电和旅游、卫生健康、水行政等有关部门和单位", .instruction, "按照各自的职责", "做好市容和环境卫生工作"⟩
theorem rule_093afb1bf54f_4 (e : Evidence) :
    review check_093afb1bf54f_4 e = .missing ↔ gap check_093afb1bf54f_4 e :=
  gap_iff check_093afb1bf54f_4 e
example : tests check_093afb1bf54f_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十一条（节选）　大型户外广告（含大型招牌广告）设置应当按照有关法律、法规规定，报经市、县、区市容环境卫生行政主管部门同意，
依明示要求办理
-/
def check_093afb1bf54f_21 : Rule := ⟨"大型户外广告（含大型招牌广告）设置", .instruction, "按照有关法律、法规规定", "报经市、县、区市容环境卫生行政主管部门同意"⟩
theorem rule_093afb1bf54f_21 (e : Evidence) :
    review check_093afb1bf54f_21 e = .missing ↔ gap check_093afb1bf54f_21 e :=
  gap_iff check_093afb1bf54f_21 e
example : tests check_093afb1bf54f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第六条（节选）　修建性详细规划应当根据控制性详细规划，明确绿地布局，
依明示要求办理
-/
def check_5c446d6390f4_6 : Rule := ⟨"修建性详细规划", .instruction, "根据控制性详细规划", "明确绿地布局"⟩
theorem rule_5c446d6390f4_6 (e : Evidence) :
    review check_5c446d6390f4_6 e = .missing ↔ gap check_5c446d6390f4_6 e :=
  gap_iff check_5c446d6390f4_6 e
example : tests check_5c446d6390f4_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十一条（节选）　城市绿线范围内的公园绿地、防护绿地、生产绿地、附属绿地、风景林地等，应当按照《城市用地分类与规划建设用地标准》《公园设计规范》等标准，进行绿地建设。
依明示要求办理
-/
def check_5c446d6390f4_11 : Rule := ⟨"城市绿线范围内的公园绿地、防护绿地、生产绿地、附属绿地、风景林地等，", .instruction, "按照《城市用地分类与规划建设用地标准》《公园设计规范》等标准", "进行绿地建设"⟩
theorem rule_5c446d6390f4_11 (e : Evidence) :
    review check_5c446d6390f4_11 e = .missing ↔ gap check_5c446d6390f4_11 e :=
  gap_iff check_5c446d6390f4_11 e
example : tests check_5c446d6390f4_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十六条（节选）　市、县、区人民政府应当根据省煤炭消费总量控制规划和削减目标，制定本级的区域煤炭消费总量控制方案并组织实施。
根据实际情况办理
-/
def check_93b9ec6be6c3_16 : Rule := ⟨"市、县、区人民政府", .circumstance, "根据省煤炭消费总量控制规划和削减目标", "制定本级的区域煤炭消费总量控制方案并组织实施"⟩
theorem rule_93b9ec6be6c3_16 (e : Evidence) :
    review check_93b9ec6be6c3_16 e = .missing ↔ gap check_93b9ec6be6c3_16 e :=
  gap_iff check_93b9ec6be6c3_16 e
example : tests check_93b9ec6be6c3_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十三条（节选）　城市道路照明设施养护管理单位，应当按照行业技术标准的规定，加强对道路照明设施的维护管理，
依明示要求办理
-/
def check_9ed1898c7425_13 : Rule := ⟨"城市道路照明设施养护管理单位，", .instruction, "按照行业技术标准的规定", "加强对道路照明设施的维护管理"⟩
theorem rule_9ed1898c7425_13 (e : Evidence) :
    review check_9ed1898c7425_13 e = .missing ↔ gap check_9ed1898c7425_13 e :=
  gap_iff check_9ed1898c7425_13 e
example : tests check_9ed1898c7425_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十四条（节选）　城市道路绿化设施维护管理单位，应当按照城市道路绿化景观设计和绿化行业技术规范的规定，进行绿化种植和养护，
依明示要求办理
-/
def check_9ed1898c7425_14 : Rule := ⟨"城市道路绿化设施维护管理单位，", .instruction, "按照城市道路绿化景观设计和绿化行业技术规范的规定", "进行绿化种植和养护"⟩
theorem rule_9ed1898c7425_14 (e : Evidence) :
    review check_9ed1898c7425_14 e = .missing ↔ gap check_9ed1898c7425_14 e :=
  gap_iff check_9ed1898c7425_14 e
example : tests check_9ed1898c7425_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第三条（节选）　开发、利用、节约、保护和管理水资源，应当按照节水优先、空间均衡、系统治理、两手发力的原则，坚持以水定城、以水定地、以水定人、以水定产，
依明示要求办理
-/
def check_a9d4d3f23301_3 : Rule := ⟨"开发、利用、节约、保护和管理水资源，", .instruction, "按照节水优先、空间均衡、系统治理、两手发力的原则", "坚持以水定城、以水定地、以水定人、以水定产"⟩
theorem rule_a9d4d3f23301_3 (e : Evidence) :
    review check_a9d4d3f23301_3 e = .missing ↔ gap check_a9d4d3f23301_3 e :=
  gap_iff check_a9d4d3f23301_3 e
example : tests check_a9d4d3f23301_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十条（节选）　市、县（区）人民政府应当按照水土保持规划，采取封育保护、自然恢复、人工修复等措施保护植被，
依明示要求办理
-/
def check_a9d4d3f23301_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照水土保持规划", "采取封育保护、自然恢复、人工修复等措施保护植被"⟩
theorem rule_a9d4d3f23301_10 (e : Evidence) :
    review check_a9d4d3f23301_10 e = .missing ↔ gap check_a9d4d3f23301_10 e :=
  gap_iff check_a9d4d3f23301_10 e
example : tests check_a9d4d3f23301_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十八条（节选）　工会、共青团、妇联应当结合工作特点，加强对职工、青少年、妇女等群体的环境保护教育，
结合特定情况办理
-/
def check_bc61a6a7e48a_18 : Rule := ⟨"工会、共青团、妇联", .consider, "结合工作特点", "加强对职工、青少年、妇女等群体的环境保护教育"⟩
theorem rule_bc61a6a7e48a_18 (e : Evidence) :
    review check_bc61a6a7e48a_18 e = .missing ↔ gap check_bc61a6a7e48a_18 e :=
  gap_iff check_bc61a6a7e48a_18 e
example : tests check_bc61a6a7e48a_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十条（节选）　高等院校应当根据经济和社会发展需要，优化学科和专业结构，
根据实际情况办理
-/
def check_9bd25fc7e989_20 : Rule := ⟨"高等院校", .circumstance, "根据经济和社会发展需要", "优化学科和专业结构"⟩
theorem rule_9bd25fc7e989_20 (e : Evidence) :
    review check_9bd25fc7e989_20 e = .missing ↔ gap check_9bd25fc7e989_20 e :=
  gap_iff check_9bd25fc7e989_20 e
example : tests check_9bd25fc7e989_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十六条（节选）　嵩县、栾川县人民政府应当根据保护陆浑水库饮用水水源的实际需要，采取退耕还林还草、封山育林、建造湿地等措施，
根据实际情况办理
-/
def check_3cf0aa85e823_16 : Rule := ⟨"嵩县、栾川县人民政府", .circumstance, "根据保护陆浑水库饮用水水源的实际需要", "采取退耕还林还草、封山育林、建造湿地等措施"⟩
theorem rule_3cf0aa85e823_16 (e : Evidence) :
    review check_3cf0aa85e823_16 e = .missing ↔ gap check_3cf0aa85e823_16 e :=
  gap_iff check_3cf0aa85e823_16 e
example : tests check_3cf0aa85e823_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
