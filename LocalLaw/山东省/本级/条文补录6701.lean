import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十二条（节选）　自贸试验区应当健全各类市场主体依法平等准入相关行业、领域和业务的公平竞争管理体系，
同一记录办理事项核对
-/
def check_4568229a5cfb_22 : Rule :=
  ⟨"自贸试验区应当", false, .actStrengthen, "各类市场主体依法平等准入相关行业、领域和业务的公平竞争管理体系"⟩
theorem rule_4568229a5cfb_22 (e : Evidence) :
    review check_4568229a5cfb_22 e = .matched ↔ backed check_4568229a5cfb_22 e :=
  matched_iff check_4568229a5cfb_22 e
example : tests check_4568229a5cfb_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十条（节选）　继续教育以专业技术人员参加本单位、本行业、本系统组织的学习和有计划、有考核的自学活动为主，可以采取培训、进(研)修、学术讲座(会议)、业务考察和远程(网络)教育等多种形式进行。
同一记录可选事项核对
-/
def check_b2caf5d37421_10 : Rule :=
  ⟨"继续教育以专业技术人员参加本单位、本行业、本系统组织的学习和有计划、有考核的自学活动为主，可以", true, .actTake, "培训、进(研)修、学术讲座(会议)、业务考察和远程(网络)教育等多种形式进行"⟩
theorem rule_b2caf5d37421_10 (e : Evidence) :
    review check_b2caf5d37421_10 e = .matched ↔ backed check_b2caf5d37421_10 e :=
  matched_iff check_b2caf5d37421_10 e
example : tests check_b2caf5d37421_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十七条（节选）　省、设区的市和有条件的县（市、区）人民政府应当组织专利行政等有关部门，
同一记录办理事项核对
-/
def check_e0c05f06098e_27 : Rule :=
  ⟨"省、设区的市和有条件的县（市、区）人民政府应当", false, .actOrganize, "专利行政等有关部门"⟩
theorem rule_e0c05f06098e_27 (e : Evidence) :
    review check_e0c05f06098e_27 e = .matched ↔ backed check_e0c05f06098e_27 e :=
  matched_iff check_e0c05f06098e_27 e
example : tests check_e0c05f06098e_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第二十八条（节选）　各级政府采购人应当落实国家有关中小企业政府采购的优惠政策，
同一记录办理事项核对
-/
def check_6e5a65df1ffb_28 : Rule :=
  ⟨"各级政府采购人应当", false, .actImplement, "国家有关中小企业政府采购的优惠政策"⟩
theorem rule_6e5a65df1ffb_28 (e : Evidence) :
    review check_6e5a65df1ffb_28 e = .matched ↔ backed check_6e5a65df1ffb_28 e :=
  matched_iff check_6e5a65df1ffb_28 e
example : tests check_6e5a65df1ffb_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十六条（节选）　乡镇人民代表大会听取和审议乡镇人民政府的专题工作报告，并可以作出相应的决议。
同一记录可选事项核对
-/
def check_f76d631a3164_16 : Rule :=
  ⟨"乡镇人民代表大会听取和审议乡镇人民政府的专题工作报告，并可以", true, .actRender, "相应的决议"⟩
theorem rule_f76d631a3164_16 (e : Evidence) :
    review check_f76d631a3164_16 e = .matched ↔ backed check_f76d631a3164_16 e :=
  matched_iff check_f76d631a3164_16 e
example : tests check_f76d631a3164_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第七条（节选）　举行立法听证会，听证机构应当制定立法听证会工作方案并提请省人民代表大会常务委员会主任会议决定。
同一记录办理事项核对
-/
def check_a853768c455c_7 : Rule :=
  ⟨"举行立法听证会，听证机构应当", false, .actMake, "立法听证会工作方案并提请省人民代表大会常务委员会主任会议决定"⟩
theorem rule_a853768c455c_7 (e : Evidence) :
    review check_a853768c455c_7 e = .matched ↔ backed check_a853768c455c_7 e :=
  matched_iff check_a853768c455c_7 e
example : tests check_a853768c455c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二条（节选）　常务委员会组成人员履行职责、开展工作，应当遵守本守则。
同一记录办理事项核对
-/
def check_5938445851bf_2 : Rule :=
  ⟨"常务委员会组成人员履行职责、开展工作，应当", false, .actObserve, "本守则"⟩
theorem rule_5938445851bf_2 (e : Evidence) :
    review check_5938445851bf_2 e = .matched ↔ backed check_5938445851bf_2 e :=
  matched_iff check_5938445851bf_2 e
example : tests check_5938445851bf_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十七条（节选）　各代表团审议议案和有关报告的时候，有关机关应当安排负责人员到会，
同一记录办理事项核对
-/
def check_54d1c01650ec_57 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关机关应当", false, .actArrange, "负责人员到会"⟩
theorem rule_54d1c01650ec_57 (e : Evidence) :
    review check_54d1c01650ec_57 e = .matched ↔ backed check_54d1c01650ec_57 e :=
  matched_iff check_54d1c01650ec_57 e
example : tests check_54d1c01650ec_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十条（节选）　国有资产监督管理机构应当完善企业国有资产损失责任追究制度，
同一记录办理事项核对
-/
def check_d4ffc7ba2a70_30 : Rule :=
  ⟨"国有资产监督管理机构应当", false, .actImprove, "企业国有资产损失责任追究制度"⟩
theorem rule_d4ffc7ba2a70_30 (e : Evidence) :
    review check_d4ffc7ba2a70_30 e = .matched ↔ backed check_d4ffc7ba2a70_30 e :=
  matched_iff check_d4ffc7ba2a70_30 e
example : tests check_d4ffc7ba2a70_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第三条（节选）　企业从事生产和经营管理活动，应当遵守法律、法规和社会公德，
同一记录办理事项核对
-/
def check_369c706ad985_3 : Rule :=
  ⟨"企业从事生产和经营管理活动，应当", false, .actObserve, "法律、法规和社会公德"⟩
theorem rule_369c706ad985_3 (e : Evidence) :
    review check_369c706ad985_3 e = .matched ↔ backed check_369c706ad985_3 e :=
  matched_iff check_369c706ad985_3 e
example : tests check_369c706ad985_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第九条（节选）　控制性详细规划、乡规划、村庄规划应当落实养老服务设施布局规划的有关内容。
同一记录办理事项核对
-/
def check_04240c5e77a3_9 : Rule :=
  ⟨"控制性详细规划、乡规划、村庄规划应当", false, .actImplement, "养老服务设施布局规划的有关内容"⟩
theorem rule_04240c5e77a3_9 (e : Evidence) :
    review check_04240c5e77a3_9 e = .matched ↔ backed check_04240c5e77a3_9 e :=
  matched_iff check_04240c5e77a3_9 e
example : tests check_04240c5e77a3_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第六十三条（节选）　县级以上人民政府农业农村、林业、畜牧兽医、市场监督管理部门应当建立健全农产品质量安全投诉举报制度，
同一记录办理事项核对
-/
def check_f1aa2e44d4e4_63 : Rule :=
  ⟨"县级以上人民政府农业农村、林业、畜牧兽医、市场监督管理部门应当", false, .actBuildAndImprove, "农产品质量安全投诉举报制度"⟩
theorem rule_f1aa2e44d4e4_63 (e : Evidence) :
    review check_f1aa2e44d4e4_63 e = .matched ↔ backed check_f1aa2e44d4e4_63 e :=
  matched_iff check_f1aa2e44d4e4_63 e
example : tests check_f1aa2e44d4e4_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三条（节选）　农村公路的发展应当遵循统筹规划、因地制宜、保护环境、建管养运并重的原则，
同一记录办理事项核对
-/
def check_c8ff79c0c7bf_3 : Rule :=
  ⟨"农村公路的发展应当", false, .actFollow, "统筹规划、因地制宜、保护环境、建管养运并重的原则"⟩
theorem rule_c8ff79c0c7bf_3 (e : Evidence) :
    review check_c8ff79c0c7bf_3 e = .matched ↔ backed check_c8ff79c0c7bf_3 e :=
  matched_iff check_c8ff79c0c7bf_3 e
example : tests check_c8ff79c0c7bf_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第三条（节选）　农村审计工作应当接受国家审计机关的业务指导。
同一记录办理事项核对
-/
def check_7333a7e5c99c_3 : Rule :=
  ⟨"农村审计工作应当", false, .actUndergo, "国家审计机关的业务指导"⟩
theorem rule_7333a7e5c99c_3 (e : Evidence) :
    review check_7333a7e5c99c_3 e = .matched ↔ backed check_7333a7e5c99c_3 e :=
  matched_iff check_7333a7e5c99c_3 e
example : tests check_7333a7e5c99c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第二十条（节选）　农村集体经济组织对集体资产实行民主管理，必须建立民主理财小组，
同一记录办理事项核对
-/
def check_d4b877a29718_20 : Rule :=
  ⟨"农村集体经济组织对集体资产实行民主管理，必须", false, .actBuild, "民主理财小组"⟩
theorem rule_d4b877a29718_20 (e : Evidence) :
    review check_d4b877a29718_20 e = .matched ↔ backed check_d4b877a29718_20 e :=
  matched_iff check_d4b877a29718_20 e
example : tests check_d4b877a29718_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第十五条（节选）　办事机构应当配备适应办理案件需要的专职仲裁员和辅助工作人员，
同一记录办理事项核对
-/
def check_ad20becafe1b_15 : Rule :=
  ⟨"办事机构应当", false, .actEquip, "适应办理案件需要的专职仲裁员和辅助工作人员"⟩
theorem rule_ad20becafe1b_15 (e : Evidence) :
    review check_ad20becafe1b_15 e = .matched ↔ backed check_ad20becafe1b_15 e :=
  matched_iff check_ad20becafe1b_15 e
example : tests check_ad20becafe1b_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第五条（节选）　劳动和社会保障监察应当遵循合法、公正、公开和教育与处罚相结合的原则，
同一记录办理事项核对
-/
def check_87fc29f19990_5 : Rule :=
  ⟨"劳动和社会保障监察应当", false, .actFollow, "合法、公正、公开和教育与处罚相结合的原则"⟩
theorem rule_87fc29f19990_5 (e : Evidence) :
    review check_87fc29f19990_5 e = .matched ↔ backed check_87fc29f19990_5 e :=
  matched_iff check_87fc29f19990_5 e
example : tests check_87fc29f19990_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十二条（节选）　建设穿越、跨越、邻接南水北调工程的桥梁、公路、石油、天然气、雨污水管道等工程，建设、管理单位应当设置警示标志，
同一记录办理事项核对
-/
def check_fc34e37477a7_42 : Rule :=
  ⟨"建设穿越、跨越、邻接南水北调工程的桥梁、公路、石油、天然气、雨污水管道等工程，建设、管理单位应当", false, .actSetUp, "警示标志"⟩
theorem rule_fc34e37477a7_42 (e : Evidence) :
    review check_fc34e37477a7_42 e = .matched ↔ backed check_fc34e37477a7_42 e :=
  matched_iff check_fc34e37477a7_42 e
example : tests check_fc34e37477a7_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第八条（节选）　编制台儿庄古城保护规划以及详细规划，应当征求有关部门、专家和公众的意见，
同一记录办理事项核对
-/
def check_8da92f8a6530_8 : Rule :=
  ⟨"编制台儿庄古城保护规划以及详细规划，应当", false, .actSeek, "有关部门、专家和公众的意见"⟩
theorem rule_8da92f8a6530_8 (e : Evidence) :
    review check_8da92f8a6530_8 e = .matched ↔ backed check_8da92f8a6530_8 e :=
  matched_iff check_8da92f8a6530_8 e
example : tests check_8da92f8a6530_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四十六条（节选）　司法行政部门依法履行监督、检查职责，可以采取现场检查、调阅有关资料等措施。
同一记录可选事项核对
-/
def check_980f8451f170_46 : Rule :=
  ⟨"司法行政部门依法履行监督、检查职责，可以", true, .actTake, "现场检查、调阅有关资料等措施"⟩
theorem rule_980f8451f170_46 (e : Evidence) :
    review check_980f8451f170_46 e = .matched ↔ backed check_980f8451f170_46 e :=
  matched_iff check_980f8451f170_46 e
example : tests check_980f8451f170_46 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四条（节选）　销售商品房应当遵循自愿、平等、公平和诚实信用的原则。
同一记录办理事项核对
-/
def check_7ee3cbba4920_4 : Rule :=
  ⟨"销售商品房应当", false, .actFollow, "自愿、平等、公平和诚实信用的原则"⟩
theorem rule_7ee3cbba4920_4 (e : Evidence) :
    review check_7ee3cbba4920_4 e = .matched ↔ backed check_7ee3cbba4920_4 e :=
  matched_iff check_7ee3cbba4920_4 e
example : tests check_7ee3cbba4920_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十六条（节选）　被征收人符合住房保障条件，也符合享受最低面积补偿条件的，房屋征收部门应当征求被征收人意见，
同一记录办理事项核对
-/
def check_344b89e5164a_26 : Rule :=
  ⟨"被征收人符合住房保障条件，也符合享受最低面积补偿条件的，房屋征收部门应当", false, .actSeek, "被征收人意见"⟩
theorem rule_344b89e5164a_26 (e : Evidence) :
    review check_344b89e5164a_26 e = .matched ↔ backed check_344b89e5164a_26 e :=
  matched_iff check_344b89e5164a_26 e
example : tests check_344b89e5164a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十一条（节选）　土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定包括应急措施在内的土壤污染防治工作方案，
同一记录办理事项核对
-/
def check_3bab600ae07f_21 : Rule :=
  ⟨"土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当", false, .actMake, "包括应急措施在内的土壤污染防治工作方案"⟩
theorem rule_3bab600ae07f_21 (e : Evidence) :
    review check_3bab600ae07f_21 e = .matched ↔ backed check_3bab600ae07f_21 e :=
  matched_iff check_3bab600ae07f_21 e
example : tests check_3bab600ae07f_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七十条（节选）　土壤污染责任人无法认定的，土地使用权人应当实施土壤污染风险管控和修复。
同一记录办理事项核对
-/
def check_3bab600ae07f_70 : Rule :=
  ⟨"土壤污染责任人无法认定的，土地使用权人应当", false, .actApply, "土壤污染风险管控和修复"⟩
theorem rule_3bab600ae07f_70 (e : Evidence) :
    review check_3bab600ae07f_70 e = .matched ↔ backed check_3bab600ae07f_70 e :=
  matched_iff check_3bab600ae07f_70 e
example : tests check_3bab600ae07f_70 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第三条（节选）　编纂地方史志应当遵循存真求实的原则，
同一记录办理事项核对
-/
def check_c0ce3d3cc229_3 : Rule :=
  ⟨"编纂地方史志应当", false, .actFollow, "存真求实的原则"⟩
theorem rule_c0ce3d3cc229_3 (e : Evidence) :
    review check_c0ce3d3cc229_3 e = .matched ↔ backed check_c0ce3d3cc229_3 e :=
  matched_iff check_c0ce3d3cc229_3 e
example : tests check_c0ce3d3cc229_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十二条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_0a3ad8d73c99_42 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_0a3ad8d73c99_42 (e : Evidence) :
    review check_0a3ad8d73c99_42 e = .matched ↔ backed check_0a3ad8d73c99_42 e :=
  matched_iff check_0a3ad8d73c99_42 e
example : tests check_0a3ad8d73c99_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十四条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_0a3ad8d73c99_84 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_0a3ad8d73c99_84 (e : Evidence) :
    review check_0a3ad8d73c99_84 e = .matched ↔ backed check_0a3ad8d73c99_84 e :=
  matched_iff check_0a3ad8d73c99_84 e
example : tests check_0a3ad8d73c99_84 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十八条（节选）　经当事人同意，也可以邀请相关组织参与协商和解。
同一记录可选事项核对
-/
def check_9c7edd3960be_38 : Rule :=
  ⟨"经当事人同意，也可以", true, .actInvite, "相关组织参与协商和解"⟩
theorem rule_9c7edd3960be_38 (e : Evidence) :
    review check_9c7edd3960be_38 e = .matched ↔ backed check_9c7edd3960be_38 e :=
  matched_iff check_9c7edd3960be_38 e
example : tests check_9c7edd3960be_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第七条（节选）　有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_4a21d4f72ac0_7 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_4a21d4f72ac0_7 (e : Evidence) :
    review check_4a21d4f72ac0_7 e = .matched ↔ backed check_4a21d4f72ac0_7 e :=
  matched_iff check_4a21d4f72ac0_7 e
example : tests check_4a21d4f72ac0_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第九条（节选）　控制性详细规划、乡规划、村庄规划应当落实幼儿园布局规划的有关内容。
同一记录办理事项核对
-/
def check_1aa457435d95_9 : Rule :=
  ⟨"控制性详细规划、乡规划、村庄规划应当", false, .actImplement, "幼儿园布局规划的有关内容"⟩
theorem rule_1aa457435d95_9 (e : Evidence) :
    review check_1aa457435d95_9 e = .matched ↔ backed check_1aa457435d95_9 e :=
  matched_iff check_1aa457435d95_9 e
example : tests check_1aa457435d95_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十一条（节选）　在人员拥挤时段，中小学校、幼儿园应当安排专人疏导。
同一记录办理事项核对
-/
def check_a9a199b748f7_31 : Rule :=
  ⟨"在人员拥挤时段，中小学校、幼儿园应当", false, .actArrange, "专人疏导"⟩
theorem rule_a9a199b748f7_31 (e : Evidence) :
    review check_a9a199b748f7_31 e = .matched ↔ backed check_a9a199b748f7_31 e :=
  matched_iff check_a9a199b748f7_31 e
example : tests check_a9a199b748f7_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第八条（节选）　生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
同一记录办理事项核对
-/
def check_f2944509df6c_8 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当", false, .actHear, "工会的意见"⟩
theorem rule_f2944509df6c_8 (e : Evidence) :
    review check_f2944509df6c_8 e = .matched ↔ backed check_f2944509df6c_8 e :=
  matched_iff check_f2944509df6c_8 e
example : tests check_f2944509df6c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十七条（节选）　宗教院校应当制定招生简章，
同一记录办理事项核对
-/
def check_7c497a7af6eb_17 : Rule :=
  ⟨"宗教院校应当", false, .actMake, "招生简章"⟩
theorem rule_7c497a7af6eb_17 (e : Evidence) :
    review check_7c497a7af6eb_17 e = .matched ↔ backed check_7c497a7af6eb_17 e :=
  matched_iff check_7c497a7af6eb_17 e
example : tests check_7c497a7af6eb_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_23bea56af515_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_23bea56af515_9 (e : Evidence) :
    review check_23bea56af515_9 e = .matched ↔ backed check_23bea56af515_9 e :=
  matched_iff check_23bea56af515_9 e
example : tests check_23bea56af515_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第十条（节选）　教师的聘任应当遵循双方地位平等的原则，
同一记录办理事项核对
-/
def check_cf515eb8c550_10 : Rule :=
  ⟨"教师的聘任应当", false, .actFollow, "双方地位平等的原则"⟩
theorem rule_cf515eb8c550_10 (e : Evidence) :
    review check_cf515eb8c550_10 e = .matched ↔ backed check_cf515eb8c550_10 e :=
  matched_iff check_cf515eb8c550_10 e
example : tests check_cf515eb8c550_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_97c81e100efc_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_97c81e100efc_4 (e : Evidence) :
    review check_97c81e100efc_4 e = .matched ↔ backed check_97c81e100efc_4 e :=
  matched_iff check_97c81e100efc_4 e
example : tests check_97c81e100efc_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第六条（节选）　审计机关和审计人员办理审计事项，应当遵守审计纪律和回避等制度，
同一记录办理事项核对
-/
def check_a35c85e95ada_6 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，应当", false, .actObserve, "审计纪律和回避等制度"⟩
theorem rule_a35c85e95ada_6 (e : Evidence) :
    review check_a35c85e95ada_6 e = .matched ↔ backed check_a35c85e95ada_6 e :=
  matched_iff check_a35c85e95ada_6 e
example : tests check_a35c85e95ada_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十二条（节选）　未成年人的父亲、母亲应当明确在家庭教育中应尽的责任，
同一记录办理事项核对
-/
def check_472da91e071c_12 : Rule :=
  ⟨"未成年人的父亲、母亲应当", false, .actSpecify, "在家庭教育中应尽的责任"⟩
theorem rule_472da91e071c_12 (e : Evidence) :
    review check_472da91e071c_12 e = .matched ↔ backed check_472da91e071c_12 e :=
  matched_iff check_472da91e071c_12 e
example : tests check_472da91e071c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十条（节选）　未成年人的父母或者其他监护人应当参加有关国家机关、群团组织、学校、幼儿园、居民委员会、村民委员会等开展的公益性家庭教育指导和实践活动，
同一记录办理事项核对
-/
def check_472da91e071c_20 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", false, .actAttend, "有关国家机关、群团组织、学校、幼儿园、居民委员会、村民委员会等开展的公益性家庭教育指导和实践活动"⟩
theorem rule_472da91e071c_20 (e : Evidence) :
    review check_472da91e071c_20 e = .matched ↔ backed check_472da91e071c_20 e :=
  matched_iff check_472da91e071c_20 e
example : tests check_472da91e071c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十三条（节选）　县级以上人民政府及其教育、民政、卫生健康等部门和妇女联合会等单位应当组织建立家庭教育指导服务专业队伍，
同一记录办理事项核对
-/
def check_472da91e071c_23 : Rule :=
  ⟨"县级以上人民政府及其教育、民政、卫生健康等部门和妇女联合会等单位应当", false, .actOrganize, "建立家庭教育指导服务专业队伍"⟩
theorem rule_472da91e071c_23 (e : Evidence) :
    review check_472da91e071c_23 e = .matched ↔ backed check_472da91e071c_23 e :=
  matched_iff check_472da91e071c_23 e
example : tests check_472da91e071c_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十一条（节选）　学校、幼儿园应当落实家访制度，
同一记录办理事项核对
-/
def check_472da91e071c_31 : Rule :=
  ⟨"学校、幼儿园应当", false, .actImplement, "家访制度"⟩
theorem rule_472da91e071c_31 (e : Evidence) :
    review check_472da91e071c_31 e = .matched ↔ backed check_472da91e071c_31 e :=
  matched_iff check_472da91e071c_31 e
example : tests check_472da91e071c_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_bc1e5508ad48_3 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_bc1e5508ad48_3 (e : Evidence) :
    review check_bc1e5508ad48_3 e = .matched ↔ backed check_bc1e5508ad48_3 e :=
  matched_iff check_bc1e5508ad48_3 e
example : tests check_bc1e5508ad48_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十七条（节选）　县级以上人民政府应当建立健全志愿服务组织孵化培育机制，
同一记录办理事项核对
-/
def check_bc1e5508ad48_27 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuildAndImprove, "志愿服务组织孵化培育机制"⟩
theorem rule_bc1e5508ad48_27 (e : Evidence) :
    review check_bc1e5508ad48_27 e = .matched ↔ backed check_bc1e5508ad48_27 e :=
  matched_iff check_bc1e5508ad48_27 e
example : tests check_bc1e5508ad48_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十七条（节选）　县级以上人民政府应当制定促进慈善事业发展的政策和措施，
同一记录办理事项核对
-/
def check_5f75e283cdf8_47 : Rule :=
  ⟨"县级以上人民政府应当", false, .actMake, "促进慈善事业发展的政策和措施"⟩
theorem rule_5f75e283cdf8_47 (e : Evidence) :
    review check_5f75e283cdf8_47 e = .matched ↔ backed check_5f75e283cdf8_47 e :=
  matched_iff check_5f75e283cdf8_47 e
example : tests check_5f75e283cdf8_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第八条（节选）　旅游者应当遵守社会公共秩序和社会公德，
同一记录办理事项核对
-/
def check_09bd5585ebde_8 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "社会公共秩序和社会公德"⟩
theorem rule_09bd5585ebde_8 (e : Evidence) :
    review check_09bd5585ebde_8 e = .matched ↔ backed check_09bd5585ebde_8 e :=
  matched_iff check_09bd5585ebde_8 e
example : tests check_09bd5585ebde_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十六条（节选）　学校、幼儿园及其教职员工应当遵守法律法规和职业道德规范，
同一记录办理事项核对
-/
def check_bb709dcc5de3_16 : Rule :=
  ⟨"学校、幼儿园及其教职员工应当", false, .actObserve, "法律法规和职业道德规范"⟩
theorem rule_bb709dcc5de3_16 (e : Evidence) :
    review check_bb709dcc5de3_16 e = .matched ↔ backed check_bb709dcc5de3_16 e :=
  matched_iff check_bb709dcc5de3_16 e
example : tests check_bb709dcc5de3_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第四条（节选）　少数民族公民应当履行宪法和法律法规规定的义务。
同一记录办理事项核对
-/
def check_a9a5c0a9a0a5_4 : Rule :=
  ⟨"少数民族公民应当", false, .actFulfill, "宪法和法律法规规定的义务"⟩
theorem rule_a9a5c0a9a0a5_4 (e : Evidence) :
    review check_a9a5c0a9a0a5_4 e = .matched ↔ backed check_a9a5c0a9a0a5_4 e :=
  matched_iff check_a9a5c0a9a0a5_4 e
example : tests check_a9a5c0a9a0a5_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十二条（节选）　业主应当配合节能改造工程的实施。
同一记录办理事项核对
-/
def check_0962f592862f_32 : Rule :=
  ⟨"业主应当", false, .actAssist, "节能改造工程的实施"⟩
theorem rule_0962f592862f_32 (e : Evidence) :
    review check_0962f592862f_32 e = .matched ↔ backed check_0962f592862f_32 e :=
  matched_iff check_0962f592862f_32 e
example : tests check_0962f592862f_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十一条（节选）　查封、扣押、冻结涉案财物，应当遵守法定权限、条件和程序，
同一记录办理事项核对
-/
def check_84990a8038d7_31 : Rule :=
  ⟨"查封、扣押、冻结涉案财物，应当", false, .actObserve, "法定权限、条件和程序"⟩
theorem rule_84990a8038d7_31 (e : Evidence) :
    review check_84990a8038d7_31 e = .matched ↔ backed check_84990a8038d7_31 e :=
  matched_iff check_84990a8038d7_31 e
example : tests check_84990a8038d7_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十三条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_30cb59a90895_23 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_30cb59a90895_23 (e : Evidence) :
    review check_30cb59a90895_23 e = .matched ↔ backed check_30cb59a90895_23 e :=
  matched_iff check_30cb59a90895_23 e
example : tests check_30cb59a90895_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十五条（节选）　涉及重金属污染的企业事业单位和其他生产经营者，应当落实重金属安全防控措施，
同一记录办理事项核对
-/
def check_8979e7549857_35 : Rule :=
  ⟨"涉及重金属污染的企业事业单位和其他生产经营者，应当", false, .actImplement, "重金属安全防控措施"⟩
theorem rule_8979e7549857_35 (e : Evidence) :
    review check_8979e7549857_35 e = .matched ↔ backed check_8979e7549857_35 e :=
  matched_iff check_8979e7549857_35 e
example : tests check_8979e7549857_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第六十一条（节选）　在饮用水水源保护区的边界应当设立明确的地理界标和明显的警示标志，
同一记录办理事项核对
-/
def check_8979e7549857_61 : Rule :=
  ⟨"在饮用水水源保护区的边界应当", false, .actCreate, "明确的地理界标和明显的警示标志"⟩
theorem rule_8979e7549857_61 (e : Evidence) :
    review check_8979e7549857_61 e = .matched ↔ backed check_8979e7549857_61 e :=
  matched_iff check_8979e7549857_61 e
example : tests check_8979e7549857_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十四条（节选）　渡口运营人应当设置方便旅客上下渡船和渡船靠泊的设施、设备，
同一记录办理事项核对
-/
def check_be691cf34257_24 : Rule :=
  ⟨"渡口运营人应当", false, .actSetUp, "方便旅客上下渡船和渡船靠泊的设施、设备"⟩
theorem rule_be691cf34257_24 (e : Evidence) :
    review check_be691cf34257_24 e = .matched ↔ backed check_be691cf34257_24 e :=
  matched_iff check_be691cf34257_24 e
example : tests check_be691cf34257_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十四条（节选）　必要时，应当邀请专家、专业技术人员参与，
同一记录办理事项核对
-/
def check_b778c354ebb3_24 : Rule :=
  ⟨"必要时，应当", false, .actInvite, "专家、专业技术人员参与"⟩
theorem rule_b778c354ebb3_24 (e : Evidence) :
    review check_b778c354ebb3_24 e = .matched ↔ backed check_b778c354ebb3_24 e :=
  matched_iff check_b778c354ebb3_24 e
example : tests check_b778c354ebb3_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十六条（节选）　船舶、设施、民用航空器以及人员在海上发生突发事件，应当采取有效措施积极进行自救。
同一记录办理事项核对
-/
def check_b778c354ebb3_26 : Rule :=
  ⟨"船舶、设施、民用航空器以及人员在海上发生突发事件，应当", false, .actTake, "有效措施积极进行自救"⟩
theorem rule_b778c354ebb3_26 (e : Evidence) :
    review check_b778c354ebb3_26 e = .matched ↔ backed check_b778c354ebb3_26 e :=
  matched_iff check_b778c354ebb3_26 e
example : tests check_b778c354ebb3_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十一条（节选）　海上遇险的船舶、设施、民用航空器以及人员应当配合海上搜寻救助行动。
同一记录办理事项核对
-/
def check_b778c354ebb3_31 : Rule :=
  ⟨"海上遇险的船舶、设施、民用航空器以及人员应当", false, .actAssist, "海上搜寻救助行动"⟩
theorem rule_b778c354ebb3_31 (e : Evidence) :
    review check_b778c354ebb3_31 e = .matched ↔ backed check_b778c354ebb3_31 e :=
  matched_iff check_b778c354ebb3_31 e
example : tests check_b778c354ebb3_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十九条（节选）　填海、围海以及投放人工渔礁等改变或者严重改变海域自然属性的用海项目，海域使用申请人应当提交海域使用论证报告。
同一记录办理事项核对
-/
def check_26f07fd0c6c7_19 : Rule :=
  ⟨"填海、围海以及投放人工渔礁等改变或者严重改变海域自然属性的用海项目，海域使用申请人应当", false, .actSubmit, "海域使用论证报告"⟩
theorem rule_26f07fd0c6c7_19 (e : Evidence) :
    review check_26f07fd0c6c7_19 e = .matched ↔ backed check_26f07fd0c6c7_19 e :=
  matched_iff check_26f07fd0c6c7_19 e
example : tests check_26f07fd0c6c7_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平和诚实信用的原则。
同一记录办理事项核对
-/
def check_4ff885f9e29d_6 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平和诚实信用的原则"⟩
theorem rule_4ff885f9e29d_6 (e : Evidence) :
    review check_4ff885f9e29d_6 e = .matched ↔ backed check_4ff885f9e29d_6 e :=
  matched_iff check_4ff885f9e29d_6 e
example : tests check_4ff885f9e29d_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第二十七条（节选）　单位燃气用户应当落实安全管理制度，
同一记录办理事项核对
-/
def check_ed4cfe40233d_27 : Rule :=
  ⟨"单位燃气用户应当", false, .actImplement, "安全管理制度"⟩
theorem rule_ed4cfe40233d_27 (e : Evidence) :
    review check_ed4cfe40233d_27 e = .matched ↔ backed check_ed4cfe40233d_27 e :=
  matched_iff check_ed4cfe40233d_27 e
example : tests check_ed4cfe40233d_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十四条（节选）　城市应当开展创建卫生城市活动，
同一记录办理事项核对
-/
def check_ed99be269c28_14 : Rule :=
  ⟨"城市应当", false, .actCarryOut, "创建卫生城市活动"⟩
theorem rule_ed99be269c28_14 (e : Evidence) :
    review check_ed99be269c28_14 e = .matched ↔ backed check_ed99be269c28_14 e :=
  matched_iff check_ed99be269c28_14 e
example : tests check_ed99be269c28_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十五条（节选）　乡（镇）、村应当开展以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所、整治环境和除害防病为重点的创建卫生乡（镇）、卫生村活动。
同一记录办理事项核对
-/
def check_ed99be269c28_15 : Rule :=
  ⟨"乡（镇）、村应当", false, .actCarryOut, "以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所、整治环境和除害防病为重点的创建卫生乡（镇）、卫生村活动"⟩
theorem rule_ed99be269c28_15 (e : Evidence) :
    review check_ed99be269c28_15 e = .matched ↔ backed check_ed99be269c28_15 e :=
  matched_iff check_ed99be269c28_15 e
example : tests check_ed99be269c28_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第九条（节选）　父母或者其他监护人应当履行监护职责，
同一记录办理事项核对
-/
def check_8055cd1bac91_9 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actFulfill, "监护职责"⟩
theorem rule_8055cd1bac91_9 (e : Evidence) :
    review check_8055cd1bac91_9 e = .matched ↔ backed check_8055cd1bac91_9 e :=
  matched_iff check_8055cd1bac91_9 e
example : tests check_8055cd1bac91_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十七条（节选）　招收特殊需要儿童的学前教育机构应当配备必要的康复设施、设备和专业康复人员，
同一记录办理事项核对
-/
def check_8055cd1bac91_17 : Rule :=
  ⟨"招收特殊需要儿童的学前教育机构应当", false, .actEquip, "必要的康复设施、设备和专业康复人员"⟩
theorem rule_8055cd1bac91_17 (e : Evidence) :
    review check_8055cd1bac91_17 e = .matched ↔ backed check_8055cd1bac91_17 e :=
  matched_iff check_8055cd1bac91_17 e
example : tests check_8055cd1bac91_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十三条（节选）　餐饮服务经营者应当提供合理分量饭菜，
同一记录办理事项核对
-/
def check_199caf521fb5_13 : Rule :=
  ⟨"餐饮服务经营者应当", false, .actSupply, "合理分量饭菜"⟩
theorem rule_199caf521fb5_13 (e : Evidence) :
    review check_199caf521fb5_13 e = .matched ↔ backed check_199caf521fb5_13 e :=
  matched_iff check_199caf521fb5_13 e
example : tests check_199caf521fb5_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十六条（节选）　有关部门和单位应当建立健全本行业信用分级分类管理制度，
同一记录办理事项核对
-/
def check_f9a29fdd18d4_26 : Rule :=
  ⟨"有关部门和单位应当", false, .actBuildAndImprove, "本行业信用分级分类管理制度"⟩
theorem rule_f9a29fdd18d4_26 (e : Evidence) :
    review check_f9a29fdd18d4_26 e = .matched ↔ backed check_f9a29fdd18d4_26 e :=
  matched_iff check_f9a29fdd18d4_26 e
example : tests check_f9a29fdd18d4_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十八条（节选）　公共图书馆、科技馆、基层综合性文化服务中心等公共文化设施应当配备禁毒知识读物。
同一记录办理事项核对
-/
def check_6858842852fa_18 : Rule :=
  ⟨"公共图书馆、科技馆、基层综合性文化服务中心等公共文化设施应当", false, .actEquip, "禁毒知识读物"⟩
theorem rule_6858842852fa_18 (e : Evidence) :
    review check_6858842852fa_18 e = .matched ↔ backed check_6858842852fa_18 e :=
  matched_iff check_6858842852fa_18 e
example : tests check_6858842852fa_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十条（节选）　基层群众性自治组织、老年人组织或者赡养人所在单位应当监督赡养协议、赡养承诺书以及遗赠扶养协议的履行。
同一记录办理事项核对
-/
def check_e3e16226b9ab_20 : Rule :=
  ⟨"基层群众性自治组织、老年人组织或者赡养人所在单位应当", false, .actOversee, "赡养协议、赡养承诺书以及遗赠扶养协议的履行"⟩
theorem rule_e3e16226b9ab_20 (e : Evidence) :
    review check_e3e16226b9ab_20 e = .matched ↔ backed check_e3e16226b9ab_20 e :=
  matched_iff check_e3e16226b9ab_20 e
example : tests check_e3e16226b9ab_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第七条（节选）　老年教育机构应当接受教育行政部门的业务指导。
同一记录办理事项核对
-/
def check_eee2441a15a0_7 : Rule :=
  ⟨"老年教育机构应当", false, .actUndergo, "教育行政部门的业务指导"⟩
theorem rule_eee2441a15a0_7 (e : Evidence) :
    review check_eee2441a15a0_7 e = .matched ↔ backed check_eee2441a15a0_7 e :=
  matched_iff check_eee2441a15a0_7 e
example : tests check_eee2441a15a0_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十八条（节选）　按照每一百户不低于二十平方米的标准在新建城镇居住区配套建设的社区养老服务设施，或者通过改建、购置、置换、租赁等方式在已建成城镇居住区配置的社区养老服务设施，负责运营的养老服务组织应当划定老年教育场所，
同一记录办理事项核对
-/
def check_eee2441a15a0_18 : Rule :=
  ⟨"按照每一百户不低于二十平方米的标准在新建城镇居住区配套建设的社区养老服务设施，或者通过改建、购置、置换、租赁等方式在已建成城镇居住区配置的社区养老服务设施，负责运营的养老服务组织应当", false, .actDemarcate, "老年教育场所"⟩
theorem rule_eee2441a15a0_18 (e : Evidence) :
    review check_eee2441a15a0_18 e = .matched ↔ backed check_eee2441a15a0_18 e :=
  matched_iff check_eee2441a15a0_18 e
example : tests check_eee2441a15a0_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三十六条（节选）　广播电台、电视台应当安排播出适合老年人收听、收看的节目，
同一记录办理事项核对
-/
def check_eee2441a15a0_36 : Rule :=
  ⟨"广播电台、电视台应当", false, .actArrange, "播出适合老年人收听、收看的节目"⟩
theorem rule_eee2441a15a0_36 (e : Evidence) :
    review check_eee2441a15a0_36 e = .matched ↔ backed check_eee2441a15a0_36 e :=
  matched_iff check_eee2441a15a0_36 e
example : tests check_eee2441a15a0_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第三十六条（节选）　职业学校应当落实教师继续教育制度，
同一记录办理事项核对
-/
def check_e10d17b81038_36 : Rule :=
  ⟨"职业学校应当", false, .actImplement, "教师继续教育制度"⟩
theorem rule_e10d17b81038_36 (e : Evidence) :
    review check_e10d17b81038_36 e = .matched ↔ backed check_e10d17b81038_36 e :=
  matched_iff check_e10d17b81038_36 e
example : tests check_e10d17b81038_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第四条（节选）　节能工作应当实施节约与开发并举、把节约放在首位的能源发展战略，
同一记录办理事项核对
-/
def check_62624f09fc8b_4 : Rule :=
  ⟨"节能工作应当", false, .actApply, "节约与开发并举、把节约放在首位的能源发展战略"⟩
theorem rule_62624f09fc8b_4 (e : Evidence) :
    review check_62624f09fc8b_4 e = .matched ↔ backed check_62624f09fc8b_4 e :=
  matched_iff check_62624f09fc8b_4 e
example : tests check_62624f09fc8b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十四条（节选）　省、设区的市人民政府应当安排节能专项资金，
同一记录办理事项核对
-/
def check_62624f09fc8b_34 : Rule :=
  ⟨"省、设区的市人民政府应当", false, .actArrange, "节能专项资金"⟩
theorem rule_62624f09fc8b_34 (e : Evidence) :
    review check_62624f09fc8b_34 e = .matched ↔ backed check_62624f09fc8b_34 e :=
  matched_iff check_62624f09fc8b_34 e
example : tests check_62624f09fc8b_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第三十五条（节选）　县级以上人民政府应当建立健全行政执法责任追究制度与机制，
同一记录办理事项核对
-/
def check_127d0f78f220_35 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuildAndImprove, "行政执法责任追究制度与机制"⟩
theorem rule_127d0f78f220_35 (e : Evidence) :
    review check_127d0f78f220_35 e = .matched ↔ backed check_127d0f78f220_35 e :=
  matched_iff check_127d0f78f220_35 e
example : tests check_127d0f78f220_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十五条（节选）　设区的市或者县（市、区）人民政府确定新增出租汽车运力，应当召开听证会，
同一记录办理事项核对
-/
def check_9086c9792e3b_25 : Rule :=
  ⟨"设区的市或者县（市、区）人民政府确定新增出租汽车运力，应当", false, .actConvene, "听证会"⟩
theorem rule_9086c9792e3b_25 (e : Evidence) :
    review check_9086c9792e3b_25 e = .matched ↔ backed check_9086c9792e3b_25 e :=
  matched_iff check_9086c9792e3b_25 e
example : tests check_9086c9792e3b_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十九条（节选）　建设单位或者管理单位应当设置安全防护设施和警示标识，
同一记录办理事项核对
-/
def check_643007594580_19 : Rule :=
  ⟨"建设单位或者管理单位应当", false, .actSetUp, "安全防护设施和警示标识"⟩
theorem rule_643007594580_19 (e : Evidence) :
    review check_643007594580_19 e = .matched ↔ backed check_643007594580_19 e :=
  matched_iff check_643007594580_19 e
example : tests check_643007594580_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十九条（节选）　烟台市人民政府、长岛试验区管理机构应当完善长岛试验区垃圾接收、转运以及处理处置等基础设施，
同一记录办理事项核对
-/
def check_14f0b1457cd0_29 : Rule :=
  ⟨"烟台市人民政府、长岛试验区管理机构应当", false, .actImprove, "长岛试验区垃圾接收、转运以及处理处置等基础设施"⟩
theorem rule_14f0b1457cd0_29 (e : Evidence) :
    review check_14f0b1457cd0_29 e = .matched ↔ backed check_14f0b1457cd0_29 e :=
  matched_iff check_14f0b1457cd0_29 e
example : tests check_14f0b1457cd0_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十六条（节选）　新建的跨海、跨河特大桥和超限高层建筑物、构筑物，应当设置强震动监测设施。
同一记录办理事项核对
-/
def check_b9015641e74c_16 : Rule :=
  ⟨"新建的跨海、跨河特大桥和超限高层建筑物、构筑物，应当", false, .actSetUp, "强震动监测设施"⟩
theorem rule_b9015641e74c_16 (e : Evidence) :
    review check_b9015641e74c_16 e = .matched ↔ backed check_b9015641e74c_16 e :=
  matched_iff check_b9015641e74c_16 e
example : tests check_b9015641e74c_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十九条（节选）　建设地震监测设施应当遵守有关法律、法规，
同一记录办理事项核对
-/
def check_b9015641e74c_19 : Rule :=
  ⟨"建设地震监测设施应当", false, .actObserve, "有关法律、法规"⟩
theorem rule_b9015641e74c_19 (e : Evidence) :
    review check_b9015641e74c_19 e = .matched ↔ backed check_b9015641e74c_19 e :=
  matched_iff check_b9015641e74c_19 e
example : tests check_b9015641e74c_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第四十条（节选）　高速铁路、城市轻轨、地铁、枢纽变电站、输油输气管线（站）、核设施等工程设施和可能发生严重次生灾害的建设工程，应当设置地震紧急自动处置技术系统。
同一记录办理事项核对
-/
def check_b9015641e74c_40 : Rule :=
  ⟨"高速铁路、城市轻轨、地铁、枢纽变电站、输油输气管线（站）、核设施等工程设施和可能发生严重次生灾害的建设工程，应当", false, .actSetUp, "地震紧急自动处置技术系统"⟩
theorem rule_b9015641e74c_40 (e : Evidence) :
    review check_b9015641e74c_40 e = .matched ↔ backed check_b9015641e74c_40 e :=
  matched_iff check_b9015641e74c_40 e
example : tests check_b9015641e74c_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十七条（节选）　对保税港区与其他海关特殊监管区域之间销售、转移的货物，海关应当提供通关便利。
同一记录办理事项核对
-/
def check_39e54b726faf_17 : Rule :=
  ⟨"对保税港区与其他海关特殊监管区域之间销售、转移的货物，海关应当", false, .actSupply, "通关便利"⟩
theorem rule_39e54b726faf_17 (e : Evidence) :
    review check_39e54b726faf_17 e = .matched ↔ backed check_39e54b726faf_17 e :=
  matched_iff check_39e54b726faf_17 e
example : tests check_39e54b726faf_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十七条（节选）　保税港区管委会可以设立行政执法机构，
同一记录可选事项核对
-/
def check_39e54b726faf_37 : Rule :=
  ⟨"保税港区管委会可以", true, .actCreate, "行政执法机构"⟩
theorem rule_39e54b726faf_37 (e : Evidence) :
    review check_39e54b726faf_37 e = .matched ↔ backed check_39e54b726faf_37 e :=
  matched_iff check_39e54b726faf_37 e
example : tests check_39e54b726faf_37 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十条（节选）　西海岸新区内各经济功能区需要由西海岸新区管理委员会全域统筹的事项，应当接受西海岸新区管理委员会的统一管理。
同一记录办理事项核对
-/
def check_6408202c07ad_10 : Rule :=
  ⟨"西海岸新区内各经济功能区需要由西海岸新区管理委员会全域统筹的事项，应当", false, .actUndergo, "西海岸新区管理委员会的统一管理"⟩
theorem rule_6408202c07ad_10 (e : Evidence) :
    review check_6408202c07ad_10 e = .matched ↔ backed check_6408202c07ad_10 e :=
  matched_iff check_6408202c07ad_10 e
example : tests check_6408202c07ad_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十八条（节选）　西海岸新区应当实施最严格的水资源管理制度，
同一记录办理事项核对
-/
def check_6408202c07ad_38 : Rule :=
  ⟨"西海岸新区应当", false, .actApply, "最严格的水资源管理制度"⟩
theorem rule_6408202c07ad_38 (e : Evidence) :
    review check_6408202c07ad_38 e = .matched ↔ backed check_6408202c07ad_38 e :=
  matched_iff check_6408202c07ad_38 e
example : tests check_6408202c07ad_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十二条（节选）　食品生产企业在食品生产许可有效期内连续停产歇业超过三个月的，在恢复生产前应当开展食品安全自查，
同一记录办理事项核对
-/
def check_715ec9a2c2e1_22 : Rule :=
  ⟨"食品生产企业在食品生产许可有效期内连续停产歇业超过三个月的，在恢复生产前应当", false, .actCarryOut, "食品安全自查"⟩
theorem rule_715ec9a2c2e1_22 (e : Evidence) :
    review check_715ec9a2c2e1_22 e = .matched ↔ backed check_715ec9a2c2e1_22 e :=
  matched_iff check_715ec9a2c2e1_22 e
example : tests check_715ec9a2c2e1_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十一条（节选）　鼓励入网餐饮服务提供者通过网络公开食品加工制作过程，网络食品交易第三方平台提供者应当提供技术支持。
同一记录办理事项核对
-/
def check_715ec9a2c2e1_41 : Rule :=
  ⟨"鼓励入网餐饮服务提供者通过网络公开食品加工制作过程，网络食品交易第三方平台提供者应当", false, .actSupply, "技术支持"⟩
theorem rule_715ec9a2c2e1_41 (e : Evidence) :
    review check_715ec9a2c2e1_41 e = .matched ↔ backed check_715ec9a2c2e1_41 e :=
  matched_iff check_715ec9a2c2e1_41 e
example : tests check_715ec9a2c2e1_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十条（节选）　机关和社会团体储备物资、群众备料应当落实储备地点、数量和运输措施。
同一记录办理事项核对
-/
def check_cf0311615987_20 : Rule :=
  ⟨"机关和社会团体储备物资、群众备料应当", false, .actImplement, "储备地点、数量和运输措施"⟩
theorem rule_cf0311615987_20 (e : Evidence) :
    review check_cf0311615987_20 e = .matched ↔ backed check_cf0311615987_20 e :=
  matched_iff check_cf0311615987_20 e
example : tests check_cf0311615987_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
