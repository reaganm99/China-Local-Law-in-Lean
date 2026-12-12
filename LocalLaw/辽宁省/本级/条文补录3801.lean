import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第六条（节选）　常委会组成人员在常委会的各种会议上，应当遵守常委会议事规则。
遵守执行核对
-/
def check_bcef060551eb_6 : Rule := ⟨"常委会组成人员在常委会的各种会议上，", none, .observe, "常委会议事规则",
    "常委会议事规则", [], none⟩
theorem rule_bcef060551eb_6 (e : Evidence) :
    review check_bcef060551eb_6 e = .unmet ↔ gap check_bcef060551eb_6 e :=
  gap_iff check_bcef060551eb_6 e
example : tests check_bcef060551eb_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第三条（节选）　省人民代表大会常务委员会讨论、决定重大事项应当遵循坚持党的领导、人民主体地位、依法治国、围绕中心服务大局、从本省实际出发的原则。
原则适用核对
-/
def check_0912efa70dc0_3 : Rule := ⟨"省人民代表大会常务委员会讨论、决定重大事项", none, .principle, "坚持党的领导、人民主体地位、依法治国、围绕中心服务大局、从本省实际出发的原则",
    "坚持党的领导、人民主体地位、依法治国、围绕中心服务大局、从本省实际出发的原则", [], none⟩
theorem rule_0912efa70dc0_3 (e : Evidence) :
    review check_0912efa70dc0_3 e = .unmet ↔ gap check_0912efa70dc0_3 e :=
  gap_iff check_0912efa70dc0_3 e
example : tests check_0912efa70dc0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三条（节选）　企业的合法权益保护工作应当遵循依法、公正、平等和共同参与的原则。
原则适用核对
-/
def check_53e4e1419acc_3 : Rule := ⟨"企业的合法权益保护工作", none, .principle, "依法、公正、平等和共同参与的原则",
    "依法、公正、平等和共同参与的原则", [], none⟩
theorem rule_53e4e1419acc_3 (e : Evidence) :
    review check_53e4e1419acc_3 e = .unmet ↔ gap check_53e4e1419acc_3 e :=
  gap_iff check_53e4e1419acc_3 e
example : tests check_53e4e1419acc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二条（节选）　在本省行政区域内的各级机关和有关部门、单位及其工作人员履行优化营商环境职责及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_40647c718fb4_2 : Rule := ⟨"在本省行政区域内的各级机关和有关部门、单位及其工作人员履行优化营商环境职责及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_40647c718fb4_2 (e : Evidence) :
    review check_40647c718fb4_2 e = .unmet ↔ gap check_40647c718fb4_2 e :=
  gap_iff check_40647c718fb4_2 e
example : tests check_40647c718fb4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三条（节选）　全民健身事业应当遵循政府主导、社会力量推动、全民参与的原则。
原则适用核对
-/
def check_8524f5f043c9_3 : Rule := ⟨"全民健身事业", none, .principle, "政府主导、社会力量推动、全民参与的原则",
    "政府主导、社会力量推动、全民参与的原则", [], none⟩
theorem rule_8524f5f043c9_3 (e : Evidence) :
    review check_8524f5f043c9_3 e = .unmet ↔ gap check_8524f5f043c9_3 e :=
  gap_iff check_8524f5f043c9_3 e
example : tests check_8524f5f043c9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十三条（节选）　技防系统的设计、安装、验收应当符合国家标准、行业标准或者地方标准。
符合要求核对
-/
def check_e126017d3aba_13 : Rule := ⟨"技防系统的设计、安装、验收", none, .matchRule, "国家标准、行业标准或者地方标准",
    "国家标准、行业标准或者地方标准", [], none⟩
theorem rule_e126017d3aba_13 (e : Evidence) :
    review check_e126017d3aba_13 e = .unmet ↔ gap check_e126017d3aba_13 e :=
  gap_iff check_e126017d3aba_13 e
example : tests check_e126017d3aba_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三条（节选）　凡在我省行政区域内从事兽医活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_dd716b4fb974_3 : Rule := ⟨"凡在我省行政区域内从事兽医活动的单位和个人，", some "我省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_dd716b4fb974_3 (e : Evidence) :
    review check_dd716b4fb974_3 e = .unmet ↔ gap check_dd716b4fb974_3 e :=
  gap_iff check_dd716b4fb974_3 e
example : tests check_dd716b4fb974_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第二十一条（节选）　农业机械产品质量、维修质量和有偿作业质量应当执行国家标准、行业标准、地方标准或者技术规范。
遵守执行核对
-/
def check_fe950581c609_21 : Rule := ⟨"农业机械产品质量、维修质量和有偿作业质量", none, .observe, "国家标准、行业标准、地方标准或者技术规范",
    "国家标准、行业标准、地方标准或者技术规范", [], none⟩
theorem rule_fe950581c609_21 (e : Evidence) :
    review check_fe950581c609_21 e = .unmet ↔ gap check_fe950581c609_21 e :=
  gap_iff check_fe950581c609_21 e
example : tests check_fe950581c609_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三条（节选）　凡在本省辖区内从事与农业资源相关活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_fab2807a45f4_3 : Rule := ⟨"凡在本省辖区内从事与农业资源相关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fab2807a45f4_3 (e : Evidence) :
    review check_fab2807a45f4_3 e = .unmet ↔ gap check_fab2807a45f4_3 e :=
  gap_iff check_fab2807a45f4_3 e
example : tests check_fab2807a45f4_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第三条（节选）　在我省行政区域内保护、开发利用和管理地下水资源，必须遵守有关法律法规及本条例。
遵守执行核对
-/
def check_696461d51eb4_3 : Rule := ⟨"在我省行政区域内保护、开发利用和管理地下水资源，", some "我省行政区域内", .observe, "有关法律法规及本条例",
    "有关法律法规及本条例", [], none⟩
theorem rule_696461d51eb4_3 (e : Evidence) :
    review check_696461d51eb4_3 e = .unmet ↔ gap check_696461d51eb4_3 e :=
  gap_iff check_696461d51eb4_3 e
example : tests check_696461d51eb4_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十七条（节选）　对全省重点大数据项目建设所需用地，省人民政府应当根据国土空间规划优先予以保障。
办理依据核对
-/
def check_7cf02a14d973_47 : Rule := ⟨"对全省重点大数据项目建设所需用地，省人民政府", none, .basedOn, "国土空间规划",
    "国土空间规划", [], some "优先予以保障"⟩
theorem rule_7cf02a14d973_47 (e : Evidence) :
    review check_7cf02a14d973_47 e = .unmet ↔ gap check_7cf02a14d973_47 e :=
  gap_iff check_7cf02a14d973_47 e
example : tests check_7cf02a14d973_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第七条（节选）　各级体育组织选招运动员、聘任教练员、选调裁判员和组建体育运动队，应当遵循公开、平等、择优的原则。
原则适用核对
-/
def check_2b8f86fdb8d7_7 : Rule := ⟨"各级体育组织选招运动员、聘任教练员、选调裁判员和组建体育运动队，", none, .principle, "公开、平等、择优的原则",
    "公开、平等、择优的原则", [], none⟩
theorem rule_2b8f86fdb8d7_7 (e : Evidence) :
    review check_2b8f86fdb8d7_7 e = .unmet ↔ gap check_2b8f86fdb8d7_7 e :=
  gap_iff check_2b8f86fdb8d7_7 e
example : tests check_2b8f86fdb8d7_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三条（节选）　本省行政区域内设立的农民专业合作社，应当遵守《农民专业合作社法》和本办法。
遵守执行核对
-/
def check_7ce4974ab7a9_3 : Rule := ⟨"本省行政区域内设立的农民专业合作社，", some "本省行政区域内", .observe, "《农民专业合作社法》和本办法",
    "《农民专业合作社法》和本办法", [], none⟩
theorem rule_7ce4974ab7a9_3 (e : Evidence) :
    review check_7ce4974ab7a9_3 e = .unmet ↔ gap check_7ce4974ab7a9_3 e :=
  gap_iff check_7ce4974ab7a9_3 e
example : tests check_7ce4974ab7a9_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二条（节选）　在本省行政区域内开展土地的管理和监督工作，应当遵守《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和本办法。
遵守执行核对
-/
def check_95eea9813571_2 : Rule := ⟨"在本省行政区域内开展土地的管理和监督工作，", some "本省行政区域内", .observe, "《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和本办法",
    "《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和本办法", [], none⟩
theorem rule_95eea9813571_2 (e : Evidence) :
    review check_95eea9813571_2 e = .unmet ↔ gap check_95eea9813571_2 e :=
  gap_iff check_95eea9813571_2 e
example : tests check_95eea9813571_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第二条（节选）　在我省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究、气象信息传播及使用等活动，必须遵守《气象法》和本办法。
遵守执行核对
-/
def check_65e28550e7d9_2 : Rule := ⟨"在我省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究、气象信息传播及使用等活动，", some "我省行政区域内", .observe, "《气象法》和本办法",
    "《气象法》和本办法", [], none⟩
theorem rule_65e28550e7d9_2 (e : Evidence) :
    review check_65e28550e7d9_2 e = .unmet ↔ gap check_65e28550e7d9_2 e :=
  gap_iff check_65e28550e7d9_2 e
example : tests check_65e28550e7d9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二条（节选）　凡在我省境内开发、利用、保护、管理水资源，防治水害，必须遵守《水法》和本办法。
遵守执行核对
-/
def check_4f3523a4c652_2 : Rule := ⟨"凡在我省境内开发、利用、保护、管理水资源，防治水害，", none, .observe, "《水法》和本办法",
    "《水法》和本办法", [], none⟩
theorem rule_4f3523a4c652_2 (e : Evidence) :
    review check_4f3523a4c652_2 e = .unmet ↔ gap check_4f3523a4c652_2 e :=
  gap_iff check_4f3523a4c652_2 e
example : tests check_4f3523a4c652_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二条（节选）　在本省行政区域内依法从事矿产资源开采活动，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_8b7aaf407bf8_2 : Rule := ⟨"在本省行政区域内依法从事矿产资源开采活动，", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_8b7aaf407bf8_2 (e : Evidence) :
    review check_8b7aaf407bf8_2 e = .unmet ↔ gap check_8b7aaf407bf8_2 e :=
  gap_iff check_8b7aaf407bf8_2 e
example : tests check_8b7aaf407bf8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十三条（节选）　开采有沼气的矿井，必须执行瓦斯检查制度。
遵守执行核对
-/
def check_8b7aaf407bf8_23 : Rule := ⟨"开采有沼气的矿井，", none, .observe, "瓦斯检查制度",
    "瓦斯检查制度", [], none⟩
theorem rule_8b7aaf407bf8_23 (e : Evidence) :
    review check_8b7aaf407bf8_23 e = .unmet ↔ gap check_8b7aaf407bf8_23 e :=
  gap_iff check_8b7aaf407bf8_23 e
example : tests check_8b7aaf407bf8_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第二条（节选）　在我省行政区域内从事防洪以及与防洪有关的活动，必须遵守本办法。
遵守执行核对
-/
def check_74cae7631d21_2 : Rule := ⟨"在我省行政区域内从事防洪以及与防洪有关的活动，", some "我省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_74cae7631d21_2 (e : Evidence) :
    review check_74cae7631d21_2 e = .unmet ↔ gap check_74cae7631d21_2 e :=
  gap_iff check_74cae7631d21_2 e
example : tests check_74cae7631d21_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第二十三条（节选）　人力资源服务机构开展业务应当遵循合法、诚实信用、公平公开原则。
原则适用核对
-/
def check_baf4a6cf44c1_23 : Rule := ⟨"人力资源服务机构开展业务", none, .principle, "合法、诚实信用、公平公开原则",
    "合法、诚实信用、公平公开原则", [], none⟩
theorem rule_baf4a6cf44c1_23 (e : Evidence) :
    review check_baf4a6cf44c1_23 e = .unmet ↔ gap check_baf4a6cf44c1_23 e :=
  gap_iff check_baf4a6cf44c1_23 e
example : tests check_baf4a6cf44c1_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第三条（节选）　凡在我省行政区域内从事文化市场经营活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_808fd3eea8c1_3 : Rule := ⟨"凡在我省行政区域内从事文化市场经营活动的单位和个人，", some "我省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_808fd3eea8c1_3 (e : Evidence) :
    review check_808fd3eea8c1_3 e = .unmet ↔ gap check_808fd3eea8c1_3 e :=
  gap_iff check_808fd3eea8c1_3 e
example : tests check_808fd3eea8c1_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二条（节选）　凡在我省行政区域内的一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_e4c371b8f299_2 : Rule := ⟨"凡在我省行政区域内的一切单位和个人，", some "我省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e4c371b8f299_2 (e : Evidence) :
    review check_e4c371b8f299_2 e = .unmet ↔ gap check_e4c371b8f299_2 e :=
  gap_iff check_e4c371b8f299_2 e
example : tests check_e4c371b8f299_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十条（节选）　水利工程建设应当按照国家有关规定，合理确定工期并严格执行。
依规办理核对
-/
def check_9e757a629462_10 : Rule := ⟨"水利工程建设", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "合理确定工期并严格执行"⟩
theorem rule_9e757a629462_10 (e : Evidence) :
    review check_9e757a629462_10 e = .unmet ↔ gap check_9e757a629462_10 e :=
  gap_iff check_9e757a629462_10 e
example : tests check_9e757a629462_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十八条（节选）　省、市水行政主管部门应当按照国家有关规定，对下级水行政主管部门以及其他行使水行政管理职责的机构履行水利工程管理职责情况进行监督。
依规办理核对
-/
def check_9e757a629462_28 : Rule := ⟨"省、市水行政主管部门", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "对下级水行政主管部门以及其他行使水行政管理职责的机构履行水利工程管理职责情况进行监督"⟩
theorem rule_9e757a629462_28 (e : Evidence) :
    review check_9e757a629462_28 e = .unmet ↔ gap check_9e757a629462_28 e :=
  gap_iff check_9e757a629462_28 e
example : tests check_9e757a629462_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二条（节选）　在本省行政区域内从事与水土保持有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_f7223c0aa50d_2 : Rule := ⟨"在本省行政区域内从事与水土保持有关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f7223c0aa50d_2 (e : Evidence) :
    review check_f7223c0aa50d_2 e = .unmet ↔ gap check_f7223c0aa50d_2 e :=
  gap_iff check_f7223c0aa50d_2 e
example : tests check_f7223c0aa50d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十九条（节选）　水行政主管部门或者其他有关部门应当根据城乡居民生活、生产、生态用水的需要，合理安排江河上的控制性水利工程的坝、闸下最小泄流量。
办理依据核对
-/
def check_759fe2726129_19 : Rule := ⟨"水行政主管部门或者其他有关部门", none, .basedOn, "城乡居民生活、生产、生态用水的需要",
    "城乡居民生活、生产、生态用水的需要", [], some "合理安排江河上的控制性水利工程的坝、闸下最小泄流量"⟩
theorem rule_759fe2726129_19 (e : Evidence) :
    review check_759fe2726129_19 e = .unmet ↔ gap check_759fe2726129_19 e :=
  gap_iff check_759fe2726129_19 e
example : tests check_759fe2726129_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二条（节选）　在本省行政区域内从事测绘地理信息活动，应当遵守本条例。
遵守执行核对
-/
def check_fa85c2912a87_2 : Rule := ⟨"在本省行政区域内从事测绘地理信息活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fa85c2912a87_2 (e : Evidence) :
    review check_fa85c2912a87_2 e = .unmet ↔ gap check_fa85c2912a87_2 e :=
  gap_iff check_fa85c2912a87_2 e
example : tests check_fa85c2912a87_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_7a9adcfda7c8_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7a9adcfda7c8_2 (e : Evidence) :
    review check_7a9adcfda7c8_2 e = .unmet ↔ gap check_7a9adcfda7c8_2 e :=
  gap_iff check_7a9adcfda7c8_2 e
example : tests check_7a9adcfda7c8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三条（节选）　消费者合法权益的保护应当遵循国家保护、经营者自律和社会监督相结合的原则。
原则适用核对
-/
def check_7a9adcfda7c8_3 : Rule := ⟨"消费者合法权益的保护", none, .principle, "国家保护、经营者自律和社会监督相结合的原则",
    "国家保护、经营者自律和社会监督相结合的原则", [], none⟩
theorem rule_7a9adcfda7c8_3 (e : Evidence) :
    review check_7a9adcfda7c8_3 e = .unmet ↔ gap check_7a9adcfda7c8_3 e :=
  gap_iff check_7a9adcfda7c8_3 e
example : tests check_7a9adcfda7c8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第三条（节选）　在本省行政区域内从事清真食品生产、经营及其监督管理活动，应当遵守《中华人民共和国食品安全法》等有关法律、法规及本条例。
遵守执行核对
-/
def check_1fad915e71b0_3 : Rule := ⟨"在本省行政区域内从事清真食品生产、经营及其监督管理活动，", some "本省行政区域内", .observe, "《中华人民共和国食品安全法》等有关法律、法规及本条例",
    "《中华人民共和国食品安全法》等有关法律、法规及本条例", [], none⟩
theorem rule_1fad915e71b0_3 (e : Evidence) :
    review check_1fad915e71b0_3 e = .unmet ↔ gap check_1fad915e71b0_3 e :=
  gap_iff check_1fad915e71b0_3 e
example : tests check_1fad915e71b0_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第四条（节选）　渔业船舶检验，应当遵循保证质量和方便渔民的原则。
原则适用核对
-/
def check_31a9e93aeb2b_4 : Rule := ⟨"渔业船舶检验，", none, .principle, "保证质量和方便渔民的原则",
    "保证质量和方便渔民的原则", [], none⟩
theorem rule_31a9e93aeb2b_4 (e : Evidence) :
    review check_31a9e93aeb2b_4 e = .unmet ↔ gap check_31a9e93aeb2b_4 e :=
  gap_iff check_31a9e93aeb2b_4 e
example : tests check_31a9e93aeb2b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二条（节选）　在本省渔港及渔港水域范围内航行、作业、停泊的船舶和进行开发建设、石油勘探、科学研究、保护管理以及其他活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_6749f98a0a72_2 : Rule := ⟨"在本省渔港及渔港水域范围内航行、作业、停泊的船舶和进行开发建设、石油勘探、科学研究、保护管理以及其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6749f98a0a72_2 (e : Evidence) :
    review check_6749f98a0a72_2 e = .unmet ↔ gap check_6749f98a0a72_2 e :=
  gap_iff check_6749f98a0a72_2 e
example : tests check_6749f98a0a72_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第三条（节选）　物业管理应当遵循业主自治管理、专业服务、社区治理、政府监管相结合的原则。
原则适用核对
-/
def check_c717c743a0b1_3 : Rule := ⟨"物业管理", none, .principle, "业主自治管理、专业服务、社区治理、政府监管相结合的原则",
    "业主自治管理、专业服务、社区治理、政府监管相结合的原则", [], none⟩
theorem rule_c717c743a0b1_3 (e : Evidence) :
    review check_c717c743a0b1_3 e = .unmet ↔ gap check_c717c743a0b1_3 e :=
  gap_iff check_c717c743a0b1_3 e
example : tests check_c717c743a0b1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十四条（节选）　住房城乡建设主管部门或者其他有关部门应当依据相应的国家卫生标准，对新建、改建、扩建生活饮用水供水工程项目施工图设计文件进行审查。
依规办理核对
-/
def check_cbdfd8f27e8b_24 : Rule := ⟨"住房城乡建设主管部门或者其他有关部门", none, .applyRule, "相应的国家卫生标准",
    "相应的国家卫生标准", [], some "对新建、改建、扩建生活饮用水供水工程项目施工图设计文件进行审查"⟩
theorem rule_cbdfd8f27e8b_24 (e : Evidence) :
    review check_cbdfd8f27e8b_24 e = .unmet ↔ gap check_cbdfd8f27e8b_24 e :=
  gap_iff check_cbdfd8f27e8b_24 e
example : tests check_cbdfd8f27e8b_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二条（节选）　在本省行政区域内从事电信活动或者与电信有关的活动，必须遵守本条例。
遵守执行核对
-/
def check_d7c453eee350_2 : Rule := ⟨"在本省行政区域内从事电信活动或者与电信有关的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d7c453eee350_2 (e : Evidence) :
    review check_d7c453eee350_2 e = .unmet ↔ gap check_d7c453eee350_2 e :=
  gap_iff check_d7c453eee350_2 e
example : tests check_d7c453eee350_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十五条（节选）　城乡建设应当按照国家或者行业电信标准配套设置电信设施。
依规办理核对
-/
def check_d7c453eee350_25 : Rule := ⟨"城乡建设", none, .applyRule, "国家或者行业电信标准",
    "国家或者行业电信标准", [], some "配套设置电信设施"⟩
theorem rule_d7c453eee350_25 (e : Evidence) :
    review check_d7c453eee350_25 e = .unmet ↔ gap check_d7c453eee350_25 e :=
  gap_iff check_d7c453eee350_25 e
example : tests check_d7c453eee350_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第二条（节选）　在本省行政区域内从事陆上石油勘探开发活动，以及对石油勘探开发环境保护的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_3003a132e844_2 : Rule := ⟨"在本省行政区域内从事陆上石油勘探开发活动，以及对石油勘探开发环境保护的监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3003a132e844_2 (e : Evidence) :
    review check_3003a132e844_2 e = .unmet ↔ gap check_3003a132e844_2 e :=
  gap_iff check_3003a132e844_2 e
example : tests check_3003a132e844_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三条（节选）　矿山综合治理应当遵循保护优先、依法监管、政府主导、企业自治、社会参与的原则。
原则适用核对
-/
def check_df5549b40c7b_3 : Rule := ⟨"矿山综合治理", none, .principle, "保护优先、依法监管、政府主导、企业自治、社会参与的原则",
    "保护优先、依法监管、政府主导、企业自治、社会参与的原则", [], none⟩
theorem rule_df5549b40c7b_3 (e : Evidence) :
    review check_df5549b40c7b_3 e = .unmet ↔ gap check_df5549b40c7b_3 e :=
  gap_iff check_df5549b40c7b_3 e
example : tests check_df5549b40c7b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三条（节选）　本省行政区域内的行政执法机关及其行政执法人员从事行政执法活动，必须遵守本条例。
遵守执行核对
-/
def check_3c0159d4cd24_3 : Rule := ⟨"本省行政区域内的行政执法机关及其行政执法人员从事行政执法活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3c0159d4cd24_3 (e : Evidence) :
    review check_3c0159d4cd24_3 e = .unmet ↔ gap check_3c0159d4cd24_3 e :=
  gap_iff check_3c0159d4cd24_3 e
example : tests check_3c0159d4cd24_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第三条（节选）　货运车辆超限超载治理工作应当坚持政府领导、部门联动、综合治理以及源头管控与通行监管相结合的原则。
原则适用核对
-/
def check_1d06e046d1dc_3 : Rule := ⟨"货运车辆超限超载治理工作", none, .principle, "政府领导、部门联动、综合治理以及源头管控与通行监管相结合的原则",
    "政府领导、部门联动、综合治理以及源头管控与通行监管相结合的原则", [], none⟩
theorem rule_1d06e046d1dc_3 (e : Evidence) :
    review check_1d06e046d1dc_3 e = .unmet ↔ gap check_1d06e046d1dc_3 e :=
  gap_iff check_1d06e046d1dc_3 e
example : tests check_1d06e046d1dc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二条（节选）　在本省行政区域内边境、沿海地区居住、通行、生产或者从事其他活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_3f707828146f_2 : Rule := ⟨"在本省行政区域内边境、沿海地区居住、通行、生产或者从事其他活动的组织和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3f707828146f_2 (e : Evidence) :
    review check_3f707828146f_2 e = .unmet ↔ gap check_3f707828146f_2 e :=
  gap_iff check_3f707828146f_2 e
example : tests check_3f707828146f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第二十八条（节选）　邮政企业、快递企业销售或者免费为用户提供的信封、包装箱等封装用品应当符合国家标准或者行业标准。
符合要求核对
-/
def check_d654b16c1caf_28 : Rule := ⟨"邮政企业、快递企业销售或者免费为用户提供的信封、包装箱等封装用品", none, .matchRule, "国家标准或者行业标准",
    "国家标准或者行业标准", [], none⟩
theorem rule_d654b16c1caf_28 (e : Evidence) :
    review check_d654b16c1caf_28 e = .unmet ↔ gap check_d654b16c1caf_28 e :=
  gap_iff check_d654b16c1caf_28 e
example : tests check_d654b16c1caf_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十二条（节选）　当地人民政府应当按照地震应急预案，组织有关部门做好震情监测、重点单位的抗震防护、居民避震疏散、应急物资调配、地震应急知识和避险技能的宣传等应急防范和抗震救灾准备工作。
依规办理核对
-/
def check_9b485d3d8e26_32 : Rule := ⟨"当地人民政府", none, .applyRule, "地震应急预案",
    "地震应急预案", [], some "组织有关部门做好震情监测、重点单位的抗震防护、居民避震疏散、应急物资调配、地震应急知识和避险技能的宣传等应急防范和抗震救灾准备工作"⟩
theorem rule_9b485d3d8e26_32 (e : Evidence) :
    review check_9b485d3d8e26_32 e = .unmet ↔ gap check_9b485d3d8e26_32 e :=
  gap_iff check_9b485d3d8e26_32 e
example : tests check_9b485d3d8e26_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
