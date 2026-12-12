import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当按照饮用水水源地安全保障区、水质影响控制区、水源涵养生态建设区管理要求，采取植被恢复、坡面防护、防洪排导、建设坡耕地生物拦截带、坡耕地径流集蓄与再利用工程等措施，
依明示要求办理
-/
def check_2fa121d39c19_23 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照饮用水水源地安全保障区、水质影响控制区、水源涵养生态建设区管理要求", "采取植被恢复、坡面防护、防洪排导、建设坡耕地生物拦截带、坡耕地径流集蓄与再利用工程等措施"⟩
theorem rule_2fa121d39c19_23 (e : Evidence) :
    review check_2fa121d39c19_23 e = .missing ↔ gap check_2fa121d39c19_23 e :=
  gap_iff check_2fa121d39c19_23 e
example : tests check_2fa121d39c19_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四十五条（节选）　燃气安全事故发生后，各相关部门、燃气经营者、使用燃气的企业和单位应当按照各自职责，做好燃气突发事件的处置等工作，
依明示要求办理
-/
def check_0a8b83b4af27_45 : Rule := ⟨"燃气安全事故发生后，各相关部门、燃气经营者、使用燃气的企业和单位", .instruction, "按照各自职责", "做好燃气突发事件的处置等工作"⟩
theorem rule_0a8b83b4af27_45 (e : Evidence) :
    review check_0a8b83b4af27_45 e = .missing ↔ gap check_0a8b83b4af27_45 e :=
  gap_iff check_0a8b83b4af27_45 e
example : tests check_0a8b83b4af27_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十九条（节选）　新建、改建、扩建水电项目应当按照生态环境保护规划、河流水能资源开发规划、水资源论证和生态环境影响评价的要求，实行生态流量泄放设施与主体工程同时设计、同时施工、同时投产使用。
依明示要求办理
-/
def check_c55f873407d4_29 : Rule := ⟨"新建、改建、扩建水电项目", .instruction, "按照生态环境保护规划、河流水能资源开发规划、水资源论证和生态环境影响评价的要求", "实行生态流量泄放设施与主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_c55f873407d4_29 (e : Evidence) :
    review check_c55f873407d4_29 e = .missing ↔ gap check_c55f873407d4_29 e :=
  gap_iff check_c55f873407d4_29 e
example : tests check_c55f873407d4_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十三条（节选）　县（市、区）人民政府、乡镇人民政府（街道办事处）应当按照美丽乡村建设国家标准等规定，推进村庄规划、生态环境、基础设施、公共服务、乡风文明等建设，
依明示要求办理
-/
def check_c55f873407d4_33 : Rule := ⟨"县（市、区）人民政府、乡镇人民政府（街道办事处）", .instruction, "按照美丽乡村建设国家标准等规定", "推进村庄规划、生态环境、基础设施、公共服务、乡风文明等建设"⟩
theorem rule_c55f873407d4_33 (e : Evidence) :
    review check_c55f873407d4_33 e = .missing ↔ gap check_c55f873407d4_33 e :=
  gap_iff check_c55f873407d4_33 e
example : tests check_c55f873407d4_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
