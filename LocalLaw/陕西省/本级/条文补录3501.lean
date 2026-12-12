import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十九条（节选）　任何单位或者个人未经许可不得实施他人专利，
未办手续禁止分支
-/
def check_f7f5119d8a14_19 : Rule := ⟨"任何单位或者个人", .prohibition, "许可", .license, "实施他人专利"⟩
theorem rule_f7f5119d8a14_19 (e : Evidence) :
    review check_f7f5119d8a14_19 e = .satisfied ↔ completed check_f7f5119d8a14_19 e :=
  completed_iff check_f7f5119d8a14_19 e
example : tests check_f7f5119d8a14_19 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第七条（节选）　用于非教育事业的，须经县级以上人民政府批准。
必经手续要求
-/
def check_4ad3348aae31_7 : Rule := ⟨"用于非教育事业的，", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_4ad3348aae31_7 (e : Evidence) :
    review check_4ad3348aae31_7 e = .satisfied ↔ completed check_4ad3348aae31_7 e :=
  completed_iff check_4ad3348aae31_7 e
example : tests check_4ad3348aae31_7 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第八条（节选）　实施城市、村镇建设规划或者其他建设必须征收、征用、占用学校场地、校舍的，须经县级以上人民政府批准，
必经手续要求
-/
def check_4ad3348aae31_8 : Rule := ⟨"实施城市、村镇建设规划或者其他建设必须征收、征用、占用学校场地、校舍的，", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_4ad3348aae31_8 (e : Evidence) :
    review check_4ad3348aae31_8 e = .satisfied ↔ completed check_4ad3348aae31_8 e :=
  completed_iff check_4ad3348aae31_8 e
example : tests check_4ad3348aae31_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十七条（节选）　常务委员会会议期间，参会人员以及其他人员，未经常务委员会秘书长同意，不得散发材料。
未办手续禁止分支
-/
def check_52d9ef2a5f71_57 : Rule := ⟨"常务委员会会议期间，参会人员以及其他人员，", .prohibition, "常务委员会秘书长同意", .consent, "散发材料"⟩
theorem rule_52d9ef2a5f71_57 (e : Evidence) :
    review check_52d9ef2a5f71_57 e = .satisfied ↔ completed check_52d9ef2a5f71_57 e :=
  completed_iff check_52d9ef2a5f71_57 e
example : tests check_52d9ef2a5f71_57 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十六条（节选）　城乡建设确需征收、征用学校体育场馆的，须经县级以上人民政府批准。
必经手续要求
-/
def check_cbecf423e4da_16 : Rule := ⟨"城乡建设确需征收、征用学校体育场馆的，", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_cbecf423e4da_16 (e : Evidence) :
    review check_cbecf423e4da_16 e = .satisfied ↔ completed check_cbecf423e4da_16 e :=
  completed_iff check_cbecf423e4da_16 e
example : tests check_cbecf423e4da_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十八条（节选）　拖拉机、联合收割机实行登记制度，经所在地县级农业农村主管部门依法登记后，方可使用。
事前手续条件分支
-/
def check_711a5c838513_18 : Rule := ⟨"拖拉机、联合收割机实行登记制度，", .prerequisite, "所在地县级农业农村主管部门依法登记", .registration, "使用"⟩
theorem rule_711a5c838513_18 (e : Evidence) :
    review check_711a5c838513_18 e = .satisfied ↔ completed check_711a5c838513_18 e :=
  completed_iff check_711a5c838513_18 e
example : tests check_711a5c838513_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .satisfied, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十九条（节选）　因国家安全、重大工程、自然灾害、行政区划调整等原因确需撤销或者合并的省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段，应当经省人民政府批准。
必经手续要求
-/
def check_d3e0ed22b841_59 : Rule := ⟨"因国家安全、重大工程、自然灾害、行政区划调整等原因确需撤销或者合并的省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段，", .duty, "省人民政府批准", .approval, ""⟩
theorem rule_d3e0ed22b841_59 (e : Evidence) :
    review check_d3e0ed22b841_59 e = .satisfied ↔ completed check_d3e0ed22b841_59 e :=
  completed_iff check_d3e0ed22b841_59 e
example : tests check_d3e0ed22b841_59 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十二条（节选）　在城市公共空间升放总质量大于4千克无人驾驶自由气球、直径大于1.8米或者体积容量大于3.2立方米系留气球的，应当依照有关法律法规的要求，经城市人民政府气象主管机构批准后方可实施。
事前手续条件分支
-/
def check_36bb073df22f_42 : Rule := ⟨"在城市公共空间升放总质量大于4千克无人驾驶自由气球、直径大于1.8米或者体积容量大于3.2立方米系留气球的，应当依照有关法律法规的要求，", .prerequisite, "城市人民政府气象主管机构批准", .approval, "实施"⟩
theorem rule_36bb073df22f_42 (e : Evidence) :
    review check_36bb073df22f_42 e = .satisfied ↔ completed check_36bb073df22f_42 e :=
  completed_iff check_36bb073df22f_42 e
example : tests check_36bb073df22f_42 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十一条（节选）　因特殊情况需要开挖的，须经城市人民政府批准，
必经手续要求
-/
def check_9243aba48f93_21 : Rule := ⟨"因特殊情况需要开挖的，", .duty, "城市人民政府批准", .approval, ""⟩
theorem rule_9243aba48f93_21 (e : Evidence) :
    review check_9243aba48f93_21 e = .satisfied ↔ completed check_9243aba48f93_21 e :=
  completed_iff check_9243aba48f93_21 e
example : tests check_9243aba48f93_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十五条（节选）　建设工程施工需要拆除、改动排水、防洪设施的，须经市政公用设施主管部门批准，
必经手续要求
-/
def check_791e915abcf8_25 : Rule := ⟨"建设工程施工需要拆除、改动排水、防洪设施的，", .duty, "市政公用设施主管部门批准", .approval, ""⟩
theorem rule_791e915abcf8_25 (e : Evidence) :
    review check_791e915abcf8_25 e = .satisfied ↔ completed check_791e915abcf8_25 e :=
  completed_iff check_791e915abcf8_25 e
example : tests check_791e915abcf8_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十八条（节选）　在河道管理范围内开采砂、石或者淘金，须经有管辖权的水行政主管部门批准，
必经手续要求
-/
def check_0fe6b905fee2_18 : Rule := ⟨"在河道管理范围内开采砂、石或者淘金，", .duty, "有管辖权的水行政主管部门批准", .approval, ""⟩
theorem rule_0fe6b905fee2_18 (e : Evidence) :
    review check_0fe6b905fee2_18 e = .satisfied ↔ completed check_0fe6b905fee2_18 e :=
  completed_iff check_0fe6b905fee2_18 e
example : tests check_0fe6b905fee2_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十七条（节选）　水工程、防汛专用道路及坝顶、堤防、渠堤兼作公路用于社会运输的，须经省水行政主管部门批准。
必经手续要求
-/
def check_7b5cea3799a4_17 : Rule := ⟨"水工程、防汛专用道路及坝顶、堤防、渠堤兼作公路用于社会运输的，", .duty, "省水行政主管部门批准", .approval, ""⟩
theorem rule_7b5cea3799a4_17 (e : Evidence) :
    review check_7b5cea3799a4_17 e = .satisfied ↔ completed check_7b5cea3799a4_17 e :=
  completed_iff check_7b5cea3799a4_17 e
example : tests check_7b5cea3799a4_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十二条（节选）　在通航河道内挖取砂石、泥土、淘金等，应当经河道行政主管部门会同交通运输主管部门等有关部门审批，
必经手续要求
-/
def check_6a6d80b280cc_12 : Rule := ⟨"在通航河道内挖取砂石、泥土、淘金等，", .duty, "河道行政主管部门会同交通运输主管部门等有关部门审批", .approvalReview, ""⟩
theorem rule_6a6d80b280cc_12 (e : Evidence) :
    review check_6a6d80b280cc_12 e = .satisfied ↔ completed check_6a6d80b280cc_12 e :=
  completed_iff check_6a6d80b280cc_12 e
example : tests check_6a6d80b280cc_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十一条（节选）　预留的燃气设施配套建设规划用地，未经法定程序批准不得改变用途。
未办手续禁止分支
-/
def check_5a07a741cbbe_11 : Rule := ⟨"预留的燃气设施配套建设规划用地，", .prohibition, "法定程序批准", .approval, "改变用途"⟩
theorem rule_5a07a741cbbe_11 (e : Evidence) :
    review check_5a07a741cbbe_11 e = .satisfied ↔ completed check_5a07a741cbbe_11 e :=
  completed_iff check_5a07a741cbbe_11 e
example : tests check_5a07a741cbbe_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十三条（节选）　新建、改建、扩建燃气工程，应当符合燃气专项规划，经所在地燃气管理部门核准后，方可按照国家和省有关规定办理相关审批手续。
事前手续条件分支
-/
def check_5a07a741cbbe_13 : Rule := ⟨"新建、改建、扩建燃气工程，应当符合燃气专项规划，", .prerequisite, "所在地燃气管理部门核准", .confirmation, "按照国家和省有关规定办理相关审批手续"⟩
theorem rule_5a07a741cbbe_13 (e : Evidence) :
    review check_5a07a741cbbe_13 e = .satisfied ↔ completed check_5a07a741cbbe_13 e :=
  completed_iff check_5a07a741cbbe_13 e
example : tests check_5a07a741cbbe_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十三条（节选）　采矿权人在采矿许可证有效期内或者有效期届满，停办、关闭矿山的，应当经矿山企业的主管部门批准，
必经手续要求
-/
def check_eca64a133a9b_33 : Rule := ⟨"采矿权人在采矿许可证有效期内或者有效期届满，停办、关闭矿山的，", .duty, "矿山企业的主管部门批准", .approval, ""⟩
theorem rule_eca64a133a9b_33 (e : Evidence) :
    review check_eca64a133a9b_33 e = .satisfied ↔ completed check_eca64a133a9b_33 e :=
  completed_iff check_eca64a133a9b_33 e
example : tests check_eca64a133a9b_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
