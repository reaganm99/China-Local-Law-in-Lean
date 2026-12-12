import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二条（节选）　对敦煌莫高窟的保护以及在敦煌莫高窟保护范围内游览、考察或者进行其他活动的机关、组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_5c4892e7d977_2 : Rule := ⟨"对敦煌莫高窟的保护以及在敦煌莫高窟保护范围内游览、考察或者进行其他活动的机关、组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5c4892e7d977_2 (e : Evidence) :
    review check_5c4892e7d977_2 e = .unmet ↔ gap check_5c4892e7d977_2 e :=
  gap_iff check_5c4892e7d977_2 e
example : tests check_5c4892e7d977_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十七条（节选）　养老机构提供的服务应当符合养老机构基本规范等有关国家标准或者行业标准和规范。
符合要求核对
-/
def check_cc23b9ca1c1b_27 : Rule := ⟨"养老机构提供的服务", none, .matchRule, "养老机构基本规范等有关国家标准或者行业标准和规范",
    "养老机构基本规范等有关国家标准或者行业标准和规范", [], none⟩
theorem rule_cc23b9ca1c1b_27 (e : Evidence) :
    review check_cc23b9ca1c1b_27 e = .unmet ↔ gap check_cc23b9ca1c1b_27 e :=
  gap_iff check_cc23b9ca1c1b_27 e
example : tests check_cc23b9ca1c1b_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十四条（节选）　工程使用的材料和设施，应当符合有关质量标准和涉水产品卫生学评价要求。
符合要求核对
-/
def check_8a8a1fd97796_14 : Rule := ⟨"工程使用的材料和设施，", none, .matchRule, "有关质量标准和涉水产品卫生学评价要求",
    "有关质量标准和涉水产品卫生学评价要求", [], none⟩
theorem rule_8a8a1fd97796_14 (e : Evidence) :
    review check_8a8a1fd97796_14 e = .unmet ↔ gap check_8a8a1fd97796_14 e :=
  gap_iff check_8a8a1fd97796_14 e
example : tests check_8a8a1fd97796_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二条（节选）　本省行政区域内从事农民教育培训及其监督管理等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_5eb2087f7e16_2 : Rule := ⟨"本省行政区域内从事农民教育培训及其监督管理等活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5eb2087f7e16_2 (e : Evidence) :
    review check_5eb2087f7e16_2 e = .unmet ↔ gap check_5eb2087f7e16_2 e :=
  gap_iff check_5eb2087f7e16_2 e
example : tests check_5eb2087f7e16_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第五条（节选）　单用途预付消费卡的发行和兑付，应当遵循平等、自愿、公平、诚信的原则。
原则适用核对
-/
def check_15dd48d27e6a_5 : Rule := ⟨"单用途预付消费卡的发行和兑付，", none, .principle, "平等、自愿、公平、诚信的原则",
    "平等、自愿、公平、诚信的原则", [], none⟩
theorem rule_15dd48d27e6a_5 (e : Evidence) :
    review check_15dd48d27e6a_5 e = .unmet ↔ gap check_15dd48d27e6a_5 e :=
  gap_iff check_15dd48d27e6a_5 e
example : tests check_15dd48d27e6a_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第二条（节选）　本省行政区域内的企业、事业和民办非企业单位应当按照本条例规定，建立和推行厂务公开制度。
依规办理核对
-/
def check_f0ab8200a442_2 : Rule := ⟨"本省行政区域内的企业、事业和民办非企业单位", some "本省行政区域内", .applyRule, "本条例规定",
    "本条例规定", [], some "建立和推行厂务公开制度"⟩
theorem rule_f0ab8200a442_2 (e : Evidence) :
    review check_f0ab8200a442_2 e = .unmet ↔ gap check_f0ab8200a442_2 e :=
  gap_iff check_f0ab8200a442_2 e
example : tests check_f0ab8200a442_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第三条（节选）　实行厂务公开应当坚持实事求是、注重实效、有利于本单位发展、有利于维护职工合法权益的原则。
原则适用核对
-/
def check_f0ab8200a442_3 : Rule := ⟨"实行厂务公开", none, .principle, "实事求是、注重实效、有利于本单位发展、有利于维护职工合法权益的原则",
    "实事求是、注重实效、有利于本单位发展、有利于维护职工合法权益的原则", [], none⟩
theorem rule_f0ab8200a442_3 (e : Evidence) :
    review check_f0ab8200a442_3 e = .unmet ↔ gap check_f0ab8200a442_3 e :=
  gap_iff check_f0ab8200a442_3 e
example : tests check_f0ab8200a442_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_572ccde5d809_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_572ccde5d809_2 (e : Evidence) :
    review check_572ccde5d809_2 e = .unmet ↔ gap check_572ccde5d809_2 e :=
  gap_iff check_572ccde5d809_2 e
example : tests check_572ccde5d809_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六条（节选）　各宗教应当坚持我国宗教的中国化方向、坚持独立自主自办的原则。
原则适用核对
-/
def check_4bc68c1b298e_6 : Rule := ⟨"各宗教", none, .principle, "我国宗教的中国化方向、坚持独立自主自办的原则",
    "我国宗教的中国化方向、坚持独立自主自办的原则", [], none⟩
theorem rule_4bc68c1b298e_6 (e : Evidence) :
    review check_4bc68c1b298e_6 e = .unmet ↔ gap check_4bc68c1b298e_6 e :=
  gap_iff check_4bc68c1b298e_6 e
example : tests check_4bc68c1b298e_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二条（节选）　凡在本省行政区域内从事矿产资源开采活动的单位和个人，在矿产资源勘探和矿山设计、建设、生产、闭坑中，都必须遵守本办法。
遵守执行核对
-/
def check_921601252106_2 : Rule := ⟨"凡在本省行政区域内从事矿产资源开采活动的单位和个人，在矿产资源勘探和矿山设计、建设、生产、闭坑中，都", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_921601252106_2 (e : Evidence) :
    review check_921601252106_2 e = .unmet ↔ gap check_921601252106_2 e :=
  gap_iff check_921601252106_2 e
example : tests check_921601252106_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十二条（节选）　交通运输部门或者建设管理单位指定的临时道路应当符合行洪安全的要求。
符合要求核对
-/
def check_1f2c3ed51a00_22 : Rule := ⟨"交通运输部门或者建设管理单位指定的临时道路", none, .matchRule, "行洪安全的要求",
    "行洪安全的要求", [], none⟩
theorem rule_1f2c3ed51a00_22 (e : Evidence) :
    review check_1f2c3ed51a00_22 e = .unmet ↔ gap check_1f2c3ed51a00_22 e :=
  gap_iff check_1f2c3ed51a00_22 e
example : tests check_1f2c3ed51a00_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二条（节选）　凡在本省行政区域内的公共道路和露天公共场所举行的集会、游行、示威，必须遵守集会游行示威法和本办法。
遵守执行核对
-/
def check_2076942d25df_2 : Rule := ⟨"凡在本省行政区域内的公共道路和露天公共场所举行的集会、游行、示威，", some "本省行政区域内", .observe, "集会游行示威法和本办法",
    "集会游行示威法和本办法", [], none⟩
theorem rule_2076942d25df_2 (e : Evidence) :
    review check_2076942d25df_2 e = .unmet ↔ gap check_2076942d25df_2 e :=
  gap_iff check_2076942d25df_2 e
example : tests check_2076942d25df_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三条（节选）　标准化工作应当坚持政府引导、市场驱动、社会参与、协同推进的原则。
原则适用核对
-/
def check_b3cc62ac21d0_3 : Rule := ⟨"标准化工作", none, .principle, "政府引导、市场驱动、社会参与、协同推进的原则",
    "政府引导、市场驱动、社会参与、协同推进的原则", [], none⟩
theorem rule_b3cc62ac21d0_3 (e : Evidence) :
    review check_b3cc62ac21d0_3 e = .unmet ↔ gap check_b3cc62ac21d0_3 e :=
  gap_iff check_b3cc62ac21d0_3 e
example : tests check_b3cc62ac21d0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第二条（节选）　在本省范围内从事气象活动，应当遵守本条例。
遵守执行核对
-/
def check_5b1655f14cd9_2 : Rule := ⟨"在本省范围内从事气象活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5b1655f14cd9_2 (e : Evidence) :
    review check_5b1655f14cd9_2 e = .unmet ↔ gap check_5b1655f14cd9_2 e :=
  gap_iff check_5b1655f14cd9_2 e
example : tests check_5b1655f14cd9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第三条（节选）　水利工程设施管理与保护应当遵循政府领导、部门协同、分级负责、社会参与的原则。
原则适用核对
-/
def check_a3309b8c371f_3 : Rule := ⟨"水利工程设施管理与保护", none, .principle, "政府领导、部门协同、分级负责、社会参与的原则",
    "政府领导、部门协同、分级负责、社会参与的原则", [], none⟩
theorem rule_a3309b8c371f_3 (e : Evidence) :
    review check_a3309b8c371f_3 e = .unmet ↔ gap check_a3309b8c371f_3 e :=
  gap_iff check_a3309b8c371f_3 e
example : tests check_a3309b8c371f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二条（节选）　在本省行政区域内从事水土保持活动，应当遵守本条例。
遵守执行核对
-/
def check_bf5fd5d5fa35_2 : Rule := ⟨"在本省行政区域内从事水土保持活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bf5fd5d5fa35_2 (e : Evidence) :
    review check_bf5fd5d5fa35_2 e = .unmet ↔ gap check_bf5fd5d5fa35_2 e :=
  gap_iff check_bf5fd5d5fa35_2 e
example : tests check_bf5fd5d5fa35_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二条（节选）　经营者为消费者提供商品或者服务，应当遵守本条例。
遵守执行核对
-/
def check_f0d85173c229_2 : Rule := ⟨"经营者为消费者提供商品或者服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f0d85173c229_2 (e : Evidence) :
    review check_f0d85173c229_2 e = .unmet ↔ gap check_f0d85173c229_2 e :=
  gap_iff check_f0d85173c229_2 e
example : tests check_f0d85173c229_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十二条（节选）　超越建筑物、构筑物的物体高度或者周边延伸出的物体长度应当符合安全距离的要求。
符合要求核对
-/
def check_24a561237054_32 : Rule := ⟨"超越建筑物、构筑物的物体高度或者周边延伸出的物体长度", none, .matchRule, "安全距离的要求",
    "安全距离的要求", [], none⟩
theorem rule_24a561237054_32 (e : Evidence) :
    review check_24a561237054_32 e = .unmet ↔ gap check_24a561237054_32 e :=
  gap_iff check_24a561237054_32 e
example : tests check_24a561237054_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十三条（节选）　企业事业单位招录职工，对取得学历证书、职业培训证书或者职业资格证书的人员优先录用，录取的职工应当执行先培训后上岗的规定。
遵守执行核对
-/
def check_19d7ba6ff740_23 : Rule := ⟨"企业事业单位招录职工，对取得学历证书、职业培训证书或者职业资格证书的人员优先录用，录取的职工", none, .observe, "先培训后上岗的规定",
    "先培训后上岗的规定", [], none⟩
theorem rule_19d7ba6ff740_23 (e : Evidence) :
    review check_19d7ba6ff740_23 e = .unmet ↔ gap check_19d7ba6ff740_23 e :=
  gap_iff check_19d7ba6ff740_23 e
example : tests check_19d7ba6ff740_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二条（节选）　本省行政区域内从事能源开发、加工、转换、经营、利用、管理及其他相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_458f84237c09_2 : Rule := ⟨"本省行政区域内从事能源开发、加工、转换、经营、利用、管理及其他相关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_458f84237c09_2 (e : Evidence) :
    review check_458f84237c09_2 e = .unmet ↔ gap check_458f84237c09_2 e :=
  gap_iff check_458f84237c09_2 e
example : tests check_458f84237c09_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第三条（节选）　辐射污染防治应当坚持科学规划、安全第一、预防为主、防治结合、严格管理的原则。
原则适用核对
-/
def check_45366ff3a45e_3 : Rule := ⟨"辐射污染防治", none, .principle, "科学规划、安全第一、预防为主、防治结合、严格管理的原则",
    "科学规划、安全第一、预防为主、防治结合、严格管理的原则", [], none⟩
theorem rule_45366ff3a45e_3 (e : Evidence) :
    review check_45366ff3a45e_3 e = .unmet ↔ gap check_45366ff3a45e_3 e :=
  gap_iff check_45366ff3a45e_3 e
example : tests check_45366ff3a45e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第二条（节选）　凡在本省边境管理区范围内居住、通行、生产或者从事其他活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_1ee18854a5aa_2 : Rule := ⟨"凡在本省边境管理区范围内居住、通行、生产或者从事其他活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1ee18854a5aa_2 (e : Evidence) :
    review check_1ee18854a5aa_2 e = .unmet ↔ gap check_1ee18854a5aa_2 e :=
  gap_iff check_1ee18854a5aa_2 e
example : tests check_1ee18854a5aa_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_00d78b626194_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_00d78b626194_2 (e : Evidence) :
    review check_00d78b626194_2 e = .unmet ↔ gap check_00d78b626194_2 e :=
  gap_iff check_00d78b626194_2 e
example : tests check_00d78b626194_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十一条（节选）　地震灾后恢复重建应当遵循政府主导、社会参与和市场运作相结合的原则。
原则适用核对
-/
def check_6f8d478bc6cb_51 : Rule := ⟨"地震灾后恢复重建", none, .principle, "政府主导、社会参与和市场运作相结合的原则",
    "政府主导、社会参与和市场运作相结合的原则", [], none⟩
theorem rule_6f8d478bc6cb_51 (e : Evidence) :
    review check_6f8d478bc6cb_51 e = .unmet ↔ gap check_6f8d478bc6cb_51 e :=
  gap_iff check_6f8d478bc6cb_51 e
example : tests check_6f8d478bc6cb_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三条（节选）　凡在保护区内从事各种活动的单位和个人，必须遵守国家法律、法规有关自然保护区管理的规定和本条例。
遵守执行核对
-/
def check_1e1f4e18ed9e_3 : Rule := ⟨"凡在保护区内从事各种活动的单位和个人，", none, .observe, "国家法律、法规有关自然保护区管理的规定和本条例",
    "国家法律、法规有关自然保护区管理的规定和本条例", [], none⟩
theorem rule_1e1f4e18ed9e_3 (e : Evidence) :
    review check_1e1f4e18ed9e_3 e = .unmet ↔ gap check_1e1f4e18ed9e_3 e :=
  gap_iff check_1e1f4e18ed9e_3 e
example : tests check_1e1f4e18ed9e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
