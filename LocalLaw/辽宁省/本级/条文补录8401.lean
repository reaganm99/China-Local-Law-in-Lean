import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第四条（节选）　省、市、县工业和信息化主管部门负责本行政区域内中小企业的综合、协调指导和服务工作，
属地管辖及办理职责核对
-/
def check_4a38d5e67beb_4 : Rule :=
  ⟨"省、市、县工业和信息化主管部门", .ordinary, some "本行政区域内", "中小企业的综合、协调指导和服务工作"⟩
theorem rule_4a38d5e67beb_4 (e : Evidence) :
    review check_4a38d5e67beb_4 e = .responsible ↔ withinRemit check_4a38d5e67beb_4 e :=
  responsible_iff check_4a38d5e67beb_4 e
example : tests check_4a38d5e67beb_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第五条（节选）　专门委员会、常务委员会工作机构按照职责分工负责报送备案有关规范性文件的审查工作。
机构职责及分工核对
-/
def check_21c4442da8a2_5 : Rule :=
  ⟨"专门委员会、常务委员会工作机构", .division, none, "报送备案有关规范性文件的审查工作"⟩
theorem rule_21c4442da8a2_5 (e : Evidence) :
    review check_21c4442da8a2_5 e = .responsible ↔ withinRemit check_21c4442da8a2_5 e :=
  responsible_iff check_21c4442da8a2_5 e
example : tests check_21c4442da8a2_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第五条（节选）　省、市、县人民政府司法行政部门负责本行政区域内法治宣传教育工作的协调、指导、监督、考核，
属地管辖及办理职责核对
-/
def check_5723ff26baf8_5 : Rule :=
  ⟨"省、市、县人民政府司法行政部门", .ordinary, some "本行政区域内", "法治宣传教育工作的协调、指导、监督、考核"⟩
theorem rule_5723ff26baf8_5 (e : Evidence) :
    review check_5723ff26baf8_5 e = .responsible ↔ withinRemit check_5723ff26baf8_5 e :=
  responsible_iff check_5723ff26baf8_5 e
example : tests check_5723ff26baf8_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
