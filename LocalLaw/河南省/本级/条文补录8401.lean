import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第六条（节选）　省建设行政主管部门会同同级财政部门以及中国人民银行分支机构，负责本省行政区域内住房公积金管理法规、政策执行情况的监督。
属地管辖及办理职责核对
-/
def check_df76a975640b_6 : Rule :=
  ⟨"省建设行政主管部门会同同级财政部门以及中国人民银行分支机构", .ordinary, some "本省行政区域内", "住房公积金管理法规、政策执行情况的监督"⟩
theorem rule_df76a975640b_6 (e : Evidence) :
    review check_df76a975640b_6 e = .responsible ↔ withinRemit check_df76a975640b_6 e :=
  responsible_iff check_df76a975640b_6 e
example : tests check_df76a975640b_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十一条（节选）　省、市、县三级河长制办公室具体负责全面推行河长制日常工作，
机构职责及分工核对
-/
def check_af5bc69ebd3e_51 : Rule :=
  ⟨"省、市、县三级河长制办公室", .specific, none, "全面推行河长制日常工作"⟩
theorem rule_af5bc69ebd3e_51 (e : Evidence) :
    review check_af5bc69ebd3e_51 e = .responsible ↔ withinRemit check_af5bc69ebd3e_51 e :=
  responsible_iff check_af5bc69ebd3e_51 e
example : tests check_af5bc69ebd3e_51 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
