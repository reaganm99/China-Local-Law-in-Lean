import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二条（节选）　在本省行政区域的通航水域从事经营性交通运输、渡口渡运以及相关的安全管理活动，应当遵守本条例。
遵守执行核对
-/
def check_2916068213cd_2 : Rule := ⟨"在本省行政区域的通航水域从事经营性交通运输、渡口渡运以及相关的安全管理活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2916068213cd_2 (e : Evidence) :
    review check_2916068213cd_2 e = .unmet ↔ gap check_2916068213cd_2 e :=
  gap_iff check_2916068213cd_2 e
example : tests check_2916068213cd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第三条（节选）　人力资源市场活动应当遵循诚信、平等、自愿、公开的原则。
原则适用核对
-/
def check_06004adb6b71_3 : Rule := ⟨"人力资源市场活动", none, .principle, "诚信、平等、自愿、公开的原则",
    "诚信、平等、自愿、公开的原则", [], none⟩
theorem rule_06004adb6b71_3 (e : Evidence) :
    review check_06004adb6b71_3 e = .unmet ↔ gap check_06004adb6b71_3 e :=
  gap_iff check_06004adb6b71_3 e
example : tests check_06004adb6b71_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第九条（节选）　提请常务委员会会议审议的专项工作报告等会议材料，应当符合会议文件规范要求。
符合要求核对
-/
def check_6c4c3da238b9_9 : Rule := ⟨"提请常务委员会会议审议的专项工作报告等会议材料，", none, .matchRule, "会议文件规范要求",
    "会议文件规范要求", [], none⟩
theorem rule_6c4c3da238b9_9 (e : Evidence) :
    review check_6c4c3da238b9_9 e = .unmet ↔ gap check_6c4c3da238b9_9 e :=
  gap_iff check_6c4c3da238b9_9 e
example : tests check_6c4c3da238b9_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二条（节选）　在本省行政区域内从事农业机械生产、销售、使用、维修和农业机械科研、鉴定、推广、技术培训、安全监理以及有关的管理活动，应当遵守本条例。
遵守执行核对
-/
def check_45a90e957fdf_2 : Rule := ⟨"在本省行政区域内从事农业机械生产、销售、使用、维修和农业机械科研、鉴定、推广、技术培训、安全监理以及有关的管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_45a90e957fdf_2 (e : Evidence) :
    review check_45a90e957fdf_2 e = .unmet ↔ gap check_45a90e957fdf_2 e :=
  gap_iff check_45a90e957fdf_2 e
example : tests check_45a90e957fdf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三条（节选）　农业环境保护应当坚持统一规划、预防为主、防治结合和谁污染谁治理的原则。
原则适用核对
-/
def check_0da9261f43f9_3 : Rule := ⟨"农业环境保护", none, .principle, "统一规划、预防为主、防治结合和谁污染谁治理的原则",
    "统一规划、预防为主、防治结合和谁污染谁治理的原则", [], none⟩
theorem rule_0da9261f43f9_3 (e : Evidence) :
    review check_0da9261f43f9_3 e = .unmet ↔ gap check_0da9261f43f9_3 e :=
  gap_iff check_0da9261f43f9_3 e
example : tests check_0da9261f43f9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二条（节选）　在本省行政区域内从事公路规划、建设、养护、经营、使用和管理，必须遵守本办法。
遵守执行核对
-/
def check_34628f8b2e6d_2 : Rule := ⟨"在本省行政区域内从事公路规划、建设、养护、经营、使用和管理，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_34628f8b2e6d_2 (e : Evidence) :
    review check_34628f8b2e6d_2 e = .unmet ↔ gap check_34628f8b2e6d_2 e :=
  gap_iff check_34628f8b2e6d_2 e
example : tests check_34628f8b2e6d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二条（节选）　本省行政区域内农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地和荒山、荒丘、荒沟、荒滩(洲)，以及其他依法用于农业的土地的承包，应当遵守本办法。
遵守执行核对
-/
def check_48c22238d545_2 : Rule := ⟨"本省行政区域内农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地和荒山、荒丘、荒沟、荒滩(洲)，以及其他依法用于农业的土地的承包，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_48c22238d545_2 (e : Evidence) :
    review check_48c22238d545_2 e = .unmet ↔ gap check_48c22238d545_2 e :=
  gap_iff check_48c22238d545_2 e
example : tests check_48c22238d545_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二条（节选）　本省行政区域内制定、修改和实施城乡规划、在规划区内进行建设及其监督管理，应当遵守本办法。
遵守执行核对
-/
def check_b1c5fb2e22f5_2 : Rule := ⟨"本省行政区域内制定、修改和实施城乡规划、在规划区内进行建设及其监督管理，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_b1c5fb2e22f5_2 (e : Evidence) :
    review check_b1c5fb2e22f5_2 e = .unmet ↔ gap check_b1c5fb2e22f5_2 e :=
  gap_iff check_b1c5fb2e22f5_2 e
example : tests check_b1c5fb2e22f5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、服务、信息传播和气象灾害防御、气候资源利用、气象科学技术研究、气象设施建设等活动，应当遵守本办法。
遵守执行核对
-/
def check_33a8cb61dc35_2 : Rule := ⟨"在本省行政区域内从事气象探测、预报、服务、信息传播和气象灾害防御、气候资源利用、气象科学技术研究、气象设施建设等活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_33a8cb61dc35_2 (e : Evidence) :
    review check_33a8cb61dc35_2 e = .unmet ↔ gap check_33a8cb61dc35_2 e :=
  gap_iff check_33a8cb61dc35_2 e
example : tests check_33a8cb61dc35_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第二条（节选）　在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，应当遵守本办法。
遵守执行核对
-/
def check_45418695b22d_2 : Rule := ⟨"在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_45418695b22d_2 (e : Evidence) :
    review check_45418695b22d_2 e = .unmet ↔ gap check_45418695b22d_2 e :=
  gap_iff check_45418695b22d_2 e
example : tests check_45418695b22d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二条（节选）　在本省行政区域内从事矿山设计、建设、开采和矿山安全监督、管理，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_fd41d37ee818_2 : Rule := ⟨"在本省行政区域内从事矿山设计、建设、开采和矿山安全监督、管理，", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_fd41d37ee818_2 (e : Evidence) :
    review check_fd41d37ee818_2 e = .unmet ↔ gap check_fd41d37ee818_2 e :=
  gap_iff check_fd41d37ee818_2 e
example : tests check_fd41d37ee818_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都应当遵守本办法。
遵守执行核对
-/
def check_bd2f37a387fe_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_bd2f37a387fe_2 (e : Evidence) :
    review check_bd2f37a387fe_2 e = .unmet ↔ gap check_bd2f37a387fe_2 e :=
  gap_iff check_bd2f37a387fe_2 e
example : tests check_bd2f37a387fe_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二条（节选）　在本省行政区域内从事高等教育活动，必须遵守本办法。
遵守执行核对
-/
def check_d743c0f69e36_2 : Rule := ⟨"在本省行政区域内从事高等教育活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_d743c0f69e36_2 (e : Evidence) :
    review check_d743c0f69e36_2 e = .unmet ↔ gap check_d743c0f69e36_2 e :=
  gap_iff check_d743c0f69e36_2 e
example : tests check_d743c0f69e36_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十四条（节选）　开发区引入的企业或者项目应当符合开发区的产业发展方向、功能定位等要求。
符合要求核对
-/
def check_119c4f63454a_14 : Rule := ⟨"开发区引入的企业或者项目", none, .matchRule, "开发区的产业发展方向、功能定位等要求",
    "开发区的产业发展方向、功能定位等要求", [], none⟩
theorem rule_119c4f63454a_14 (e : Evidence) :
    review check_119c4f63454a_14 e = .unmet ↔ gap check_119c4f63454a_14 e :=
  gap_iff check_119c4f63454a_14 e
example : tests check_119c4f63454a_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三条（节选）　洞庭湖保护应当遵循科学规划、生态优先、绿色发展、系统治理和公众参与原则。
原则适用核对
-/
def check_d5d34d1941fb_3 : Rule := ⟨"洞庭湖保护", none, .principle, "科学规划、生态优先、绿色发展、系统治理和公众参与原则",
    "科学规划、生态优先、绿色发展、系统治理和公众参与原则", [], none⟩
theorem rule_d5d34d1941fb_3 (e : Evidence) :
    review check_d5d34d1941fb_3 e = .unmet ↔ gap check_d5d34d1941fb_3 e :=
  gap_iff check_d5d34d1941fb_3 e
example : tests check_d5d34d1941fb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二条（节选）　在洞庭湖区从事水资源利用、水资源保护、水工程管理及相关活动，应当遵守本条例。
遵守执行核对
-/
def check_ef5783cf724e_2 : Rule := ⟨"在洞庭湖区从事水资源利用、水资源保护、水工程管理及相关活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ef5783cf724e_2 (e : Evidence) :
    review check_ef5783cf724e_2 e = .unmet ↔ gap check_ef5783cf724e_2 e :=
  gap_iff check_ef5783cf724e_2 e
example : tests check_ef5783cf724e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二条（节选）　在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，应当遵守本条例。
遵守执行核对
-/
def check_9f50402cc913_2 : Rule := ⟨"在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9f50402cc913_2 (e : Evidence) :
    review check_9f50402cc913_2 e = .unmet ↔ gap check_9f50402cc913_2 e :=
  gap_iff check_9f50402cc913_2 e
example : tests check_9f50402cc913_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_9719d3949c56_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9719d3949c56_2 (e : Evidence) :
    review check_9719d3949c56_2 e = .unmet ↔ gap check_9719d3949c56_2 e :=
  gap_iff check_9719d3949c56_2 e
example : tests check_9719d3949c56_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二条（节选）　在本省行政区域内从事道路运输经营、道路运输相关业务以及道路运输管理，应当遵守本条例。
遵守执行核对
-/
def check_64b038802951_2 : Rule := ⟨"在本省行政区域内从事道路运输经营、道路运输相关业务以及道路运输管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_64b038802951_2 (e : Evidence) :
    review check_64b038802951_2 e = .unmet ↔ gap check_64b038802951_2 e :=
  gap_iff check_64b038802951_2 e
example : tests check_64b038802951_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第二条（节选）　在本省行政区域内从事邮政业规划、建设、服务、经营、管理、监督等活动，应当遵守本条例。
遵守执行核对
-/
def check_02f218506635_2 : Rule := ⟨"在本省行政区域内从事邮政业规划、建设、服务、经营、管理、监督等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_02f218506635_2 (e : Evidence) :
    review check_02f218506635_2 e = .unmet ↔ gap check_02f218506635_2 e :=
  gap_iff check_02f218506635_2 e
example : tests check_02f218506635_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十九条（节选）　驾驶机动车通过铁路道口、上跨铁路道路桥梁或者通过下穿铁路桥梁、涵洞的道路，应当遵守限载、限高、限宽、限长、限速等通行规定。
遵守执行核对
-/
def check_ae299a7a036a_29 : Rule := ⟨"驾驶机动车通过铁路道口、上跨铁路道路桥梁或者通过下穿铁路桥梁、涵洞的道路，", none, .observe, "限载、限高、限宽、限长、限速等通行规定",
    "限载、限高、限宽、限长、限速等通行规定", [], none⟩
theorem rule_ae299a7a036a_29 (e : Evidence) :
    review check_ae299a7a036a_29 e = .unmet ↔ gap check_ae299a7a036a_29 e :=
  gap_iff check_ae299a7a036a_29 e
example : tests check_ae299a7a036a_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第三条（节选）　自创区建设应当坚持省统筹、市建设和区域协同、部门协作原则。
原则适用核对
-/
def check_92f6502760a3_3 : Rule := ⟨"自创区建设", none, .principle, "省统筹、市建设和区域协同、部门协作原则",
    "省统筹、市建设和区域协同、部门协作原则", [], none⟩
theorem rule_92f6502760a3_3 (e : Evidence) :
    review check_92f6502760a3_3 e = .unmet ↔ gap check_92f6502760a3_3 e :=
  gap_iff check_92f6502760a3_3 e
example : tests check_92f6502760a3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第二条（节选）　在本省行政区域内从事雷电和雷电灾害的研究、监测、预警预报、防护，雷电灾害的调查、鉴定和评估等活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_b42ffe59787e_2 : Rule := ⟨"在本省行政区域内从事雷电和雷电灾害的研究、监测、预警预报、防护，雷电灾害的调查、鉴定和评估等活动及其监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b42ffe59787e_2 (e : Evidence) :
    review check_b42ffe59787e_2 e = .unmet ↔ gap check_b42ffe59787e_2 e :=
  gap_iff check_b42ffe59787e_2 e
example : tests check_b42ffe59787e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第四条（节选）　非税收入管理应当遵循依法、公开、高效、便民原则。
原则适用核对
-/
def check_a3755dbfc8d0_4 : Rule := ⟨"非税收入管理", none, .principle, "依法、公开、高效、便民原则",
    "依法、公开、高效、便民原则", [], none⟩
theorem rule_a3755dbfc8d0_4 (e : Evidence) :
    review check_a3755dbfc8d0_4 e = .unmet ↔ gap check_a3755dbfc8d0_4 e :=
  gap_iff check_a3755dbfc8d0_4 e
example : tests check_a3755dbfc8d0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二十一条（节选）　小餐饮销售的预包装食品应当符合预包装食品标签标识相关规定。
符合要求核对
-/
def check_8f5076f2d086_21 : Rule := ⟨"小餐饮销售的预包装食品", none, .matchRule, "预包装食品标签标识相关规定",
    "预包装食品标签标识相关规定", [], none⟩
theorem rule_8f5076f2d086_21 (e : Evidence) :
    review check_8f5076f2d086_21 e = .unmet ↔ gap check_8f5076f2d086_21 e :=
  gap_iff check_8f5076f2d086_21 e
example : tests check_8f5076f2d086_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
