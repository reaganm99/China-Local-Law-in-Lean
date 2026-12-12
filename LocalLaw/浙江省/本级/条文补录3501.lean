import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十条（节选）　任何单位和个人未经专利权人许可不得实施其专利，
未办手续禁止分支
-/
def check_22d3c53fcb99_20 : Rule := ⟨"任何单位和个人", .prohibition, "专利权人许可", .license, "实施其专利"⟩
theorem rule_22d3c53fcb99_20 (e : Evidence) :
    review check_22d3c53fcb99_20 e = .satisfied ↔ completed check_22d3c53fcb99_20 e :=
  completed_iff check_22d3c53fcb99_20 e
example : tests check_22d3c53fcb99_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十二条（节选）　生产者、销售者未经规定程序认定，不得使用国家和省的著名品牌标志。
未办手续禁止分支
-/
def check_1987789056d3_12 : Rule := ⟨"生产者、销售者", .prohibition, "规定程序认定", .recognition, "使用国家和省的著名品牌标志"⟩
theorem rule_1987789056d3_12 (e : Evidence) :
    review check_1987789056d3_12 e = .satisfied ↔ completed check_1987789056d3_12 e :=
  completed_iff check_1987789056d3_12 e
example : tests check_1987789056d3_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十四条（节选）　广播电视台（站）试播三个月后，经省广播电视主管部门验收合格，方可正式播出。
事前手续条件分支
-/
def check_572cf33c114c_14 : Rule := ⟨"广播电视台（站）试播三个月后，", .prerequisite, "省广播电视主管部门验收合格", .acceptance, "正式播出"⟩
theorem rule_572cf33c114c_14 (e : Evidence) :
    review check_572cf33c114c_14 e = .satisfied ↔ completed check_572cf33c114c_14 e :=
  completed_iff check_572cf33c114c_14 e
example : tests check_572cf33c114c_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十三条（节选）　任何单位和个人未经批准，不得擅自建立公墓、乡村骨灰存放处和乡村公益性墓地。
未办手续禁止分支
-/
def check_a5d48e7916ba_23 : Rule := ⟨"任何单位和个人", .prohibition, "批准", .approval, "擅自建立公墓、乡村骨灰存放处和乡村公益性墓地"⟩
theorem rule_a5d48e7916ba_23 (e : Evidence) :
    review check_a5d48e7916ba_23 e = .satisfied ↔ completed check_a5d48e7916ba_23 e :=
  completed_iff check_a5d48e7916ba_23 e
example : tests check_a5d48e7916ba_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第八条（节选）　预留的燃气设施配套建设用地，未经法定程序批准不得改变用途。
未办手续禁止分支
-/
def check_f8c3d578aea2_8 : Rule := ⟨"预留的燃气设施配套建设用地，", .prohibition, "法定程序批准", .approval, "改变用途"⟩
theorem rule_f8c3d578aea2_8 (e : Evidence) :
    review check_f8c3d578aea2_8 e = .satisfied ↔ completed check_f8c3d578aea2_8 e :=
  completed_iff check_f8c3d578aea2_8 e
example : tests check_f8c3d578aea2_8 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
