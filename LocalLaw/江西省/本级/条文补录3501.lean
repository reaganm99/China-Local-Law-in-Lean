import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十二条（节选）　在城市、镇规划区内申请临时用地的，应当经城市、县人民政府城乡规划主管部门审查同意后，方可向国土资源主管部门办理临时用地审批手续。
事前手续条件分支
-/
def check_e1b3cf9d3cad_62 : Rule := ⟨"在城市、镇规划区内申请临时用地的，", .prerequisite, "城市、县人民政府城乡规划主管部门审查同意", .examinationConsent, "向国土资源主管部门办理临时用地审批手续"⟩
theorem rule_e1b3cf9d3cad_62 (e : Evidence) :
    review check_e1b3cf9d3cad_62 e = .satisfied ↔ completed check_e1b3cf9d3cad_62 e :=
  completed_iff check_e1b3cf9d3cad_62 e
example : tests check_e1b3cf9d3cad_62 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第八条（节选）　建立民族村，须经村民会议同意，
必经手续要求
-/
def check_6cb481994a2c_8 : Rule := ⟨"建立民族村，", .duty, "村民会议同意", .consent, ""⟩
theorem rule_6cb481994a2c_8 (e : Evidence) :
    review check_6cb481994a2c_8 e = .satisfied ↔ completed check_6cb481994a2c_8 e :=
  completed_iff check_6cb481994a2c_8 e
example : tests check_6cb481994a2c_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十六条（节选）　开发性移民搬迁应当经县级以上人民政府批准，
必经手续要求
-/
def check_6cb481994a2c_16 : Rule := ⟨"开发性移民搬迁", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_6cb481994a2c_16 (e : Evidence) :
    review check_6cb481994a2c_16 e = .satisfied ↔ completed check_6cb481994a2c_16 e :=
  completed_iff check_6cb481994a2c_16 e
example : tests check_6cb481994a2c_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十二条（节选）　经批准设立的广播电台、电视台试播前必须到原审批机关办理试播手续，试播三个月后，经验收合格方可正式播出。
事前手续条件分支
-/
def check_3c7c0a43d31e_12 : Rule := ⟨"经批准设立的广播电台、电视台试播前必须到原审批机关办理试播手续，试播三个月后，", .prerequisite, "验收合格", .acceptance, "正式播出"⟩
theorem rule_3c7c0a43d31e_12 (e : Evidence) :
    review check_3c7c0a43d31e_12 e = .satisfied ↔ completed check_3c7c0a43d31e_12 e :=
  completed_iff check_3c7c0a43d31e_12 e
example : tests check_3c7c0a43d31e_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十一条（节选）　村庄建设规划应当经村民会议讨论同意，
必经手续要求
-/
def check_c1bc5351dba3_11 : Rule := ⟨"村庄建设规划", .duty, "村民会议讨论同意", .consent, ""⟩
theorem rule_c1bc5351dba3_11 (e : Evidence) :
    review check_c1bc5351dba3_11 e = .satisfied ↔ completed check_c1bc5351dba3_11 e :=
  completed_iff check_c1bc5351dba3_11 e
example : tests check_c1bc5351dba3_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十条（节选）　通过承包、租赁、拍卖、股份合作等形式依法取得小型农村水利工程经营权的单位和个人，未经水行政主管部门批准，不得改变水利工程原设计主要功能。
未办手续禁止分支
-/
def check_1719c6a94816_20 : Rule := ⟨"通过承包、租赁、拍卖、股份合作等形式依法取得小型农村水利工程经营权的单位和个人，", .prohibition, "水行政主管部门批准", .approval, "改变水利工程原设计主要功能"⟩
theorem rule_1719c6a94816_20 (e : Evidence) :
    review check_1719c6a94816_20 e = .satisfied ↔ completed check_1719c6a94816_20 e :=
  completed_iff check_1719c6a94816_20 e
example : tests check_1719c6a94816_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十七条（节选）　因建设需要，占用农业灌溉水源、灌排工程设施以及造成灌排工程设施报废或者失去部分功能的，应当经有管辖权的水行政主管部门同意，
必经手续要求
-/
def check_1719c6a94816_27 : Rule := ⟨"因建设需要，占用农业灌溉水源、灌排工程设施以及造成灌排工程设施报废或者失去部分功能的，", .duty, "有管辖权的水行政主管部门同意", .consent, ""⟩
theorem rule_1719c6a94816_27 (e : Evidence) :
    review check_1719c6a94816_27 e = .satisfied ↔ completed check_1719c6a94816_27 e :=
  completed_iff check_1719c6a94816_27 e
example : tests check_1719c6a94816_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十三条（节选）　在跨行政区域的边界河道修建排水、阻水、引水、蓄水等水工程以及河道整治工程，必须经上一级河道主管机关审查同意。
必经手续要求
-/
def check_228549236539_13 : Rule := ⟨"在跨行政区域的边界河道修建排水、阻水、引水、蓄水等水工程以及河道整治工程，", .duty, "上一级河道主管机关审查同意", .examinationConsent, ""⟩
theorem rule_228549236539_13 (e : Evidence) :
    review check_228549236539_13 e = .satisfied ↔ completed check_228549236539_13 e :=
  completed_iff check_228549236539_13 e
example : tests check_228549236539_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十六条（节选）　在河道工程保护范围内进行建设或者开展影响河道工程保护的活动，必须经河道工程管理单位同意；
必经手续要求
-/
def check_228549236539_26 : Rule := ⟨"在河道工程保护范围内进行建设或者开展影响河道工程保护的活动，", .duty, "河道工程管理单位同意", .consent, ""⟩
theorem rule_228549236539_26 (e : Evidence) :
    review check_228549236539_26 e = .satisfied ↔ completed check_228549236539_26 e :=
  completed_iff check_228549236539_26 e
example : tests check_228549236539_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第八条（节选）　烟叶收购站（点）的设置应当经设区的市级烟草专卖主管部门批准。
必经手续要求
-/
def check_e30e448815a4_8 : Rule := ⟨"烟叶收购站（点）的设置", .duty, "设区的市级烟草专卖主管部门批准", .approval, ""⟩
theorem rule_e30e448815a4_8 (e : Evidence) :
    review check_e30e448815a4_8 e = .satisfied ↔ completed check_e30e448815a4_8 e :=
  completed_iff check_e30e448815a4_8 e
example : tests check_e30e448815a4_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十五条（节选）　跨省转移固体废物贮存、处置的，应当经省环保部门批准后，方可转移。
事前手续条件分支
-/
def check_d9d8aef24565_45 : Rule := ⟨"跨省转移固体废物贮存、处置的，", .prerequisite, "省环保部门批准", .approval, "转移"⟩
theorem rule_d9d8aef24565_45 (e : Evidence) :
    review check_d9d8aef24565_45 e = .satisfied ↔ completed check_d9d8aef24565_45 e :=
  completed_iff check_d9d8aef24565_45 e
example : tests check_d9d8aef24565_45 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十一条（节选）　最高计量标准器具停止使用，应当报原发证的市场监督管理部门备案，未经批准不得擅自启用。
未办手续禁止分支
-/
def check_43fb2cfbb66b_11 : Rule := ⟨"最高计量标准器具停止使用，应当报原发证的市场监督管理部门备案，", .prohibition, "批准", .approval, "擅自启用"⟩
theorem rule_43fb2cfbb66b_11 (e : Evidence) :
    review check_43fb2cfbb66b_11 e = .satisfied ↔ completed check_43fb2cfbb66b_11 e :=
  completed_iff check_43fb2cfbb66b_11 e
example : tests check_43fb2cfbb66b_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
