import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第八条（节选）　中小学校、幼儿园布局专项规划的编制应当依据行政区划、人口居住分布状况、区位差异、现有教育资源和中小学校、幼儿园服务半径以及有关标准，确定中小学校、幼儿园的布局以及规模等管控内容。
依明示要求办理
-/
def check_8fee1b776d0f_8 : Rule := ⟨"中小学校、幼儿园布局专项规划的编制", .instruction, "依据行政区划、人口居住分布状况、区位差异、现有教育资源和中小学校、幼儿园服务半径以及有关标准", "确定中小学校、幼儿园的布局以及规模等管控内容"⟩
theorem rule_8fee1b776d0f_8 (e : Evidence) :
    review check_8fee1b776d0f_8 e = .missing ↔ gap check_8fee1b776d0f_8 e :=
  gap_iff check_8fee1b776d0f_8 e
example : tests check_8fee1b776d0f_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十九条（节选）　市、县级人民政府有关部门应当根据编制保护规划、保护图则的需要，及时提供有关基础资料。
根据实际情况办理
-/
def check_58cdca8ade8f_19 : Rule := ⟨"市、县级人民政府有关部门", .circumstance, "根据编制保护规划、保护图则的需要", "及时提供有关基础资料"⟩
theorem rule_58cdca8ade8f_19 (e : Evidence) :
    review check_58cdca8ade8f_19 e = .missing ↔ gap check_58cdca8ade8f_19 e :=
  gap_iff check_58cdca8ade8f_19 e
example : tests check_58cdca8ade8f_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十二条（节选）　新建、改建、扩建城市道路，市、县级人民政府城市管理综合行政执法主管部门应当根据城市公共交通规划和城市公共汽车客运线网规划，统筹建设首末站、中途停靠站、换乘接驳站、港湾式停靠站等城市公共汽车客运服务设施；
依明示要求办理
-/
def check_5d78b5f33c4b_12 : Rule := ⟨"新建、改建、扩建城市道路，市、县级人民政府城市管理综合行政执法主管部门", .instruction, "根据城市公共交通规划和城市公共汽车客运线网规划", "统筹建设首末站、中途停靠站、换乘接驳站、港湾式停靠站等城市公共汽车客运服务设施"⟩
theorem rule_5d78b5f33c4b_12 (e : Evidence) :
    review check_5d78b5f33c4b_12 e = .missing ↔ gap check_5d78b5f33c4b_12 e :=
  gap_iff check_5d78b5f33c4b_12 e
example : tests check_5d78b5f33c4b_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十条（节选）　园林绿化主管部门应当按照城市绿地系统规划，编制年度城市园林绿化建设计划，
依明示要求办理
-/
def check_c0c1300d0bb2_10 : Rule := ⟨"园林绿化主管部门", .instruction, "按照城市绿地系统规划", "编制年度城市园林绿化建设计划"⟩
theorem rule_c0c1300d0bb2_10 (e : Evidence) :
    review check_c0c1300d0bb2_10 e = .missing ↔ gap check_c0c1300d0bb2_10 e :=
  gap_iff check_c0c1300d0bb2_10 e
example : tests check_c0c1300d0bb2_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十条（节选）　市、县级人民政府应当按照国家、省大气污染防治目标要求，制定大气环境质量限期达标规划和大气污染防治年度实施计划，
依明示要求办理
-/
def check_a1c784951de7_10 : Rule := ⟨"市、县级人民政府", .instruction, "按照国家、省大气污染防治目标要求", "制定大气环境质量限期达标规划和大气污染防治年度实施计划"⟩
theorem rule_a1c784951de7_10 (e : Evidence) :
    review check_a1c784951de7_10 e = .missing ↔ gap check_a1c784951de7_10 e :=
  gap_iff check_a1c784951de7_10 e
example : tests check_a1c784951de7_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
