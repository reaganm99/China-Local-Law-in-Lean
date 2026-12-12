import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十五条（节选）　从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当按照国家有关环境卫生的规定，配套建设生活垃圾收集设施。
依明示要求办理
-/
def check_91534527b6ac_25 : Rule := ⟨"从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照国家有关环境卫生的规定", "配套建设生活垃圾收集设施"⟩
theorem rule_91534527b6ac_25 (e : Evidence) :
    review check_91534527b6ac_25 e = .missing ↔ gap check_91534527b6ac_25 e :=
  gap_iff check_91534527b6ac_25 e
example : tests check_91534527b6ac_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十二条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_23b6aaa64ac6_32 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_23b6aaa64ac6_32 (e : Evidence) :
    review check_23b6aaa64ac6_32 e = .missing ↔ gap check_23b6aaa64ac6_32 e :=
  gap_iff check_23b6aaa64ac6_32 e
example : tests check_23b6aaa64ac6_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十八条（节选）　养殖专业户、散养户应当根据养殖规模和污染防治要求，建设相应的防雨、防渗、防漏、防外溢的粪污收集贮存等污染防治配套设施。
依明示要求办理
-/
def check_52fbd9d273eb_18 : Rule := ⟨"养殖专业户、散养户", .instruction, "根据养殖规模和污染防治要求", "建设相应的防雨、防渗、防漏、防外溢的粪污收集贮存等污染防治配套设施"⟩
theorem rule_52fbd9d273eb_18 (e : Evidence) :
    review check_52fbd9d273eb_18 e = .missing ↔ gap check_52fbd9d273eb_18 e :=
  gap_iff check_52fbd9d273eb_18 e
example : tests check_52fbd9d273eb_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
