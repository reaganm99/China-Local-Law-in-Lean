import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十四条（节选）　市、区人民政府应当按照有关规定将本市仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构的工作人员纳入相关人才计划，保障其依法享受补贴、住房、医疗、税收等优惠。
依明示要求办理
-/
def check_30f6a0731878_24 : Rule := ⟨"市、区人民政府", .instruction, "按照有关规定将本市仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构的工作人员纳入相关人才计划", "保障其依法享受补贴、住房、医疗、税收等优惠"⟩
theorem rule_30f6a0731878_24 (e : Evidence) :
    review check_30f6a0731878_24 e = .missing ↔ gap check_30f6a0731878_24 e :=
  gap_iff check_30f6a0731878_24 e
example : tests check_30f6a0731878_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第八条（节选）　申请人申请不动产登记，应当按照法律、法规和相关操作规范的规定，提交相应登记类别与事项的申请材料，
依明示要求办理
-/
def check_7def60b050f4_8 : Rule := ⟨"申请人申请不动产登记，", .instruction, "按照法律、法规和相关操作规范的规定", "提交相应登记类别与事项的申请材料"⟩
theorem rule_7def60b050f4_8 (e : Evidence) :
    review check_7def60b050f4_8 e = .missing ↔ gap check_7def60b050f4_8 e :=
  gap_iff check_7def60b050f4_8 e
example : tests check_7def60b050f4_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十七条（节选）　知识城管委会应当按照法律、法规和国家、省、市相关政策的规定，保障被征地农民依法参加社会保险，
依明示要求办理
-/
def check_49c462488d24_27 : Rule := ⟨"知识城管委会", .instruction, "按照法律、法规和国家、省、市相关政策的规定", "保障被征地农民依法参加社会保险"⟩
theorem rule_49c462488d24_27 (e : Evidence) :
    review check_49c462488d24_27 e = .missing ↔ gap check_49c462488d24_27 e :=
  gap_iff check_49c462488d24_27 e
example : tests check_49c462488d24_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十条（节选）　知识城管委会应当根据知识城产业规划，建立健全高层次人才信息库，
依明示要求办理
-/
def check_49c462488d24_40 : Rule := ⟨"知识城管委会", .instruction, "根据知识城产业规划", "建立健全高层次人才信息库"⟩
theorem rule_49c462488d24_40 (e : Evidence) :
    review check_49c462488d24_40 e = .missing ↔ gap check_49c462488d24_40 e :=
  gap_iff check_49c462488d24_40 e
example : tests check_49c462488d24_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五条（节选）　市、区人民政府及其有关部门应当结合实际，推进改革创新，
结合特定情况办理
-/
def check_0b518ae15e59_5 : Rule := ⟨"市、区人民政府及其有关部门", .consider, "结合实际", "推进改革创新"⟩
theorem rule_0b518ae15e59_5 (e : Evidence) :
    review check_0b518ae15e59_5 e = .missing ↔ gap check_0b518ae15e59_5 e :=
  gap_iff check_0b518ae15e59_5 e
example : tests check_0b518ae15e59_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六十四条（节选）　市、区人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育机构、医疗机构、养老机构和托幼机构，
根据实际情况办理
-/
def check_0b518ae15e59_64 : Rule := ⟨"市、区人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育机构、医疗机构、养老机构和托幼机构"⟩
theorem rule_0b518ae15e59_64 (e : Evidence) :
    review check_0b518ae15e59_64 e = .missing ↔ gap check_0b518ae15e59_64 e :=
  gap_iff check_0b518ae15e59_64 e
example : tests check_0b518ae15e59_64 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十四条（节选）　交通运输、邮政管理、商务部门应当结合物流园区、快递分拨中心、重要商务区等布局，推进无人驾驶航空器在城市、农村、山区、海岛等开展货物运输、末端配送、应急递送等物流场景的应用。
结合特定情况办理
-/
def check_565ba11932a5_24 : Rule := ⟨"交通运输、邮政管理、商务部门", .consider, "结合物流园区、快递分拨中心、重要商务区等布局", "推进无人驾驶航空器在城市、农村、山区、海岛等开展货物运输、末端配送、应急递送等物流场景的应用"⟩
theorem rule_565ba11932a5_24 (e : Evidence) :
    review check_565ba11932a5_24 e = .missing ↔ gap check_565ba11932a5_24 e :=
  gap_iff check_565ba11932a5_24 e
example : tests check_565ba11932a5_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十七条（节选）　供水单位应当根据应急预案的要求，制定本单位的突发事件应急预案，
依明示要求办理
-/
def check_4e2181b9fd90_57 : Rule := ⟨"供水单位", .instruction, "根据应急预案的要求", "制定本单位的突发事件应急预案"⟩
theorem rule_4e2181b9fd90_57 (e : Evidence) :
    review check_4e2181b9fd90_57 e = .missing ↔ gap check_4e2181b9fd90_57 e :=
  gap_iff check_4e2181b9fd90_57 e
example : tests check_4e2181b9fd90_57 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十九条（节选）　重要电力用户应当按照相关技术标准和有关规定，配备多路电源和自备应急电源，
依明示要求办理
-/
def check_29dd1a75d8ad_39 : Rule := ⟨"重要电力用户", .instruction, "按照相关技术标准和有关规定", "配备多路电源和自备应急电源"⟩
theorem rule_29dd1a75d8ad_39 (e : Evidence) :
    review check_29dd1a75d8ad_39 e = .missing ↔ gap check_29dd1a75d8ad_39 e :=
  gap_iff check_29dd1a75d8ad_39 e
example : tests check_29dd1a75d8ad_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十五条（节选）　市、区人民政府相关行政管理部门应当根据国家规定，推进通信网、互联网、广播电视网在业务、网络和终端等方面的融合，
依明示要求办理
-/
def check_ee33a9bef93f_15 : Rule := ⟨"市、区人民政府相关行政管理部门", .instruction, "根据国家规定", "推进通信网、互联网、广播电视网在业务、网络和终端等方面的融合"⟩
theorem rule_ee33a9bef93f_15 (e : Evidence) :
    review check_ee33a9bef93f_15 e = .missing ↔ gap check_ee33a9bef93f_15 e :=
  gap_iff check_ee33a9bef93f_15 e
example : tests check_ee33a9bef93f_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十七条（节选）　市、区人民政府及相关行政管理部门应当结合我市实际，加强农村信息化基础设施和农村综合信息服务体系建设，
结合特定情况办理
-/
def check_ee33a9bef93f_17 : Rule := ⟨"市、区人民政府及相关行政管理部门", .consider, "结合我市实际", "加强农村信息化基础设施和农村综合信息服务体系建设"⟩
theorem rule_ee33a9bef93f_17 (e : Evidence) :
    review check_ee33a9bef93f_17 e = .missing ↔ gap check_ee33a9bef93f_17 e :=
  gap_iff check_ee33a9bef93f_17 e
example : tests check_ee33a9bef93f_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十一条（节选）　用人单位应当按照职业教育、专业技术人员继续教育等法律、法规的规定，加强本单位信息化人才的职业教育和在职培训，
依明示要求办理
-/
def check_ee33a9bef93f_31 : Rule := ⟨"用人单位", .instruction, "按照职业教育、专业技术人员继续教育等法律、法规的规定", "加强本单位信息化人才的职业教育和在职培训"⟩
theorem rule_ee33a9bef93f_31 (e : Evidence) :
    review check_ee33a9bef93f_31 e = .missing ↔ gap check_ee33a9bef93f_31 e :=
  gap_iff check_ee33a9bef93f_31 e
example : tests check_ee33a9bef93f_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十九条（节选）　科技、教育、文化、医疗卫生、社会保障、金融保险和供水、供电、供气、电信、广播电视、公共交通等承担公共服务的企事业单位，应当根据本行业实际，完善电子信息服务体系，
根据实际情况办理
-/
def check_ee33a9bef93f_39 : Rule := ⟨"科技、教育、文化、医疗卫生、社会保障、金融保险和供水、供电、供气、电信、广播电视、公共交通等承担公共服务的企事业单位，", .circumstance, "根据本行业实际", "完善电子信息服务体系"⟩
theorem rule_ee33a9bef93f_39 (e : Evidence) :
    review check_ee33a9bef93f_39 e = .missing ↔ gap check_ee33a9bef93f_39 e :=
  gap_iff check_ee33a9bef93f_39 e
example : tests check_ee33a9bef93f_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十四条（节选）　市信息化主管部门应当根据政府各行政管理部门依法行使职责的需要，制定基础信息资源共享交换目录、技术规范和范围。
根据实际情况办理
-/
def check_ee33a9bef93f_44 : Rule := ⟨"市信息化主管部门", .circumstance, "根据政府各行政管理部门依法行使职责的需要", "制定基础信息资源共享交换目录、技术规范和范围"⟩
theorem rule_ee33a9bef93f_44 (e : Evidence) :
    review check_ee33a9bef93f_44 e = .missing ↔ gap check_ee33a9bef93f_44 e :=
  gap_iff check_ee33a9bef93f_44 e
example : tests check_ee33a9bef93f_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第九条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体应当结合自身特点，组织成员开展全民健身活动。
结合特定情况办理
-/
def check_f8e710213dd4_9 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体", .consider, "结合自身特点", "组织成员开展全民健身活动"⟩
theorem rule_f8e710213dd4_9 (e : Evidence) :
    review check_f8e710213dd4_9 e = .missing ↔ gap check_f8e710213dd4_9 e :=
  gap_iff check_f8e710213dd4_9 e
example : tests check_f8e710213dd4_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十条（节选）　市、区人民政府应当根据本地区社会、经济、文化发展和人口分布状况，统筹规划、合理布局，
根据实际情况办理
-/
def check_c0555304d246_10 : Rule := ⟨"市、区人民政府", .circumstance, "根据本地区社会、经济、文化发展和人口分布状况", "统筹规划、合理布局"⟩
theorem rule_c0555304d246_10 (e : Evidence) :
    review check_c0555304d246_10 e = .missing ↔ gap check_c0555304d246_10 e :=
  gap_iff check_c0555304d246_10 e
example : tests check_c0555304d246_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十八条（节选）　承担防灾避险功能的公园，应当根据适用的灾害类型、承担的主要功能以及相应的规划建设要求，建设应急避护场所和设施，
依明示要求办理
-/
def check_7f49e8eb3eca_18 : Rule := ⟨"承担防灾避险功能的公园，", .instruction, "根据适用的灾害类型、承担的主要功能以及相应的规划建设要求", "建设应急避护场所和设施"⟩
theorem rule_7f49e8eb3eca_18 (e : Evidence) :
    review check_7f49e8eb3eca_18 e = .missing ↔ gap check_7f49e8eb3eca_18 e :=
  gap_iff check_7f49e8eb3eca_18 e
example : tests check_7f49e8eb3eca_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十三条（节选）　南沙新区应当根据新区建设发展需要，建设适量的公共租赁房屋、廉租住房等，
根据实际情况办理
-/
def check_2779f59e98d6_63 : Rule := ⟨"南沙新区", .circumstance, "根据新区建设发展需要", "建设适量的公共租赁房屋、廉租住房等"⟩
theorem rule_2779f59e98d6_63 (e : Evidence) :
    review check_2779f59e98d6_63 e = .missing ↔ gap check_2779f59e98d6_63 e :=
  gap_iff check_2779f59e98d6_63 e
example : tests check_2779f59e98d6_63 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十七条（节选）　对餐饮服务经营者、单位食堂等产生的餐厨垃圾，应当按照谁产生谁付费、多产生多付费的原则，逐步实施计量收费、分类计价等收费管理制度。
依明示要求办理
-/
def check_dda2d2695802_17 : Rule := ⟨"对餐饮服务经营者、单位食堂等产生的餐厨垃圾，", .instruction, "按照谁产生谁付费、多产生多付费的原则", "逐步实施计量收费、分类计价等收费管理制度"⟩
theorem rule_dda2d2695802_17 (e : Evidence) :
    review check_dda2d2695802_17 e = .missing ↔ gap check_dda2d2695802_17 e :=
  gap_iff check_dda2d2695802_17 e
example : tests check_dda2d2695802_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五条（节选）　发展和改革、工业和信息化、财政、住房城乡建设、交通运输、水务、林业园林、生态环境、农业农村、文化广电旅游、政务服务数据管理、港务、城市管理综合执法等部门应当按照各自职责，做好国土空间规划有关工作。
依明示要求办理
-/
def check_394abda6a156_5 : Rule := ⟨"发展和改革、工业和信息化、财政、住房城乡建设、交通运输、水务、林业园林、生态环境、农业农村、文化广电旅游、政务服务数据管理、港务、城市管理综合执法等部门", .instruction, "按照各自职责", "做好国土空间规划有关工作"⟩
theorem rule_394abda6a156_5 (e : Evidence) :
    review check_394abda6a156_5 e = .missing ↔ gap check_394abda6a156_5 e :=
  gap_iff check_394abda6a156_5 e
example : tests check_394abda6a156_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十七条（节选）　特殊类型详细规划应当根据城乡交界、海域海岛、生态保护等区域的特点和需求，合理确定管控内容。
根据实际情况办理
-/
def check_394abda6a156_17 : Rule := ⟨"特殊类型详细规划", .circumstance, "根据城乡交界、海域海岛、生态保护等区域的特点和需求", "合理确定管控内容"⟩
theorem rule_394abda6a156_17 (e : Evidence) :
    review check_394abda6a156_17 e = .missing ↔ gap check_394abda6a156_17 e :=
  gap_iff check_394abda6a156_17 e
example : tests check_394abda6a156_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第十七条（节选）　宗教活动场所应当根据本场所的条件和实际需要，设定常住教职人员人数，
根据实际情况办理
-/
def check_e73e734fcea9_17 : Rule := ⟨"宗教活动场所", .circumstance, "根据本场所的条件和实际需要", "设定常住教职人员人数"⟩
theorem rule_e73e734fcea9_17 (e : Evidence) :
    review check_e73e734fcea9_17 e = .missing ↔ gap check_e73e734fcea9_17 e :=
  gap_iff check_e73e734fcea9_17 e
example : tests check_e73e734fcea9_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十条（节选）　宗教活动场所应当按照《宗教事务条例》和国家有关法律、法规、规章以及财务会计制度的规定，制定本场所的财务、会计管理制度，
依明示要求办理
-/
def check_e73e734fcea9_30 : Rule := ⟨"宗教活动场所", .instruction, "按照《宗教事务条例》和国家有关法律、法规、规章以及财务会计制度的规定", "制定本场所的财务、会计管理制度"⟩
theorem rule_e73e734fcea9_30 (e : Evidence) :
    review check_e73e734fcea9_30 e = .missing ↔ gap check_e73e734fcea9_30 e :=
  gap_iff check_e73e734fcea9_30 e
example : tests check_e73e734fcea9_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十三条（节选）　市容环境卫生责任区的责任人应当按照本规定的要求，做好责任区内的市容环境卫生工作。
依明示要求办理
-/
def check_96bfb17d468d_13 : Rule := ⟨"市容环境卫生责任区的责任人", .instruction, "按照本规定的要求", "做好责任区内的市容环境卫生工作"⟩
theorem rule_96bfb17d468d_13 (e : Evidence) :
    review check_96bfb17d468d_13 e = .missing ↔ gap check_96bfb17d468d_13 e :=
  gap_iff check_96bfb17d468d_13 e
example : tests check_96bfb17d468d_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五十四条（节选）　新城区开发，旧城区改造以及新建住宅小区等综合开发建设，应当按照环境卫生设施建设专项规划，制定环境卫生设施设置、配套建设的规划和设计方案。
依明示要求办理
-/
def check_96bfb17d468d_54 : Rule := ⟨"新城区开发，旧城区改造以及新建住宅小区等综合开发建设，", .instruction, "按照环境卫生设施建设专项规划", "制定环境卫生设施设置、配套建设的规划和设计方案"⟩
theorem rule_96bfb17d468d_54 (e : Evidence) :
    review check_96bfb17d468d_54 e = .missing ↔ gap check_96bfb17d468d_54 e :=
  gap_iff check_96bfb17d468d_54 e
example : tests check_96bfb17d468d_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第十九条（节选）　公安机关应当根据本市违法犯罪规律特点和趋势变化，组织开展违法犯罪行为专项打击行动，
根据实际情况办理
-/
def check_139a36455d9b_19 : Rule := ⟨"公安机关", .circumstance, "根据本市违法犯罪规律特点和趋势变化", "组织开展违法犯罪行为专项打击行动"⟩
theorem rule_139a36455d9b_19 (e : Evidence) :
    review check_139a36455d9b_19 e = .missing ↔ gap check_139a36455d9b_19 e :=
  gap_iff check_139a36455d9b_19 e
example : tests check_139a36455d9b_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十五条（节选）　物业服务企业应当依照物业服务合同履行安全管理和服务职责，协助相关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作。
依明示要求办理
-/
def check_139a36455d9b_45 : Rule := ⟨"物业服务企业", .instruction, "依照物业服务合同履行安全管理和服务职责", "协助相关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作"⟩
theorem rule_139a36455d9b_45 (e : Evidence) :
    review check_139a36455d9b_45 e = .missing ↔ gap check_139a36455d9b_45 e :=
  gap_iff check_139a36455d9b_45 e
example : tests check_139a36455d9b_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十七条（节选）　教育、卫生健康、人力资源社会保障等部门应当按照国家和省的规定，落实幼儿园教职工职称评聘制度。
依明示要求办理
-/
def check_9d783a2744d0_37 : Rule := ⟨"教育、卫生健康、人力资源社会保障等部门", .instruction, "按照国家和省的规定", "落实幼儿园教职工职称评聘制度"⟩
theorem rule_9d783a2744d0_37 (e : Evidence) :
    review check_9d783a2744d0_37 e = .missing ↔ gap check_9d783a2744d0_37 e :=
  gap_iff check_9d783a2744d0_37 e
example : tests check_9d783a2744d0_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十一条（节选）　取得房地产中介服务职业资格证书的人员受聘时，应当按照国家规定，申请办理注册手续，
依明示要求办理
-/
def check_b8ecd6139c28_11 : Rule := ⟨"取得房地产中介服务职业资格证书的人员受聘时，", .instruction, "按照国家规定", "申请办理注册手续"⟩
theorem rule_b8ecd6139c28_11 (e : Evidence) :
    review check_b8ecd6139c28_11 e = .missing ↔ gap check_b8ecd6139c28_11 e :=
  gap_iff check_b8ecd6139c28_11 e
example : tests check_b8ecd6139c28_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第七条（节选）　各级河长、湖长应当依照有关规定，认真履行河湖整治与管理保护中涉及排水的相关职责。
依明示要求办理
-/
def check_a15888d3b283_7 : Rule := ⟨"各级河长、湖长", .instruction, "依照有关规定", "认真履行河湖整治与管理保护中涉及排水的相关职责"⟩
theorem rule_a15888d3b283_7 (e : Evidence) :
    review check_a15888d3b283_7 e = .missing ↔ gap check_a15888d3b283_7 e :=
  gap_iff check_a15888d3b283_7 e
example : tests check_a15888d3b283_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十八条（节选）　新建、改建、扩建的建设项目应当按照海绵城市建设和防洪排涝相关要求，采取雨水滞蓄、利用、渗排、净化一体化等源头减排控流措施，
依明示要求办理
-/
def check_a15888d3b283_18 : Rule := ⟨"新建、改建、扩建的建设项目", .instruction, "按照海绵城市建设和防洪排涝相关要求", "采取雨水滞蓄、利用、渗排、净化一体化等源头减排控流措施"⟩
theorem rule_a15888d3b283_18 (e : Evidence) :
    review check_a15888d3b283_18 e = .missing ↔ gap check_a15888d3b283_18 e :=
  gap_iff check_a15888d3b283_18 e
example : tests check_a15888d3b283_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二十一条（节选）　新建、改建、扩建污水处理厂应当按照排水规划，建设再生水利用设施、通沟余泥处理处置设施。
依明示要求办理
-/
def check_a15888d3b283_21 : Rule := ⟨"新建、改建、扩建污水处理厂", .instruction, "按照排水规划", "建设再生水利用设施、通沟余泥处理处置设施"⟩
theorem rule_a15888d3b283_21 (e : Evidence) :
    review check_a15888d3b283_21 e = .missing ↔ gap check_a15888d3b283_21 e :=
  gap_iff check_a15888d3b283_21 e
example : tests check_a15888d3b283_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三条（节选）　发展改革、教育、科技、财政、人力资源社会保障、规划和自然资源、住房城乡建设、商务、市场监督管理、政务服务和数据管理、统计、地方金融管理等部门应当按照各自职责，做好支持民营经济发展的相关工作。
依明示要求办理
-/
def check_74a02a9f1691_3 : Rule := ⟨"发展改革、教育、科技、财政、人力资源社会保障、规划和自然资源、住房城乡建设、商务、市场监督管理、政务服务和数据管理、统计、地方金融管理等部门", .instruction, "按照各自职责", "做好支持民营经济发展的相关工作"⟩
theorem rule_74a02a9f1691_3 (e : Evidence) :
    review check_74a02a9f1691_3 e = .missing ↔ gap check_74a02a9f1691_3 e :=
  gap_iff check_74a02a9f1691_3 e
example : tests check_74a02a9f1691_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十四条（节选）　旅游经营者应当依照价格管理的相关规定，公开服务项目和收费标准。
依明示要求办理
-/
def check_f7b9a5611aae_34 : Rule := ⟨"旅游经营者", .instruction, "依照价格管理的相关规定", "公开服务项目和收费标准"⟩
theorem rule_f7b9a5611aae_34 (e : Evidence) :
    review check_f7b9a5611aae_34 e = .missing ↔ gap check_f7b9a5611aae_34 e :=
  gap_iff check_f7b9a5611aae_34 e
example : tests check_f7b9a5611aae_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三条（节选）　市、区教育、公安、财政、民政、市场监督管理、司法行政、卫生、文化广电、新闻出版、人力资源和社会保障、交通、城市管理、城乡建设、水务、科技、应急等管理部门应当按照各自职责，做好未成年人保护工作。
依明示要求办理
-/
def check_d166b0c88325_3 : Rule := ⟨"市、区教育、公安、财政、民政、市场监督管理、司法行政、卫生、文化广电、新闻出版、人力资源和社会保障、交通、城市管理、城乡建设、水务、科技、应急等管理部门", .instruction, "按照各自职责", "做好未成年人保护工作"⟩
theorem rule_d166b0c88325_3 (e : Evidence) :
    review check_d166b0c88325_3 e = .missing ↔ gap check_d166b0c88325_3 e :=
  gap_iff check_d166b0c88325_3 e
example : tests check_d166b0c88325_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二条（节选）　市人民政府应当根据本市社会和经济发展水平，完善扶助残疾人的优惠政策，
根据实际情况办理
-/
def check_44d37c6babfb_2 : Rule := ⟨"市人民政府", .circumstance, "根据本市社会和经济发展水平", "完善扶助残疾人的优惠政策"⟩
theorem rule_44d37c6babfb_2 (e : Evidence) :
    review check_44d37c6babfb_2 e = .missing ↔ gap check_44d37c6babfb_2 e :=
  gap_iff check_44d37c6babfb_2 e
example : tests check_44d37c6babfb_2 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十二条（节选）　市、区人民政府应当按照有关技术标准、技术规范，组织建设与生活垃圾分类管理相适应的转运站、终端处理设施，
依明示要求办理
-/
def check_b0306e9adc9d_22 : Rule := ⟨"市、区人民政府", .instruction, "按照有关技术标准、技术规范", "组织建设与生活垃圾分类管理相适应的转运站、终端处理设施"⟩
theorem rule_b0306e9adc9d_22 (e : Evidence) :
    review check_b0306e9adc9d_22 e = .missing ↔ gap check_b0306e9adc9d_22 e :=
  gap_iff check_b0306e9adc9d_22 e
example : tests check_b0306e9adc9d_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十八条（节选）　市、区人民政府应当根据集约节约利用土地、提高生活垃圾处置能力、降低污染物排放等需要，建立集无害化焚烧、餐厨垃圾资源化利用、再生资源回收利用、卫生填埋于一体的生活垃圾循环经济产业园，
根据实际情况办理
-/
def check_b0306e9adc9d_28 : Rule := ⟨"市、区人民政府", .circumstance, "根据集约节约利用土地、提高生活垃圾处置能力、降低污染物排放等需要", "建立集无害化焚烧、餐厨垃圾资源化利用、再生资源回收利用、卫生填埋于一体的生活垃圾循环经济产业园"⟩
theorem rule_b0306e9adc9d_28 (e : Evidence) :
    review check_b0306e9adc9d_28 e = .missing ↔ gap check_b0306e9adc9d_28 e :=
  gap_iff check_b0306e9adc9d_28 e
example : tests check_b0306e9adc9d_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十六条（节选）　发展改革、工业与信息化、财政、农业、商务、市场监督管理、旅游等行政管理部门应当根据各自职责，制定有利于生活垃圾源头减量的政策措施。
依明示要求办理
-/
def check_b0306e9adc9d_36 : Rule := ⟨"发展改革、工业与信息化、财政、农业、商务、市场监督管理、旅游等行政管理部门", .instruction, "根据各自职责", "制定有利于生活垃圾源头减量的政策措施"⟩
theorem rule_b0306e9adc9d_36 (e : Evidence) :
    review check_b0306e9adc9d_36 e = .missing ↔ gap check_b0306e9adc9d_36 e :=
  gap_iff check_b0306e9adc9d_36 e
example : tests check_b0306e9adc9d_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十七条（节选）　发展改革、市场监督管理等行政管理部门应当根据国家、省、市对限制产品过度包装的标准和要求，制定具体的行动计划，
依明示要求办理
-/
def check_b0306e9adc9d_37 : Rule := ⟨"发展改革、市场监督管理等行政管理部门", .instruction, "根据国家、省、市对限制产品过度包装的标准和要求", "制定具体的行动计划"⟩
theorem rule_b0306e9adc9d_37 (e : Evidence) :
    review check_b0306e9adc9d_37 e = .missing ↔ gap check_b0306e9adc9d_37 e :=
  gap_iff check_b0306e9adc9d_37 e
example : tests check_b0306e9adc9d_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十八条（节选）　农业、市场监督管理等行政管理部门应当根据职责分工，采取措施加强对农产品产地、集贸市场和超市等的管理，
依明示要求办理
-/
def check_b0306e9adc9d_38 : Rule := ⟨"农业、市场监督管理等行政管理部门", .instruction, "根据职责分工", "采取措施加强对农产品产地、集贸市场和超市等的管理"⟩
theorem rule_b0306e9adc9d_38 (e : Evidence) :
    review check_b0306e9adc9d_38 e = .missing ↔ gap check_b0306e9adc9d_38 e :=
  gap_iff check_b0306e9adc9d_38 e
example : tests check_b0306e9adc9d_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十二条（节选）　工会、共青团、妇女联合会、残疾人联合会、工商业联合会、贸易促进会、法学会等团体应当结合行业特点和特定群体的需求，发挥各自的组织优势，
结合特定情况办理
-/
def check_ebb6bed89426_12 : Rule := ⟨"工会、共青团、妇女联合会、残疾人联合会、工商业联合会、贸易促进会、法学会等团体", .consider, "结合行业特点和特定群体的需求", "发挥各自的组织优势"⟩
theorem rule_ebb6bed89426_12 (e : Evidence) :
    review check_ebb6bed89426_12 e = .missing ↔ gap check_ebb6bed89426_12 e :=
  gap_iff check_ebb6bed89426_12 e
example : tests check_ebb6bed89426_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十一条（节选）　市绿化行政主管部门应当根据国土空间总体规划，编制市绿地系统规划，
依明示要求办理
-/
def check_68e198947cb1_11 : Rule := ⟨"市绿化行政主管部门", .instruction, "根据国土空间总体规划", "编制市绿地系统规划"⟩
theorem rule_68e198947cb1_11 (e : Evidence) :
    review check_68e198947cb1_11 e = .missing ↔ gap check_68e198947cb1_11 e :=
  gap_iff check_68e198947cb1_11 e
example : tests check_68e198947cb1_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第四条（节选）　职业学校应当根据产业发展和民生需求，及时调整专业布局，
根据实际情况办理
-/
def check_3b41dc34f9c9_4 : Rule := ⟨"职业学校", .circumstance, "根据产业发展和民生需求", "及时调整专业布局"⟩
theorem rule_3b41dc34f9c9_4 (e : Evidence) :
    review check_3b41dc34f9c9_4 e = .missing ↔ gap check_3b41dc34f9c9_4 e :=
  gap_iff check_3b41dc34f9c9_4 e
example : tests check_3b41dc34f9c9_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第六条（节选）　职业学校应当按照教育教学相关标准和质量要求，建立管理制度、教学制度和内部质量保障机制，
依明示要求办理
-/
def check_3b41dc34f9c9_6 : Rule := ⟨"职业学校", .instruction, "按照教育教学相关标准和质量要求", "建立管理制度、教学制度和内部质量保障机制"⟩
theorem rule_3b41dc34f9c9_6 (e : Evidence) :
    review check_3b41dc34f9c9_6 e = .missing ↔ gap check_3b41dc34f9c9_6 e :=
  gap_iff check_3b41dc34f9c9_6 e
example : tests check_3b41dc34f9c9_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十六条（节选）　管委会应当按照国家有关规定，推进粤港澳大湾区职称评价和职业资格认可，
依明示要求办理
-/
def check_fcb849798720_26 : Rule := ⟨"管委会", .instruction, "按照国家有关规定", "推进粤港澳大湾区职称评价和职业资格认可"⟩
theorem rule_fcb849798720_26 (e : Evidence) :
    review check_fcb849798720_26 e = .missing ↔ gap check_fcb849798720_26 e :=
  gap_iff check_fcb849798720_26 e
example : tests check_fcb849798720_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
