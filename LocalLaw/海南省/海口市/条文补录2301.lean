import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第三条（节选）　市人民代表大会常务委员会（以下简称市人大常委会）、市人民政府、市监察委员会、市中级人民法院、市人民检察院及其他有关机关、组织应当履行法定职责，认真办理代表建议、批评和意见并负责答复。
并列行为核对
-/
def check_d452c2f4128a_3 : Rule := ⟨"市人民代表大会常务委员会（以下简称市人大常委会）、市人民政府、市监察委员会、市中级人民法院、市人民检察院及其他有关机关、组织", "履行法定职责，认真办理代表建议、批评和意见", .none, "负责答复"⟩
theorem rule_d452c2f4128a_3 (e : Evidence) :
    review check_d452c2f4128a_3 e = .met ↔ fulfilled check_d452c2f4128a_3 e :=
  met_iff check_d452c2f4128a_3 e
example : tests check_d452c2f4128a_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十六条（节选）　市人大常委会讨论决定重大事项的有关情况，应当向市人民代表大会代表通报，并通过网络、报刊等媒体向社会公布。
并列行为核对
-/
def check_c70c2068c099_16 : Rule := ⟨"市人大常委会讨论决定重大事项的有关情况，", "向市人民代表大会代表通报", .none, "通过网络、报刊等媒体向社会公布"⟩
theorem rule_c70c2068c099_16 (e : Evidence) :
    review check_c70c2068c099_16 e = .met ↔ fulfilled check_c70c2068c099_16 e :=
  met_iff check_c70c2068c099_16 e
example : tests check_c70c2068c099_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十五条（节选）　提出地方性法规案，应当同时提交法规草案文本及其说明，并提交必要的参阅资料。
并列行为核对
-/
def check_8857ef91bd5b_55 : Rule := ⟨"提出地方性法规案，", "同时提交法规草案文本及其说明", .none, "提交必要的参阅资料"⟩
theorem rule_8857ef91bd5b_55 (e : Evidence) :
    review check_8857ef91bd5b_55 e = .met ↔ fulfilled check_8857ef91bd5b_55 e :=
  met_iff check_8857ef91bd5b_55 e
example : tests check_8857ef91bd5b_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十八条（节选）　城市、主城区以外的镇总体规划组织编制机关应当向市人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_bfbbf9ab7d58_58 : Rule := ⟨"城市、主城区以外的镇总体规划组织编制机关", "向市人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_bfbbf9ab7d58_58 (e : Evidence) :
    review check_bfbbf9ab7d58_58 e = .met ↔ fulfilled check_bfbbf9ab7d58_58 e :=
  met_iff check_bfbbf9ab7d58_58 e
example : tests check_bfbbf9ab7d58_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第七十一条（节选）　市、区人民政府应当建立违法建设举报奖励制度并向社会公布违法建设举报电话。
并列公开核对
-/
def check_bfbbf9ab7d58_71 : Rule := ⟨"市、区人民政府", "建立违法建设举报奖励制度", .audience "向社会", "公布违法建设举报电话"⟩
theorem rule_bfbbf9ab7d58_71 (e : Evidence) :
    review check_bfbbf9ab7d58_71 e = .met ↔ fulfilled check_bfbbf9ab7d58_71 e :=
  met_iff check_bfbbf9ab7d58_71 e
example : tests check_bfbbf9ab7d58_71 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十一条（节选）　市规划、园林绿化行政主管部门应当建立保护城市绿线举报奖励制度并向社会公布举报电话，
并列公开核对
-/
def check_478a8727bc8a_21 : Rule := ⟨"市规划、园林绿化行政主管部门", "建立保护城市绿线举报奖励制度", .audience "向社会", "公布举报电话"⟩
theorem rule_478a8727bc8a_21 (e : Evidence) :
    review check_478a8727bc8a_21 e = .met ↔ fulfilled check_478a8727bc8a_21 e :=
  met_iff check_478a8727bc8a_21 e
example : tests check_478a8727bc8a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第七条（节选）　市规划行政主管部门在组织编制控制性详细规划时，应当落实城市总体规划和城市黄线专项规划确定的城市基础设施的用地位置和面积，划定城市基础设施用地界线，规定城市黄线范围内的规划控制要求，并明确城市黄线的控制点坐标。
并列行为核对
-/
def check_4d59b310d134_7 : Rule := ⟨"市规划行政主管部门在组织编制控制性详细规划时，", "落实城市总体规划和城市黄线专项规划确定的城市基础设施的用地位置和面积，划定城市基础设施用地界线，规定城市黄线范围内的规划控制要求", .none, "明确城市黄线的控制点坐标"⟩
theorem rule_4d59b310d134_7 (e : Evidence) :
    review check_4d59b310d134_7 e = .met ↔ fulfilled check_4d59b310d134_7 e :=
  met_iff check_4d59b310d134_7 e
example : tests check_4d59b310d134_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十九条（节选）　承担市政设施建设的勘察、设计、施工及监理等单位，应当具有相应的资质等级，并按照资质等级承担相应的市政设施勘察、设计、施工、监理任务。
并列行为核对
-/
def check_49e1a0e23cd7_19 : Rule := ⟨"承担市政设施建设的勘察、设计、施工及监理等单位，", "具有相应的资质等级", .none, "按照资质等级承担相应的市政设施勘察、设计、施工、监理任务"⟩
theorem rule_49e1a0e23cd7_19 (e : Evidence) :
    review check_49e1a0e23cd7_19 e = .met ↔ fulfilled check_49e1a0e23cd7_19 e :=
  met_iff check_49e1a0e23cd7_19 e
example : tests check_49e1a0e23cd7_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第七条（节选）　有关单位应当依法受理、调查投诉和举报事项，作出相应处理，并将处理结果及时予以反馈。
并列行为核对
-/
def check_11e05a88ce23_7 : Rule := ⟨"有关单位", "依法受理、调查投诉和举报事项，作出相应处理", .none, "将处理结果及时予以反馈"⟩
theorem rule_11e05a88ce23_7 (e : Evidence) :
    review check_11e05a88ce23_7 e = .met ↔ fulfilled check_11e05a88ce23_7 e :=
  met_iff check_11e05a88ce23_7 e
example : tests check_11e05a88ce23_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十七条（节选）　生态环境、市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门应当依法履行各自的监督管理职责，对有关单位和个人落实扬尘污染防治要求的情况进行现场检查和处置，并将产生扬尘污染的单位和个人的违法信息录入社会诚信档案，
并列行为核对
-/
def check_11e05a88ce23_27 : Rule := ⟨"生态环境、市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门", "依法履行各自的监督管理职责，对有关单位和个人落实扬尘污染防治要求的情况进行现场检查和处置", .none, "将产生扬尘污染的单位和个人的违法信息录入社会诚信档案"⟩
theorem rule_11e05a88ce23_27 (e : Evidence) :
    review check_11e05a88ce23_27 e = .met ↔ fulfilled check_11e05a88ce23_27 e :=
  met_iff check_11e05a88ce23_27 e
example : tests check_11e05a88ce23_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十三条（节选）　各级湾长应当根据海湾管理保护方案列明的事项和要求，重点对海湾水质、入海排污口、垃圾倾倒、海水养殖、海湾岸线、采挖海砂、围填海等事项进行巡查，并如实记载巡查情况。
并列方式核对
-/
def check_cf4085c03796_13 : Rule := ⟨"各级湾长", "根据海湾管理保护方案列明的事项和要求，重点对海湾水质、入海排污口、垃圾倾倒、海水养殖、海湾岸线、采挖海砂、围填海等事项进行巡查", .form "如实", "记载巡查情况"⟩
theorem rule_cf4085c03796_13 (e : Evidence) :
    review check_cf4085c03796_13 e = .met ↔ fulfilled check_cf4085c03796_13 e :=
  met_iff check_cf4085c03796_13 e
example : tests check_cf4085c03796_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十七条（节选）　市级湾长、区级湾长应当推动和督促建立本级跨部门的联合执法监管制度，组织开展定期和不定期的执法巡查、专项执法检查和集中整治行动，及时发现问题并依法予以处理。
并列依据核对
-/
def check_cf4085c03796_17 : Rule := ⟨"市级湾长、区级湾长", "推动和督促建立本级跨部门的联合执法监管制度，组织开展定期和不定期的执法巡查、专项执法检查和集中整治行动，及时发现问题", .legalBasis "依法", "予以处理"⟩
theorem rule_cf4085c03796_17 (e : Evidence) :
    review check_cf4085c03796_17 e = .met ↔ fulfilled check_cf4085c03796_17 e :=
  met_iff check_cf4085c03796_17 e
example : tests check_cf4085c03796_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第十六条（节选）　使用管道燃气应当向管道燃气经营企业提出开户申请，并办理有关用气手续。
并列行为核对
-/
def check_a85441047056_16 : Rule := ⟨"使用管道燃气", "向管道燃气经营企业提出开户申请", .none, "办理有关用气手续"⟩
theorem rule_a85441047056_16 (e : Evidence) :
    review check_a85441047056_16 e = .met ↔ fulfilled check_a85441047056_16 e :=
  met_iff check_a85441047056_16 e
example : tests check_a85441047056_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十一条（节选）　市、区人民政府应当建立和畅通生活垃圾分类管理投诉和举报平台，及时受理、调查投诉和举报事项，作出相应处理，并将处理结果告知投诉人、举报人。
并列行为核对
-/
def check_3275fa3ccb9d_31 : Rule := ⟨"市、区人民政府", "建立和畅通生活垃圾分类管理投诉和举报平台，及时受理、调查投诉和举报事项，作出相应处理", .none, "将处理结果告知投诉人、举报人"⟩
theorem rule_3275fa3ccb9d_31 (e : Evidence) :
    review check_3275fa3ccb9d_31 e = .met ↔ fulfilled check_3275fa3ccb9d_31 e :=
  met_iff check_3275fa3ccb9d_31 e
example : tests check_3275fa3ccb9d_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十二条（节选）　农业、林业、渔业等技术推广（培训）机构、各类农村经济组织、农村专业技术协会、农业科技110服务中心、科普活动站等，应当积极向农民宣传、推广、普及种植、养殖、加工技术和信息技术等科技知识，为农民提供科技咨询、技术推广、技术指导等服务，并将推广应用技术与提高农民科学素质结合起来。
并列行为核对
-/
def check_beea3571e9a6_22 : Rule := ⟨"农业、林业、渔业等技术推广（培训）机构、各类农村经济组织、农村专业技术协会、农业科技110服务中心、科普活动站等，", "积极向农民宣传、推广、普及种植、养殖、加工技术和信息技术等科技知识，为农民提供科技咨询、技术推广、技术指导等服务", .none, "将推广应用技术与提高农民科学素质结合起来"⟩
theorem rule_beea3571e9a6_22 (e : Evidence) :
    review check_beea3571e9a6_22 e = .met ↔ fulfilled check_beea3571e9a6_22 e :=
  met_iff check_beea3571e9a6_22 e
example : tests check_beea3571e9a6_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
