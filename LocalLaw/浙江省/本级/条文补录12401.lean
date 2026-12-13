import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七十一条（节选）　省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_c378060d1ceb_71 : Rule :=
  ⟨"省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_c378060d1ceb_71 (e : Evidence) :
    recorded check_c378060d1ceb_71 e = true ↔ e.inScope check_c378060d1ceb_71.context = true ∧
      e.sameMatter = true ∧ required check_c378060d1ceb_71 e :=
  recorded_iff check_c378060d1ceb_71 e
example : tests check_c378060d1ceb_71 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四条（节选）　保护委员会由人民政府负责人、相关部门负责人以及有关专家和公众代表组成，负责研究历史文化名城、街区、名镇、名村保护和管理中的重大问题，协调和监督保护规划的实施等工作。
明列经办方与办理记录
-/
def check_40b7dda35bc5_4 : Rule :=
  ⟨"保护委员会", "人民政府", .listed, "负责人、相关部门负责人以及有关专家和公众代表组成，负责研究历史文化名城、街区、名镇、名村保护和管理中的重大问题，协调和监督保护规划的实施等工作"⟩
theorem rule_40b7dda35bc5_4 (e : Evidence) :
    recorded check_40b7dda35bc5_4 e = true ↔ e.inScope check_40b7dda35bc5_4.context = true ∧
      e.sameMatter = true ∧ required check_40b7dda35bc5_4 e :=
  recorded_iff check_40b7dda35bc5_4 e
example : tests check_40b7dda35bc5_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十六条（节选）　不知道所销售商品存在混淆情形，能证明该商品是自己合法取得并说明提供者的，由监督检查部门责令停止销售。
明列经办方与办理记录
-/
def check_72fef06329bb_26 : Rule :=
  ⟨"不知道所销售商品存在混淆情形，能证明该商品是自己合法取得并说明提供者的，", "监督检查部门", .listed, "责令停止销售"⟩
theorem rule_72fef06329bb_26 (e : Evidence) :
    recorded check_72fef06329bb_26 e = true ↔ e.inScope check_72fef06329bb_26.context = true ∧
      e.sameMatter = true ∧ required check_72fef06329bb_26 e :=
  recorded_iff check_72fef06329bb_26 e
example : tests check_72fef06329bb_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第三十八条（节选）　土地整治项目规划设计、施工、监理等从业单位和个人违反本条例规定的，由有关的行业监督管理部门依法处理。
明列经办方与办理记录
-/
def check_0c33a0f57465_38 : Rule :=
  ⟨"土地整治项目规划设计、施工、监理等从业单位和个人违反本条例规定的，", "有关的行业监督管理部门", .listed, "依法处理"⟩
theorem rule_0c33a0f57465_38 (e : Evidence) :
    recorded check_0c33a0f57465_38 e = true ↔ e.inScope check_0c33a0f57465_38.context = true ∧
      e.sameMatter = true ∧ required check_0c33a0f57465_38 e :=
  recorded_iff check_0c33a0f57465_38 e
example : tests check_0c33a0f57465_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十一条（节选）　“浙里家政”的管理办法和家政服务机构、家政服务人员的服务质量评价办法，由省商务主管部门制定，报省人民政府同意后施行。
明列经办方与办理记录
-/
def check_78ffd45f68da_11 : Rule :=
  ⟨"“浙里家政”的管理办法和家政服务机构、家政服务人员的服务质量评价办法，", "省商务主管部门", .listed, "制定，报省人民政府同意后施行"⟩
theorem rule_78ffd45f68da_11 (e : Evidence) :
    recorded check_78ffd45f68da_11 e = true ↔ e.inScope check_78ffd45f68da_11.context = true ∧
      e.sameMatter = true ∧ required check_78ffd45f68da_11 e :=
  recorded_iff check_78ffd45f68da_11 e
example : tests check_78ffd45f68da_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十六条（节选）　交通、水利、电力等专业工程的质量监督可由省交通、水利、电力等部门的建设工程质量监督机构负责。
明列经办方与办理记录
-/
def check_8ef5f872e704_36 : Rule :=
  ⟨"交通、水利、电力等专业工程的质量监督可", "省交通、水利、电力等部门的建设工程质量监督机构", .listed, "负责"⟩
theorem rule_8ef5f872e704_36 (e : Evidence) :
    recorded check_8ef5f872e704_36 e = true ↔ e.inScope check_8ef5f872e704_36.context = true ∧
      e.sameMatter = true ∧ required check_8ef5f872e704_36 e :=
  recorded_iff check_8ef5f872e704_36 e
example : tests check_8ef5f872e704_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十三条（节选）　义务兵入伍前是机关、团体、企业事业单位及其他组织职工的，由原单位发给离职前及当月的全部工资、奖金以及各种补贴。
明列经办方与办理记录
-/
def check_639556777e20_33 : Rule :=
  ⟨"义务兵入伍前是机关、团体、企业事业单位及其他组织职工的，", "原单位", .listed, "发给离职前及当月的全部工资、奖金以及各种补贴"⟩
theorem rule_639556777e20_33 (e : Evidence) :
    recorded check_639556777e20_33 e = true ↔ e.inScope check_639556777e20_33.context = true ∧
      e.sameMatter = true ∧ required check_639556777e20_33 e :=
  recorded_iff check_639556777e20_33 e
example : tests check_639556777e20_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十四条（节选）　管道附属设施建设涉及土地（含林地，下同）、房屋征收的，依照土地、房屋征收有关法律、法规的规定，由设区的市、县（市、区）人民政府组织实施并给予征收补偿。
明列经办方与办理记录
-/
def check_2076f8be197a_14 : Rule :=
  ⟨"管道附属设施建设涉及土地（含林地，下同）、房屋征收的，依照土地、房屋征收有关法律、法规的规定，", "设区的市、县（市、区）人民政府", .listed, "组织实施并给予征收补偿"⟩
theorem rule_2076f8be197a_14 (e : Evidence) :
    recorded check_2076f8be197a_14 e = true ↔ e.inScope check_2076f8be197a_14.context = true ∧
      e.sameMatter = true ∧ required check_2076f8be197a_14 e :=
  recorded_iff check_2076f8be197a_14 e
example : tests check_2076f8be197a_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十五条（节选）　探矿权人在探矿施工过程中违反勘查设计取得的矿产品，应当上交当地地质矿产主管部门，由地质矿产主管部门依法处理后上缴国库。
明列经办方与办理记录
-/
def check_92bb65534183_15 : Rule :=
  ⟨"探矿权人在探矿施工过程中违反勘查设计取得的矿产品，应当上交当地地质矿产主管部门，", "地质矿产主管部门", .listed, "依法处理后上缴国库"⟩
theorem rule_92bb65534183_15 (e : Evidence) :
    recorded check_92bb65534183_15 e = true ↔ e.inScope check_92bb65534183_15.context = true ∧
      e.sameMatter = true ∧ required check_92bb65534183_15 e :=
  recorded_iff check_92bb65534183_15 e
example : tests check_92bb65534183_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第七十九条（节选）　骗取省科学技术奖励的，由省科学技术主管部门按照规定撤销奖励，追回证书和奖金等，并依法给予处分。
明列经办方与办理记录
-/
def check_84498656d85e_79 : Rule :=
  ⟨"骗取省科学技术奖励的，", "省科学技术主管部门", .listed, "按照规定撤销奖励，追回证书和奖金等，并依法给予处分"⟩
theorem rule_84498656d85e_79 (e : Evidence) :
    recorded check_84498656d85e_79 e = true ↔ e.inScope check_84498656d85e_79.context = true ∧
      e.sameMatter = true ∧ required check_84498656d85e_79 e :=
  recorded_iff check_84498656d85e_79 e
example : tests check_84498656d85e_79 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第四十四条（节选）　基本养老金实行由社会保险经办机构直接发放或者委托银行等部门代为发放。
明列经办方与办理记录
-/
def check_e81b1a594a42_44 : Rule :=
  ⟨"基本养老金实行", "社会保险经办机构", .listed, "直接发放或者委托银行等部门代为发放"⟩
theorem rule_e81b1a594a42_44 (e : Evidence) :
    recorded check_e81b1a594a42_44 e = true ↔ e.inScope check_e81b1a594a42_44.context = true ∧
      e.sameMatter = true ∧ required check_e81b1a594a42_44 e :=
  recorded_iff check_e81b1a594a42_44 e
example : tests check_e81b1a594a42_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十五条（节选）　工会工作人员在进行集体协商和签订、履行集体合同时违反本条例规定，损害用人单位、劳动者或者工会权益的，由同级工会或者上级工会责令改正，并视情节予以处分。
备选经办方的同案记录
-/
def check_b368bf21137f_45 : Rule :=
  ⟨"工会工作人员在进行集体协商和签订、履行集体合同时违反本条例规定，损害用人单位、劳动者或者工会权益的，", "同级工会", .either "上级工会", "责令改正，并视情节予以处分"⟩
theorem rule_b368bf21137f_45 (e : Evidence) :
    recorded check_b368bf21137f_45 e = true ↔ e.inScope check_b368bf21137f_45.context = true ∧
      e.sameMatter = true ∧ required check_b368bf21137f_45 e :=
  recorded_iff check_b368bf21137f_45 e
example : tests check_b368bf21137f_45 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
