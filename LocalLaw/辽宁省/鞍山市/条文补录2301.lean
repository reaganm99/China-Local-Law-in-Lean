import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十二条（节选）　出台与生产经营活动密切相关的法规、规章、规范性文件和符合公开条件的政策措施，制定机关应当按照规定统一发布，并通过全市统一的市场主体服务平台、网上政务平台、移动客户端、自助终端等渠道予以公开。
并列行为核对
-/
def check_0935029951d5_32 : Rule := ⟨"出台与生产经营活动密切相关的法规、规章、规范性文件和符合公开条件的政策措施，制定机关", "按照规定统一发布", .none, "通过全市统一的市场主体服务平台、网上政务平台、移动客户端、自助终端等渠道予以公开"⟩
theorem rule_0935029951d5_32 (e : Evidence) :
    review check_0935029951d5_32 e = .met ↔ fulfilled check_0935029951d5_32 e :=
  met_iff check_0935029951d5_32 e
example : tests check_0935029951d5_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十九条（节选）　市、县（市）区人民政府应当积极组织中小企业申报国家、省级各类科技型中小企业技术创新项目，并对符合条件的项目给予扶持。
并列行为核对
-/
def check_0463d0d9bf6c_19 : Rule := ⟨"市、县（市）区人民政府", "积极组织中小企业申报国家、省级各类科技型中小企业技术创新项目", .none, "对符合条件的项目给予扶持"⟩
theorem rule_0463d0d9bf6c_19 (e : Evidence) :
    review check_0463d0d9bf6c_19 e = .met ↔ fulfilled check_0463d0d9bf6c_19 e :=
  met_iff check_0463d0d9bf6c_19 e
example : tests check_0463d0d9bf6c_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十三条（节选）　养护责任人应当按照日常养护方案做好养护工作，并在古树名木保护主管部门的指导下采取措施，
并列行为核对
-/
def check_9f8125b16bc6_13 : Rule := ⟨"养护责任人", "按照日常养护方案做好养护工作", .none, "在古树名木保护主管部门的指导下采取措施"⟩
theorem rule_9f8125b16bc6_13 (e : Evidence) :
    review check_9f8125b16bc6_13 e = .met ↔ fulfilled check_9f8125b16bc6_13 e :=
  met_iff check_9f8125b16bc6_13 e
example : tests check_9f8125b16bc6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十条（节选）　地方铁路线路、设施、设备的维修养护应当由具有相应资质的施工队伍负责实施，并签订书面合同。
并列行为核对
-/
def check_cb0a7a86f671_10 : Rule := ⟨"地方铁路线路、设施、设备的维修养护", "由具有相应资质的施工队伍负责实施", .none, "签订书面合同"⟩
theorem rule_cb0a7a86f671_10 (e : Evidence) :
    review check_cb0a7a86f671_10 e = .met ↔ fulfilled check_cb0a7a86f671_10 e :=
  met_iff check_cb0a7a86f671_10 e
example : tests check_cb0a7a86f671_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十一条（节选）　城市暗渠的两侧应当划定规划控制线，并逐步改为明渠。
并列行为核对
-/
def check_57c46b0142f8_21 : Rule := ⟨"城市暗渠的两侧", "划定规划控制线", .none, "逐步改为明渠"⟩
theorem rule_57c46b0142f8_21 (e : Evidence) :
    review check_57c46b0142f8_21 e = .met ↔ fulfilled check_57c46b0142f8_21 e :=
  met_iff check_57c46b0142f8_21 e
example : tests check_57c46b0142f8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十四条（节选）　因建筑物改造需拆迁原有建筑物的，拆迁单位必须在有关主管部门要求的时间内拆迁完毕，并负责拆迁现场内及四周的环境卫生，
并列行为核对
-/
def check_04c0d6be4552_24 : Rule := ⟨"因建筑物改造需拆迁原有建筑物的，拆迁单位", "在有关主管部门要求的时间内拆迁完毕", .none, "负责拆迁现场内及四周的环境卫生"⟩
theorem rule_04c0d6be4552_24 (e : Evidence) :
    review check_04c0d6be4552_24 e = .met ↔ fulfilled check_04c0d6be4552_24 e :=
  met_iff check_04c0d6be4552_24 e
example : tests check_04c0d6be4552_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十三条（节选）　工业遗产保护单位因特殊情况需要进行建设工程等作业的，应当经市、县（市）区人民政府相关部门批准，并保证工业遗产的安全。
并列行为核对
-/
def check_217b2e9e0490_23 : Rule := ⟨"工业遗产保护单位因特殊情况需要进行建设工程等作业的，", "经市、县（市）区人民政府相关部门批准", .none, "保证工业遗产的安全"⟩
theorem rule_217b2e9e0490_23 (e : Evidence) :
    review check_217b2e9e0490_23 e = .met ↔ fulfilled check_217b2e9e0490_23 e :=
  met_iff check_217b2e9e0490_23 e
example : tests check_217b2e9e0490_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第九条（节选）　成立志愿服务组织，应当依法在市及县(市)区民政主管部门登记，并接受其监督和管理。
并列行为核对
-/
def check_984b0df7da74_9 : Rule := ⟨"成立志愿服务组织，", "依法在市及县(市)区民政主管部门登记", .none, "接受其监督和管理"⟩
theorem rule_984b0df7da74_9 (e : Evidence) :
    review check_984b0df7da74_9 e = .met ↔ fulfilled check_984b0df7da74_9 e :=
  met_iff check_984b0df7da74_9 e
example : tests check_984b0df7da74_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第十一条（节选）　负有扬尘污染防治监督管理职责的部门，应当根据各自监管职责分别制定建设工程施工、建（构）筑物拆除、道路与管线施工、道路保洁作业、绿化建设和养护作业、物料堆场、采石取土、矿产资源开发利用等扬尘污染防治操作细则，并向社会公开。
并列公开核对
-/
def check_d40a66d9fc36_11 : Rule := ⟨"负有扬尘污染防治监督管理职责的部门，", "根据各自监管职责分别制定建设工程施工、建（构）筑物拆除、道路与管线施工、道路保洁作业、绿化建设和养护作业、物料堆场、采石取土、矿产资源开发利用等扬尘污染防治操作细则", .audience "向社会", "公开"⟩
theorem rule_d40a66d9fc36_11 (e : Evidence) :
    review check_d40a66d9fc36_11 e = .met ↔ fulfilled check_d40a66d9fc36_11 e :=
  met_iff check_d40a66d9fc36_11 e
example : tests check_d40a66d9fc36_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第十六条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取拦挡、护坡、土地整治、排水、植被恢复、防渗漏等措施，
并列行为核对
-/
def check_bb56fd22be1f_16 : Rule := ⟨"不能综合利用，确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取拦挡、护坡、土地整治、排水、植被恢复、防渗漏等措施"⟩
theorem rule_bb56fd22be1f_16 (e : Evidence) :
    review check_bb56fd22be1f_16 e = .met ↔ fulfilled check_bb56fd22be1f_16 e :=
  met_iff check_bb56fd22be1f_16 e
example : tests check_bb56fd22be1f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四条（节选）　物业管理相关主体应当遵守权责一致、质价相符、公平公开的物业服务市场规则，维护享受物业服务并依法付费的市场秩序，
并列依据核对
-/
def check_88c5a80c8c16_4 : Rule := ⟨"物业管理相关主体", "遵守权责一致、质价相符、公平公开的物业服务市场规则，维护享受物业服务", .legalBasis "依法", "付费的市场秩序"⟩
theorem rule_88c5a80c8c16_4 (e : Evidence) :
    review check_88c5a80c8c16_4 e = .met ↔ fulfilled check_88c5a80c8c16_4 e :=
  met_iff check_88c5a80c8c16_4 e
example : tests check_88c5a80c8c16_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十二条（节选）　经营所得应当单独分类列账，独立核算，每半年公布一次经营所得收支情况，并接受业主监督。
并列行为核对
-/
def check_88c5a80c8c16_42 : Rule := ⟨"经营所得", "单独分类列账，独立核算，每半年公布一次经营所得收支情况", .none, "接受业主监督"⟩
theorem rule_88c5a80c8c16_42 (e : Evidence) :
    review check_88c5a80c8c16_42 e = .met ↔ fulfilled check_88c5a80c8c16_42 e :=
  met_iff check_88c5a80c8c16_42 e
example : tests check_88c5a80c8c16_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第八条（节选）　矿产资源规划应当划定本行政区域矿产资源禁采区、限采区的范围，并予以公告。
并列行为核对
-/
def check_4e0bb8463de4_8 : Rule := ⟨"矿产资源规划", "划定本行政区域矿产资源禁采区、限采区的范围", .none, "予以公告"⟩
theorem rule_4e0bb8463de4_8 (e : Evidence) :
    review check_4e0bb8463de4_8 e = .met ↔ fulfilled check_4e0bb8463de4_8 e :=
  met_iff check_4e0bb8463de4_8 e
example : tests check_4e0bb8463de4_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十五条（节选）　工程施工需要降低地下水位进行疏干排水的施工单位，必须将排水方案报当地水行政主管部门备案，并采取措施加以利用。
并列行为核对
-/
def check_28f13bc2917b_15 : Rule := ⟨"工程施工需要降低地下水位进行疏干排水的施工单位，", "将排水方案报当地水行政主管部门备案", .none, "采取措施加以利用"⟩
theorem rule_28f13bc2917b_15 (e : Evidence) :
    review check_28f13bc2917b_15 e = .met ↔ fulfilled check_28f13bc2917b_15 e :=
  met_iff check_28f13bc2917b_15 e
example : tests check_28f13bc2917b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
