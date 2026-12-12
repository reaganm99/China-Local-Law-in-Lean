import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十二条（节选）　市、鲤城区人民政府应当按照中山路历史文化街区保护规划的要求，逐步改善道路、供水、排水、排污、电力、消防等基础设施条件，
依明示要求办理
-/
def check_b690f3e35f83_22 : Rule := ⟨"市、鲤城区人民政府", .instruction, "按照中山路历史文化街区保护规划的要求", "逐步改善道路、供水、排水、排污、电力、消防等基础设施条件"⟩
theorem rule_b690f3e35f83_22 (e : Evidence) :
    review check_b690f3e35f83_22 e = .missing ↔ gap check_b690f3e35f83_22 e :=
  gap_iff check_b690f3e35f83_22 e
example : tests check_b690f3e35f83_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十九条（节选）　泉州市、鲤城区、南安市人民政府应当根据历史文化名城保护规划，保护历史城区空间格局、自然地貌，
依明示要求办理
-/
def check_5233eeaf1b03_19 : Rule := ⟨"泉州市、鲤城区、南安市人民政府", .instruction, "根据历史文化名城保护规划", "保护历史城区空间格局、自然地貌"⟩
theorem rule_5233eeaf1b03_19 (e : Evidence) :
    review check_5233eeaf1b03_19 e = .missing ↔ gap check_5233eeaf1b03_19 e :=
  gap_iff check_5233eeaf1b03_19 e
example : tests check_5233eeaf1b03_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第三十一条（节选）　市、县（市、区）卫生健康、教育、民政、市场监督管理、住房和城乡建设、消防等部门应当按照职责分工，依法加强对孤独症儿童服务机构管理和监督，
依明示要求办理
-/
def check_1cb202aeb7f6_31 : Rule := ⟨"市、县（市、区）卫生健康、教育、民政、市场监督管理、住房和城乡建设、消防等部门", .instruction, "按照职责分工", "依法加强对孤独症儿童服务机构管理和监督"⟩
theorem rule_1cb202aeb7f6_31 (e : Evidence) :
    review check_1cb202aeb7f6_31 e = .missing ↔ gap check_1cb202aeb7f6_31 e :=
  gap_iff check_1cb202aeb7f6_31 e
example : tests check_1cb202aeb7f6_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当按照环境卫生专项规划，科学制定生活垃圾、大件垃圾、建筑垃圾、工业垃圾、医疗废物和其他有毒有害垃圾等各类垃圾管理办法，
依明示要求办理
-/
def check_b6387b71898a_34 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照环境卫生专项规划", "科学制定生活垃圾、大件垃圾、建筑垃圾、工业垃圾、医疗废物和其他有毒有害垃圾等各类垃圾管理办法"⟩
theorem rule_b6387b71898a_34 (e : Evidence) :
    review check_b6387b71898a_34 e = .missing ↔ gap check_b6387b71898a_34 e :=
  gap_iff check_b6387b71898a_34 e
example : tests check_b6387b71898a_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据流域产业发展规划和国家产业结构调整指导目录及重点生态功能区产业准入负面清单等产业政策，调整经济结构，
依明示要求办理
-/
def check_4a1070bdf27d_7 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据流域产业发展规划和国家产业结构调整指导目录及重点生态功能区产业准入负面清单等产业政策", "调整经济结构"⟩
theorem rule_4a1070bdf27d_7 (e : Evidence) :
    review check_4a1070bdf27d_7 e = .missing ↔ gap check_4a1070bdf27d_7 e :=
  gap_iff check_4a1070bdf27d_7 e
example : tests check_4a1070bdf27d_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十九条（节选）　县（市、区）人民政府对老旧居住小区、医院、学校、服务窗口单位等停车供需矛盾突出的区域，应当按照一点一策要求，制定停车解决方案。
依明示要求办理
-/
def check_e27151783690_19 : Rule := ⟨"县（市、区）人民政府对老旧居住小区、医院、学校、服务窗口单位等停车供需矛盾突出的区域，", .instruction, "按照一点一策要求", "制定停车解决方案"⟩
theorem rule_e27151783690_19 (e : Evidence) :
    review check_e27151783690_19 e = .missing ↔ gap check_e27151783690_19 e :=
  gap_iff check_e27151783690_19 e
example : tests check_e27151783690_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
