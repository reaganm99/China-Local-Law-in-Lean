import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第十九条（节选）　农业农村、中医药、工业和信息化、市场监督管理、林业等部门应当按照各自职责，支持道地中药材品种选育，
依明示要求办理
-/
def check_43a6e3d02a74_19 : Rule := ⟨"农业农村、中医药、工业和信息化、市场监督管理、林业等部门", .instruction, "按照各自职责", "支持道地中药材品种选育"⟩
theorem rule_43a6e3d02a74_19 (e : Evidence) :
    review check_43a6e3d02a74_19 e = .missing ↔ gap check_43a6e3d02a74_19 e :=
  gap_iff check_43a6e3d02a74_19 e
example : tests check_43a6e3d02a74_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十三条（节选）　村民委员会、村民小组应当根据国家和省会计制度的规定，设置会计科目，
依明示要求办理
-/
def check_ca8aee5d1914_13 : Rule := ⟨"村民委员会、村民小组", .instruction, "根据国家和省会计制度的规定", "设置会计科目"⟩
theorem rule_ca8aee5d1914_13 (e : Evidence) :
    review check_ca8aee5d1914_13 e = .missing ↔ gap check_ca8aee5d1914_13 e :=
  gap_iff check_ca8aee5d1914_13 e
example : tests check_ca8aee5d1914_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第七条（节选）　市和县（市）、上街区卫生行政部门应当根据本地国民经济和社会发展规划、国土空间总体规划和卫生事业发展规划，组织编制医疗卫生设施布局专项规划。
依明示要求办理
-/
def check_2313719bf8cc_7 : Rule := ⟨"市和县（市）、上街区卫生行政部门", .instruction, "根据本地国民经济和社会发展规划、国土空间总体规划和卫生事业发展规划", "组织编制医疗卫生设施布局专项规划"⟩
theorem rule_2313719bf8cc_7 (e : Evidence) :
    review check_2313719bf8cc_7 e = .missing ↔ gap check_2313719bf8cc_7 e :=
  gap_iff check_2313719bf8cc_7 e
example : tests check_2313719bf8cc_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十七条（节选）　城市公共供水企业和自建设施供水单位对其管理的供水设施，应当按照国家规定，定期进行检测维修，
依明示要求办理
-/
def check_9ce0e58db64b_17 : Rule := ⟨"城市公共供水企业和自建设施供水单位对其管理的供水设施，", .instruction, "按照国家规定", "定期进行检测维修"⟩
theorem rule_9ce0e58db64b_17 (e : Evidence) :
    review check_9ce0e58db64b_17 e = .missing ↔ gap check_9ce0e58db64b_17 e :=
  gap_iff check_9ce0e58db64b_17 e
example : tests check_9ce0e58db64b_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第五十五条（节选）　市、县（市）、上街区市容和环境卫生行政主管部门应当根据国家城市容貌标准，制定本地区城市容貌标准，
依明示要求办理
-/
def check_6c397e3ba8c3_55 : Rule := ⟨"市、县（市）、上街区市容和环境卫生行政主管部门", .instruction, "根据国家城市容貌标准", "制定本地区城市容貌标准"⟩
theorem rule_6c397e3ba8c3_55 (e : Evidence) :
    review check_6c397e3ba8c3_55 e = .missing ↔ gap check_6c397e3ba8c3_55 e :=
  gap_iff check_6c397e3ba8c3_55 e
example : tests check_6c397e3ba8c3_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三条（节选）　房地产开发经营应当按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设，
依明示要求办理
-/
def check_5ff23682b654_3 : Rule := ⟨"房地产开发经营", .instruction, "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_5ff23682b654_3 (e : Evidence) :
    review check_5ff23682b654_3 e = .missing ↔ gap check_5ff23682b654_3 e :=
  gap_iff check_5ff23682b654_3 e
example : tests check_5ff23682b654_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十八条（节选）　加油（气）站、储油（气）库和油（气）罐车等产生挥发性油气的场所、设施应当按照规定，安装油气回收装置并保持其正常使用，
依明示要求办理
-/
def check_9879d3c21ec6_48 : Rule := ⟨"加油（气）站、储油（气）库和油（气）罐车等产生挥发性油气的场所、设施", .instruction, "按照规定", "安装油气回收装置并保持其正常使用"⟩
theorem rule_9879d3c21ec6_48 (e : Evidence) :
    review check_9879d3c21ec6_48 e = .missing ↔ gap check_9879d3c21ec6_48 e :=
  gap_iff check_9879d3c21ec6_48 e
example : tests check_9879d3c21ec6_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十八条（节选）　工会应当根据经费独立原则，建立经费预算、决算和经费审查监督制度。
依明示要求办理
-/
def check_f4fa7755f77a_38 : Rule := ⟨"工会", .instruction, "根据经费独立原则", "建立经费预算、决算和经费审查监督制度"⟩
theorem rule_f4fa7755f77a_38 (e : Evidence) :
    review check_f4fa7755f77a_38 e = .missing ↔ gap check_f4fa7755f77a_38 e :=
  gap_iff check_f4fa7755f77a_38 e
example : tests check_f4fa7755f77a_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体、社会组织应当结合自身实际，积极支持、参与文明行为促进工作。
结合特定情况办理
-/
def check_e743afd45c70_8 : Rule := ⟨"国家机关、企业事业单位、人民团体、社会组织", .consider, "结合自身实际", "积极支持、参与文明行为促进工作"⟩
theorem rule_e743afd45c70_8 (e : Evidence) :
    review check_e743afd45c70_8 e = .missing ↔ gap check_e743afd45c70_8 e :=
  gap_iff check_e743afd45c70_8 e
example : tests check_e743afd45c70_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十二条（节选）　市、县（市）人民政府应当依据气象灾害综合风险普查结果以及气象灾害风险评估意见，统筹考虑极端天气灾害发生的风险性和防御工作的可行性，
根据实际情况办理
-/
def check_9eb365395497_12 : Rule := ⟨"市、县（市）人民政府", .circumstance, "依据气象灾害综合风险普查结果以及气象灾害风险评估意见", "统筹考虑极端天气灾害发生的风险性和防御工作的可行性"⟩
theorem rule_9eb365395497_12 (e : Evidence) :
    review check_9eb365395497_12 e = .missing ↔ gap check_9eb365395497_12 e :=
  gap_iff check_9eb365395497_12 e
example : tests check_9eb365395497_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十四条（节选）　市、县（市、区）湿地保护管理部门应当按照湿地保护规划，组织新建、恢复湿地。
依明示要求办理
-/
def check_2f7b9219ebfa_14 : Rule := ⟨"市、县（市、区）湿地保护管理部门", .instruction, "按照湿地保护规划", "组织新建、恢复湿地"⟩
theorem rule_2f7b9219ebfa_14 (e : Evidence) :
    review check_2f7b9219ebfa_14 e = .missing ↔ gap check_2f7b9219ebfa_14 e :=
  gap_iff check_2f7b9219ebfa_14 e
example : tests check_2f7b9219ebfa_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十七条（节选）　经批准占用湿地的，建设单位应当按照湿地保护规划及相关标准、规范，制定湿地保护方案，
依明示要求办理
-/
def check_2f7b9219ebfa_37 : Rule := ⟨"经批准占用湿地的，建设单位", .instruction, "按照湿地保护规划及相关标准、规范", "制定湿地保护方案"⟩
theorem rule_2f7b9219ebfa_37 (e : Evidence) :
    review check_2f7b9219ebfa_37 e = .missing ↔ gap check_2f7b9219ebfa_37 e :=
  gap_iff check_2f7b9219ebfa_37 e
example : tests check_2f7b9219ebfa_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当根据本行政区域内的水源状况，合理调整农业生产布局、农作物种植结构和林、牧、渔业用水结构，
根据实际情况办理
-/
def check_93431f97273a_33 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域内的水源状况", "合理调整农业生产布局、农作物种植结构和林、牧、渔业用水结构"⟩
theorem rule_93431f97273a_33 (e : Evidence) :
    review check_93431f97273a_33 e = .missing ↔ gap check_93431f97273a_33 e :=
  gap_iff check_93431f97273a_33 e
example : tests check_93431f97273a_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十三条（节选）　贾鲁河保护管理区域内应当按照公园、绿地有关规范与标准，设置公共文化、体育健身、直饮水供应点、座椅、照明、分类垃圾箱、公共卫生间等便民服务设施；
依明示要求办理
-/
def check_630ed554cab9_23 : Rule := ⟨"贾鲁河保护管理区域内", .instruction, "按照公园、绿地有关规范与标准", "设置公共文化、体育健身、直饮水供应点、座椅、照明、分类垃圾箱、公共卫生间等便民服务设施"⟩
theorem rule_630ed554cab9_23 (e : Evidence) :
    review check_630ed554cab9_23 e = .missing ↔ gap check_630ed554cab9_23 e :=
  gap_iff check_630ed554cab9_23 e
example : tests check_630ed554cab9_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十八条（节选）　市、贾鲁河流域县级人民政府农业农村部门和其他有关部门应当根据流域内农业生产需要，加大科技投入，
根据实际情况办理
-/
def check_630ed554cab9_38 : Rule := ⟨"市、贾鲁河流域县级人民政府农业农村部门和其他有关部门", .circumstance, "根据流域内农业生产需要", "加大科技投入"⟩
theorem rule_630ed554cab9_38 (e : Evidence) :
    review check_630ed554cab9_38 e = .missing ↔ gap check_630ed554cab9_38 e :=
  gap_iff check_630ed554cab9_38 e
example : tests check_630ed554cab9_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十五条（节选）　市、县（市）、区人民政府及其财政部门应当按照事权与支出责任相适应的要求，统筹整合网格化服务管理工作经费，
依明示要求办理
-/
def check_a143e5bd4fff_35 : Rule := ⟨"市、县（市）、区人民政府及其财政部门", .instruction, "按照事权与支出责任相适应的要求", "统筹整合网格化服务管理工作经费"⟩
theorem rule_a143e5bd4fff_35 (e : Evidence) :
    review check_a143e5bd4fff_35 e = .missing ↔ gap check_a143e5bd4fff_35 e :=
  gap_iff check_a143e5bd4fff_35 e
example : tests check_a143e5bd4fff_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
