import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二条（节选）　根据自贸试验区建设与发展的需要，报经国务院批准的自贸试验区扩展区域，
实际情况和需要核对
-/
def check_8238a70eabf2_2 : Rule :=
  ⟨"", .record, .need, "根据自贸试验区建设与发展的需要", "报经国务院批准的自贸试验区扩展区域"⟩
theorem rule_8238a70eabf2_2 (e : Evidence) :
    review check_8238a70eabf2_2 e = .matched ↔ confirmed check_8238a70eabf2_2 e :=
  matched_iff check_8238a70eabf2_2 e
example : tests check_8238a70eabf2_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十五条（节选）　平潭片区可以根据改革试点任务要求，探索实行更加开放的涉台投资贸易试验措施。
明列依据与可选行为核对
-/
def check_8238a70eabf2_45 : Rule :=
  ⟨"平潭片区", .option, .requirement, "根据改革试点任务要求", "探索实行更加开放的涉台投资贸易试验措施"⟩
theorem rule_8238a70eabf2_45 (e : Evidence) :
    review check_8238a70eabf2_45 e = .matched ↔ confirmed check_8238a70eabf2_45 e :=
  matched_iff check_8238a70eabf2_45 e
example : tests check_8238a70eabf2_45 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十七条（节选）　实验区管委会可以根据发展需要，在坚持国家法制统一原则和不违背本省地方性法规基本原则的前提下，
明列依据与可选行为核对
-/
def check_f566009be44a_57 : Rule :=
  ⟨"实验区管委会", .option, .need, "根据发展需要", "在坚持国家法制统一原则和不违背本省地方性法规基本原则的前提下"⟩
theorem rule_f566009be44a_57 (e : Evidence) :
    review check_f566009be44a_57 e = .matched ↔ confirmed check_f566009be44a_57 e :=
  matched_iff check_f566009be44a_57 e
example : tests check_f566009be44a_57 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十八条（节选）　实验区行政执法机关依照有关规定，加强与台湾地区执法单位的交流与合作。
明列依据与办理记录核对
-/
def check_f566009be44a_58 : Rule :=
  ⟨"实验区行政执法机关", .record, .rule, "依照有关规定", "加强与台湾地区执法单位的交流与合作"⟩
theorem rule_f566009be44a_58 (e : Evidence) :
    review check_f566009be44a_58 e = .matched ↔ confirmed check_f566009be44a_58 e :=
  matched_iff check_f566009be44a_58 e
example : tests check_f566009be44a_58 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第六条（节选）　学校按照素质教育的要求开展教育教学活动。
明列依据与办理记录核对
-/
def check_6d460a97e7f6_6 : Rule :=
  ⟨"学校", .record, .requirement, "按照素质教育的要求", "开展教育教学活动"⟩
theorem rule_6d460a97e7f6_6 (e : Evidence) :
    review check_6d460a97e7f6_6 e = .matched ↔ confirmed check_6d460a97e7f6_6 e :=
  matched_iff check_6d460a97e7f6_6 e
example : tests check_6d460a97e7f6_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十一条（节选）　各类场馆、学生校外活动场所和公共文化体育设施按照规定对学生免费或者优惠开放。
明列依据与办理记录核对
-/
def check_6d460a97e7f6_41 : Rule :=
  ⟨"各类场馆、学生校外活动场所和公共文化体育设施", .record, .rule, "按照规定", "对学生免费或者优惠开放"⟩
theorem rule_6d460a97e7f6_41 (e : Evidence) :
    review check_6d460a97e7f6_41 e = .matched ↔ confirmed check_6d460a97e7f6_41 e :=
  matched_iff check_6d460a97e7f6_41 e
example : tests check_6d460a97e7f6_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十七条（节选）　县级以上地方人民政府按照国家和本省有关规定，统筹城乡人口流动、学龄人口变化等因素，
明列依据与办理记录核对
-/
def check_6d460a97e7f6_47 : Rule :=
  ⟨"县级以上地方人民政府", .record, .rule, "按照国家和本省有关规定", "统筹城乡人口流动、学龄人口变化等因素"⟩
theorem rule_6d460a97e7f6_47 (e : Evidence) :
    review check_6d460a97e7f6_47 e = .matched ↔ confirmed check_6d460a97e7f6_47 e :=
  matched_iff check_6d460a97e7f6_47 e
example : tests check_6d460a97e7f6_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第六十七条（节选）　县级以上地方人民政府发展改革、财政、农业农村、审计等部门应当按照各自职责对乡村振兴规划制定和实施情况、乡村振兴各项政策措施落实情况、农业农村投入优先保障机制落实情况、乡村振兴资金安全及其绩效情况等进行监督检查，
明列依据与办理记录核对
-/
def check_08a28d5b3716_67 : Rule :=
  ⟨"县级以上地方人民政府发展改革、财政、农业农村、审计等部门", .duty, .division, "按照各自职责", "对乡村振兴规划制定和实施情况、乡村振兴各项政策措施落实情况、农业农村投入优先保障机制落实情况、乡村振兴资金安全及其绩效情况等进行监督检查"⟩
theorem rule_08a28d5b3716_67 (e : Evidence) :
    review check_08a28d5b3716_67 e = .matched ↔ confirmed check_08a28d5b3716_67 e :=
  matched_iff check_08a28d5b3716_67 e
example : tests check_08a28d5b3716_67 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会以及其他有关社会组织依照法律和章程规定组织开展公益性就业服务，
明列依据与办理记录核对
-/
def check_863a85107256_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会以及其他有关社会组织", .record, .rule, "依照法律和章程规定", "组织开展公益性就业服务"⟩
theorem rule_863a85107256_7 (e : Evidence) :
    review check_863a85107256_7 e = .matched ↔ confirmed check_863a85107256_7 e :=
  matched_iff check_863a85107256_7 e
example : tests check_863a85107256_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第二条（节选）　根据工作需要，受省人大常委会委托，
实际情况和需要核对
-/
def check_7567bd1001b7_2 : Rule :=
  ⟨"", .record, .need, "根据工作需要", "受省人大常委会委托"⟩
theorem rule_7567bd1001b7_2 (e : Evidence) :
    review check_7567bd1001b7_2 e = .matched ↔ confirmed check_7567bd1001b7_2 e :=
  matched_iff check_7567bd1001b7_2 e
example : tests check_7567bd1001b7_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十五条（节选）　对商业混淆、商业贿赂、侵犯商业秘密等不正当竞争行为，依照反不正当竞争法的规定处理；
明列依据与办理记录核对
-/
def check_189e56389d61_25 : Rule :=
  ⟨"对商业混淆、商业贿赂、侵犯商业秘密等不正当竞争行为，", .record, .rule, "依照反不正当竞争法的规定", "处理"⟩
theorem rule_189e56389d61_25 (e : Evidence) :
    review check_189e56389d61_25 e = .matched ↔ confirmed check_189e56389d61_25 e :=
  matched_iff check_189e56389d61_25 e
example : tests check_189e56389d61_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第七条（节选）　根据现代物流业发展规划，加强物流节点城市和物流园区、物流配送中心建设，
明列依据与办理记录核对
-/
def check_63bd457f2811_7 : Rule :=
  ⟨"", .record, .plan, "根据现代物流业发展规划", "加强物流节点城市和物流园区、物流配送中心建设"⟩
theorem rule_63bd457f2811_7 (e : Evidence) :
    review check_63bd457f2811_7 e = .matched ↔ confirmed check_63bd457f2811_7 e :=
  matched_iff check_63bd457f2811_7 e
example : tests check_63bd457f2811_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第四条（节选）　华侨房屋的租赁权益受国家法律保护，其租赁按照中华人民共和国建设部颁布的《城市房屋租赁管理办法》的规定执行，
明列依据与办理记录核对
-/
def check_6e78ac9ad7a7_4 : Rule :=
  ⟨"华侨房屋的租赁权益受国家法律保护，其租赁", .record, .rule, "按照中华人民共和国建设部颁布的《城市房屋租赁管理办法》的规定", "执行"⟩
theorem rule_6e78ac9ad7a7_4 (e : Evidence) :
    review check_6e78ac9ad7a7_4 e = .matched ↔ confirmed check_6e78ac9ad7a7_4 e :=
  matched_iff check_6e78ac9ad7a7_4 e
example : tests check_6e78ac9ad7a7_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十四条（节选）　农民专业合作社可以根据发展需要，以产品和产业为纽带开展合作与联合，
明列依据与可选行为核对
-/
def check_a8884e08eb54_14 : Rule :=
  ⟨"农民专业合作社", .option, .need, "根据发展需要", "以产品和产业为纽带开展合作与联合"⟩
theorem rule_a8884e08eb54_14 (e : Evidence) :
    review check_a8884e08eb54_14 e = .matched ↔ confirmed check_a8884e08eb54_14 e :=
  matched_iff check_a8884e08eb54_14 e
example : tests check_a8884e08eb54_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府可以根据当地实际，选取华侨历史文化遗存相对集中、旅游基础较好的村镇、街区，
明列依据与可选行为核对
-/
def check_b7c73e090ffa_33 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .option, .circumstance, "根据当地实际", "选取华侨历史文化遗存相对集中、旅游基础较好的村镇、街区"⟩
theorem rule_b7c73e090ffa_33 (e : Evidence) :
    review check_b7c73e090ffa_33 e = .matched ↔ confirmed check_b7c73e090ffa_33 e :=
  matched_iff check_b7c73e090ffa_33 e
example : tests check_b7c73e090ffa_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十七条（节选）　华侨投资者以专利、专有技术等科研成果依法创办企业的，按照留学人员回国创业的规定执行。
明列依据与办理记录核对
-/
def check_adcfa1acd905_17 : Rule :=
  ⟨"华侨投资者以专利、专有技术等科研成果依法创办企业的，", .record, .rule, "按照留学人员回国创业的规定", "执行"⟩
theorem rule_adcfa1acd905_17 (e : Evidence) :
    review check_adcfa1acd905_17 e = .matched ↔ confirmed check_adcfa1acd905_17 e :=
  matched_iff check_adcfa1acd905_17 e
example : tests check_adcfa1acd905_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第九条（节选）　国家历史文化名城、名镇、名村的申报、批准和直接确定的条件与程序，依照国务院《历史文化名城名镇名村保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_87beb5c038b7_9 : Rule :=
  ⟨"国家历史文化名城、名镇、名村的申报、批准和直接确定的条件与程序，", .record, .rule, "依照国务院《历史文化名城名镇名村保护条例》的规定", "执行"⟩
theorem rule_87beb5c038b7_9 (e : Evidence) :
    review check_87beb5c038b7_9 e = .matched ↔ confirmed check_87beb5c038b7_9 e :=
  matched_iff check_87beb5c038b7_9 e
example : tests check_87beb5c038b7_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十六条（节选）　抵押土地使用权的，依照《中华人民共和国担保法》规定办理抵押登记。
明列依据与办理记录核对
-/
def check_2e6325da2d62_36 : Rule :=
  ⟨"抵押土地使用权的，", .record, .rule, "依照《中华人民共和国担保法》规定", "办理抵押登记"⟩
theorem rule_2e6325da2d62_36 (e : Evidence) :
    review check_2e6325da2d62_36 e = .matched ↔ confirmed check_2e6325da2d62_36 e :=
  matched_iff check_2e6325da2d62_36 e
example : tests check_2e6325da2d62_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四十条（节选）　土地使用权租赁登记按国家有关法律法规的规定办理。
明列依据与办理记录核对
-/
def check_2e6325da2d62_40 : Rule :=
  ⟨"土地使用权租赁登记", .record, .rule, "按国家有关法律法规的规定", "办理"⟩
theorem rule_2e6325da2d62_40 (e : Evidence) :
    review check_2e6325da2d62_40 e = .matched ↔ confirmed check_2e6325da2d62_40 e :=
  matched_iff check_2e6325da2d62_40 e
example : tests check_2e6325da2d62_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第五条（节选）　根据工作需要，市、县城建监察大队内可设立城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化、房地产专业监察分队。
实际情况和需要核对
-/
def check_f3cf5c86687a_5 : Rule :=
  ⟨"", .record, .need, "根据工作需要", "市、县城建监察大队内可设立城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化、房地产专业监察分队"⟩
theorem rule_f3cf5c86687a_5 (e : Evidence) :
    review check_f3cf5c86687a_5 e = .matched ↔ confirmed check_f3cf5c86687a_5 e :=
  matched_iff check_f3cf5c86687a_5 e
example : tests check_f3cf5c86687a_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十六条（节选）　调出或调入本条例实施范围的，个人账户储存额的转移按国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_ba140424a521_26 : Rule :=
  ⟨"调出或调入本条例实施范围的，个人账户储存额的转移", .record, .rule, "按国家和省有关规定", "执行"⟩
theorem rule_ba140424a521_26 (e : Evidence) :
    review check_ba140424a521_26 e = .matched ↔ confirmed check_ba140424a521_26 e :=
  matched_iff check_ba140424a521_26 e
example : tests check_ba140424a521_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十四条（节选）　宗教团体、宗教院校、宗教活动场所应当按照银行结算账户管理规定，向银行业金融机构申请开立单位银行结算账户。
明列依据与办理记录核对
-/
def check_ac423f2b220e_54 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .duty, .rule, "按照银行结算账户管理规定", "向银行业金融机构申请开立单位银行结算账户"⟩
theorem rule_ac423f2b220e_54 (e : Evidence) :
    review check_ac423f2b220e_54 e = .matched ↔ confirmed check_ac423f2b220e_54 e :=
  matched_iff check_ac423f2b220e_54 e
example : tests check_ac423f2b220e_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第六条（节选）　县级以上地方各级人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构在常务委员会领导下，依照职责分工，做好监督的具体工作。
明列依据与办理记录核对
-/
def check_0b08bedcdc43_6 : Rule :=
  ⟨"县级以上地方各级人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构在常务委员会领导下，", .record, .division, "依照职责分工", "做好监督的具体工作"⟩
theorem rule_0b08bedcdc43_6 (e : Evidence) :
    review check_0b08bedcdc43_6 e = .matched ↔ confirmed check_0b08bedcdc43_6 e :=
  matched_iff check_0b08bedcdc43_6 e
example : tests check_0b08bedcdc43_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二十八条（节选）　公司的董事会、监事会中职工代表的产生，依照公司法有关规定执行。
明列依据与办理记录核对
-/
def check_e6a3cf3b0c02_28 : Rule :=
  ⟨"公司的董事会、监事会中职工代表的产生，", .record, .rule, "依照公司法有关规定", "执行"⟩
theorem rule_e6a3cf3b0c02_28 (e : Evidence) :
    review check_e6a3cf3b0c02_28 e = .matched ↔ confirmed check_e6a3cf3b0c02_28 e :=
  matched_iff check_e6a3cf3b0c02_28 e
example : tests check_e6a3cf3b0c02_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第五条（节选）　在学校或其他教育机构任教的教师，应当按《教师法》规定取得教师资格。
明列依据与办理记录核对
-/
def check_cff8c7c62e58_5 : Rule :=
  ⟨"在学校或其他教育机构任教的教师，", .duty, .rule, "按《教师法》规定", "取得教师资格"⟩
theorem rule_cff8c7c62e58_5 (e : Evidence) :
    review check_cff8c7c62e58_5 e = .matched ↔ confirmed check_cff8c7c62e58_5 e :=
  matched_iff check_cff8c7c62e58_5 e
example : tests check_cff8c7c62e58_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二十条（节选）　享受以上待遇的教师的范围按省教育、财政、人事部门的规定执行。
明列依据与办理记录核对
-/
def check_cff8c7c62e58_20 : Rule :=
  ⟨"享受以上待遇的教师的范围", .record, .rule, "按省教育、财政、人事部门的规定", "执行"⟩
theorem rule_cff8c7c62e58_20 (e : Evidence) :
    review check_cff8c7c62e58_20 e = .matched ↔ confirmed check_cff8c7c62e58_20 e :=
  matched_iff check_cff8c7c62e58_20 e
example : tests check_cff8c7c62e58_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十五条（节选）　(二)对应纳入保障性住房保障范围的城镇残疾人家庭，按照当地保障性住房分配规定给予优先安排；
明列依据与办理记录核对
-/
def check_1b7ae0a399a8_35 : Rule :=
  ⟨"(二)对应纳入保障性住房保障范围的城镇残疾人家庭，", .record, .rule, "按照当地保障性住房分配规定", "给予优先安排"⟩
theorem rule_1b7ae0a399a8_35 (e : Evidence) :
    review check_1b7ae0a399a8_35 e = .matched ↔ confirmed check_1b7ae0a399a8_35 e :=
  matched_iff check_1b7ae0a399a8_35 e
example : tests check_1b7ae0a399a8_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十四条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_6a930fcade2b_14 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_6a930fcade2b_14 (e : Evidence) :
    review check_6a930fcade2b_14 e = .matched ↔ confirmed check_6a930fcade2b_14 e :=
  matched_iff check_6a930fcade2b_14 e
example : tests check_6a930fcade2b_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十一条（节选）　台湾同胞捐赠用于科教的进口物资，根据国家有关减免关税的优惠规定办理。
明列依据与办理记录核对
-/
def check_7cdcbcab7822_11 : Rule :=
  ⟨"台湾同胞捐赠用于科教的进口物资，", .record, .rule, "根据国家有关减免关税的优惠规定", "办理"⟩
theorem rule_7cdcbcab7822_11 (e : Evidence) :
    review check_7cdcbcab7822_11 e = .matched ↔ confirmed check_7cdcbcab7822_11 e :=
  matched_iff check_7cdcbcab7822_11 e
example : tests check_7cdcbcab7822_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十九条（节选）　台湾同胞赈灾捐赠由各级人民政府台湾事务办公室会同民政、红十字会等有关单位按国家有关规定办理。
明列依据与办理记录核对
-/
def check_7cdcbcab7822_19 : Rule :=
  ⟨"台湾同胞赈灾捐赠由各级人民政府台湾事务办公室会同民政、红十字会等有关单位", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_7cdcbcab7822_19 (e : Evidence) :
    review check_7cdcbcab7822_19 e = .matched ↔ confirmed check_7cdcbcab7822_19 e :=
  matched_iff check_7cdcbcab7822_19 e
example : tests check_7cdcbcab7822_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十八条（节选）　机关效能建设工作机构按照有关规定组织对同级机关和下一级政府的绩效考评，
明列依据与办理记录核对
-/
def check_711703063382_18 : Rule :=
  ⟨"机关效能建设工作机构", .record, .rule, "按照有关规定", "组织对同级机关和下一级政府的绩效考评"⟩
theorem rule_711703063382_18 (e : Evidence) :
    review check_711703063382_18 e = .matched ↔ confirmed check_711703063382_18 e :=
  matched_iff check_711703063382_18 e
example : tests check_711703063382_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第三十三条（节选）　县级农村经营管理机构应当根据上级业务主管部门和乡（镇）人民政府的要求，编制年度审计工作计划，
明列依据与办理记录核对
-/
def check_a4e5b9f52cc8_33 : Rule :=
  ⟨"县级农村经营管理机构", .duty, .requirement, "根据上级业务主管部门和乡（镇）人民政府的要求", "编制年度审计工作计划"⟩
theorem rule_a4e5b9f52cc8_33 (e : Evidence) :
    review check_a4e5b9f52cc8_33 e = .matched ↔ confirmed check_a4e5b9f52cc8_33 e :=
  matched_iff check_a4e5b9f52cc8_33 e
example : tests check_a4e5b9f52cc8_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三条（节选）　武夷山世界遗产所在地的县级以上地方人民政府，按照各自职责，组织、协调、监督武夷山世界遗产保护管理工作。
明列依据与办理记录核对
-/
def check_0bc4ca759e9e_3 : Rule :=
  ⟨"武夷山世界遗产所在地的县级以上地方人民政府，", .record, .division, "按照各自职责", "组织、协调、监督武夷山世界遗产保护管理工作"⟩
theorem rule_0bc4ca759e9e_3 (e : Evidence) :
    review check_0bc4ca759e9e_3 e = .matched ↔ confirmed check_0bc4ca759e9e_3 e :=
  matched_iff check_0bc4ca759e9e_3 e
example : tests check_0bc4ca759e9e_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第九条（节选）　武夷山自然保护区根据国家有关自然保护区功能区划分的规定，划分为核心区、缓冲区和实验区，
明列依据与办理记录核对
-/
def check_0bc4ca759e9e_9 : Rule :=
  ⟨"武夷山自然保护区", .record, .rule, "根据国家有关自然保护区功能区划分的规定", "划分为核心区、缓冲区和实验区"⟩
theorem rule_0bc4ca759e9e_9 (e : Evidence) :
    review check_0bc4ca759e9e_9 e = .matched ↔ confirmed check_0bc4ca759e9e_9 e :=
  matched_iff check_0bc4ca759e9e_9 e
example : tests check_0bc4ca759e9e_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第八条（节选）　渔港布局规划和渔港总体规划的修改，按照编制程序办理。
明列依据与办理记录核对
-/
def check_e15f6fdb746a_8 : Rule :=
  ⟨"渔港布局规划和渔港总体规划的修改，", .record, .process, "按照编制程序", "办理"⟩
theorem rule_e15f6fdb746a_8 (e : Evidence) :
    review check_e15f6fdb746a_8 e = .matched ↔ confirmed check_e15f6fdb746a_8 e :=
  matched_iff check_e15f6fdb746a_8 e
example : tests check_e15f6fdb746a_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五十七条（节选）　牲畜定点屠宰证书、牲畜定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，按照国务院农业农村主管部门和省人民政府农业农村主管部门的规定执行。
明列依据与办理记录核对
-/
def check_f61940fa982d_57 : Rule :=
  ⟨"牲畜定点屠宰证书、牲畜定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，", .record, .rule, "按照国务院农业农村主管部门和省人民政府农业农村主管部门的规定", "执行"⟩
theorem rule_f61940fa982d_57 (e : Evidence) :
    review check_f61940fa982d_57 e = .matched ↔ confirmed check_f61940fa982d_57 e :=
  matched_iff check_f61940fa982d_57 e
example : tests check_f61940fa982d_57 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十三条（节选）　一级保护的生态公益林按照国家对生态保护红线的管控要求予以保护。
明列依据与办理记录核对
-/
def check_f4396bc09c9d_23 : Rule :=
  ⟨"一级保护的生态公益林", .record, .requirement, "按照国家对生态保护红线的管控要求", "予以保护"⟩
theorem rule_f4396bc09c9d_23 (e : Evidence) :
    review check_f4396bc09c9d_23 e = .matched ↔ confirmed check_f4396bc09c9d_23 e :=
  matched_iff check_f4396bc09c9d_23 e
example : tests check_f4396bc09c9d_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第三条（节选）　依照法律、法规、中国红十字会章程和相关规定，独立自主开展工作，
明列依据与办理记录核对
-/
def check_73a95ddf73e6_3 : Rule :=
  ⟨"", .record, .rule, "依照法律、法规、中国红十字会章程和相关规定", "独立自主开展工作"⟩
theorem rule_73a95ddf73e6_3 (e : Evidence) :
    review check_73a95ddf73e6_3 e = .matched ↔ confirmed check_73a95ddf73e6_3 e :=
  matched_iff check_73a95ddf73e6_3 e
example : tests check_73a95ddf73e6_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第七条（节选）　省人民政府有关部门和闽江、九龙江流域所在设区的市、县（市、区）人民政府及其有关部门按照各自职责，组织开展流域建设项目、重要基础设施和产业布局相关规划等对流域生态系统影响的第三方评估、分析、论证等工作。
明列依据与办理记录核对
-/
def check_c69bb6a47609_7 : Rule :=
  ⟨"省人民政府有关部门和闽江、九龙江流域所在设区的市、县（市、区）人民政府及其有关部门", .record, .division, "按照各自职责", "组织开展流域建设项目、重要基础设施和产业布局相关规划等对流域生态系统影响的第三方评估、分析、论证等工作"⟩
theorem rule_c69bb6a47609_7 (e : Evidence) :
    review check_c69bb6a47609_7 e = .matched ↔ confirmed check_c69bb6a47609_7 e :=
  matched_iff check_c69bb6a47609_7 e
example : tests check_c69bb6a47609_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
