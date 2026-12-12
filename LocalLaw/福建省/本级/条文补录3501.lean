import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十二条（节选）　捐赠人为其捐赠兴办的公益事业项目命名的，须经县级以上地方人民政府批准。
必经手续要求
-/
def check_6549541c9c36_12 : Rule := ⟨"捐赠人为其捐赠兴办的公益事业项目命名的，", .duty, "县级以上地方人民政府批准", .approval, ""⟩
theorem rule_6549541c9c36_12 (e : Evidence) :
    review check_6549541c9c36_12 e = .satisfied ↔ completed check_6549541c9c36_12 e :=
  completed_iff check_6549541c9c36_12 e
example : tests check_6549541c9c36_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十九条（节选）　特殊情况需要适当提前或者推迟选举的，须经本级选举委员会批准。
必经手续要求
-/
def check_27c48bbf3fdd_39 : Rule := ⟨"特殊情况需要适当提前或者推迟选举的，", .duty, "本级选举委员会批准", .approval, ""⟩
theorem rule_27c48bbf3fdd_39 (e : Evidence) :
    review check_27c48bbf3fdd_39 e = .satisfied ↔ completed check_27c48bbf3fdd_39 e :=
  completed_iff check_27c48bbf3fdd_39 e
example : tests check_27c48bbf3fdd_39 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十条（节选）　新建城镇住宅供水设施由建设单位或者产权人自行建设的，其设计方案应当征求供水单位的意见，采用符合标准的产品、材料和设备，竣工后经供水单位验收合格，方可接入公共供水管网系统。
事前手续条件分支
-/
def check_0188c5294eeb_30 : Rule := ⟨"新建城镇住宅供水设施由建设单位或者产权人自行建设的，其设计方案应当征求供水单位的意见，采用符合标准的产品、材料和设备，竣工后", .prerequisite, "供水单位验收合格", .acceptance, "接入公共供水管网系统"⟩
theorem rule_0188c5294eeb_30 (e : Evidence) :
    review check_0188c5294eeb_30 e = .satisfied ↔ completed check_0188c5294eeb_30 e :=
  completed_iff check_0188c5294eeb_30 e
example : tests check_0188c5294eeb_30 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十二条（节选）　因建设或其他特殊需要占用环境卫生设施规划用地的，须经市容环境卫生行政主管部门同意。
必经手续要求
-/
def check_a67a2579b4a4_22 : Rule := ⟨"因建设或其他特殊需要占用环境卫生设施规划用地的，", .duty, "市容环境卫生行政主管部门同意", .consent, ""⟩
theorem rule_a67a2579b4a4_22 (e : Evidence) :
    review check_a67a2579b4a4_22 e = .satisfied ↔ completed check_a67a2579b4a4_22 e :=
  completed_iff check_a67a2579b4a4_22 e
example : tests check_a67a2579b4a4_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十五条（节选）　台湾同胞捐赠兴建的工程项目，受赠单位应按基建程序和建设行政主管部门的有关规定施工，确保工程质量，未经捐赠人或受赠单位主管部门同意，不得更改捐赠工程项目的规模和标准。
未办手续禁止分支
-/
def check_7cdcbcab7822_15 : Rule := ⟨"台湾同胞捐赠兴建的工程项目，受赠单位应按基建程序和建设行政主管部门的有关规定施工，确保工程质量，", .prohibition, "捐赠人或受赠单位主管部门同意", .consent, "更改捐赠工程项目的规模和标准"⟩
theorem rule_7cdcbcab7822_15 (e : Evidence) :
    review check_7cdcbcab7822_15 e = .satisfied ↔ completed check_7cdcbcab7822_15 e :=
  completed_iff check_7cdcbcab7822_15 e
example : tests check_7cdcbcab7822_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十一条（节选）　省级文物保护单位未经省人民政府批准，不得撤销。
未办手续禁止分支
-/
def check_a0463a945a8f_11 : Rule := ⟨"省级文物保护单位", .prohibition, "省人民政府批准", .approval, "撤销"⟩
theorem rule_a0463a945a8f_11 (e : Evidence) :
    review check_a0463a945a8f_11 e = .satisfied ↔ completed check_a0463a945a8f_11 e :=
  completed_iff check_a0463a945a8f_11 e
example : tests check_a0463a945a8f_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十条（节选）　保护区内的乡村建设，应当经保护区管理机构同意后，方可按有关规定办理审批手续。
事前手续条件分支
-/
def check_8c2a5e439b99_30 : Rule := ⟨"保护区内的乡村建设，", .prerequisite, "保护区管理机构同意", .consent, "按有关规定办理审批手续"⟩
theorem rule_8c2a5e439b99_30 (e : Evidence) :
    review check_8c2a5e439b99_30 e = .satisfied ↔ completed check_8c2a5e439b99_30 e :=
  completed_iff check_8c2a5e439b99_30 e
example : tests check_8c2a5e439b99_30 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十三条（节选）　预留的燃气设施配套建设用地，未经法定程序批准不得改变用途。
未办手续禁止分支
-/
def check_1289ae3a3fe4_13 : Rule := ⟨"预留的燃气设施配套建设用地，", .prohibition, "法定程序批准", .approval, "改变用途"⟩
theorem rule_1289ae3a3fe4_13 (e : Evidence) :
    review check_1289ae3a3fe4_13 e = .satisfied ↔ completed check_1289ae3a3fe4_13 e :=
  completed_iff check_1289ae3a3fe4_13 e
example : tests check_1289ae3a3fe4_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三十三条（节选）　特种设备检验、检测机构经依法核准后方可进行电梯检验、检测，
事前手续条件分支
-/
def check_28cf3d04b0e9_33 : Rule := ⟨"特种设备检验、检测机构", .prerequisite, "依法核准", .confirmation, "进行电梯检验、检测"⟩
theorem rule_28cf3d04b0e9_33 (e : Evidence) :
    review check_28cf3d04b0e9_33 e = .satisfied ↔ completed check_28cf3d04b0e9_33 e :=
  completed_iff check_28cf3d04b0e9_33 e
example : tests check_28cf3d04b0e9_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第九条（节选）　采捕苗种、亲体的，须经省人民政府渔业行政主管部门批准，
必经手续要求
-/
def check_5620425e5eb3_9 : Rule := ⟨"采捕苗种、亲体的，", .duty, "省人民政府渔业行政主管部门批准", .approval, ""⟩
theorem rule_5620425e5eb3_9 (e : Evidence) :
    review check_5620425e5eb3_9 e = .satisfied ↔ completed check_5620425e5eb3_9 e :=
  completed_iff check_5620425e5eb3_9 e
example : tests check_5620425e5eb3_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
