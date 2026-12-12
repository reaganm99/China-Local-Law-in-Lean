import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第八条（节选）　市、县（区）人民政府和镇人民政府、街道办事处应当依据乡村人居环境改善工作方案和村庄规划，加强乡村人居环境改善有关的基础设施、公共服务设施建设。
依明示要求办理
-/
def check_cea68238e033_8 : Rule := ⟨"市、县（区）人民政府和镇人民政府、街道办事处", .instruction, "依据乡村人居环境改善工作方案和村庄规划", "加强乡村人居环境改善有关的基础设施、公共服务设施建设"⟩
theorem rule_cea68238e033_8 (e : Evidence) :
    review check_cea68238e033_8 e = .missing ↔ gap check_cea68238e033_8 e :=
  gap_iff check_cea68238e033_8 e
example : tests check_cea68238e033_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第三十条（节选）　畜禽养殖场、养殖小区应当根据养殖规模和污染防治需要，配备与设计生产能力、粪污处理利用方式相匹配的畜禽粪污处理设施设备，
根据实际情况办理
-/
def check_cea68238e033_30 : Rule := ⟨"畜禽养殖场、养殖小区", .circumstance, "根据养殖规模和污染防治需要", "配备与设计生产能力、粪污处理利用方式相匹配的畜禽粪污处理设施设备"⟩
theorem rule_cea68238e033_30 (e : Evidence) :
    review check_cea68238e033_30 e = .missing ↔ gap check_cea68238e033_30 e :=
  gap_iff check_cea68238e033_30 e
example : tests check_cea68238e033_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第二十六条（节选）　市、县（区）人民政府应当按照配建停车场为主、使用社会停车场为辅、增加道路临时停车泊位为补充的原则，加强机动车停车场所建设，
依明示要求办理
-/
def check_3abed9de5f4e_26 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照配建停车场为主、使用社会停车场为辅、增加道路临时停车泊位为补充的原则", "加强机动车停车场所建设"⟩
theorem rule_3abed9de5f4e_26 (e : Evidence) :
    review check_3abed9de5f4e_26 e = .missing ↔ gap check_3abed9de5f4e_26 e :=
  gap_iff check_3abed9de5f4e_26 e
example : tests check_3abed9de5f4e_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第八条（节选）　市、县城市管理部门应当根据环境卫生专项规划，组织构建餐厨垃圾收集运输体系，
依明示要求办理
-/
def check_98ee892d7c26_8 : Rule := ⟨"市、县城市管理部门", .instruction, "根据环境卫生专项规划", "组织构建餐厨垃圾收集运输体系"⟩
theorem rule_98ee892d7c26_8 (e : Evidence) :
    review check_98ee892d7c26_8 e = .missing ↔ gap check_98ee892d7c26_8 e :=
  gap_iff check_98ee892d7c26_8 e
example : tests check_98ee892d7c26_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
