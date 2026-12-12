import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十二条（节选）　再生水利用项目应当按照城镇再生水利用专项规划、国土空间规划，建设再生水管道及其附属设施。
依明示要求办理
-/
def check_fb37517ae2c8_12 : Rule := ⟨"再生水利用项目", .instruction, "按照城镇再生水利用专项规划、国土空间规划", "建设再生水管道及其附属设施"⟩
theorem rule_fb37517ae2c8_12 (e : Evidence) :
    review check_fb37517ae2c8_12 e = .missing ↔ gap check_fb37517ae2c8_12 e :=
  gap_iff check_fb37517ae2c8_12 e
example : tests check_fb37517ae2c8_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十六条（节选）　白银市人民政府、景泰县人民政府应当按照永泰城址文物保护规划，完善公共交通服务设施，
依明示要求办理
-/
def check_375f46d7720c_16 : Rule := ⟨"白银市人民政府、景泰县人民政府", .instruction, "按照永泰城址文物保护规划", "完善公共交通服务设施"⟩
theorem rule_375f46d7720c_16 (e : Evidence) :
    review check_375f46d7720c_16 e = .missing ↔ gap check_375f46d7720c_16 e :=
  gap_iff check_375f46d7720c_16 e
example : tests check_375f46d7720c_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十三条（节选）　景泰县人民政府文物、住房和城乡建设、生态环境、农业农村等部门，应当根据相关法律法规和城址保护实际，建立健全环境卫生管理制度，
根据实际情况办理
-/
def check_375f46d7720c_23 : Rule := ⟨"景泰县人民政府文物、住房和城乡建设、生态环境、农业农村等部门，", .circumstance, "根据相关法律法规和城址保护实际", "建立健全环境卫生管理制度"⟩
theorem rule_375f46d7720c_23 (e : Evidence) :
    review check_375f46d7720c_23 e = .missing ↔ gap check_375f46d7720c_23 e :=
  gap_iff check_375f46d7720c_23 e
example : tests check_375f46d7720c_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家和省有关规定，组织开展各级各类卫生创建活动，
依明示要求办理
-/
def check_e01d2490cd33_13 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省有关规定", "组织开展各级各类卫生创建活动"⟩
theorem rule_e01d2490cd33_13 (e : Evidence) :
    review check_e01d2490cd33_13 e = .missing ↔ gap check_e01d2490cd33_13 e :=
  gap_iff check_e01d2490cd33_13 e
example : tests check_e01d2490cd33_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十六条（节选）　市人民政府、祖厉河流域县级人民政府应当按照国家规定，编制河道岸线保护与利用规划，
依明示要求办理
-/
def check_0dfddc58cb18_16 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", .instruction, "按照国家规定", "编制河道岸线保护与利用规划"⟩
theorem rule_0dfddc58cb18_16 (e : Evidence) :
    review check_0dfddc58cb18_16 e = .missing ↔ gap check_0dfddc58cb18_16 e :=
  gap_iff check_0dfddc58cb18_16 e
example : tests check_0dfddc58cb18_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第六条（节选）　工会、共青团、妇联、文联、残联、科协等群团组织应当结合工作实际，做好黄河文化保护传承弘扬的相关工作。
结合特定情况办理
-/
def check_4f6fbe856662_6 : Rule := ⟨"工会、共青团、妇联、文联、残联、科协等群团组织", .consider, "结合工作实际", "做好黄河文化保护传承弘扬的相关工作"⟩
theorem rule_4f6fbe856662_6 (e : Evidence) :
    review check_4f6fbe856662_6 e = .missing ↔ gap check_4f6fbe856662_6 e :=
  gap_iff check_4f6fbe856662_6 e
example : tests check_4f6fbe856662_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十五条（节选）　市、县（区）人民政府应当根据黄河文化保护传承弘扬规划，建立符合本地实际的保护传承弘扬机制，
依明示要求办理
-/
def check_4f6fbe856662_45 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据黄河文化保护传承弘扬规划", "建立符合本地实际的保护传承弘扬机制"⟩
theorem rule_4f6fbe856662_45 (e : Evidence) :
    review check_4f6fbe856662_45 e = .missing ↔ gap check_4f6fbe856662_45 e :=
  gap_iff check_4f6fbe856662_45 e
example : tests check_4f6fbe856662_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
