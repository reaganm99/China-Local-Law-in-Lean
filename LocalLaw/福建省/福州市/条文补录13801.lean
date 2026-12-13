import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第七条（节选）　代表建议、批评和意见应当实事求是，简明扼要，做到有情况、有分析、有具体意见。
适用语境与履行义务
-/
def check_a35e949f4005_7 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "实事求是，简明扼要，做到有情况、有分析、有具体意见", .duty⟩
theorem rule_a35e949f4005_7 (e : Evidence) :
    review check_a35e949f4005_7 e = outcome check_a35e949f4005_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35e949f4005_7.context = .yes ∧ e.party check_a35e949f4005_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35e949f4005_7.action = .yes ∧ qualification check_a35e949f4005_7 e = .yes :=
  review_iff check_a35e949f4005_7 e
example : tests check_a35e949f4005_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十六条（节选）　住宅专项维修资金使用申请可以由业主、业主委员会、物业服务企业或者村（居）民委员会提出。
适用语境与选择办理
-/
def check_a7b399073dfb_26 : Rule :=
  ⟨"住宅专项维修资金使用申请", "住宅专项维修资金使用申请", "", "由业主、业主委员会、物业服务企业或者村（居）民委员会提出", .choice⟩
theorem rule_a7b399073dfb_26 (e : Evidence) :
    review check_a7b399073dfb_26 e = outcome check_a7b399073dfb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7b399073dfb_26.context = .yes ∧ e.party check_a7b399073dfb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7b399073dfb_26.action = .yes ∧ qualification check_a7b399073dfb_26 e = .yes :=
  review_iff check_a7b399073dfb_26 e
example : tests check_a7b399073dfb_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第八条（节选）　市人民政府建立智慧管水平台，各有关部门应当将水系流域分区、管网建设管理、污水处理、水质监测、内涝积水情况、水利工程运行管理等信息汇聚智慧管水平台，联通共享全域治水信息。
适用语境与履行义务
-/
def check_7b43cc60864e_8 : Rule :=
  ⟨"市人民政府建立智慧管水平台", "各有关部门", "", "将水系流域分区、管网建设管理、污水处理、水质监测、内涝积水情况、水利工程运行管理等信息汇聚智慧管水平台，联通共享全域治水信息", .duty⟩
theorem rule_7b43cc60864e_8 (e : Evidence) :
    review check_7b43cc60864e_8 e = outcome check_7b43cc60864e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b43cc60864e_8.context = .yes ∧ e.party check_7b43cc60864e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b43cc60864e_8.action = .yes ∧ qualification check_7b43cc60864e_8 e = .yes :=
  review_iff check_7b43cc60864e_8 e
example : tests check_7b43cc60864e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十三条（节选）　闽江（福州段）、大樟溪、敖江、龙江等主要江河，建成区的内河、湖泊，饮用水水源一级保护区内的河流、水库，城乡供水，近岸海域等的水质应当达到国家和地方相关标准。
适用语境与履行义务
-/
def check_7b43cc60864e_23 : Rule :=
  ⟨"闽江（福州段）、大樟溪、敖江、龙江等主要江河，建成区的内河、湖泊，饮用水水源一级保护区内的河流、水库，城乡供水", "近岸海域等的水质", "", "达到国家和地方相关标准", .duty⟩
theorem rule_7b43cc60864e_23 (e : Evidence) :
    review check_7b43cc60864e_23 e = outcome check_7b43cc60864e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b43cc60864e_23.context = .yes ∧ e.party check_7b43cc60864e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b43cc60864e_23.action = .yes ∧ qualification check_7b43cc60864e_23 e = .yes :=
  review_iff check_7b43cc60864e_23 e
example : tests check_7b43cc60864e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十二条（节选）　维护和修缮应当按照市、区人民政府编制的保护图则、修缮技术规范和保护方案实施。
适用语境与履行义务
-/
def check_25f57fdafde8_32 : Rule :=
  ⟨"维护和修缮", "维护和修缮", "", "按照市、区人民政府编制的保护图则、修缮技术规范和保护方案实施", .duty⟩
theorem rule_25f57fdafde8_32 (e : Evidence) :
    review check_25f57fdafde8_32 e = outcome check_25f57fdafde8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_25f57fdafde8_32.context = .yes ∧ e.party check_25f57fdafde8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25f57fdafde8_32.action = .yes ∧ qualification check_25f57fdafde8_32 e = .yes :=
  review_iff check_25f57fdafde8_32 e
example : tests check_25f57fdafde8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第十五条（节选）　二次供水设施的产权人或者其委托的管理单位应当建立水质管理制度，防止水质污染。
适用语境与履行义务
-/
def check_d57f67a8d2c5_15 : Rule :=
  ⟨"二次供水设施的产权人或者其委托的管理单位", "二次供水设施的产权人或者其委托的管理单位", "", "建立水质管理制度，防止水质污染", .duty⟩
theorem rule_d57f67a8d2c5_15 (e : Evidence) :
    review check_d57f67a8d2c5_15 e = outcome check_d57f67a8d2c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d57f67a8d2c5_15.context = .yes ∧ e.party check_d57f67a8d2c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d57f67a8d2c5_15.action = .yes ∧ qualification check_d57f67a8d2c5_15 e = .yes :=
  review_iff check_d57f67a8d2c5_15 e
example : tests check_d57f67a8d2c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第十八条（节选）　城市供水价格应当按照国家规定的原则确定，并依法实行听证制度，报有权机关批准。
适用语境与履行义务
-/
def check_d57f67a8d2c5_18 : Rule :=
  ⟨"城市供水价格", "城市供水价格", "", "按照国家规定的原则确定，并依法实行听证制度，报有权机关批准", .duty⟩
theorem rule_d57f67a8d2c5_18 (e : Evidence) :
    review check_d57f67a8d2c5_18 e = outcome check_d57f67a8d2c5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d57f67a8d2c5_18.context = .yes ∧ e.party check_d57f67a8d2c5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d57f67a8d2c5_18.action = .yes ∧ qualification check_d57f67a8d2c5_18 e = .yes :=
  review_iff check_d57f67a8d2c5_18 e
example : tests check_d57f67a8d2c5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第八条（节选）　市文物行政主管部门应当履行指导、检查和监督职责。
适用语境与履行义务
-/
def check_04200050cec4_8 : Rule :=
  ⟨"市文物行政主管部门", "市文物行政主管部门", "", "履行指导、检查和监督职责", .duty⟩
theorem rule_04200050cec4_8 (e : Evidence) :
    review check_04200050cec4_8 e = outcome check_04200050cec4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_04200050cec4_8.context = .yes ∧ e.party check_04200050cec4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04200050cec4_8.action = .yes ∧ qualification check_04200050cec4_8 e = .yes :=
  review_iff check_04200050cec4_8 e
example : tests check_04200050cec4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十条（节选）　市、沿海县（市、区）以及台江区人民政府应当依法建立海上搜救中心。
限定方式与履行义务
-/
def check_229fb5a4feb6_30 : Rule :=
  ⟨"市、沿海县（市、区）以及台江区人民政府", "市、沿海县（市、区）以及台江区人民政府", "依法", "建立海上搜救中心", .duty⟩
theorem rule_229fb5a4feb6_30 (e : Evidence) :
    review check_229fb5a4feb6_30 e = outcome check_229fb5a4feb6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_229fb5a4feb6_30.context = .yes ∧ e.party check_229fb5a4feb6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_229fb5a4feb6_30.action = .yes ∧ qualification check_229fb5a4feb6_30 e = .yes :=
  review_iff check_229fb5a4feb6_30 e
example : tests check_229fb5a4feb6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十三条（节选）　生活垃圾应当按照有关规定分类处置，提高再利用率和资源化水平，促进循环利用。
适用语境与履行义务
-/
def check_f7489d76a3d3_23 : Rule :=
  ⟨"生活垃圾", "生活垃圾", "", "按照有关规定分类处置，提高再利用率和资源化水平，促进循环利用", .duty⟩
theorem rule_f7489d76a3d3_23 (e : Evidence) :
    review check_f7489d76a3d3_23 e = outcome check_f7489d76a3d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7489d76a3d3_23.context = .yes ∧ e.party check_f7489d76a3d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7489d76a3d3_23.action = .yes ∧ qualification check_f7489d76a3d3_23 e = .yes :=
  review_iff check_f7489d76a3d3_23 e
example : tests check_f7489d76a3d3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十七条（节选）　轨道交通建设应当预留必要的交通拥堵疏导空间。
适用语境与履行义务
-/
def check_c1c8ed7b74ac_17 : Rule :=
  ⟨"轨道交通建设", "轨道交通建设", "", "预留必要的交通拥堵疏导空间", .duty⟩
theorem rule_c1c8ed7b74ac_17 (e : Evidence) :
    review check_c1c8ed7b74ac_17 e = outcome check_c1c8ed7b74ac_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_17.context = .yes ∧ e.party check_c1c8ed7b74ac_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_17.action = .yes ∧ qualification check_c1c8ed7b74ac_17 e = .yes :=
  review_iff check_c1c8ed7b74ac_17 e
example : tests check_c1c8ed7b74ac_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第六条（节选）　电力行政管理部门查处窃电行为时，有权向供电企业或者用户了解情况，查阅有关资料，对供用电设备进行检查。
适用语境与行使权利
-/
def check_3bb53ac0bd19_6 : Rule :=
  ⟨"电力行政管理部门查处窃电行为时", "电力行政管理部门查处窃电行为时", "", "向供电企业或者用户了解情况，查阅有关资料，对供用电设备进行检查", .right⟩
theorem rule_3bb53ac0bd19_6 (e : Evidence) :
    review check_3bb53ac0bd19_6 e = outcome check_3bb53ac0bd19_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bb53ac0bd19_6.context = .yes ∧ e.party check_3bb53ac0bd19_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bb53ac0bd19_6.action = .yes ∧ qualification check_3bb53ac0bd19_6 e = .yes :=
  review_iff check_3bb53ac0bd19_6 e
example : tests check_3bb53ac0bd19_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
