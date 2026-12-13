import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第六条（节选）　街道办事处、乡镇人民政府负责辖区内生活垃圾分类投放、收集等日常管理工作，
属地管辖及办理职责核对
-/
def check_b6a3b6533ec8_6 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .ordinary, some "辖区内", "生活垃圾分类投放、收集等日常管理工作"⟩
theorem rule_b6a3b6533ec8_6 (e : Evidence) :
    review check_b6a3b6533ec8_6 e = .responsible ↔ withinRemit check_b6a3b6533ec8_6 e :=
  responsible_iff check_b6a3b6533ec8_6 e
example : tests check_b6a3b6533ec8_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十二条（节选）　市、县（区）人民政府和市人民政府派出机构负责本行政区域内违法建设治理工作的组织和领导，
属地管辖及办理职责核对
-/
def check_7a4e2b8569ae_32 : Rule :=
  ⟨"市、县（区）人民政府和市人民政府派出机构", .ordinary, some "本行政区域内", "违法建设治理工作的组织和领导"⟩
theorem rule_7a4e2b8569ae_32 (e : Evidence) :
    review check_7a4e2b8569ae_32 e = .responsible ↔ withinRemit check_7a4e2b8569ae_32 e :=
  responsible_iff check_7a4e2b8569ae_32 e
example : tests check_7a4e2b8569ae_32 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第四条（节选）　市、县（市、区）精神文明建设相关工作机构具体负责本行政区域内文明行为促进工作的规划指导、组织协调和督促检查。
属地管辖及办理职责核对
-/
def check_5414b83900be_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设相关工作机构", .specific, some "本行政区域内", "文明行为促进工作的规划指导、组织协调和督促检查"⟩
theorem rule_5414b83900be_4 (e : Evidence) :
    review check_5414b83900be_4 e = .responsible ↔ withinRemit check_5414b83900be_4 e :=
  responsible_iff check_5414b83900be_4 e
example : tests check_5414b83900be_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
