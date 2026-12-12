import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三条（节选）　人力资源市场活动应当遵循合法、诚信、公开、平等的原则。
原则适用核对
-/
def check_be873c80843f_3 : Rule := ⟨"人力资源市场活动", none, .principle, "合法、诚信、公开、平等的原则",
    "合法、诚信、公开、平等的原则", [], none⟩
theorem rule_be873c80843f_3 (e : Evidence) :
    review check_be873c80843f_3 e = .unmet ↔ gap check_be873c80843f_3 e :=
  gap_iff check_be873c80843f_3 e
example : tests check_be873c80843f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四条（节选）　公路发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、节能降耗、建设改造与养护管理并重的原则。
原则适用核对
-/
def check_e82a8b2dd0b1_4 : Rule := ⟨"公路发展", none, .principle, "全面规划、合理布局、确保质量、保障畅通、保护环境、节能降耗、建设改造与养护管理并重的原则",
    "全面规划、合理布局、确保质量、保障畅通、保护环境、节能降耗、建设改造与养护管理并重的原则", [], none⟩
theorem rule_e82a8b2dd0b1_4 (e : Evidence) :
    review check_e82a8b2dd0b1_4 e = .unmet ↔ gap check_e82a8b2dd0b1_4 e :=
  gap_iff check_e82a8b2dd0b1_4 e
example : tests check_e82a8b2dd0b1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第五十条（节选）　在公路上行驶的车辆的轴载质量应当符合公路工程技术标准要求。
符合要求核对
-/
def check_e82a8b2dd0b1_50 : Rule := ⟨"在公路上行驶的车辆的轴载质量", none, .matchRule, "公路工程技术标准要求",
    "公路工程技术标准要求", [], none⟩
theorem rule_e82a8b2dd0b1_50 (e : Evidence) :
    review check_e82a8b2dd0b1_50 e = .unmet ↔ gap check_e82a8b2dd0b1_50 e :=
  gap_iff check_e82a8b2dd0b1_50 e
example : tests check_e82a8b2dd0b1_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十四条（节选）　校长应当符合国家和自治区规定的任职条件。
符合要求核对
-/
def check_b7c3d480147a_24 : Rule := ⟨"校长", none, .matchRule, "国家和自治区规定的任职条件",
    "国家和自治区规定的任职条件", [], none⟩
theorem rule_b7c3d480147a_24 (e : Evidence) :
    review check_b7c3d480147a_24 e = .unmet ↔ gap check_b7c3d480147a_24 e :=
  gap_iff check_b7c3d480147a_24 e
example : tests check_b7c3d480147a_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五条（节选）　未成年人保护，应当坚持最有利于未成年人的原则。
原则适用核对
-/
def check_4bf38e4a815f_5 : Rule := ⟨"未成年人保护，", none, .principle, "最有利于未成年人的原则",
    "最有利于未成年人的原则", [], none⟩
theorem rule_4bf38e4a815f_5 (e : Evidence) :
    review check_4bf38e4a815f_5 e = .unmet ↔ gap check_4bf38e4a815f_5 e :=
  gap_iff check_4bf38e4a815f_5 e
example : tests check_4bf38e4a815f_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三条（节选）　自治区行政区域内从事有关档案活动的国家机关、社会团体、企业事业单位及其他组织和个人，应当遵守本办法。
遵守执行核对
-/
def check_2baa97a9bbce_3 : Rule := ⟨"自治区行政区域内从事有关档案活动的国家机关、社会团体、企业事业单位及其他组织和个人，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_2baa97a9bbce_3 (e : Evidence) :
    review check_2baa97a9bbce_3 e = .unmet ↔ gap check_2baa97a9bbce_3 e :=
  gap_iff check_2baa97a9bbce_3 e
example : tests check_2baa97a9bbce_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十四条（节选）　外国组织或者外国人利用已开放的档案，应当遵守国家有关法律、法规的规定。
遵守执行核对
-/
def check_2baa97a9bbce_44 : Rule := ⟨"外国组织或者外国人利用已开放的档案，", none, .observe, "国家有关法律、法规的规定",
    "国家有关法律、法规的规定", [], none⟩
theorem rule_2baa97a9bbce_44 (e : Evidence) :
    review check_2baa97a9bbce_44 e = .unmet ↔ gap check_2baa97a9bbce_44 e :=
  gap_iff check_2baa97a9bbce_44 e
example : tests check_2baa97a9bbce_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十条（节选）　取得采伐许可证采伐林木的单位和个人应当按照有关规定完成更新造林任务。
依规办理核对
-/
def check_e48b5233847f_40 : Rule := ⟨"取得采伐许可证采伐林木的单位和个人", none, .applyRule, "有关规定",
    "有关规定", [], some "完成更新造林任务"⟩
theorem rule_e48b5233847f_40 (e : Evidence) :
    review check_e48b5233847f_40 e = .unmet ↔ gap check_e48b5233847f_40 e :=
  gap_iff check_e48b5233847f_40 e
example : tests check_e48b5233847f_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二条（节选）　在自治区行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，应当遵守本办法。
遵守执行核对
-/
def check_e236ca883642_2 : Rule := ⟨"在自治区行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_e236ca883642_2 (e : Evidence) :
    review check_e236ca883642_2 e = .unmet ↔ gap check_e236ca883642_2 e :=
  gap_iff check_e236ca883642_2 e
example : tests check_e236ca883642_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本办法。
遵守执行核对
-/
def check_eb986fca3ed3_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_eb986fca3ed3_2 (e : Evidence) :
    review check_eb986fca3ed3_2 e = .unmet ↔ gap check_eb986fca3ed3_2 e :=
  gap_iff check_eb986fca3ed3_2 e
example : tests check_eb986fca3ed3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二条（节选）　在自治区行政区域内从事养殖、捕捞水生动物、水生植物等渔业生产活动的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_aa2f8c3a4e9c_2 : Rule := ⟨"在自治区行政区域内从事养殖、捕捞水生动物、水生植物等渔业生产活动的单位和个人，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_aa2f8c3a4e9c_2 (e : Evidence) :
    review check_aa2f8c3a4e9c_2 e = .unmet ↔ gap check_aa2f8c3a4e9c_2 e :=
  gap_iff check_aa2f8c3a4e9c_2 e
example : tests check_aa2f8c3a4e9c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二条（节选）　凡在西藏自治区行政区域内从事矿产资源开采活动的单位和个人必须遵守本办法。
遵守执行核对
-/
def check_6dd67b2d6b66_2 : Rule := ⟨"凡在西藏自治区行政区域内从事矿产资源开采活动的单位和个人", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_6dd67b2d6b66_2 (e : Evidence) :
    review check_6dd67b2d6b66_2 e = .unmet ↔ gap check_6dd67b2d6b66_2 e :=
  gap_iff check_6dd67b2d6b66_2 e
example : tests check_6dd67b2d6b66_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十一条（节选）　重点国土绿化项目、政府投资或者以政府投资为主的国土绿化项目，应当根据林业和草原主管部门制定的方案，优先使用乡土林草良种。
办理依据核对
-/
def check_ff32757226c4_31 : Rule := ⟨"重点国土绿化项目、政府投资或者以政府投资为主的国土绿化项目，", none, .basedOn, "林业和草原主管部门制定的方案",
    "林业和草原主管部门制定的方案", [], some "优先使用乡土林草良种"⟩
theorem rule_ff32757226c4_31 (e : Evidence) :
    review check_ff32757226c4_31 e = .unmet ↔ gap check_ff32757226c4_31 e :=
  gap_iff check_ff32757226c4_31 e
example : tests check_ff32757226c4_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二条（节选）　在自治区行政区域内从事防洪及与防洪有关的一切活动应当遵守《防洪法》和本办法。
遵守执行核对
-/
def check_ccf0a55f88fc_2 : Rule := ⟨"在自治区行政区域内从事防洪及与防洪有关的一切活动", some "自治区行政区域内", .observe, "《防洪法》和本办法",
    "《防洪法》和本办法", [], none⟩
theorem rule_ccf0a55f88fc_2 (e : Evidence) :
    review check_ccf0a55f88fc_2 e = .unmet ↔ gap check_ccf0a55f88fc_2 e :=
  gap_iff check_ccf0a55f88fc_2 e
example : tests check_ccf0a55f88fc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十六条（节选）　地震应急与救援工作应当坚持政府统一领导、分级分部门负责、属地管理为主、协调联动的原则。
原则适用核对
-/
def check_c8a4fd7ea7a5_46 : Rule := ⟨"地震应急与救援工作", none, .principle, "政府统一领导、分级分部门负责、属地管理为主、协调联动的原则",
    "政府统一领导、分级分部门负责、属地管理为主、协调联动的原则", [], none⟩
theorem rule_c8a4fd7ea7a5_46 (e : Evidence) :
    review check_c8a4fd7ea7a5_46 e = .unmet ↔ gap check_c8a4fd7ea7a5_46 e :=
  gap_iff check_c8a4fd7ea7a5_46 e
example : tests check_c8a4fd7ea7a5_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二条（节选）　凡在西藏自治区行政区域内的公共道路和露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_c081b77cdcfa_2 : Rule := ⟨"凡在西藏自治区行政区域内的公共道路和露天公共场所举行集会、游行、示威，", none, .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_c081b77cdcfa_2 (e : Evidence) :
    review check_c081b77cdcfa_2 e = .unmet ↔ gap check_c081b77cdcfa_2 e :=
  gap_iff check_c081b77cdcfa_2 e
example : tests check_c081b77cdcfa_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二条（节选）　在自治区行政区域内从事建筑活动，实施对建筑市场的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_06ac4c5cfcec_2 : Rule := ⟨"在自治区行政区域内从事建筑活动，实施对建筑市场的监督管理，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_06ac4c5cfcec_2 (e : Evidence) :
    review check_06ac4c5cfcec_2 e = .unmet ↔ gap check_06ac4c5cfcec_2 e :=
  gap_iff check_06ac4c5cfcec_2 e
example : tests check_06ac4c5cfcec_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二条（节选）　在自治区行政区域内从事建设工程的新建、扩建、改建和拆除等有关活动的安全生产以及实施对建设工程安全生产的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_0fc350cb0dbe_2 : Rule := ⟨"在自治区行政区域内从事建设工程的新建、扩建、改建和拆除等有关活动的安全生产以及实施对建设工程安全生产的监督管理，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0fc350cb0dbe_2 (e : Evidence) :
    review check_0fc350cb0dbe_2 e = .unmet ↔ gap check_0fc350cb0dbe_2 e :=
  gap_iff check_0fc350cb0dbe_2 e
example : tests check_0fc350cb0dbe_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二条（节选）　在自治区行政区域内从事文化经营、管理活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_b62d991f8e76_2 : Rule := ⟨"在自治区行政区域内从事文化经营、管理活动的单位和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b62d991f8e76_2 (e : Evidence) :
    review check_b62d991f8e76_2 e = .unmet ↔ gap check_b62d991f8e76_2 e :=
  gap_iff check_b62d991f8e76_2 e
example : tests check_b62d991f8e76_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十三条（节选）　设置、使用无线电台（站）的单位或者个人，应当按照国家有关环境保护的规定，采取必要措施防止无线电波发射产生的电磁辐射污染环境。
依规办理核对
-/
def check_0bb85db506d1_43 : Rule := ⟨"设置、使用无线电台（站）的单位或者个人，", none, .applyRule, "国家有关环境保护的规定",
    "国家有关环境保护的规定", [], some "采取必要措施防止无线电波发射产生的电磁辐射污染环境"⟩
theorem rule_0bb85db506d1_43 (e : Evidence) :
    review check_0bb85db506d1_43 e = .unmet ↔ gap check_0bb85db506d1_43 e :=
  gap_iff check_0bb85db506d1_43 e
example : tests check_0bb85db506d1_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四条（节选）　民用机场保护应当遵循安全第一、预防为主、科学保护、人人有责的原则。
原则适用核对
-/
def check_655d09f74285_4 : Rule := ⟨"民用机场保护", none, .principle, "安全第一、预防为主、科学保护、人人有责的原则",
    "安全第一、预防为主、科学保护、人人有责的原则", [], none⟩
theorem rule_655d09f74285_4 (e : Evidence) :
    review check_655d09f74285_4 e = .unmet ↔ gap check_655d09f74285_4 e :=
  gap_iff check_655d09f74285_4 e
example : tests check_655d09f74285_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第二条（节选）　在自治区行政区域内从事气候资源监测、区划、评价、开发利用和保护等活动，应当遵守本条例。
遵守执行核对
-/
def check_94a51d5fa0e1_2 : Rule := ⟨"在自治区行政区域内从事气候资源监测、区划、评价、开发利用和保护等活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_94a51d5fa0e1_2 (e : Evidence) :
    review check_94a51d5fa0e1_2 e = .unmet ↔ gap check_94a51d5fa0e1_2 e :=
  gap_iff check_94a51d5fa0e1_2 e
example : tests check_94a51d5fa0e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二条（节选）　在自治区行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究等活动，应当遵守本条例。
遵守执行核对
-/
def check_dab0a617fa17_2 : Rule := ⟨"在自治区行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究等活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_dab0a617fa17_2 (e : Evidence) :
    review check_dab0a617fa17_2 e = .unmet ↔ gap check_dab0a617fa17_2 e :=
  gap_iff check_dab0a617fa17_2 e
example : tests check_dab0a617fa17_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二条（节选）　在自治区行政区域内从事矿产资源勘查、开发利用的单位和个人及地矿监管部门，必须遵守本条例。
遵守执行核对
-/
def check_94352a7cabee_2 : Rule := ⟨"在自治区行政区域内从事矿产资源勘查、开发利用的单位和个人及地矿监管部门，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_94352a7cabee_2 (e : Evidence) :
    review check_94352a7cabee_2 e = .unmet ↔ gap check_94352a7cabee_2 e :=
  gap_iff check_94352a7cabee_2 e
example : tests check_94352a7cabee_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二条（节选）　在自治区行政区域内开展行政执法监督工作，应当遵守本条例。
遵守执行核对
-/
def check_d6e4d08b4c84_2 : Rule := ⟨"在自治区行政区域内开展行政执法监督工作，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d6e4d08b4c84_2 (e : Evidence) :
    review check_d6e4d08b4c84_2 e = .unmet ↔ gap check_d6e4d08b4c84_2 e :=
  gap_iff check_d6e4d08b4c84_2 e
example : tests check_d6e4d08b4c84_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二条（节选）　在自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_cd73cbb174f5_2 : Rule := ⟨"在自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cd73cbb174f5_2 (e : Evidence) :
    review check_cd73cbb174f5_2 e = .unmet ↔ gap check_cd73cbb174f5_2 e :=
  gap_iff check_cd73cbb174f5_2 e
example : tests check_cd73cbb174f5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
