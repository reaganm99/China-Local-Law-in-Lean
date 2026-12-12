import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十二条（节选）　各级人民政府组织的价格听证会议,其内容与个体工商户和私营企业生产经营活动有关的,应当通知个体工商户和私营企业代表参加。
通知告知要求
-/
def check_f5bed2c6b44f_22 : Rule := ⟨"各级人民政府组织的价格听证会议,其内容与个体工商户和私营企业生产经营活动有关的,", none, "", none, .notify, "通知", "个体工商户和私营企业代表参加"⟩
theorem rule_f5bed2c6b44f_22 (e : Evidence) :
    review check_f5bed2c6b44f_22 e = .missing ↔ gap check_f5bed2c6b44f_22 e :=
  gap_iff check_f5bed2c6b44f_22 e
example : tests check_f5bed2c6b44f_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十条（节选）　代表建议、批评和意见的内容、承办单位答复意见书等相关信息应当向社会公开；
公示公开要求
-/
def check_7c242b95790f_30 : Rule := ⟨"代表建议、批评和意见的内容、承办单位答复意见书等相关信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_7c242b95790f_30 (e : Evidence) :
    review check_7c242b95790f_30 e = .missing ↔ gap check_7c242b95790f_30 e :=
  gap_iff check_7c242b95790f_30 e
example : tests check_7c242b95790f_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第七条（节选）　制定、调整价格的决定应当向社会公告。
公示公开要求
-/
def check_236e3f1c5b66_7 : Rule := ⟨"制定、调整价格的决定", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_236e3f1c5b66_7 (e : Evidence) :
    review check_236e3f1c5b66_7 e = .missing ↔ gap check_236e3f1c5b66_7 e :=
  gap_iff check_236e3f1c5b66_7 e
example : tests check_236e3f1c5b66_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第三十四条（节选）　养老服务组织应当公开服务项目、服务内容以及收费标准。
公示公开要求
-/
def check_ad080f2d3d6f_34 : Rule := ⟨"养老服务组织", none, "", none, .publish, "公开", "服务项目、服务内容以及收费标准"⟩
theorem rule_ad080f2d3d6f_34 (e : Evidence) :
    review check_ad080f2d3d6f_34 e = .missing ↔ gap check_ad080f2d3d6f_34 e :=
  gap_iff check_ad080f2d3d6f_34 e
example : tests check_ad080f2d3d6f_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第九条（节选）　由市人民代表大会会议审议的地方性法规案，应当将地方性法规草案公布，
公示公开要求
-/
def check_031b63057dbd_9 : Rule := ⟨"由市人民代表大会会议审议的地方性法规案，", none, "将地方性法规草案", none, .publish, "公布", ""⟩
theorem rule_031b63057dbd_9 (e : Evidence) :
    review check_031b63057dbd_9 e = .missing ↔ gap check_031b63057dbd_9 e :=
  gap_iff check_031b63057dbd_9 e
example : tests check_031b63057dbd_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十五条（节选）　房屋征收部门应当将补偿情况在房屋征收范围内向被征收人、公有房屋承租人公布。
公示公开要求
-/
def check_a5073362bb07_35 : Rule := ⟨"房屋征收部门", none, "将补偿情况在房屋征收范围内向被征收人、公有房屋承租人", none, .publish, "公布", ""⟩
theorem rule_a5073362bb07_35 (e : Evidence) :
    review check_a5073362bb07_35 e = .missing ↔ gap check_a5073362bb07_35 e :=
  gap_iff check_a5073362bb07_35 e
example : tests check_a5073362bb07_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十九条（节选）　申请办理建设工程规划许可证，应当提交使用土地的有关证明文件、建设工程设计方案等材料。
报告报送要求
-/
def check_01de1bcc0d36_29 : Rule := ⟨"申请办理建设工程规划许可证，", none, "", none, .report, "提交", "使用土地的有关证明文件、建设工程设计方案等材料"⟩
theorem rule_01de1bcc0d36_29 (e : Evidence) :
    review check_01de1bcc0d36_29 e = .missing ↔ gap check_01de1bcc0d36_29 e :=
  gap_iff check_01de1bcc0d36_29 e
example : tests check_01de1bcc0d36_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十九条（节选）　代理销售的，还应当公示商品房销售委托书。
公示公开要求
-/
def check_3758a3a7b6e2_29 : Rule := ⟨"代理销售的，还", none, "", none, .publish, "公示", "商品房销售委托书"⟩
theorem rule_3758a3a7b6e2_29 (e : Evidence) :
    review check_3758a3a7b6e2_29 e = .missing ↔ gap check_3758a3a7b6e2_29 e :=
  gap_iff check_3758a3a7b6e2_29 e
example : tests check_3758a3a7b6e2_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第二十二条（节选）　对案件现场检查、证据先行登记保存、行政强制措施、文书送达等执法活动，应当在采取文字记录的同时使用电子设备进行全过程记录。
登记备案要求
-/
def check_606dcbaa7d03_22 : Rule := ⟨"对案件现场检查、证据先行登记保存、行政强制措施、文书送达等执法活动，", none, "在采取文字记录的同时使用电子设备进行全过程", none, .register, "记录", ""⟩
theorem rule_606dcbaa7d03_22 (e : Evidence) :
    review check_606dcbaa7d03_22 e = .missing ↔ gap check_606dcbaa7d03_22 e :=
  gap_iff check_606dcbaa7d03_22 e
example : tests check_606dcbaa7d03_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十六条（节选）　早期教育指导机构的招生简章和广告，应当报区（市）教育行政部门备案。
登记备案要求
-/
def check_a2ace94286c2_36 : Rule := ⟨"早期教育指导机构的招生简章和广告，", none, "报区（市）教育行政部门", none, .register, "备案", ""⟩
theorem rule_a2ace94286c2_36 (e : Evidence) :
    review check_a2ace94286c2_36 e = .missing ↔ gap check_a2ace94286c2_36 e :=
  gap_iff check_a2ace94286c2_36 e
example : tests check_a2ace94286c2_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十五条（节选）　出租汽车经营许可证应当载明经营期限、经营范围、经营区域等事项。
登记备案要求
-/
def check_ad6801cd932a_15 : Rule := ⟨"出租汽车经营许可证", none, "", none, .register, "载明", "经营期限、经营范围、经营区域等事项"⟩
theorem rule_ad6801cd932a_15 (e : Evidence) :
    review check_ad6801cd932a_15 e = .missing ↔ gap check_ad6801cd932a_15 e :=
  gap_iff check_ad6801cd932a_15 e
example : tests check_ad6801cd932a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十四条（节选）　企业执行自行制定的企业标准的，还应当公开建筑废弃物再生产品的功能指标和产品的性能指标。
公示公开要求
-/
def check_47a0a6bebe7d_14 : Rule := ⟨"企业执行自行制定的企业标准的，还", none, "", none, .publish, "公开", "建筑废弃物再生产品的功能指标和产品的性能指标"⟩
theorem rule_47a0a6bebe7d_14 (e : Evidence) :
    review check_47a0a6bebe7d_14 e = .missing ↔ gap check_47a0a6bebe7d_14 e :=
  gap_iff check_47a0a6bebe7d_14 e
example : tests check_47a0a6bebe7d_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十七条（节选）　志愿服务经费专款用于志愿服务工作,其筹集、使用和管理应当公开,并接受审计、财政部门依法进行的监督和捐赠者、资助者以及志愿者的监督。
公示公开要求
-/
def check_7c01f934b1eb_27 : Rule := ⟨"志愿服务经费专款用于志愿服务工作,其筹集、使用和管理", none, "", none, .publish, "公开", ",并接受审计、财政部门依法进行的监督和捐赠者、资助者以及志愿者的监督"⟩
theorem rule_7c01f934b1eb_27 (e : Evidence) :
    review check_7c01f934b1eb_27 e = .missing ↔ gap check_7c01f934b1eb_27 e :=
  gap_iff check_7c01f934b1eb_27 e
example : tests check_7c01f934b1eb_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第九条（节选）　督学名单应当向社会公布。
公示公开要求
-/
def check_b1ab4f580d0f_9 : Rule := ⟨"督学名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b1ab4f580d0f_9 (e : Evidence) :
    review check_b1ab4f580d0f_9 e = .missing ↔ gap check_b1ab4f580d0f_9 e :=
  gap_iff check_b1ab4f580d0f_9 e
example : tests check_b1ab4f580d0f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十六条（节选）　有关问责和处理结果应当按照规定向社会公布。
公示公开要求
-/
def check_b1ab4f580d0f_36 : Rule := ⟨"有关问责和处理结果", none, "按照规定", some "向社会", .publish, "公布", ""⟩
theorem rule_b1ab4f580d0f_36 (e : Evidence) :
    review check_b1ab4f580d0f_36 e = .missing ↔ gap check_b1ab4f580d0f_36 e :=
  gap_iff check_b1ab4f580d0f_36 e
example : tests check_b1ab4f580d0f_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十一条（节选）　突发事件预警信息应当通过广播、电视、报刊、互联网、移动通讯、电子显示屏、宣传车、传单以及突发事件预警声讯系统等发布，
公示公开要求
-/
def check_4cd48f082797_31 : Rule := ⟨"突发事件预警信息", none, "通过广播、电视、报刊、互联网、移动通讯、电子显示屏、宣传车、传单以及突发事件预警声讯系统等", none, .publish, "发布", ""⟩
theorem rule_4cd48f082797_31 (e : Evidence) :
    review check_4cd48f082797_31 e = .missing ↔ gap check_4cd48f082797_31 e :=
  gap_iff check_4cd48f082797_31 e
example : tests check_4cd48f082797_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第四十一条（节选）　市生态环境主管部门和海事管理机构应当按照各自职责对胶州湾保护范围内及入胶州湾河流两侧的应急队伍、设施、设备进行登记，
登记备案要求
-/
def check_d42550b1628a_41 : Rule := ⟨"市生态环境主管部门和海事管理机构", none, "按照各自职责对胶州湾保护范围内及入胶州湾河流两侧的应急队伍、设施、设备", some "进行", .register, "登记", ""⟩
theorem rule_d42550b1628a_41 (e : Evidence) :
    review check_d42550b1628a_41 e = .missing ↔ gap check_d42550b1628a_41 e :=
  gap_iff check_d42550b1628a_41 e
example : tests check_d42550b1628a_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十四条（节选）　违法建设查处执法依据、执法主体、流程、结果，应当依法向社会公开。
公示公开要求
-/
def check_c24146af72c0_34 : Rule := ⟨"违法建设查处执法依据、执法主体、流程、结果，", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_c24146af72c0_34 (e : Evidence) :
    review check_c24146af72c0_34 e = .missing ↔ gap check_c24146af72c0_34 e :=
  gap_iff check_c24146af72c0_34 e
example : tests check_c24146af72c0_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十三条（节选）　集会、游行、示威负责人和维护秩序的人员，应分别佩带明显标志，标志式样应当在举行集会、游行、示威的二十四小时前送主管机关备案。
登记备案要求
-/
def check_17611a428358_13 : Rule := ⟨"集会、游行、示威负责人和维护秩序的人员，应分别佩带明显标志，标志式样", none, "在举行集会、游行、示威的二十四小时前送主管机关", none, .register, "备案", ""⟩
theorem rule_17611a428358_13 (e : Evidence) :
    review check_17611a428358_13 e = .missing ↔ gap check_17611a428358_13 e :=
  gap_iff check_17611a428358_13 e
example : tests check_17611a428358_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十三条（节选）　市人民政府审计部门对预算执行和其他财政收支的审计工作报告应当向社会公开。
公示公开要求
-/
def check_b6efe121ab1a_13 : Rule := ⟨"市人民政府审计部门对预算执行和其他财政收支的审计工作报告", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_b6efe121ab1a_13 (e : Evidence) :
    review check_b6efe121ab1a_13 e = .missing ↔ gap check_b6efe121ab1a_13 e :=
  gap_iff check_b6efe121ab1a_13 e
example : tests check_b6efe121ab1a_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二十一条（节选）　初步审查意见及其处理情况报告，应当印发市人民代表大会会议。
文件送达要求
-/
def check_b6efe121ab1a_21 : Rule := ⟨"初步审查意见及其处理情况报告，", none, "", none, .deliver, "印发", "市人民代表大会会议"⟩
theorem rule_b6efe121ab1a_21 (e : Evidence) :
    review check_b6efe121ab1a_21 e = .missing ↔ gap check_b6efe121ab1a_21 e :=
  gap_iff check_b6efe121ab1a_21 e
example : tests check_b6efe121ab1a_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十一条（节选）　市人民政府应当将研究处理情况向市人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_b6efe121ab1a_31 : Rule := ⟨"市人民政府", none, "将研究处理情况向市人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_b6efe121ab1a_31 (e : Evidence) :
    review check_b6efe121ab1a_31 e = .missing ↔ gap check_b6efe121ab1a_31 e :=
  gap_iff check_b6efe121ab1a_31 e
example : tests check_b6efe121ab1a_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
