import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十一条（节选）　学校应当按规定组织教师参加培训，
行动与明示依据核对
-/
def check_6d460a97e7f6_31 : Rule := ⟨"学校", .reference, "按规定", "组织教师参加培训"⟩
theorem rule_6d460a97e7f6_31 (e : Evidence) :
    review check_6d460a97e7f6_31 e = .met ↔ fulfilled check_6d460a97e7f6_31 e :=
  met_iff check_6d460a97e7f6_31 e
example : tests check_6d460a97e7f6_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十二条（节选）　教师应当依法维护学生的合法权益，
行动合法性核对
-/
def check_6d460a97e7f6_32 : Rule := ⟨"教师", .lawful, "依法", "维护学生的合法权益"⟩
theorem rule_6d460a97e7f6_32 (e : Evidence) :
    review check_6d460a97e7f6_32 e = .met ↔ fulfilled check_6d460a97e7f6_32 e :=
  met_iff check_6d460a97e7f6_32 e
example : tests check_6d460a97e7f6_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第四十一条（节选）　从业单位的质量安全管理部门以及管理人员应当依法履行质量安全管理职责，
行动合法性核对
-/
def check_88fe87251209_41 : Rule := ⟨"从业单位的质量安全管理部门以及管理人员", .lawful, "依法", "履行质量安全管理职责"⟩
theorem rule_88fe87251209_41 (e : Evidence) :
    review check_88fe87251209_41 e = .met ↔ fulfilled check_88fe87251209_41 e :=
  met_iff check_88fe87251209_41 e
example : tests check_88fe87251209_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十八条（节选）　用人单位招用超过法定退休年龄的劳动者，应当依法保障劳动者获得劳动报酬、休息休假、劳动安全卫生、工伤保障等权益。
行动合法性核对
-/
def check_863a85107256_38 : Rule := ⟨"用人单位招用超过法定退休年龄的劳动者，", .lawful, "依法", "保障劳动者获得劳动报酬、休息休假、劳动安全卫生、工伤保障等权益"⟩
theorem rule_863a85107256_38 (e : Evidence) :
    review check_863a85107256_38 e = .met ↔ fulfilled check_863a85107256_38 e :=
  met_iff check_863a85107256_38 e
example : tests check_863a85107256_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_a8dc95d80edd_50 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_a8dc95d80edd_50 (e : Evidence) :
    review check_a8dc95d80edd_50 e = .met ↔ fulfilled check_a8dc95d80edd_50 e :=
  met_iff check_a8dc95d80edd_50 e
example : tests check_a8dc95d80edd_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十七条（节选）　常委会组成人员在外事活动中，应当严格遵守有关纪律和规定，
办理程度核对
-/
def check_fca926bf7974_17 : Rule := ⟨"常委会组成人员在外事活动中，", .quality, "严格", "遵守有关纪律和规定"⟩
theorem rule_fca926bf7974_17 (e : Evidence) :
    review check_fca926bf7974_17 e = .met ↔ fulfilled check_fca926bf7974_17 e :=
  met_iff check_fca926bf7974_17 e
example : tests check_fca926bf7974_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_4a0f2003a56d_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_4a0f2003a56d_5 (e : Evidence) :
    review check_4a0f2003a56d_5 e = .met ↔ fulfilled check_4a0f2003a56d_5 e :=
  met_iff check_4a0f2003a56d_5 e
example : tests check_4a0f2003a56d_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十五条（节选）　省人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_5c39907991c8_25 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_5c39907991c8_25 (e : Evidence) :
    review check_5c39907991c8_25 e = .met ↔ fulfilled check_5c39907991c8_25 e :=
  met_iff check_5c39907991c8_25 e
example : tests check_5c39907991c8_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十条（节选）　散装水泥管理机构应当依法检查、核实袋装水泥销售量和使用量；
行动合法性核对
-/
def check_c40d9fef15ef_20 : Rule := ⟨"散装水泥管理机构", .lawful, "依法", "检查、核实袋装水泥销售量和使用量"⟩
theorem rule_c40d9fef15ef_20 (e : Evidence) :
    review check_c40d9fef15ef_20 e = .met ↔ fulfilled check_c40d9fef15ef_20 e :=
  met_iff check_c40d9fef15ef_20 e
example : tests check_c40d9fef15ef_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第五条（节选）　革命老区应当充分利用扶持政策，
办理程度核对
-/
def check_c2f246ebaae2_5 : Rule := ⟨"革命老区", .quality, "充分", "利用扶持政策"⟩
theorem rule_c2f246ebaae2_5 (e : Evidence) :
    review check_c2f246ebaae2_5 e = .met ↔ fulfilled check_c2f246ebaae2_5 e :=
  met_iff check_c2f246ebaae2_5 e
example : tests check_c2f246ebaae2_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十七条（节选）　有关单位应当依法予以协助。
行动合法性核对
-/
def check_d97fede34703_37 : Rule := ⟨"有关单位", .lawful, "依法", "予以协助"⟩
theorem rule_d97fede34703_37 (e : Evidence) :
    review check_d97fede34703_37 e = .met ↔ fulfilled check_d97fede34703_37 e :=
  met_iff check_d97fede34703_37 e
example : tests check_d97fede34703_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十八条（节选）　国家机关、事业单位负责人应当依法履行组织、领导开展国防教育的职责，
行动合法性核对
-/
def check_05f9d2d1a38a_18 : Rule := ⟨"国家机关、事业单位负责人", .lawful, "依法", "履行组织、领导开展国防教育的职责"⟩
theorem rule_05f9d2d1a38a_18 (e : Evidence) :
    review check_05f9d2d1a38a_18 e = .met ↔ fulfilled check_05f9d2d1a38a_18 e :=
  met_iff check_05f9d2d1a38a_18 e
example : tests check_05f9d2d1a38a_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第九条（节选）　境外申请人委托他人代理的，其委托书应当按国家规定办理公证、认证。
行动与明示依据核对
-/
def check_2e6325da2d62_9 : Rule := ⟨"境外申请人委托他人代理的，其委托书", .reference, "按国家规定", "办理公证、认证"⟩
theorem rule_2e6325da2d62_9 (e : Evidence) :
    review check_2e6325da2d62_9 e = .met ↔ fulfilled check_2e6325da2d62_9 e :=
  met_iff check_2e6325da2d62_9 e
example : tests check_2e6325da2d62_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十六条（节选）　县(市、区)人民政府、乡（镇）人民政府应当按照国家规定预留相关建设用地指标，
行动与明示依据核对
-/
def check_a6764ba02342_36 : Rule := ⟨"县(市、区)人民政府、乡（镇）人民政府", .reference, "按照国家规定", "预留相关建设用地指标"⟩
theorem rule_a6764ba02342_36 (e : Evidence) :
    review check_a6764ba02342_36 e = .met ↔ fulfilled check_a6764ba02342_36 e :=
  met_iff check_a6764ba02342_36 e
example : tests check_a6764ba02342_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十一条（节选）　设区的市、县（市）、乡（镇）人民政府应当合理安排建设用地指标，
办理程度核对
-/
def check_a6764ba02342_41 : Rule := ⟨"设区的市、县（市）、乡（镇）人民政府", .quality, "合理", "安排建设用地指标"⟩
theorem rule_a6764ba02342_41 (e : Evidence) :
    review check_a6764ba02342_41 e = .met ↔ fulfilled check_a6764ba02342_41 e :=
  met_iff check_a6764ba02342_41 e
example : tests check_a6764ba02342_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十六条（节选）　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_6460a94dc013_16 : Rule := ⟨"各类涉及土地利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_6460a94dc013_16 (e : Evidence) :
    review check_6460a94dc013_16 e = .met ↔ fulfilled check_6460a94dc013_16 e :=
  met_iff check_6460a94dc013_16 e
example : tests check_6460a94dc013_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十一条（节选）　县级人民政府应当按照规定统筹设立专项资金，
行动与明示依据核对
-/
def check_0188c5294eeb_51 : Rule := ⟨"县级人民政府", .reference, "按照规定", "统筹设立专项资金"⟩
theorem rule_0188c5294eeb_51 (e : Evidence) :
    review check_0188c5294eeb_51 e = .met ↔ fulfilled check_0188c5294eeb_51 e :=
  met_iff check_0188c5294eeb_51 e
example : tests check_0188c5294eeb_51 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十九条（节选）　各类商品的生产者和销售者应当严格执行国家对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_d29a035b8004_19 : Rule := ⟨"各类商品的生产者和销售者", .quality, "严格", "执行国家对限制产品过度包装的标准和要求"⟩
theorem rule_d29a035b8004_19 (e : Evidence) :
    review check_d29a035b8004_19 e = .met ↔ fulfilled check_d29a035b8004_19 e :=
  met_iff check_d29a035b8004_19 e
example : tests check_d29a035b8004_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十六条（节选）　应当逐步建立基本农田地力与施肥效益长期定位监测网点，
办理程度核对
-/
def check_bd5961d96c6d_16 : Rule := ⟨"", .quality, "逐步", "建立基本农田地力与施肥效益长期定位监测网点"⟩
theorem rule_bd5961d96c6d_16 (e : Evidence) :
    review check_bd5961d96c6d_16 e = .met ↔ fulfilled check_bd5961d96c6d_16 e :=
  met_iff check_bd5961d96c6d_16 e
example : tests check_bd5961d96c6d_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十二条（节选）　设区的市、县（市、区）人民政府有关部门应当按照各自职责加强对运输和装卸散装、流体物料车辆的监管，
行动与明示依据核对
-/
def check_451fcd34a361_52 : Rule := ⟨"设区的市、县（市、区）人民政府有关部门", .reference, "按照各自职责", "加强对运输和装卸散装、流体物料车辆的监管"⟩
theorem rule_451fcd34a361_52 (e : Evidence) :
    review check_451fcd34a361_52 e = .met ↔ fulfilled check_451fcd34a361_52 e :=
  met_iff check_451fcd34a361_52 e
example : tests check_451fcd34a361_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十三条（节选）　生产经营单位主要负责人应当依法履行安全生产工作职责，
行动合法性核对
-/
def check_9fd29a9da5cc_13 : Rule := ⟨"生产经营单位主要负责人", .lawful, "依法", "履行安全生产工作职责"⟩
theorem rule_9fd29a9da5cc_13 (e : Evidence) :
    review check_9fd29a9da5cc_13 e = .met ↔ fulfilled check_9fd29a9da5cc_13 e :=
  met_iff check_9fd29a9da5cc_13 e
example : tests check_9fd29a9da5cc_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十条（节选）　设立宗教活动场所应当按照规定提交相关材料，
行动与明示依据核对
-/
def check_ac423f2b220e_20 : Rule := ⟨"设立宗教活动场所", .reference, "按照规定", "提交相关材料"⟩
theorem rule_ac423f2b220e_20 (e : Evidence) :
    review check_ac423f2b220e_20 e = .met ↔ fulfilled check_ac423f2b220e_20 e :=
  met_iff check_ac423f2b220e_20 e
example : tests check_ac423f2b220e_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十六条（节选）　人民政府、监察委员会、人民法院、人民检察院以及相关单位在接受常务委员会执法检查过程中，应当积极配合检查，
办理程度核对
-/
def check_0b08bedcdc43_36 : Rule := ⟨"人民政府、监察委员会、人民法院、人民检察院以及相关单位在接受常务委员会执法检查过程中，", .quality, "积极", "配合检查"⟩
theorem rule_0b08bedcdc43_36 (e : Evidence) :
    review check_0b08bedcdc43_36 e = .met ↔ fulfilled check_0b08bedcdc43_36 e :=
  met_iff check_0b08bedcdc43_36 e
example : tests check_0b08bedcdc43_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十条（节选）　企业、实行企业化管理的事业单位、社会组织起草、变更、解除、终止和续订劳动合同，应当提前征求工会意见。
行动时效性核对
-/
def check_e6a3cf3b0c02_30 : Rule := ⟨"企业、实行企业化管理的事业单位、社会组织起草、变更、解除、终止和续订劳动合同，", .timing, "提前", "征求工会意见"⟩
theorem rule_e6a3cf3b0c02_30 (e : Evidence) :
    review check_e6a3cf3b0c02_30 e = .met ↔ fulfilled check_e6a3cf3b0c02_30 e :=
  met_iff check_e6a3cf3b0c02_30 e
example : tests check_e6a3cf3b0c02_30 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十五条（节选）　从事捕捞作业的单位和个人，应当依法保护渔业资源。
行动合法性核对
-/
def check_8324ad2d5752_35 : Rule := ⟨"从事捕捞作业的单位和个人，", .lawful, "依法", "保护渔业资源"⟩
theorem rule_8324ad2d5752_35 (e : Evidence) :
    review check_8324ad2d5752_35 e = .met ↔ fulfilled check_8324ad2d5752_35 e :=
  met_iff check_8324ad2d5752_35 e
example : tests check_8324ad2d5752_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十八条（节选）　从事渔业捕捞生产活动的单位和个人应当依法缴纳渔业资源增殖保护费。
行动合法性核对
-/
def check_8324ad2d5752_38 : Rule := ⟨"从事渔业捕捞生产活动的单位和个人", .lawful, "依法", "缴纳渔业资源增殖保护费"⟩
theorem rule_8324ad2d5752_38 (e : Evidence) :
    review check_8324ad2d5752_38 e = .met ↔ fulfilled check_8324ad2d5752_38 e :=
  met_iff check_8324ad2d5752_38 e
example : tests check_8324ad2d5752_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十条（节选）　露天开采必须按矿山安全规程与行业技术规范控制采剥工作面的台阶高度、平台宽度和边坡角，
行动与明示依据核对
-/
def check_536d3066d874_10 : Rule := ⟨"露天开采", .reference, "按矿山安全规程与行业技术规范", "控制采剥工作面的台阶高度、平台宽度和边坡角"⟩
theorem rule_536d3066d874_10 (e : Evidence) :
    review check_536d3066d874_10 e = .met ↔ fulfilled check_536d3066d874_10 e :=
  met_iff check_536d3066d874_10 e
example : tests check_536d3066d874_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第八条（节选）　孕期夫妻、婴幼儿父母、学生家长，应当积极参加有关国家机关、人民团体、学校、居民委员会、村民委员会、社会组织开展的公益性家庭教育指导活动。
办理程度核对
-/
def check_a6192947366f_8 : Rule := ⟨"孕期夫妻、婴幼儿父母、学生家长，", .quality, "积极", "参加有关国家机关、人民团体、学校、居民委员会、村民委员会、社会组织开展的公益性家庭教育指导活动"⟩
theorem rule_a6192947366f_8 (e : Evidence) :
    review check_a6192947366f_8 e = .met ↔ fulfilled check_a6192947366f_8 e :=
  met_iff check_a6192947366f_8 e
example : tests check_a6192947366f_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第七条（节选）　依法设立的广播电视制作、播出、发射、传输设施管理单位（以下统称广播电视设施管理单位），应当按照国家有关技术标准建设广播电视设施，
行动与明示依据核对
-/
def check_568a48b678f6_7 : Rule := ⟨"依法设立的广播电视制作、播出、发射、传输设施管理单位（以下统称广播电视设施管理单位），", .reference, "按照国家有关技术标准", "建设广播电视设施"⟩
theorem rule_568a48b678f6_7 (e : Evidence) :
    review check_568a48b678f6_7 e = .met ↔ fulfilled check_568a48b678f6_7 e :=
  met_iff check_568a48b678f6_7 e
example : tests check_568a48b678f6_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第十三条（节选）　专业建设工程的勘察、设计应当按照专业规划的要求进行勘察、设计。
行动与明示依据核对
-/
def check_e9cdd2da3691_13 : Rule := ⟨"专业建设工程的勘察、设计", .reference, "按照专业规划的要求", "进行勘察、设计"⟩
theorem rule_e9cdd2da3691_13 (e : Evidence) :
    review check_e9cdd2da3691_13 e = .met ↔ fulfilled check_e9cdd2da3691_13 e :=
  met_iff check_e9cdd2da3691_13 e
example : tests check_e9cdd2da3691_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十一条（节选）　志愿服务信息系统的运营和管理者应当按照规定管理志愿者、志愿服务组织和志愿服务对象的信息，
行动与明示依据核对
-/
def check_6a930fcade2b_31 : Rule := ⟨"志愿服务信息系统的运营和管理者", .reference, "按照规定", "管理志愿者、志愿服务组织和志愿服务对象的信息"⟩
theorem rule_6a930fcade2b_31 (e : Evidence) :
    review check_6a930fcade2b_31 e = .met ↔ fulfilled check_6a930fcade2b_31 e :=
  met_iff check_6a930fcade2b_31 e
example : tests check_6a930fcade2b_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十条（节选）　因保修影响房屋使用，给消费者造成损失的，经营者应当依法承担赔偿责任。
行动合法性核对
-/
def check_63ac0f9702a5_10 : Rule := ⟨"因保修影响房屋使用，给消费者造成损失的，经营者", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_63ac0f9702a5_10 (e : Evidence) :
    review check_63ac0f9702a5_10 e = .met ↔ fulfilled check_63ac0f9702a5_10 e :=
  met_iff check_63ac0f9702a5_10 e
example : tests check_63ac0f9702a5_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三条（节选）　旅游业发展应当有效保护旅游资源和生态环境，
办理程度核对
-/
def check_50df47bf24e8_3 : Rule := ⟨"旅游业发展", .quality, "有效", "保护旅游资源和生态环境"⟩
theorem rule_50df47bf24e8_3 (e : Evidence) :
    review check_50df47bf24e8_3 e = .met ↔ fulfilled check_50df47bf24e8_3 e :=
  met_iff check_50df47bf24e8_3 e
example : tests check_50df47bf24e8_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十条（节选）　景区应当合理设置必要的旅游服务配套设施。
办理程度核对
-/
def check_50df47bf24e8_40 : Rule := ⟨"景区", .quality, "合理", "设置必要的旅游服务配套设施"⟩
theorem rule_50df47bf24e8_40 (e : Evidence) :
    review check_50df47bf24e8_40 e = .met ↔ fulfilled check_50df47bf24e8_40 e :=
  met_iff check_50df47bf24e8_40 e
example : tests check_50df47bf24e8_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十五条（节选）　在实验区和特别保护地带，应当严格控制各类经营活动，
办理程度核对
-/
def check_0bc4ca759e9e_15 : Rule := ⟨"在实验区和特别保护地带，", .quality, "严格", "控制各类经营活动"⟩
theorem rule_0bc4ca759e9e_15 (e : Evidence) :
    review check_0bc4ca759e9e_15 e = .met ↔ fulfilled check_0bc4ca759e9e_15 e :=
  met_iff check_0bc4ca759e9e_15 e
example : tests check_0bc4ca759e9e_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十六条（节选）　对武夷山世界遗产保护范围内的土地和其他资源，应当严格保护、加强管理，
办理程度核对
-/
def check_0bc4ca759e9e_16 : Rule := ⟨"对武夷山世界遗产保护范围内的土地和其他资源，", .quality, "严格", "保护、加强管理"⟩
theorem rule_0bc4ca759e9e_16 (e : Evidence) :
    review check_0bc4ca759e9e_16 e = .met ↔ fulfilled check_0bc4ca759e9e_16 e :=
  met_iff check_0bc4ca759e9e_16 e
example : tests check_0bc4ca759e9e_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第九条（节选）　新闻媒体应当积极宣传民营经济发展中的先进典型，
办理程度核对
-/
def check_7598e0f34fdd_9 : Rule := ⟨"新闻媒体", .quality, "积极", "宣传民营经济发展中的先进典型"⟩
theorem rule_7598e0f34fdd_9 (e : Evidence) :
    review check_7598e0f34fdd_9 e = .met ↔ fulfilled check_7598e0f34fdd_9 e :=
  met_iff check_7598e0f34fdd_9 e
example : tests check_7598e0f34fdd_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第九条（节选）　防护林应当优先纳入生态公益林规划范围，
行动优先性核对
-/
def check_dadd7591e1dd_9 : Rule := ⟨"防护林", .priority, "优先", "纳入生态公益林规划范围"⟩
theorem rule_dadd7591e1dd_9 (e : Evidence) :
    review check_dadd7591e1dd_9 e = .met ↔ fulfilled check_dadd7591e1dd_9 e :=
  met_iff check_dadd7591e1dd_9 e
example : tests check_dadd7591e1dd_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十一条（节选）　测绘成果生产、保管、提供、利用单位应当依照规定采取必要的措施，
行动与明示依据核对
-/
def check_5ca802163610_31 : Rule := ⟨"测绘成果生产、保管、提供、利用单位", .reference, "依照规定", "采取必要的措施"⟩
theorem rule_5ca802163610_31 (e : Evidence) :
    review check_5ca802163610_31 e = .met ↔ fulfilled check_5ca802163610_31 e :=
  met_iff check_5ca802163610_31 e
example : tests check_5ca802163610_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十八条（节选）　载运散装油类的船舶应当依法办理油污损害民事责任保险。
行动合法性核对
-/
def check_827a225daf50_28 : Rule := ⟨"载运散装油类的船舶", .lawful, "依法", "办理油污损害民事责任保险"⟩
theorem rule_827a225daf50_28 (e : Evidence) :
    review check_827a225daf50_28 e = .met ↔ fulfilled check_827a225daf50_28 e :=
  met_iff check_827a225daf50_28 e
example : tests check_827a225daf50_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十八条（节选）　沿海县级以上地方人民政府发展和改革、财政、审计等部门应当按照各自职责对海洋强省建设等重要规划实施情况、重大政策措施落实情况、海洋经济优先保障机制落实情况、海洋经济资金安全及其绩效情况等进行监督检查，
行动与明示依据核对
-/
def check_94ce44fbded7_58 : Rule := ⟨"沿海县级以上地方人民政府发展和改革、财政、审计等部门", .reference, "按照各自职责", "对海洋强省建设等重要规划实施情况、重大政策措施落实情况、海洋经济优先保障机制落实情况、海洋经济资金安全及其绩效情况等进行监督检查"⟩
theorem rule_94ce44fbded7_58 (e : Evidence) :
    review check_94ce44fbded7_58 e = .met ↔ fulfilled check_94ce44fbded7_58 e :=
  met_iff check_94ce44fbded7_58 e
example : tests check_94ce44fbded7_58 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第四十二条（节选）　县级以上地方人民政府燃气管理部门及其他有关部门和单位应当根据职责对燃气经营、燃气使用的安全状况等进行监督检查，
行动与明示依据核对
-/
def check_1289ae3a3fe4_42 : Rule := ⟨"县级以上地方人民政府燃气管理部门及其他有关部门和单位", .reference, "根据职责", "对燃气经营、燃气使用的安全状况等进行监督检查"⟩
theorem rule_1289ae3a3fe4_42 (e : Evidence) :
    review check_1289ae3a3fe4_42 e = .met ↔ fulfilled check_1289ae3a3fe4_42 e :=
  met_iff check_1289ae3a3fe4_42 e
example : tests check_1289ae3a3fe4_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十七条（节选）　省、设区的市人民政府及其有关部门应当依法对其组织编制的有关规划进行环境影响评价，
行动合法性核对
-/
def check_476cf185ee3b_17 : Rule := ⟨"省、设区的市人民政府及其有关部门", .lawful, "依法", "对其组织编制的有关规划进行环境影响评价"⟩
theorem rule_476cf185ee3b_17 (e : Evidence) :
    review check_476cf185ee3b_17 e = .met ↔ fulfilled check_476cf185ee3b_17 e :=
  met_iff check_476cf185ee3b_17 e
example : tests check_476cf185ee3b_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十四条（节选）　设计单位应当按照国家标准进行建设项目的电信配套设施设计，
行动与明示依据核对
-/
def check_fdf5f53d1ffe_14 : Rule := ⟨"设计单位", .reference, "按照国家标准", "进行建设项目的电信配套设施设计"⟩
theorem rule_fdf5f53d1ffe_14 (e : Evidence) :
    review check_fdf5f53d1ffe_14 e = .met ↔ fulfilled check_fdf5f53d1ffe_14 e :=
  met_iff check_fdf5f53d1ffe_14 e
example : tests check_fdf5f53d1ffe_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十六条（节选）　因铺设海底电缆需要使用海域的，电信业务经营者应当依法办理使用海域相关手续，
行动合法性核对
-/
def check_fdf5f53d1ffe_16 : Rule := ⟨"因铺设海底电缆需要使用海域的，电信业务经营者", .lawful, "依法", "办理使用海域相关手续"⟩
theorem rule_fdf5f53d1ffe_16 (e : Evidence) :
    review check_fdf5f53d1ffe_16 e = .met ↔ fulfilled check_fdf5f53d1ffe_16 e :=
  met_iff check_fdf5f53d1ffe_16 e
example : tests check_fdf5f53d1ffe_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十五条（节选）　因电力设施建设及其相关活动，对原海域使用权人造成损失的，应当依法给予相应赔偿。
行动合法性核对
-/
def check_e3195043a382_15 : Rule := ⟨"因电力设施建设及其相关活动，对原海域使用权人造成损失的，", .lawful, "依法", "给予相应赔偿"⟩
theorem rule_e3195043a382_15 (e : Evidence) :
    review check_e3195043a382_15 e = .met ↔ fulfilled check_e3195043a382_15 e :=
  met_iff check_e3195043a382_15 e
example : tests check_e3195043a382_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十四条（节选）　开采矿产资源，必须按国家有关规定缴纳资源税和资源补偿费。
行动与明示依据核对
-/
def check_db10386e0afb_24 : Rule := ⟨"开采矿产资源，", .reference, "按国家有关规定", "缴纳资源税和资源补偿费"⟩
theorem rule_db10386e0afb_24 (e : Evidence) :
    review check_db10386e0afb_24 e = .met ↔ fulfilled check_db10386e0afb_24 e :=
  met_iff check_db10386e0afb_24 e
example : tests check_db10386e0afb_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十四条（节选）　图书馆、博物馆、文化馆、展览馆等公共文化场馆应当充分发挥平台作用，
办理程度核对
-/
def check_aa9f8bfcad5f_14 : Rule := ⟨"图书馆、博物馆、文化馆、展览馆等公共文化场馆", .quality, "充分", "发挥平台作用"⟩
theorem rule_aa9f8bfcad5f_14 (e : Evidence) :
    review check_aa9f8bfcad5f_14 e = .met ↔ fulfilled check_aa9f8bfcad5f_14 e :=
  met_iff check_aa9f8bfcad5f_14 e
example : tests check_aa9f8bfcad5f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十三条（节选）　报刊、广播、电视、网络等媒体应当积极宣传红十字会开展的人道救助活动。
办理程度核对
-/
def check_73a95ddf73e6_13 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传红十字会开展的人道救助活动"⟩
theorem rule_73a95ddf73e6_13 (e : Evidence) :
    review check_73a95ddf73e6_13 e = .met ↔ fulfilled check_73a95ddf73e6_13 e :=
  met_iff check_73a95ddf73e6_13 e
example : tests check_73a95ddf73e6_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十八条（节选）　绿色建筑应当合理设置电动自行车集中停放场所，
办理程度核对
-/
def check_86fe564a3c5e_28 : Rule := ⟨"绿色建筑", .quality, "合理", "设置电动自行车集中停放场所"⟩
theorem rule_86fe564a3c5e_28 (e : Evidence) :
    review check_86fe564a3c5e_28 e = .met ↔ fulfilled check_86fe564a3c5e_28 e :=
  met_iff check_86fe564a3c5e_28 e
example : tests check_86fe564a3c5e_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五十一条（节选）　对现场检查、调查取证、证据保全、听证、行政强制、留置送达和公告送达等容易引发争议的行政执法程序，应当逐步实现全过程录音录像。
办理程度核对
-/
def check_10af3cef6da8_51 : Rule := ⟨"对现场检查、调查取证、证据保全、听证、行政强制、留置送达和公告送达等容易引发争议的行政执法程序，", .quality, "逐步", "实现全过程录音录像"⟩
theorem rule_10af3cef6da8_51 (e : Evidence) :
    review check_10af3cef6da8_51 e = .met ↔ fulfilled check_10af3cef6da8_51 e :=
  met_iff check_10af3cef6da8_51 e
example : tests check_10af3cef6da8_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第四十二条（节选）　景区内各单位应当严格执行安全生产管理和消防安全管理的法律、法规，
办理程度核对
-/
def check_73e408255b19_42 : Rule := ⟨"景区内各单位", .quality, "严格", "执行安全生产管理和消防安全管理的法律、法规"⟩
theorem rule_73e408255b19_42 (e : Evidence) :
    review check_73e408255b19_42 e = .met ↔ fulfilled check_73e408255b19_42 e :=
  met_iff check_73e408255b19_42 e
example : tests check_73e408255b19_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十一条（节选）　县级以上地方人民政府及其财政、审计、人力资源社会保障等部门，应当依法规范就业专项资金的使用，
行动合法性核对
-/
def check_b5b6bf305be7_51 : Rule := ⟨"县级以上地方人民政府及其财政、审计、人力资源社会保障等部门，", .lawful, "依法", "规范就业专项资金的使用"⟩
theorem rule_b5b6bf305be7_51 (e : Evidence) :
    review check_b5b6bf305be7_51 e = .met ↔ fulfilled check_b5b6bf305be7_51 e :=
  met_iff check_b5b6bf305be7_51 e
example : tests check_b5b6bf305be7_51 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
