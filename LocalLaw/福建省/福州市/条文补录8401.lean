import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第六条（节选）　市、县(市、区)人民政府农科教统筹协调指导机构，负责本行政区域内农业技术推广项目的立项和监督实施；
属地管辖及办理职责核对
-/
def check_10ebe3a58610_6 : Rule :=
  ⟨"市、县(市、区)人民政府农科教统筹协调指导机构", .ordinary, some "本行政区域内", "农业技术推广项目的立项和监督实施"⟩
theorem rule_10ebe3a58610_6 (e : Evidence) :
    review check_10ebe3a58610_6 e = .responsible ↔ withinRemit check_10ebe3a58610_6 e :=
  responsible_iff check_10ebe3a58610_6 e
example : tests check_10ebe3a58610_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第五条（节选）　市、县（市、区）精神文明建设指导机构具体负责本行政区域内文明行为促进工作的规划、组织、督导和检查。
属地管辖及办理职责核对
-/
def check_f90cb62a7e56_5 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导机构", .specific, some "本行政区域内", "文明行为促进工作的规划、组织、督导和检查"⟩
theorem rule_f90cb62a7e56_5 (e : Evidence) :
    review check_f90cb62a7e56_5 e = .responsible ↔ withinRemit check_f90cb62a7e56_5 e :=
  responsible_iff check_f90cb62a7e56_5 e
example : tests check_f90cb62a7e56_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
