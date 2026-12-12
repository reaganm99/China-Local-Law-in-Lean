import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十一条（节选）　中小企业发展专项资金应当重点支持中小企业转型升级、创新能力提升、市场开拓等，并向小型微型企业倾斜。
并列行为核对
-/
def check_01a011b1d5d0_11 : Rule := ⟨"中小企业发展专项资金", "重点支持中小企业转型升级、创新能力提升、市场开拓等", .none, "向小型微型企业倾斜"⟩
theorem rule_01a011b1d5d0_11 (e : Evidence) :
    review check_01a011b1d5d0_11 e = .met ↔ fulfilled check_01a011b1d5d0_11 e :=
  met_iff check_01a011b1d5d0_11 e
example : tests check_01a011b1d5d0_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十五条（节选）　质量技术监督部门、工商行政管理部门等有关部门应当督促生产者、销售者、服务业经营者诚信经营，将其产品质量信用信息纳入企业联合征信系统，并依法向社会公布。
并列依据核对
-/
def check_0dd2d8b7571c_35 : Rule := ⟨"质量技术监督部门、工商行政管理部门等有关部门", "督促生产者、销售者、服务业经营者诚信经营，将其产品质量信用信息纳入企业联合征信系统", .legalBasis "依法", "向社会公布"⟩
theorem rule_0dd2d8b7571c_35 (e : Evidence) :
    review check_0dd2d8b7571c_35 e = .met ↔ fulfilled check_0dd2d8b7571c_35 e :=
  met_iff check_0dd2d8b7571c_35 e
example : tests check_0dd2d8b7571c_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十五条（节选）　已经发布的，应当立即删除，保存有关记录，并向有关部门报告。
并列行为核对
-/
def check_36aa6ed1d30c_35 : Rule := ⟨"已经发布的，", "立即删除，保存有关记录", .none, "向有关部门报告"⟩
theorem rule_36aa6ed1d30c_35 (e : Evidence) :
    review check_36aa6ed1d30c_35 e = .met ↔ fulfilled check_36aa6ed1d30c_35 e :=
  met_iff check_36aa6ed1d30c_35 e
example : tests check_36aa6ed1d30c_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第八条（节选）　代表议案应当一事一案，使用市人民代表大会代表议案专用纸书面提出，并通过重庆市人大代表履职服务平台提交。
并列行为核对
-/
def check_60e5784da9e6_8 : Rule := ⟨"代表议案", "一事一案，使用市人民代表大会代表议案专用纸书面提出", .none, "通过重庆市人大代表履职服务平台提交"⟩
theorem rule_60e5784da9e6_8 (e : Evidence) :
    review check_60e5784da9e6_8 e = .met ↔ fulfilled check_60e5784da9e6_8 e :=
  met_iff check_60e5784da9e6_8 e
example : tests check_60e5784da9e6_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十七条（节选）　大会主席团应当予以复议，并作出相应的决定；
并列行为核对
-/
def check_60e5784da9e6_17 : Rule := ⟨"大会主席团", "予以复议", .none, "作出相应的决定"⟩
theorem rule_60e5784da9e6_17 (e : Evidence) :
    review check_60e5784da9e6_17 e = .met ↔ fulfilled check_60e5784da9e6_17 e :=
  met_iff check_60e5784da9e6_17 e
example : tests check_60e5784da9e6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十八条（节选）　市人大常委会应当在每届任期届满前，对本届以来代表议案的落实情况进行汇总，并将落实情况通报全体代表。
并列行为核对
-/
def check_60e5784da9e6_28 : Rule := ⟨"市人大常委会", "在每届任期届满前，对本届以来代表议案的落实情况进行汇总", .none, "将落实情况通报全体代表"⟩
theorem rule_60e5784da9e6_28 (e : Evidence) :
    review check_60e5784da9e6_28 e = .met ↔ fulfilled check_60e5784da9e6_28 e :=
  met_iff check_60e5784da9e6_28 e
example : tests check_60e5784da9e6_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十八条（节选）　在每届市人民代表大会第一次会议上提出的工作报告，应当对上届工作进行总结，并对本届工作提出建议。
并列行为核对
-/
def check_d51fe30272d4_38 : Rule := ⟨"在每届市人民代表大会第一次会议上提出的工作报告，", "对上届工作进行总结", .none, "对本届工作提出建议"⟩
theorem rule_d51fe30272d4_38 (e : Evidence) :
    review check_d51fe30272d4_38 e = .met ↔ fulfilled check_d51fe30272d4_38 e :=
  met_iff check_d51fe30272d4_38 e
example : tests check_d51fe30272d4_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十条（节选）　在遭遇不可抗力或突发性事件等危及电力安全的紧急情况时，电力企业应当采取紧急措施，防止事故发生或减轻事故危害，并立即报告其所在地电力行政主管部门。
并列时效核对
-/
def check_9b38fdc929af_20 : Rule := ⟨"在遭遇不可抗力或突发性事件等危及电力安全的紧急情况时，电力企业", "采取紧急措施，防止事故发生或减轻事故危害", .timing "立即", "报告其所在地电力行政主管部门"⟩
theorem rule_9b38fdc929af_20 (e : Evidence) :
    review check_9b38fdc929af_20 e = .met ↔ fulfilled check_9b38fdc929af_20 e :=
  met_iff check_9b38fdc929af_20 e
example : tests check_9b38fdc929af_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第八条（节选）　供销合作社应当制定章程，并按照章程依法开展各项活动。
并列行为核对
-/
def check_b6d4c568f101_8 : Rule := ⟨"供销合作社", "制定章程", .none, "按照章程依法开展各项活动"⟩
theorem rule_b6d4c568f101_8 (e : Evidence) :
    review check_b6d4c568f101_8 e = .met ↔ fulfilled check_b6d4c568f101_8 e :=
  met_iff check_b6d4c568f101_8 e
example : tests check_b6d4c568f101_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十一条（节选）　信访工作机构对信访人反映的有关政策性问题，应当向本级国家机关报告，并提出完善政策、解决问题的建议。
并列行为核对
-/
def check_1c2cf33144fc_51 : Rule := ⟨"信访工作机构对信访人反映的有关政策性问题，", "向本级国家机关报告", .none, "提出完善政策、解决问题的建议"⟩
theorem rule_1c2cf33144fc_51 (e : Evidence) :
    review check_1c2cf33144fc_51 e = .met ↔ fulfilled check_1c2cf33144fc_51 e :=
  met_iff check_1c2cf33144fc_51 e
example : tests check_1c2cf33144fc_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三十八条（节选）　非经营性的临时停车场应当在停车场出入口设置醒目的停车场标志，并公示停车场的使用时间、停车类型和其他有关事项。
并列行为核对
-/
def check_6771ebc2688f_38 : Rule := ⟨"非经营性的临时停车场", "在停车场出入口设置醒目的停车场标志", .none, "公示停车场的使用时间、停车类型和其他有关事项"⟩
theorem rule_6771ebc2688f_38 (e : Evidence) :
    review check_6771ebc2688f_38 e = .met ↔ fulfilled check_6771ebc2688f_38 e :=
  met_iff check_6771ebc2688f_38 e
example : tests check_6771ebc2688f_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处应当统筹安排农村集体经济组织发展所需用地，并纳入国土空间规划。
并列行为核对
-/
def check_10fd189dace9_27 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处", "统筹安排农村集体经济组织发展所需用地", .none, "纳入国土空间规划"⟩
theorem rule_10fd189dace9_27 (e : Evidence) :
    review check_10fd189dace9_27 e = .met ↔ fulfilled check_10fd189dace9_27 e :=
  met_iff check_10fd189dace9_27 e
example : tests check_10fd189dace9_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十三条（节选）　委托人委托鉴定时，应当向司法鉴定机构出具委托文书，提供真实、完整、充分的鉴定材料，并对鉴定材料的真实性、合法性负责。
并列行为核对
-/
def check_7ec003e486ca_23 : Rule := ⟨"委托人委托鉴定时，", "向司法鉴定机构出具委托文书，提供真实、完整、充分的鉴定材料", .none, "对鉴定材料的真实性、合法性负责"⟩
theorem rule_7ec003e486ca_23 (e : Evidence) :
    review check_7ec003e486ca_23 e = .met ↔ fulfilled check_7ec003e486ca_23 e :=
  met_iff check_7ec003e486ca_23 e
example : tests check_7ec003e486ca_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十六条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_db50c4654fe3_46 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_db50c4654fe3_46 (e : Evidence) :
    review check_db50c4654fe3_46 e = .met ↔ fulfilled check_db50c4654fe3_46 e :=
  met_iff check_db50c4654fe3_46 e
example : tests check_db50c4654fe3_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十七条（节选）　规范性文件审查终结后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人大常委会办公厅（室）存档。
并列行为核对
-/
def check_db50c4654fe3_47 : Rule := ⟨"规范性文件审查终结后，备案审查工作机构、相关专工委", "做好相关资料的整理工作", .none, "移交人大常委会办公厅（室）存档"⟩
theorem rule_db50c4654fe3_47 (e : Evidence) :
    review check_db50c4654fe3_47 e = .met ↔ fulfilled check_db50c4654fe3_47 e :=
  met_iff check_db50c4654fe3_47 e
example : tests check_db50c4654fe3_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第十二条（节选）　哲学社会科学工作主管部门、哲学社会科学机构、社会科学界联合会应当围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立哲学社会科学研究课题并予以资助，
并列行为核对
-/
def check_c7dc6621b01a_12 : Rule := ⟨"哲学社会科学工作主管部门、哲学社会科学机构、社会科学界联合会", "围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立哲学社会科学研究课题", .none, "予以资助"⟩
theorem rule_c7dc6621b01a_12 (e : Evidence) :
    review check_c7dc6621b01a_12 e = .met ↔ fulfilled check_c7dc6621b01a_12 e :=
  met_iff check_c7dc6621b01a_12 e
example : tests check_c7dc6621b01a_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十八条（节选）　对符合第六十七条要求的异议登记，登记机构应当将异议事项记载于不动产登记簿，并向申请人核发记载异议事项的不动产登记证明。
并列行为核对
-/
def check_093e81c0475a_68 : Rule := ⟨"对符合第六十七条要求的异议登记，登记机构", "将异议事项记载于不动产登记簿", .none, "向申请人核发记载异议事项的不动产登记证明"⟩
theorem rule_093e81c0475a_68 (e : Evidence) :
    review check_093e81c0475a_68 e = .met ↔ fulfilled check_093e81c0475a_68 e :=
  met_iff check_093e81c0475a_68 e
example : tests check_093e81c0475a_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第八条（节选）　市、区县（自治县）民政部门应当按照国家规定会同有关部门编制本行政区域的地名方案，经征求社会公众意见并报本级人民政府批准后组织实施。
并列行为核对
-/
def check_57ba35863e8a_8 : Rule := ⟨"市、区县（自治县）民政部门", "按照国家规定会同有关部门编制本行政区域的地名方案，经征求社会公众意见", .none, "报本级人民政府批准后组织实施"⟩
theorem rule_57ba35863e8a_8 (e : Evidence) :
    review check_57ba35863e8a_8 e = .met ↔ fulfilled check_57ba35863e8a_8 e :=
  met_iff check_57ba35863e8a_8 e
example : tests check_57ba35863e8a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十五条（节选）　提出法规案，应当同时提出法规草案文本、说明及相关依据，并提供必要的参阅资料。
并列行为核对
-/
def check_6e1533977beb_25 : Rule := ⟨"提出法规案，", "同时提出法规草案文本、说明及相关依据", .none, "提供必要的参阅资料"⟩
theorem rule_6e1533977beb_25 (e : Evidence) :
    review check_6e1533977beb_25 e = .met ↔ fulfilled check_6e1533977beb_25 e :=
  met_iff check_6e1533977beb_25 e
example : tests check_6e1533977beb_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十七条（节选）　提请市人民代表大会常务委员会会议审议的法规案，应当按照年度立法计划确定的时间提出议案，并报送市人民代表大会常务委员会办公厅。
并列行为核对
-/
def check_6e1533977beb_37 : Rule := ⟨"提请市人民代表大会常务委员会会议审议的法规案，", "按照年度立法计划确定的时间提出议案", .none, "报送市人民代表大会常务委员会办公厅"⟩
theorem rule_6e1533977beb_37 (e : Evidence) :
    review check_6e1533977beb_37 e = .met ↔ fulfilled check_6e1533977beb_37 e :=
  met_iff check_6e1533977beb_37 e
example : tests check_6e1533977beb_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十六条（节选）　任何单位和个人利用地下空间进行建设，应当符合控制性详细规划并办理规划审批手续和法律、法规规定的其他审批手续。
并列行为核对
-/
def check_be7bfb6ca5d0_36 : Rule := ⟨"任何单位和个人利用地下空间进行建设，", "符合控制性详细规划", .none, "办理规划审批手续和法律、法规规定的其他审批手续"⟩
theorem rule_be7bfb6ca5d0_36 (e : Evidence) :
    review check_be7bfb6ca5d0_36 e = .met ↔ fulfilled check_be7bfb6ca5d0_36 e :=
  met_iff check_be7bfb6ca5d0_36 e
example : tests check_be7bfb6ca5d0_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第十四条（节选）　城市生态公园应当确定为永久保护绿地，并按照公园绿地进行建设管理，
并列行为核对
-/
def check_11d468cecb90_14 : Rule := ⟨"城市生态公园", "确定为永久保护绿地", .none, "按照公园绿地进行建设管理"⟩
theorem rule_11d468cecb90_14 (e : Evidence) :
    review check_11d468cecb90_14 e = .met ↔ fulfilled check_11d468cecb90_14 e :=
  met_iff check_11d468cecb90_14 e
example : tests check_11d468cecb90_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十九条（节选）　房地产开发企业应当将项目建设过程中的主要事项如实记录在项目手册中，并按照季度报送项目所在地的区县（自治县）住房城乡建设主管部门审核，
并列行为核对
-/
def check_3f74a22250d8_19 : Rule := ⟨"房地产开发企业", "将项目建设过程中的主要事项如实记录在项目手册中", .none, "按照季度报送项目所在地的区县（自治县）住房城乡建设主管部门审核"⟩
theorem rule_3f74a22250d8_19 (e : Evidence) :
    review check_3f74a22250d8_19 e = .met ↔ fulfilled check_3f74a22250d8_19 e :=
  met_iff check_3f74a22250d8_19 e
example : tests check_3f74a22250d8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十八条（节选）　房地产抵押，应当采取书面形式订立抵押合同，并向所在地不动产登记机构申请办理抵押登记。
并列行为核对
-/
def check_5ac1555f3637_28 : Rule := ⟨"房地产抵押，", "采取书面形式订立抵押合同", .none, "向所在地不动产登记机构申请办理抵押登记"⟩
theorem rule_5ac1555f3637_28 (e : Evidence) :
    review check_5ac1555f3637_28 e = .met ↔ fulfilled check_5ac1555f3637_28 e :=
  met_iff check_5ac1555f3637_28 e
example : tests check_5ac1555f3637_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十六条（节选）　租赁房屋应当具备基本使用条件并保障承租人的住用安全，
并列行为核对
-/
def check_5ac1555f3637_36 : Rule := ⟨"租赁房屋", "具备基本使用条件", .none, "保障承租人的住用安全"⟩
theorem rule_5ac1555f3637_36 (e : Evidence) :
    review check_5ac1555f3637_36 e = .met ↔ fulfilled check_5ac1555f3637_36 e :=
  met_iff check_5ac1555f3637_36 e
example : tests check_5ac1555f3637_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十四条（节选）　房地产相关行政管理部门应当将房地产开发企业和房地产中介机构的违法行为记入其信用档案，并向社会公布；
并列公开核对
-/
def check_5ac1555f3637_54 : Rule := ⟨"房地产相关行政管理部门", "将房地产开发企业和房地产中介机构的违法行为记入其信用档案", .audience "向社会", "公布"⟩
theorem rule_5ac1555f3637_54 (e : Evidence) :
    review check_5ac1555f3637_54 e = .met ↔ fulfilled check_5ac1555f3637_54 e :=
  met_iff check_5ac1555f3637_54 e
example : tests check_5ac1555f3637_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十三条（节选）　新建、改建、扩建项目，排放重点大气污染物的，应当在报请生态环境主管部门审批建设项目生态环境影响评价文件前，取得重点大气污染物排放总量控制指标，并在生态环境影响评价文件中说明指标来源。
并列行为核对
-/
def check_01c5111672d9_13 : Rule := ⟨"新建、改建、扩建项目，排放重点大气污染物的，", "在报请生态环境主管部门审批建设项目生态环境影响评价文件前，取得重点大气污染物排放总量控制指标", .none, "在生态环境影响评价文件中说明指标来源"⟩
theorem rule_01c5111672d9_13 (e : Evidence) :
    review check_01c5111672d9_13 e = .met ↔ fulfilled check_01c5111672d9_13 e :=
  met_iff check_01c5111672d9_13 e
example : tests check_01c5111672d9_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十二条（节选）　农民专业合作社应当实行社务公开，每年定期向本社成员公布经营状况、财务状况、成员权益，及时公布申报及实施项目、接受财政补助、接受他人捐赠等重大事项，并接受本社成员监督。
并列行为核对
-/
def check_e7d876fb22de_12 : Rule := ⟨"农民专业合作社", "实行社务公开，每年定期向本社成员公布经营状况、财务状况、成员权益，及时公布申报及实施项目、接受财政补助、接受他人捐赠等重大事项", .none, "接受本社成员监督"⟩
theorem rule_e7d876fb22de_12 (e : Evidence) :
    review check_e7d876fb22de_12 e = .met ↔ fulfilled check_e7d876fb22de_12 e :=
  met_iff check_e7d876fb22de_12 e
example : tests check_e7d876fb22de_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十二条（节选）　人大常委会办公厅（室）应当于每年十月底前启动下一年度监督工作计划的编制工作，公开向社会征集监督议题的建议，并充分听取本级人大代表的意见。
并列行为核对
-/
def check_5da8a2c44507_12 : Rule := ⟨"人大常委会办公厅（室）", "于每年十月底前启动下一年度监督工作计划的编制工作，公开向社会征集监督议题的建议", .none, "充分听取本级人大代表的意见"⟩
theorem rule_5da8a2c44507_12 (e : Evidence) :
    review check_5da8a2c44507_12 e = .met ↔ fulfilled check_5da8a2c44507_12 e :=
  met_iff check_5da8a2c44507_12 e
example : tests check_5da8a2c44507_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十条（节选）　归侨、侨眷境外亲友向境内捐赠财产的，县级以上人民政府负责侨务工作的机构应捐赠人的请求应当协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的使用与管理进行监督。
并列依据核对
-/
def check_9c2f813d52fd_10 : Rule := ⟨"归侨、侨眷境外亲友向境内捐赠财产的，县级以上人民政府负责侨务工作的机构应捐赠人的请求", "协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助", .legalBasis "依法", "对捐赠财产的使用与管理进行监督"⟩
theorem rule_9c2f813d52fd_10 (e : Evidence) :
    review check_9c2f813d52fd_10 e = .met ↔ fulfilled check_9c2f813d52fd_10 e :=
  met_iff check_9c2f813d52fd_10 e
example : tests check_9c2f813d52fd_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十五条（节选）　从事婚前医学检查、终止妊娠手术、结扎、助产（含家庭接生）等技术服务的医务人员，应当经所在地的区县（自治县）卫生行政部门或市卫生行政部门考核，并取得相应的合格证。
并列行为核对
-/
def check_e957d3c4857e_35 : Rule := ⟨"从事婚前医学检查、终止妊娠手术、结扎、助产（含家庭接生）等技术服务的医务人员，", "经所在地的区县（自治县）卫生行政部门或市卫生行政部门考核", .none, "取得相应的合格证"⟩
theorem rule_e957d3c4857e_35 (e : Evidence) :
    review check_e957d3c4857e_35 e = .met ↔ fulfilled check_e957d3c4857e_35 e :=
  met_iff check_e957d3c4857e_35 e
example : tests check_e957d3c4857e_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十六条（节选）　卫生行政部门依照母婴保健法和本办法颁发的有关许可证和合格证书，应当抄送有关部门备案，并向社会公告，
并列公开核对
-/
def check_e957d3c4857e_36 : Rule := ⟨"卫生行政部门依照母婴保健法和本办法颁发的有关许可证和合格证书，", "抄送有关部门备案", .audience "向社会", "公告"⟩
theorem rule_e957d3c4857e_36 (e : Evidence) :
    review check_e957d3c4857e_36 e = .met ↔ fulfilled check_e957d3c4857e_36 e :=
  met_iff check_e957d3c4857e_36 e
example : tests check_e957d3c4857e_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十四条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
并列行为核对
-/
def check_8216a44c56b8_14 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", "在规划中提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_8216a44c56b8_14 (e : Evidence) :
    review check_8216a44c56b8_14 e = .met ↔ fulfilled check_8216a44c56b8_14 e :=
  met_iff check_8216a44c56b8_14 e
example : tests check_8216a44c56b8_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十六条（节选）　生产建设项目完工后，建设单位应当组织开展水土保持设施自主验收，向社会公开，并在生产建设项目投产前向水土保持方案审批机关报备。
并列行为核对
-/
def check_8216a44c56b8_26 : Rule := ⟨"生产建设项目完工后，建设单位", "组织开展水土保持设施自主验收，向社会公开", .none, "在生产建设项目投产前向水土保持方案审批机关报备"⟩
theorem rule_8216a44c56b8_26 (e : Evidence) :
    review check_8216a44c56b8_26 e = .met ↔ fulfilled check_8216a44c56b8_26 e :=
  met_iff check_8216a44c56b8_26 e
example : tests check_8216a44c56b8_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十七条（节选）　在鱼、虾、蟹洄游通道建闸、筑坝或其他水下工程作业，对渔业资源有影响的，建设单位应当建造过鱼设施或采取其他补救措施，并将采取的补救措施告知市或区县（自治县）渔业行政主管部门。
并列行为核对
-/
def check_d8770e9b5b00_27 : Rule := ⟨"在鱼、虾、蟹洄游通道建闸、筑坝或其他水下工程作业，对渔业资源有影响的，建设单位", "建造过鱼设施或采取其他补救措施", .none, "将采取的补救措施告知市或区县（自治县）渔业行政主管部门"⟩
theorem rule_d8770e9b5b00_27 (e : Evidence) :
    review check_d8770e9b5b00_27 e = .met ↔ fulfilled check_d8770e9b5b00_27 e :=
  met_iff check_d8770e9b5b00_27 e
example : tests check_d8770e9b5b00_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十一条（节选）　移民行政部门或负责移民管理工作的相关部门，应当加强内部审计和监察，并定期向本级人民政府、上级主管部门报告移民资金年度项目计划执行情况、移民资金拨付和使用情况。
并列时效核对
-/
def check_540e00300e52_51 : Rule := ⟨"移民行政部门或负责移民管理工作的相关部门，", "加强内部审计和监察", .timing "定期", "向本级人民政府、上级主管部门报告移民资金年度项目计划执行情况、移民资金拨付和使用情况"⟩
theorem rule_540e00300e52_51 (e : Evidence) :
    review check_540e00300e52_51 e = .met ↔ fulfilled check_540e00300e52_51 e :=
  met_iff check_540e00300e52_51 e
example : tests check_540e00300e52_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十三条（节选）　市、区县（自治县）人民政府应当研究部署审计整改工作，协调解决审计整改工作中的重点难点问题，建立健全整改联动机制和整改跟踪检查机制，并将审计整改工作纳入政府督查范围。
并列行为核对
-/
def check_81c1be8200d1_43 : Rule := ⟨"市、区县（自治县）人民政府", "研究部署审计整改工作，协调解决审计整改工作中的重点难点问题，建立健全整改联动机制和整改跟踪检查机制", .none, "将审计整改工作纳入政府督查范围"⟩
theorem rule_81c1be8200d1_43 (e : Evidence) :
    review check_81c1be8200d1_43 e = .met ↔ fulfilled check_81c1be8200d1_43 e :=
  met_iff check_81c1be8200d1_43 e
example : tests check_81c1be8200d1_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十七条（节选）　实行承包、租赁经营的单位，应当把工会经费纳入承包、租赁费基数写入合同条文，并依法拨缴工会经费。
并列依据核对
-/
def check_bbaa37f8d789_37 : Rule := ⟨"实行承包、租赁经营的单位，", "把工会经费纳入承包、租赁费基数写入合同条文", .legalBasis "依法", "拨缴工会经费"⟩
theorem rule_bbaa37f8d789_37 (e : Evidence) :
    review check_bbaa37f8d789_37 e = .met ↔ fulfilled check_bbaa37f8d789_37 e :=
  met_iff check_bbaa37f8d789_37 e
example : tests check_bbaa37f8d789_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十条（节选）　工会经费的使用按全国总工会的有关规定执行，其收支情况应当由同级工会经费审查委员会审查，并定期向会员大会或会员代表大会报告，
并列时效核对
-/
def check_bbaa37f8d789_40 : Rule := ⟨"工会经费的使用按全国总工会的有关规定执行，其收支情况", "由同级工会经费审查委员会审查", .timing "定期", "向会员大会或会员代表大会报告"⟩
theorem rule_bbaa37f8d789_40 (e : Evidence) :
    review check_bbaa37f8d789_40 e = .met ↔ fulfilled check_bbaa37f8d789_40 e :=
  met_iff check_bbaa37f8d789_40 e
example : tests check_bbaa37f8d789_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十七条（节选）　跨江大桥的安全保护区范围应当向社会公告，并设置相应界标。
并列行为核对
-/
def check_c13323a40263_37 : Rule := ⟨"跨江大桥的安全保护区范围", "向社会公告", .none, "设置相应界标"⟩
theorem rule_c13323a40263_37 (e : Evidence) :
    review check_c13323a40263_37 e = .met ↔ fulfilled check_c13323a40263_37 e :=
  met_iff check_c13323a40263_37 e
example : tests check_c13323a40263_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十八条（节选）　景区应当公布景区主管部门核定的最大承载量，建立门票预约制度，制定和实施旅游者流量控制方案，并设置监控系统和分流系统；
并列行为核对
-/
def check_f9de6045d20c_58 : Rule := ⟨"景区", "公布景区主管部门核定的最大承载量，建立门票预约制度，制定和实施旅游者流量控制方案", .none, "设置监控系统和分流系统"⟩
theorem rule_f9de6045d20c_58 (e : Evidence) :
    review check_f9de6045d20c_58 e = .met ↔ fulfilled check_f9de6045d20c_58 e :=
  met_iff check_f9de6045d20c_58 e
example : tests check_f9de6045d20c_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十八条（节选）　团体标准、企业标准应当按照国务院标准化行政主管部门制定并公布的编号规则进行编号。
并列行为核对
-/
def check_3439c55e06f6_18 : Rule := ⟨"团体标准、企业标准", "按照国务院标准化行政主管部门制定", .none, "公布的编号规则进行编号"⟩
theorem rule_3439c55e06f6_18 (e : Evidence) :
    review check_3439c55e06f6_18 e = .met ↔ fulfilled check_3439c55e06f6_18 e :=
  met_iff check_3439c55e06f6_18 e
example : tests check_3439c55e06f6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十七条（节选）　区县（自治县）人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，并向社会公布。
并列公开核对
-/
def check_d4537728a74d_27 : Rule := ⟨"区县（自治县）人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区", .audience "向社会", "公布"⟩
theorem rule_d4537728a74d_27 (e : Evidence) :
    review check_d4537728a74d_27 e = .met ↔ fulfilled check_d4537728a74d_27 e :=
  met_iff check_d4537728a74d_27 e
example : tests check_d4537728a74d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十一条（节选）　市、区县（自治县）人民政府，人力资源和社会保障、民政、税务等有关部门，应当鼓励、扶持兴办残疾人福利企业、盲人按摩机构、工（农）疗机构、辅助性工场等残疾人集中就业单位，并按照有关规定减免税费。
并列行为核对
-/
def check_f2bf49c1e2d0_21 : Rule := ⟨"市、区县（自治县）人民政府，人力资源和社会保障、民政、税务等有关部门，", "鼓励、扶持兴办残疾人福利企业、盲人按摩机构、工（农）疗机构、辅助性工场等残疾人集中就业单位", .none, "按照有关规定减免税费"⟩
theorem rule_f2bf49c1e2d0_21 (e : Evidence) :
    review check_f2bf49c1e2d0_21 e = .met ↔ fulfilled check_f2bf49c1e2d0_21 e :=
  met_iff check_f2bf49c1e2d0_21 e
example : tests check_f2bf49c1e2d0_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十四条（节选）　对从事个体经营的残疾人，有关部门应当给予支持，并按照有关规定减免税费。
并列行为核对
-/
def check_f2bf49c1e2d0_24 : Rule := ⟨"对从事个体经营的残疾人，有关部门", "给予支持", .none, "按照有关规定减免税费"⟩
theorem rule_f2bf49c1e2d0_24 (e : Evidence) :
    review check_f2bf49c1e2d0_24 e = .met ↔ fulfilled check_f2bf49c1e2d0_24 e :=
  met_iff check_f2bf49c1e2d0_24 e
example : tests check_f2bf49c1e2d0_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十八条（节选）　新建、扩建城市道路、车站、停车场、码头、商场、宾馆、影剧场等公共活动场所，业主应当进行无障碍设计和建设，并设立国际通用的无障碍标志；
并列行为核对
-/
def check_f2bf49c1e2d0_38 : Rule := ⟨"新建、扩建城市道路、车站、停车场、码头、商场、宾馆、影剧场等公共活动场所，业主", "进行无障碍设计和建设", .none, "设立国际通用的无障碍标志"⟩
theorem rule_f2bf49c1e2d0_38 (e : Evidence) :
    review check_f2bf49c1e2d0_38 e = .met ↔ fulfilled check_f2bf49c1e2d0_38 e :=
  met_iff check_f2bf49c1e2d0_38 e
example : tests check_f2bf49c1e2d0_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十二条（节选）　无线电管理机构应当会同民用航空管理部门，按照国家无线电管理的有关规定和标准确定民用机场电磁环境保护区域，并向社会公布。
并列公开核对
-/
def check_aeaff8dfa986_42 : Rule := ⟨"无线电管理机构", "会同民用航空管理部门，按照国家无线电管理的有关规定和标准确定民用机场电磁环境保护区域", .audience "向社会", "公布"⟩
theorem rule_aeaff8dfa986_42 (e : Evidence) :
    review check_aeaff8dfa986_42 e = .met ↔ fulfilled check_aeaff8dfa986_42 e :=
  met_iff check_aeaff8dfa986_42 e
example : tests check_aeaff8dfa986_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十六条（节选）　人民检察院应当对涉及民营经济组织及其经营者的诉讼活动依法实施法律监督，及时受理并审查有关申诉、控告。
并列行为核对
-/
def check_b9136bcbbbc2_56 : Rule := ⟨"人民检察院", "对涉及民营经济组织及其经营者的诉讼活动依法实施法律监督，及时受理", .none, "审查有关申诉、控告"⟩
theorem rule_b9136bcbbbc2_56 (e : Evidence) :
    review check_b9136bcbbbc2_56 e = .met ↔ fulfilled check_b9136bcbbbc2_56 e :=
  met_iff check_b9136bcbbbc2_56 e
example : tests check_b9136bcbbbc2_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十一条（节选）　广播、电视、报刊、无线寻呼、声讯服务、互联网、公共场所电子屏幕等媒体向社会传播气象预报和灾害性天气警报，必须使用市气象主管部门所属气象台站直接提供的适时气象信息，并标明发布台站的名称和发布时间，
并列行为核对
-/
def check_bedca01ab4e9_11 : Rule := ⟨"广播、电视、报刊、无线寻呼、声讯服务、互联网、公共场所电子屏幕等媒体向社会传播气象预报和灾害性天气警报，", "使用市气象主管部门所属气象台站直接提供的适时气象信息", .none, "标明发布台站的名称和发布时间"⟩
theorem rule_bedca01ab4e9_11 (e : Evidence) :
    review check_bedca01ab4e9_11 e = .met ↔ fulfilled check_bedca01ab4e9_11 e :=
  met_iff check_bedca01ab4e9_11 e
example : tests check_bedca01ab4e9_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十六条（节选）　船舶航行应当保持了望，注意观察，并在核定的航区、航线内采用安全航速航行；
并列行为核对
-/
def check_9ab1719119f5_16 : Rule := ⟨"船舶航行", "保持了望，注意观察", .none, "在核定的航区、航线内采用安全航速航行"⟩
theorem rule_9ab1719119f5_16 (e : Evidence) :
    review check_9ab1719119f5_16 e = .met ↔ fulfilled check_9ab1719119f5_16 e :=
  met_iff check_9ab1719119f5_16 e
example : tests check_9ab1719119f5_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十三条（节选）　城乡生活污水集中处理设施的运营单位，应当保持处理设施的正常运行，符合国家和本市规定的排放标准，并对城乡生活污水集中处理设施的出水水质负责。
并列行为核对
-/
def check_a2ce1adef102_33 : Rule := ⟨"城乡生活污水集中处理设施的运营单位，", "保持处理设施的正常运行，符合国家和本市规定的排放标准", .none, "对城乡生活污水集中处理设施的出水水质负责"⟩
theorem rule_a2ce1adef102_33 (e : Evidence) :
    review check_a2ce1adef102_33 e = .met ↔ fulfilled check_a2ce1adef102_33 e :=
  met_iff check_a2ce1adef102_33 e
example : tests check_a2ce1adef102_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八条（节选）　规划自然资源部门审查建设项目设计方案，应当按照有利于实施物业管理的原则，考虑物业管理区域划分的需要，确定相关指标，并征求住房城乡建设主管部门关于物业管理区域划分的意见。
并列行为核对
-/
def check_53b44a05d5c7_8 : Rule := ⟨"规划自然资源部门审查建设项目设计方案，", "按照有利于实施物业管理的原则，考虑物业管理区域划分的需要，确定相关指标", .none, "征求住房城乡建设主管部门关于物业管理区域划分的意见"⟩
theorem rule_53b44a05d5c7_8 (e : Evidence) :
    review check_53b44a05d5c7_8 e = .met ↔ fulfilled check_53b44a05d5c7_8 e :=
  met_iff check_53b44a05d5c7_8 e
example : tests check_53b44a05d5c7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第六条（节选）　市、区县（自治县）人民政府应当按照规模适度、安全便捷的原则，结合即时配送、快递、互联网租赁电动自行车等行业发展和个人出行需求等情况，科学布局电动自行车充换电设施，并将电动自行车充换电设施建设纳入城市发展相关规划。
并列行为核对
-/
def check_f728c9b64678_6 : Rule := ⟨"市、区县（自治县）人民政府", "按照规模适度、安全便捷的原则，结合即时配送、快递、互联网租赁电动自行车等行业发展和个人出行需求等情况，科学布局电动自行车充换电设施", .none, "将电动自行车充换电设施建设纳入城市发展相关规划"⟩
theorem rule_f728c9b64678_6 (e : Evidence) :
    review check_f728c9b64678_6 e = .met ↔ fulfilled check_f728c9b64678_6 e :=
  met_iff check_f728c9b64678_6 e
example : tests check_f728c9b64678_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十六条（节选）　探矿权人、采矿权人应当按照规定向规划自然资源主管部门汇交地质资料、上报统计数据，并公示矿产资源勘查开采年度信息。
并列行为核对
-/
def check_6a8481b08d26_46 : Rule := ⟨"探矿权人、采矿权人", "按照规定向规划自然资源主管部门汇交地质资料、上报统计数据", .none, "公示矿产资源勘查开采年度信息"⟩
theorem rule_6a8481b08d26_46 (e : Evidence) :
    review check_6a8481b08d26_46 e = .met ↔ fulfilled check_6a8481b08d26_46 e :=
  met_iff check_6a8481b08d26_46 e
example : tests check_6a8481b08d26_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十三条（节选）　应急避难场所应当按照规定完善配套功能、设施设备，设置规范、明显的标志标识，储备必要的物资，并符合无障碍环境建设的相关条件。
并列行为核对
-/
def check_423c1931157d_23 : Rule := ⟨"应急避难场所", "按照规定完善配套功能、设施设备，设置规范、明显的标志标识，储备必要的物资", .none, "符合无障碍环境建设的相关条件"⟩
theorem rule_423c1931157d_23 (e : Evidence) :
    review check_423c1931157d_23 e = .met ↔ fulfilled check_423c1931157d_23 e :=
  met_iff check_423c1931157d_23 e
example : tests check_423c1931157d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十六条（节选）　市、区县（自治县）人民政府发布紧急转移措施指令后，有关部门以及乡镇人民政府、街道办事处应当依法组织转移受到突发事件威胁的人员，并妥善做好临时性安置工作。
并列行为核对
-/
def check_423c1931157d_56 : Rule := ⟨"市、区县（自治县）人民政府发布紧急转移措施指令后，有关部门以及乡镇人民政府、街道办事处", "依法组织转移受到突发事件威胁的人员", .none, "妥善做好临时性安置工作"⟩
theorem rule_423c1931157d_56 (e : Evidence) :
    review check_423c1931157d_56 e = .met ↔ fulfilled check_423c1931157d_56 e :=
  met_iff check_423c1931157d_56 e
example : tests check_423c1931157d_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十六条（节选）　精神障碍患者符合残疾标准的，残联应当按照规定办理残疾人证并给予相关保障。
并列行为核对
-/
def check_a2c7177e9fd0_36 : Rule := ⟨"精神障碍患者符合残疾标准的，残联", "按照规定办理残疾人证", .none, "给予相关保障"⟩
theorem rule_a2c7177e9fd0_36 (e : Evidence) :
    review check_a2c7177e9fd0_36 e = .met ↔ fulfilled check_a2c7177e9fd0_36 e :=
  met_iff check_a2c7177e9fd0_36 e
example : tests check_a2c7177e9fd0_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五十条（节选）　人力社保、财政、卫生健康等部门应当加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平，并按照国家和本市有关规定给予适当的津贴。
并列行为核对
-/
def check_a2c7177e9fd0_50 : Rule := ⟨"人力社保、财政、卫生健康等部门", "加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平", .none, "按照国家和本市有关规定给予适当的津贴"⟩
theorem rule_a2c7177e9fd0_50 (e : Evidence) :
    review check_a2c7177e9fd0_50 e = .met ↔ fulfilled check_a2c7177e9fd0_50 e :=
  met_iff check_a2c7177e9fd0_50 e
example : tests check_a2c7177e9fd0_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十三条（节选）　一切宜林、宜竹、宜草、宜花的地段必须确定绿化期限，并按规定限期绿化。
并列行为核对
-/
def check_6a51f6bb66ea_13 : Rule := ⟨"一切宜林、宜竹、宜草、宜花的地段", "确定绿化期限", .none, "按规定限期绿化"⟩
theorem rule_6a51f6bb66ea_13 (e : Evidence) :
    review check_6a51f6bb66ea_13 e = .met ↔ fulfilled check_6a51f6bb66ea_13 e :=
  met_iff check_6a51f6bb66ea_13 e
example : tests check_6a51f6bb66ea_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十一条（节选）　应急避难场所应当按照规定完善配套功能、设施设备，设置规范、明显的标志标识，储备必要的物资，并符合无障碍环境建设的相关条件。
并列行为核对
-/
def check_7204e72cd1df_11 : Rule := ⟨"应急避难场所", "按照规定完善配套功能、设施设备，设置规范、明显的标志标识，储备必要的物资", .none, "符合无障碍环境建设的相关条件"⟩
theorem rule_7204e72cd1df_11 (e : Evidence) :
    review check_7204e72cd1df_11 e = .met ↔ fulfilled check_7204e72cd1df_11 e :=
  met_iff check_7204e72cd1df_11 e
example : tests check_7204e72cd1df_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十四条（节选）　气象、水利、规划自然资源、住房城乡建设、林业、地震等部门，应当协同优化各类自然灾害监测站点布局，在溪口沟口、河道险工险段、地质灾害隐患点、城市积水风险点、森林火灾隐患点等重点区域升级加密监测预警设施，并运用大数据、人工智能等技术手段，
并列行为核对
-/
def check_7204e72cd1df_14 : Rule := ⟨"气象、水利、规划自然资源、住房城乡建设、林业、地震等部门，", "协同优化各类自然灾害监测站点布局，在溪口沟口、河道险工险段、地质灾害隐患点、城市积水风险点、森林火灾隐患点等重点区域升级加密监测预警设施", .none, "运用大数据、人工智能等技术手段"⟩
theorem rule_7204e72cd1df_14 (e : Evidence) :
    review check_7204e72cd1df_14 e = .met ↔ fulfilled check_7204e72cd1df_14 e :=
  met_iff check_7204e72cd1df_14 e
example : tests check_7204e72cd1df_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十三条（节选）　船舶水污染物的交付、接收、转运、处置单位应当使用规定的监督管理信息系统，准确计量并如实记录船舶水污染物的交付、接收、转运和处置情况。
并列方式核对
-/
def check_f2ca92bce3e8_13 : Rule := ⟨"船舶水污染物的交付、接收、转运、处置单位", "使用规定的监督管理信息系统，准确计量", .form "如实", "记录船舶水污染物的交付、接收、转运和处置情况"⟩
theorem rule_f2ca92bce3e8_13 (e : Evidence) :
    review check_f2ca92bce3e8_13 e = .met ↔ fulfilled check_f2ca92bce3e8_13 e :=
  met_iff check_f2ca92bce3e8_13 e
example : tests check_f2ca92bce3e8_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十七条（节选）　船舶应当按照有关规定收集和报告船舶能耗数据，并对数据的完整性、真实性、准确性负责。
并列行为核对
-/
def check_f2ca92bce3e8_17 : Rule := ⟨"船舶", "按照有关规定收集和报告船舶能耗数据", .none, "对数据的完整性、真实性、准确性负责"⟩
theorem rule_f2ca92bce3e8_17 (e : Evidence) :
    review check_f2ca92bce3e8_17 e = .met ↔ fulfilled check_f2ca92bce3e8_17 e :=
  met_iff check_f2ca92bce3e8_17 e
example : tests check_f2ca92bce3e8_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十一条（节选）　从事船舶燃料供受作业，双方应当在作业前对相关防污染措施进行确认，按照规定填写防污染检查表，并在作业过程中严格落实防污染措施。
并列行为核对
-/
def check_f2ca92bce3e8_21 : Rule := ⟨"从事船舶燃料供受作业，双方", "在作业前对相关防污染措施进行确认，按照规定填写防污染检查表", .none, "在作业过程中严格落实防污染措施"⟩
theorem rule_f2ca92bce3e8_21 (e : Evidence) :
    review check_f2ca92bce3e8_21 e = .met ↔ fulfilled check_f2ca92bce3e8_21 e :=
  met_iff check_f2ca92bce3e8_21 e
example : tests check_f2ca92bce3e8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第七条（节选）　区县（自治县）人民政府各行政执法机构及其行政执法人员的行政执法主体资格应当报其所属区县（自治县）人民政府法制工作机构备案审查公示，并报本系统上一级行政主管部门备案。
并列行为核对
-/
def check_aef139b56dc8_7 : Rule := ⟨"区县（自治县）人民政府各行政执法机构及其行政执法人员的行政执法主体资格", "报其所属区县（自治县）人民政府法制工作机构备案审查公示", .none, "报本系统上一级行政主管部门备案"⟩
theorem rule_aef139b56dc8_7 (e : Evidence) :
    review check_aef139b56dc8_7 e = .met ↔ fulfilled check_aef139b56dc8_7 e :=
  met_iff check_aef139b56dc8_7 e
example : tests check_aef139b56dc8_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十七条（节选）　计量检定机构应当严格执行计量检定规程和校准方法，并按照批准的项目和区域范围进行检定、校准、测试、测量，
并列行为核对
-/
def check_450c84cac489_17 : Rule := ⟨"计量检定机构", "严格执行计量检定规程和校准方法", .none, "按照批准的项目和区域范围进行检定、校准、测试、测量"⟩
theorem rule_450c84cac489_17 (e : Evidence) :
    review check_450c84cac489_17 e = .met ↔ fulfilled check_450c84cac489_17 e :=
  met_iff check_450c84cac489_17 e
example : tests check_450c84cac489_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十八条（节选）　市住房城乡建设主管部门、轨道交通建设单位和施工单位应当按照国家有关规定，分类编制轨道交通建设工程质量安全事故应急预案，依法备案并定期组织演练。
并列时效核对
-/
def check_ffbbccced29c_18 : Rule := ⟨"市住房城乡建设主管部门、轨道交通建设单位和施工单位", "按照国家有关规定，分类编制轨道交通建设工程质量安全事故应急预案，依法备案", .timing "定期", "组织演练"⟩
theorem rule_ffbbccced29c_18 (e : Evidence) :
    review check_ffbbccced29c_18 e = .met ↔ fulfilled check_ffbbccced29c_18 e :=
  met_iff check_ffbbccced29c_18 e
example : tests check_ffbbccced29c_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十九条（节选）　建设以及施工作业的单位、个人应当严格执行轨道交通保护方案，并在作业过程中对作业影响区域进行动态监测，
并列行为核对
-/
def check_ffbbccced29c_59 : Rule := ⟨"建设以及施工作业的单位、个人", "严格执行轨道交通保护方案", .none, "在作业过程中对作业影响区域进行动态监测"⟩
theorem rule_ffbbccced29c_59 (e : Evidence) :
    review check_ffbbccced29c_59 e = .met ↔ fulfilled check_ffbbccced29c_59 e :=
  met_iff check_ffbbccced29c_59 e
example : tests check_ffbbccced29c_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十条（节选）　加盟经营快递业务的企业，应当具有企业法人资格并取得快递业务经营许可证。
并列行为核对
-/
def check_579a902cfc87_40 : Rule := ⟨"加盟经营快递业务的企业，", "具有企业法人资格", .none, "取得快递业务经营许可证"⟩
theorem rule_579a902cfc87_40 (e : Evidence) :
    review check_579a902cfc87_40 e = .met ↔ fulfilled check_579a902cfc87_40 e :=
  met_iff check_579a902cfc87_40 e
example : tests check_579a902cfc87_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十四条（节选）　铁路建设工程与道路、水利、电力、通信、石油、燃气等建设工程相遇的，建设工程双方应当协商确定施工作业方案并签订安全管理协议。
并列行为核对
-/
def check_a86ce9b2de09_14 : Rule := ⟨"铁路建设工程与道路、水利、电力、通信、石油、燃气等建设工程相遇的，建设工程双方", "协商确定施工作业方案", .none, "签订安全管理协议"⟩
theorem rule_a86ce9b2de09_14 (e : Evidence) :
    review check_a86ce9b2de09_14 e = .met ↔ fulfilled check_a86ce9b2de09_14 e :=
  met_iff check_a86ce9b2de09_14 e
example : tests check_a86ce9b2de09_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十五条（节选）　地震应急避难场所及其周围应当设置明显的指示标识，并向社会公布。
并列公开核对
-/
def check_552d0ab6a9d8_25 : Rule := ⟨"地震应急避难场所及其周围", "设置明显的指示标识", .audience "向社会", "公布"⟩
theorem rule_552d0ab6a9d8_25 (e : Evidence) :
    review check_552d0ab6a9d8_25 e = .met ↔ fulfilled check_552d0ab6a9d8_25 e :=
  met_iff check_552d0ab6a9d8_25 e
example : tests check_552d0ab6a9d8_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第九条（节选）　部门预算、决算应当公开到基本支出和项目支出，按功能分类公开到项，按经济性质分类公开到款，并对机关运行经费、重点支出的安排使用和绩效情况等事项作出说明。
并列行为核对
-/
def check_cba3fcc5f6a4_9 : Rule := ⟨"部门预算、决算", "公开到基本支出和项目支出，按功能分类公开到项，按经济性质分类公开到款", .none, "对机关运行经费、重点支出的安排使用和绩效情况等事项作出说明"⟩
theorem rule_cba3fcc5f6a4_9 (e : Evidence) :
    review check_cba3fcc5f6a4_9 e = .met ↔ fulfilled check_cba3fcc5f6a4_9 e :=
  met_iff check_cba3fcc5f6a4_9 e
example : tests check_cba3fcc5f6a4_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十二条（节选）　市、区县（自治县）政府应当在上级政府下达的债务限额内，合理确定当年债务举借额度，并纳入本级预算。
并列行为核对
-/
def check_cba3fcc5f6a4_12 : Rule := ⟨"市、区县（自治县）政府", "在上级政府下达的债务限额内，合理确定当年债务举借额度", .none, "纳入本级预算"⟩
theorem rule_cba3fcc5f6a4_12 (e : Evidence) :
    review check_cba3fcc5f6a4_12 e = .met ↔ fulfilled check_cba3fcc5f6a4_12 e :=
  met_iff check_cba3fcc5f6a4_12 e
example : tests check_cba3fcc5f6a4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十七条（节选）　食品摊贩应当在划定的经营区域、确定的经营时段内从事食品经营活动，并在其经营场所显著位置公示备案卡。
并列行为核对
-/
def check_979be1d2888f_27 : Rule := ⟨"食品摊贩", "在划定的经营区域、确定的经营时段内从事食品经营活动", .none, "在其经营场所显著位置公示备案卡"⟩
theorem rule_979be1d2888f_27 (e : Evidence) :
    review check_979be1d2888f_27 e = .met ↔ fulfilled check_979be1d2888f_27 e :=
  met_iff check_979be1d2888f_27 e
example : tests check_979be1d2888f_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
