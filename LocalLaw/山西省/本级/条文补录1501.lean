import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十六条（节选）　鼓励开展远程勘验、视频勘验和电子勘验。
鼓励事项
-/
def check_674456536423_16 : Rule := ⟨.encourage, "", none, "开展远程勘验、视频勘验和电子勘验"⟩
theorem rule_674456536423_16 (e : Evidence) (c : Claim) :
    review check_674456536423_16 e c = .matchesText ↔ applies check_674456536423_16 e c :=
  matches_iff check_674456536423_16 e c
example : tests check_674456536423_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十一条（节选）　鼓励担保机构优先为专利产业化项目提供融资担保。
鼓励事项
-/
def check_917fbf72c0e2_11 : Rule := ⟨.encourage, "", none, "担保机构优先为专利产业化项目提供融资担保"⟩
theorem rule_917fbf72c0e2_11 (e : Evidence) (c : Claim) :
    review check_917fbf72c0e2_11 e c = .matchesText ↔ applies check_917fbf72c0e2_11 e c :=
  matches_iff check_917fbf72c0e2_11 e c
example : tests check_917fbf72c0e2_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十二条（节选）　支持企业事业单位制定或者参与制定基于专利的技术标准。
支持事项
-/
def check_917fbf72c0e2_12 : Rule := ⟨.support, "", none, "企业事业单位制定或者参与制定基于专利的技术标准"⟩
theorem rule_917fbf72c0e2_12 (e : Evidence) (c : Claim) :
    review check_917fbf72c0e2_12 e c = .matchesText ↔ applies check_917fbf72c0e2_12 e c :=
  matches_iff check_917fbf72c0e2_12 e c
example : tests check_917fbf72c0e2_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第十二条（节选）　鼓励社会力量举办的中医医疗机构参与中医医疗联合体建设。
鼓励事项
-/
def check_bcead7c4429f_12 : Rule := ⟨.encourage, "", none, "社会力量举办的中医医疗机构参与中医医疗联合体建设"⟩
theorem rule_bcead7c4429f_12 (e : Evidence) (c : Claim) :
    review check_bcead7c4429f_12 e c = .matchesText ↔ applies check_bcead7c4429f_12 e c :=
  matches_iff check_bcead7c4429f_12 e c
example : tests check_bcead7c4429f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第十三条（节选）　鼓励有资质的中医专业技术人员开办中医门诊部、诊所。
鼓励事项
-/
def check_bcead7c4429f_13 : Rule := ⟨.encourage, "", none, "有资质的中医专业技术人员开办中医门诊部、诊所"⟩
theorem rule_bcead7c4429f_13 (e : Evidence) (c : Claim) :
    review check_bcead7c4429f_13 e c = .matchesText ↔ applies check_bcead7c4429f_13 e c :=
  matches_iff check_bcead7c4429f_13 e c
example : tests check_bcead7c4429f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第十四条（节选）　支持中医医疗机构开展中医健康咨询评估、干预调理、随访管理等治未病服务。
支持事项
-/
def check_bcead7c4429f_14 : Rule := ⟨.support, "", none, "中医医疗机构开展中医健康咨询评估、干预调理、随访管理等治未病服务"⟩
theorem rule_bcead7c4429f_14 (e : Evidence) (c : Claim) :
    review check_bcead7c4429f_14 e c = .matchesText ↔ applies check_bcead7c4429f_14 e c :=
  matches_iff check_bcead7c4429f_14 e c
example : tests check_bcead7c4429f_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第二十三条（节选）　支持中药生产企业生产中药配方颗粒；
支持事项
-/
def check_bcead7c4429f_23 : Rule := ⟨.support, "", none, "中药生产企业生产中药配方颗粒"⟩
theorem rule_bcead7c4429f_23 (e : Evidence) (c : Claim) :
    review check_bcead7c4429f_23 e c = .matchesText ↔ applies check_bcead7c4429f_23 e c :=
  matches_iff check_bcead7c4429f_23 e c
example : tests check_bcead7c4429f_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第三十二条（节选）　支持高等学校和职业学校毕业生、本村致富能手、退役军人等人员依法参选村民委员会成员。
支持事项
-/
def check_49e682f66b74_32 : Rule := ⟨.support, "", none, "高等学校和职业学校毕业生、本村致富能手、退役军人等人员依法参选村民委员会成员"⟩
theorem rule_49e682f66b74_32 (e : Evidence) (c : Claim) :
    review check_49e682f66b74_32 e c = .matchesText ↔ applies check_49e682f66b74_32 e c :=
  matches_iff check_49e682f66b74_32 e c
example : tests check_49e682f66b74_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第五条（节选）　鼓励和支持人工影响天气科学研究和先进技术的推广应用。
鼓励与支持事项
-/
def check_996a88de39fe_5 : Rule := ⟨.both, "", none, "人工影响天气科学研究和先进技术的推广应用"⟩
theorem rule_996a88de39fe_5 (e : Evidence) (c : Claim) :
    review check_996a88de39fe_5 e c = .matchesText ↔ applies check_996a88de39fe_5 e c :=
  matches_iff check_996a88de39fe_5 e c
example : tests check_996a88de39fe_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第三十三条（节选）　鼓励和支持公民、法人和其他组织依法通过投资、设立基金、捐赠、入股、租赁、提供技术服务等多种方式参与传统村落保护发展工作。
鼓励与支持事项
-/
def check_21c924dc56f4_33 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法通过投资、设立基金、捐赠、入股、租赁、提供技术服务等多种方式参与传统村落保护发展工作"⟩
theorem rule_21c924dc56f4_33 (e : Evidence) (c : Claim) :
    review check_21c924dc56f4_33 e c = .matchesText ↔ applies check_21c924dc56f4_33 e c :=
  matches_iff check_21c924dc56f4_33 e c
example : tests check_21c924dc56f4_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第二十八条（节选）　鼓励体育社会组织免费为中小学校提供专业体育培训和教练服务。
鼓励事项
-/
def check_87760d182a8a_28 : Rule := ⟨.encourage, "", none, "体育社会组织免费为中小学校提供专业体育培训和教练服务"⟩
theorem rule_87760d182a8a_28 (e : Evidence) (c : Claim) :
    review check_87760d182a8a_28 e c = .matchesText ↔ applies check_87760d182a8a_28 e c :=
  matches_iff check_87760d182a8a_28 e c
example : tests check_87760d182a8a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第七条（节选）　鼓励国家机关、学校等单位内部的体育设施向公众开放。
鼓励事项
-/
def check_abbdf6758f1d_7 : Rule := ⟨.encourage, "", none, "国家机关、学校等单位内部的体育设施向公众开放"⟩
theorem rule_abbdf6758f1d_7 (e : Evidence) (c : Claim) :
    review check_abbdf6758f1d_7 e c = .matchesText ↔ applies check_abbdf6758f1d_7 e c :=
  matches_iff check_abbdf6758f1d_7 e c
example : tests check_abbdf6758f1d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十条（节选）　鼓励体育设施管理单位设置免费或者优惠开放时段。
鼓励事项
-/
def check_abbdf6758f1d_20 : Rule := ⟨.encourage, "", none, "体育设施管理单位设置免费或者优惠开放时段"⟩
theorem rule_abbdf6758f1d_20 (e : Evidence) (c : Claim) :
    review check_abbdf6758f1d_20 e c = .matchesText ↔ applies check_abbdf6758f1d_20 e c :=
  matches_iff check_abbdf6758f1d_20 e c
example : tests check_abbdf6758f1d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第十九条（节选）　鼓励高等学校、职业教育院校毕业生到中小企业就业。
鼓励事项
-/
def check_a42e4ce8b814_19 : Rule := ⟨.encourage, "", none, "高等学校、职业教育院校毕业生到中小企业就业"⟩
theorem rule_a42e4ce8b814_19 (e : Evidence) (c : Claim) :
    review check_a42e4ce8b814_19 e c = .matchesText ↔ applies check_a42e4ce8b814_19 e c :=
  matches_iff check_a42e4ce8b814_19 e c
example : tests check_a42e4ce8b814_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十七条（节选）　鼓励企业通过自主研发、受让技术、获取许可、作价入股、产学研合作等方式实施科技成果转化。
鼓励事项
-/
def check_fdba6997c789_17 : Rule := ⟨.encourage, "", none, "企业通过自主研发、受让技术、获取许可、作价入股、产学研合作等方式实施科技成果转化"⟩
theorem rule_fdba6997c789_17 (e : Evidence) (c : Claim) :
    review check_fdba6997c789_17 e c = .matchesText ↔ applies check_fdba6997c789_17 e c :=
  matches_iff check_fdba6997c789_17 e c
example : tests check_fdba6997c789_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第五条（节选）　鼓励社会力量举办的医疗卫生机构参与县级医疗集团的医疗服务合作。
鼓励事项
-/
def check_1f56b77b9fd0_5 : Rule := ⟨.encourage, "", none, "社会力量举办的医疗卫生机构参与县级医疗集团的医疗服务合作"⟩
theorem rule_1f56b77b9fd0_5 (e : Evidence) (c : Claim) :
    review check_1f56b77b9fd0_5 e c = .matchesText ↔ applies check_1f56b77b9fd0_5 e c :=
  matches_iff check_1f56b77b9fd0_5 e c
example : tests check_1f56b77b9fd0_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十二条（节选）　鼓励家庭医生签约服务团队开展家庭出诊、设立家庭病床等居家医疗卫生服务。
鼓励事项
-/
def check_1f56b77b9fd0_12 : Rule := ⟨.encourage, "", none, "家庭医生签约服务团队开展家庭出诊、设立家庭病床等居家医疗卫生服务"⟩
theorem rule_1f56b77b9fd0_12 (e : Evidence) (c : Claim) :
    review check_1f56b77b9fd0_12 e c = .matchesText ↔ applies check_1f56b77b9fd0_12 e c :=
  matches_iff check_1f56b77b9fd0_12 e c
example : tests check_1f56b77b9fd0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十三条（节选）　鼓励县级医疗集团在所属乡镇卫生院、社区卫生服务中心等基层医疗卫生机构建立专家门诊、住院病区。
鼓励事项
-/
def check_1f56b77b9fd0_13 : Rule := ⟨.encourage, "", none, "县级医疗集团在所属乡镇卫生院、社区卫生服务中心等基层医疗卫生机构建立专家门诊、住院病区"⟩
theorem rule_1f56b77b9fd0_13 (e : Evidence) (c : Claim) :
    review check_1f56b77b9fd0_13 e c = .matchesText ↔ applies check_1f56b77b9fd0_13 e c :=
  matches_iff check_1f56b77b9fd0_13 e c
example : tests check_1f56b77b9fd0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第五条（节选）　鼓励和支持信息化研究与创新、信息技术人才的培养与引进、信息化知识的普及、信息技术的推广与应用。
鼓励与支持事项
-/
def check_5116096802ad_5 : Rule := ⟨.both, "", none, "信息化研究与创新、信息技术人才的培养与引进、信息化知识的普及、信息技术的推广与应用"⟩
theorem rule_5116096802ad_5 (e : Evidence) (c : Claim) :
    review check_5116096802ad_5 e c = .matchesText ↔ applies check_5116096802ad_5 e c :=
  matches_iff check_5116096802ad_5 e c
example : tests check_5116096802ad_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十四条（节选）　鼓励采用先进技术和工艺集中处理废弃电子信息产品。
鼓励事项
-/
def check_5116096802ad_24 : Rule := ⟨.encourage, "", none, "采用先进技术和工艺集中处理废弃电子信息产品"⟩
theorem rule_5116096802ad_24 (e : Evidence) (c : Claim) :
    review check_5116096802ad_24 e c = .matchesText ↔ applies check_5116096802ad_24 e c :=
  matches_iff check_5116096802ad_24 e c
example : tests check_5116096802ad_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第四条（节选）　鼓励公民、法人和其他组织参与全民阅读促进活动。
鼓励事项
-/
def check_62cb0aeb1fbb_4 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与全民阅读促进活动"⟩
theorem rule_62cb0aeb1fbb_4 (e : Evidence) (c : Claim) :
    review check_62cb0aeb1fbb_4 e c = .matchesText ↔ applies check_62cb0aeb1fbb_4 e c :=
  matches_iff check_62cb0aeb1fbb_4 e c
example : tests check_62cb0aeb1fbb_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织向全民阅读公益基金捐资。
鼓励事项
-/
def check_62cb0aeb1fbb_31 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向全民阅读公益基金捐资"⟩
theorem rule_62cb0aeb1fbb_31 (e : Evidence) (c : Claim) :
    review check_62cb0aeb1fbb_31 e c = .matchesText ↔ applies check_62cb0aeb1fbb_31 e c :=
  matches_iff check_62cb0aeb1fbb_31 e c
example : tests check_62cb0aeb1fbb_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第三十二条（节选）　鼓励公共图书馆对行动不便的残障读者提供上门借阅服务。
鼓励事项
-/
def check_64d1420e8d2b_32 : Rule := ⟨.encourage, "", none, "公共图书馆对行动不便的残障读者提供上门借阅服务"⟩
theorem rule_64d1420e8d2b_32 (e : Evidence) (c : Claim) :
    review check_64d1420e8d2b_32 e c = .matchesText ↔ applies check_64d1420e8d2b_32 e c :=
  matches_iff check_64d1420e8d2b_32 e c
example : tests check_64d1420e8d2b_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第三十八条（节选）　鼓励公民、志愿服务组织和其他组织参与公共图书馆志愿服务。
鼓励事项
-/
def check_64d1420e8d2b_38 : Rule := ⟨.encourage, "", none, "公民、志愿服务组织和其他组织参与公共图书馆志愿服务"⟩
theorem rule_64d1420e8d2b_38 (e : Evidence) (c : Claim) :
    review check_64d1420e8d2b_38 e c = .matchesText ↔ applies check_64d1420e8d2b_38 e c :=
  matches_iff check_64d1420e8d2b_38 e c
example : tests check_64d1420e8d2b_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十四条（节选）　鼓励有条件的地方建立农业机械旧机交易市场。
鼓励事项
-/
def check_b56e1dea9421_24 : Rule := ⟨.encourage, "", some "有条件的", "地方建立农业机械旧机交易市场"⟩
theorem rule_b56e1dea9421_24 (e : Evidence) (c : Claim) :
    review check_b56e1dea9421_24 e c = .matchesText ↔ applies check_b56e1dea9421_24 e c :=
  matches_iff check_b56e1dea9421_24 e c
example : tests check_b56e1dea9421_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十七条（节选）　鼓励科研院所、高等院校和职业学校采取多种方式与农民专业合作社开展技术合作。
鼓励事项
-/
def check_ea300d78147b_27 : Rule := ⟨.encourage, "", none, "科研院所、高等院校和职业学校采取多种方式与农民专业合作社开展技术合作"⟩
theorem rule_ea300d78147b_27 (e : Evidence) (c : Claim) :
    review check_ea300d78147b_27 e c = .matchesText ↔ applies check_ea300d78147b_27 e c :=
  matches_iff check_ea300d78147b_27 e c
example : tests check_ea300d78147b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第三十二条（节选）　鼓励企业事业单位和社会组织设立人才发展基金。
鼓励事项
-/
def check_2a89dd8dc4c4_32 : Rule := ⟨.encourage, "", none, "企业事业单位和社会组织设立人才发展基金"⟩
theorem rule_2a89dd8dc4c4_32 (e : Evidence) (c : Claim) :
    review check_2a89dd8dc4c4_32 e c = .matchesText ↔ applies check_2a89dd8dc4c4_32 e c :=
  matches_iff check_2a89dd8dc4c4_32 e c
example : tests check_2a89dd8dc4c4_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第二十三条（节选）　鼓励制造业企业运用新一代信息技术开展个性化定制、柔性生产、虚拟制造等生产活动；
鼓励事项
-/
def check_f217ee8a4972_23 : Rule := ⟨.encourage, "", none, "制造业企业运用新一代信息技术开展个性化定制、柔性生产、虚拟制造等生产活动"⟩
theorem rule_f217ee8a4972_23 (e : Evidence) (c : Claim) :
    review check_f217ee8a4972_23 e c = .matchesText ↔ applies check_f217ee8a4972_23 e c :=
  matches_iff check_f217ee8a4972_23 e c
example : tests check_f217ee8a4972_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第三十八条（节选）　鼓励制造业企业通过新三板挂牌、首发上市和发行公司债、企业债等方式融资。
鼓励事项
-/
def check_f217ee8a4972_38 : Rule := ⟨.encourage, "", none, "制造业企业通过新三板挂牌、首发上市和发行公司债、企业债等方式融资"⟩
theorem rule_f217ee8a4972_38 (e : Evidence) (c : Claim) :
    review check_f217ee8a4972_38 e c = .matchesText ↔ applies check_f217ee8a4972_38 e c :=
  matches_iff check_f217ee8a4972_38 e c
example : tests check_f217ee8a4972_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第五条（节选）　鼓励土地权利人自筹资金和其他民间资本参与土地整治活动。
鼓励事项
-/
def check_eda67111f45a_5 : Rule := ⟨.encourage, "", none, "土地权利人自筹资金和其他民间资本参与土地整治活动"⟩
theorem rule_eda67111f45a_5 (e : Evidence) (c : Claim) :
    review check_eda67111f45a_5 e c = .matchesText ↔ applies check_eda67111f45a_5 e c :=
  matches_iff check_eda67111f45a_5 e c
example : tests check_eda67111f45a_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第四十条（节选）　鼓励土壤污染重点监管单位按照国家相关规定购买环境污染责任保险。
鼓励事项
-/
def check_a3f3f8843a0e_40 : Rule := ⟨.encourage, "", none, "土壤污染重点监管单位按照国家相关规定购买环境污染责任保险"⟩
theorem rule_a3f3f8843a0e_40 (e : Evidence) (c : Claim) :
    review check_a3f3f8843a0e_40 e c = .matchesText ↔ applies check_a3f3f8843a0e_40 e c :=
  matches_iff check_a3f3f8843a0e_40 e c
example : tests check_a3f3f8843a0e_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十八条（节选）　鼓励单位和个人向负责地方志工作的机构或者方志馆捐赠地方志文献资料和纪念性实物。
鼓励事项
-/
def check_9b2b97be4d2e_18 : Rule := ⟨.encourage, "", none, "单位和个人向负责地方志工作的机构或者方志馆捐赠地方志文献资料和纪念性实物"⟩
theorem rule_9b2b97be4d2e_18 (e : Evidence) (c : Claim) :
    review check_9b2b97be4d2e_18 e c = .matchesText ↔ applies check_9b2b97be4d2e_18 e c :=
  matches_iff check_9b2b97be4d2e_18 e c
example : tests check_9b2b97be4d2e_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十五条（节选）　鼓励商场、超市、便利店等经营者或者管理者设立便民再生资源回收点。
鼓励事项
-/
def check_87fdbc05e6f0_35 : Rule := ⟨.encourage, "", none, "商场、超市、便利店等经营者或者管理者设立便民再生资源回收点"⟩
theorem rule_87fdbc05e6f0_35 (e : Evidence) (c : Claim) :
    review check_87fdbc05e6f0_35 e c = .matchesText ↔ applies check_87fdbc05e6f0_35 e c :=
  matches_iff check_87fdbc05e6f0_35 e c
example : tests check_87fdbc05e6f0_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十七条（节选）　鼓励和支持农村地区按照可回收物、有害垃圾、渣土和其他垃圾对生活垃圾进行分类。
鼓励与支持事项
-/
def check_87fdbc05e6f0_37 : Rule := ⟨.both, "", none, "农村地区按照可回收物、有害垃圾、渣土和其他垃圾对生活垃圾进行分类"⟩
theorem rule_87fdbc05e6f0_37 (e : Evidence) (c : Claim) :
    review check_87fdbc05e6f0_37 e c = .matchesText ↔ applies check_87fdbc05e6f0_37 e c :=
  matches_iff check_87fdbc05e6f0_37 e c
example : tests check_87fdbc05e6f0_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第九条（节选）　鼓励有条件的社区将缴纳养老保险费补助纳入社区公益事业资金筹集范围。
鼓励事项
-/
def check_215eb8c8f34a_9 : Rule := ⟨.encourage, "", some "有条件的", "社区将缴纳养老保险费补助纳入社区公益事业资金筹集范围"⟩
theorem rule_215eb8c8f34a_9 (e : Evidence) (c : Claim) :
    review check_215eb8c8f34a_9 e c = .matchesText ↔ applies check_215eb8c8f34a_9 e c :=
  matches_iff check_215eb8c8f34a_9 e c
example : tests check_215eb8c8f34a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十条（节选）　鼓励赡养人对参保人缴纳养老保险费提供资助。
鼓励事项
-/
def check_215eb8c8f34a_10 : Rule := ⟨.encourage, "", none, "赡养人对参保人缴纳养老保险费提供资助"⟩
theorem rule_215eb8c8f34a_10 (e : Evidence) (c : Claim) :
    review check_215eb8c8f34a_10 e c = .matchesText ↔ applies check_215eb8c8f34a_10 e c :=
  matches_iff check_215eb8c8f34a_10 e c
example : tests check_215eb8c8f34a_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十四条（节选）　鼓励社会组织和个人为参保人缴纳养老保险费提供资助。
鼓励事项
-/
def check_215eb8c8f34a_14 : Rule := ⟨.encourage, "", none, "社会组织和个人为参保人缴纳养老保险费提供资助"⟩
theorem rule_215eb8c8f34a_14 (e : Evidence) (c : Claim) :
    review check_215eb8c8f34a_14 e c = .matchesText ↔ applies check_215eb8c8f34a_14 e c :=
  matches_iff check_215eb8c8f34a_14 e c
example : tests check_215eb8c8f34a_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十条（节选）　鼓励有关企业参与城乡道路清扫、垃圾清运、公共厕所保洁、园林绿地维护、餐厨垃圾处理等。
鼓励事项
-/
def check_6a364033d690_20 : Rule := ⟨.encourage, "", none, "有关企业参与城乡道路清扫、垃圾清运、公共厕所保洁、园林绿地维护、餐厨垃圾处理等"⟩
theorem rule_6a364033d690_20 (e : Evidence) (c : Claim) :
    review check_6a364033d690_20 e c = .matchesText ↔ applies check_6a364033d690_20 e c :=
  matches_iff check_6a364033d690_20 e c
example : tests check_6a364033d690_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十八条（节选）　鼓励建设单位、施工单位优先使用建筑垃圾综合利用产品。
鼓励事项
-/
def check_6a364033d690_28 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先使用建筑垃圾综合利用产品"⟩
theorem rule_6a364033d690_28 (e : Evidence) (c : Claim) :
    review check_6a364033d690_28 e c = .matchesText ↔ applies check_6a364033d690_28 e c :=
  matches_iff check_6a364033d690_28 e c
example : tests check_6a364033d690_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十条（节选）　鼓励符合条件的大数据企业依法进入资本市场融资。
鼓励事项
-/
def check_353f3def5c6e_20 : Rule := ⟨.encourage, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_353f3def5c6e_20 (e : Evidence) (c : Claim) :
    review check_353f3def5c6e_20 e c = .matchesText ↔ applies check_353f3def5c6e_20 e c :=
  matches_iff check_353f3def5c6e_20 e c
example : tests check_353f3def5c6e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第三十条（节选）　鼓励和支持省内外行业协会商会、联合会、学会等社会组织以及国内外大数据知名智库、行业机构在晋举办研讨会、论坛、培训等交流活动。
鼓励与支持事项
-/
def check_353f3def5c6e_30 : Rule := ⟨.both, "", none, "省内外行业协会商会、联合会、学会等社会组织以及国内外大数据知名智库、行业机构在晋举办研讨会、论坛、培训等交流活动"⟩
theorem rule_353f3def5c6e_30 (e : Evidence) (c : Claim) :
    review check_353f3def5c6e_30 e c = .matchesText ↔ applies check_353f3def5c6e_30 e c :=
  matches_iff check_353f3def5c6e_30 e c
example : tests check_353f3def5c6e_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第七条（节选）　鼓励社会资本参与大气污染防治。
鼓励事项
-/
def check_224eedd27f0b_7 : Rule := ⟨.encourage, "", none, "社会资本参与大气污染防治"⟩
theorem rule_224eedd27f0b_7 (e : Evidence) (c : Claim) :
    review check_224eedd27f0b_7 e c = .matchesText ↔ applies check_224eedd27f0b_7 e c :=
  matches_iff check_224eedd27f0b_7 e c
example : tests check_224eedd27f0b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十一条（节选）　鼓励学生家长为学生办理人身意外伤害保险。
鼓励事项
-/
def check_e27fb7a7b4a1_51 : Rule := ⟨.encourage, "", none, "学生家长为学生办理人身意外伤害保险"⟩
theorem rule_e27fb7a7b4a1_51 (e : Evidence) (c : Claim) :
    review check_e27fb7a7b4a1_51 e c = .matchesText ↔ applies check_e27fb7a7b4a1_51 e c :=
  matches_iff check_e27fb7a7b4a1_51 e c
example : tests check_e27fb7a7b4a1_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第十条（节选）　鼓励企业事业单位和其他社会组织及个人捐助义务教育。
鼓励事项
-/
def check_2a9cad52974b_10 : Rule := ⟨.encourage, "", none, "企业事业单位和其他社会组织及个人捐助义务教育"⟩
theorem rule_2a9cad52974b_10 (e : Evidence) (c : Claim) :
    review check_2a9cad52974b_10 e c = .matchesText ↔ applies check_2a9cad52974b_10 e c :=
  matches_iff check_2a9cad52974b_10 e c
example : tests check_2a9cad52974b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第二十二条（节选）　鼓励和支持农业劳动者和农业生产经营组织参与农业技术推广。
鼓励与支持事项
-/
def check_fee73ff7866d_22 : Rule := ⟨.both, "", none, "农业劳动者和农业生产经营组织参与农业技术推广"⟩
theorem rule_fee73ff7866d_22 (e : Evidence) (c : Claim) :
    review check_fee73ff7866d_22 e c = .matchesText ↔ applies check_fee73ff7866d_22 e c :=
  matches_iff check_fee73ff7866d_22 e c
example : tests check_fee73ff7866d_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第九条（节选）　鼓励和支持新经济组织、新社会组织、新就业群体按照规定建立妇女组织。
鼓励与支持事项
-/
def check_fac3b17b4d69_9 : Rule := ⟨.both, "", none, "新经济组织、新社会组织、新就业群体按照规定建立妇女组织"⟩
theorem rule_fac3b17b4d69_9 (e : Evidence) (c : Claim) :
    review check_fac3b17b4d69_9 e c = .matchesText ↔ applies check_fac3b17b4d69_9 e c :=
  matches_iff check_fac3b17b4d69_9 e c
example : tests check_fac3b17b4d69_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十五条（节选）　鼓励和支持农村妇女参与基层群众自治组织选举、村（居）规民约制定修订及农村土地承包转包等重要事项的议事协商。
鼓励与支持事项
-/
def check_fac3b17b4d69_45 : Rule := ⟨.both, "", none, "农村妇女参与基层群众自治组织选举、村（居）规民约制定修订及农村土地承包转包等重要事项的议事协商"⟩
theorem rule_fac3b17b4d69_45 (e : Evidence) (c : Claim) :
    review check_fac3b17b4d69_45 e c = .matchesText ↔ applies check_fac3b17b4d69_45 e c :=
  matches_iff check_fac3b17b4d69_45 e c
example : tests check_fac3b17b4d69_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第六条（节选）　鼓励举办实施职业教育、高等教育、成人教育和学前教育的民办学校。
鼓励事项
-/
def check_047247a013ef_6 : Rule := ⟨.encourage, "", none, "举办实施职业教育、高等教育、成人教育和学前教育的民办学校"⟩
theorem rule_047247a013ef_6 (e : Evidence) (c : Claim) :
    review check_047247a013ef_6 e c = .matchesText ↔ applies check_047247a013ef_6 e c :=
  matches_iff check_047247a013ef_6 e c
example : tests check_047247a013ef_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第十八条（节选）　鼓励具有相应教师资格的高等学校、中等专业学校毕业生到民办学校任教。
鼓励事项
-/
def check_047247a013ef_18 : Rule := ⟨.encourage, "", none, "具有相应教师资格的高等学校、中等专业学校毕业生到民办学校任教"⟩
theorem rule_047247a013ef_18 (e : Evidence) (c : Claim) :
    review check_047247a013ef_18 e c = .matchesText ↔ applies check_047247a013ef_18 e c :=
  matches_iff check_047247a013ef_18 e c
example : tests check_047247a013ef_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十七条（节选）　鼓励有条件的企业向公众开放科普场馆和设施。
鼓励事项
-/
def check_af2c12cd3728_17 : Rule := ⟨.encourage, "", some "有条件的", "企业向公众开放科普场馆和设施"⟩
theorem rule_af2c12cd3728_17 (e : Evidence) (c : Claim) :
    review check_af2c12cd3728_17 e c = .matchesText ↔ applies check_af2c12cd3728_17 e c :=
  matches_iff check_af2c12cd3728_17 e c
example : tests check_af2c12cd3728_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十三条（节选）　鼓励境内外的社会组织和个人设置科普基金用于资助科普事业。
鼓励事项
-/
def check_af2c12cd3728_23 : Rule := ⟨.encourage, "", none, "境内外的社会组织和个人设置科普基金用于资助科普事业"⟩
theorem rule_af2c12cd3728_23 (e : Evidence) (c : Claim) :
    review check_af2c12cd3728_23 e c = .matchesText ↔ applies check_af2c12cd3728_23 e c :=
  matches_iff check_af2c12cd3728_23 e c
example : tests check_af2c12cd3728_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十条（节选）　鼓励县级以上人民政府逐步建立八十周岁以上老年人高龄补贴制度。
鼓励事项
-/
def check_d192356ce639_20 : Rule := ⟨.encourage, "", none, "县级以上人民政府逐步建立八十周岁以上老年人高龄补贴制度"⟩
theorem rule_d192356ce639_20 (e : Evidence) (c : Claim) :
    review check_d192356ce639_20 e c = .matchesText ↔ applies check_d192356ce639_20 e c :=
  matches_iff check_d192356ce639_20 e c
example : tests check_d192356ce639_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三十四条（节选）　鼓励、支持慈善组织、志愿服务组织和志愿者为老年人提供慈善救助和志愿服务。
鼓励与支持事项
-/
def check_d192356ce639_34 : Rule := ⟨.both, "", none, "慈善组织、志愿服务组织和志愿者为老年人提供慈善救助和志愿服务"⟩
theorem rule_d192356ce639_34 (e : Evidence) (c : Claim) :
    review check_d192356ce639_34 e c = .matchesText ↔ applies check_d192356ce639_34 e c :=
  matches_iff check_d192356ce639_34 e c
example : tests check_d192356ce639_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三十五条（节选）　鼓励商业保险公司开展针对老年人的长期护理保险、人身健康保险、意外伤害保险等相关业务。
鼓励事项
-/
def check_d192356ce639_35 : Rule := ⟨.encourage, "", none, "商业保险公司开展针对老年人的长期护理保险、人身健康保险、意外伤害保险等相关业务"⟩
theorem rule_d192356ce639_35 (e : Evidence) (c : Claim) :
    review check_d192356ce639_35 e c = .matchesText ↔ applies check_d192356ce639_35 e c :=
  matches_iff check_d192356ce639_35 e c
example : tests check_d192356ce639_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第八条（节选）　本省支持中等、专科、本科及以上层次职业教育有效贯通。
支持事项
-/
def check_aece02b685da_8 : Rule := ⟨.support, "本省", none, "中等、专科、本科及以上层次职业教育有效贯通"⟩
theorem rule_aece02b685da_8 (e : Evidence) (c : Claim) :
    review check_aece02b685da_8 e c = .matchesText ↔ applies check_aece02b685da_8 e c :=
  matches_iff check_aece02b685da_8 e c
example : tests check_aece02b685da_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第九条（节选）　鼓励建设以专项技能培养为主的特色综合高中学校。
鼓励事项
-/
def check_aece02b685da_9 : Rule := ⟨.encourage, "", none, "建设以专项技能培养为主的特色综合高中学校"⟩
theorem rule_aece02b685da_9 (e : Evidence) (c : Claim) :
    review check_aece02b685da_9 e c = .matchesText ↔ applies check_aece02b685da_9 e c :=
  matches_iff check_aece02b685da_9 e c
example : tests check_aece02b685da_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第十四条（节选）　支持引进境外优质资源发展职业教育。
支持事项
-/
def check_aece02b685da_14 : Rule := ⟨.support, "", none, "引进境外优质资源发展职业教育"⟩
theorem rule_aece02b685da_14 (e : Evidence) (c : Claim) :
    review check_aece02b685da_14 e c = .matchesText ↔ applies check_aece02b685da_14 e c :=
  matches_iff check_aece02b685da_14 e c
example : tests check_aece02b685da_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第二十三条（节选）　鼓励职业学校和职业培训机构聘请技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才开展带徒传技和技能推广。
鼓励事项
-/
def check_aece02b685da_23 : Rule := ⟨.encourage, "", none, "职业学校和职业培训机构聘请技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才开展带徒传技和技能推广"⟩
theorem rule_aece02b685da_23 (e : Evidence) (c : Claim) :
    review check_aece02b685da_23 e c = .matchesText ↔ applies check_aece02b685da_23 e c :=
  matches_iff check_aece02b685da_23 e c
example : tests check_aece02b685da_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第十一条（节选）　支持高等学校教师和校外科研人员依法双向兼职兼薪。
支持事项
-/
def check_ebe976809862_11 : Rule := ⟨.support, "", none, "高等学校教师和校外科研人员依法双向兼职兼薪"⟩
theorem rule_ebe976809862_11 (e : Evidence) (c : Claim) :
    review check_ebe976809862_11 e c = .matchesText ↔ applies check_ebe976809862_11 e c :=
  matches_iff check_ebe976809862_11 e c
example : tests check_ebe976809862_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三十条（节选）　鼓励高等学校通过校友捐赠、其他社会捐赠、科技成果转化收益、依法开展资产经营以及企业事业单位、社会团体、其他组织的委托性项目经费等多种渠道筹措办学经费。
鼓励事项
-/
def check_ebe976809862_30 : Rule := ⟨.encourage, "", none, "高等学校通过校友捐赠、其他社会捐赠、科技成果转化收益、依法开展资产经营以及企业事业单位、社会团体、其他组织的委托性项目经费等多种渠道筹措办学经费"⟩
theorem rule_ebe976809862_30 (e : Evidence) (c : Claim) :
    review check_ebe976809862_30 e c = .matchesText ↔ applies check_ebe976809862_30 e c :=
  matches_iff check_ebe976809862_30 e c
example : tests check_ebe976809862_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十条（节选）　鼓励心理咨询、婚姻家庭咨询、社会工作等专业人员参与家庭教育指导服务工作。
鼓励事项
-/
def check_0ca0daf1bf8e_30 : Rule := ⟨.encourage, "", none, "心理咨询、婚姻家庭咨询、社会工作等专业人员参与家庭教育指导服务工作"⟩
theorem rule_0ca0daf1bf8e_30 (e : Evidence) (c : Claim) :
    review check_0ca0daf1bf8e_30 e c = .matchesText ↔ applies check_0ca0daf1bf8e_30 e c :=
  matches_iff check_0ca0daf1bf8e_30 e c
example : tests check_0ca0daf1bf8e_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十二条（节选）　鼓励图书馆、博物馆、文化馆、纪念馆、科技馆、美术馆以及儿童文化团体等公共文化服务机构开展公益性家庭教育活动。
鼓励事项
-/
def check_0ca0daf1bf8e_32 : Rule := ⟨.encourage, "", none, "图书馆、博物馆、文化馆、纪念馆、科技馆、美术馆以及儿童文化团体等公共文化服务机构开展公益性家庭教育活动"⟩
theorem rule_0ca0daf1bf8e_32 (e : Evidence) (c : Claim) :
    review check_0ca0daf1bf8e_32 e c = .matchesText ↔ applies check_0ca0daf1bf8e_32 e c :=
  matches_iff check_0ca0daf1bf8e_32 e c
example : tests check_0ca0daf1bf8e_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第二十二条（节选）　鼓励和支持法律服务机构对经济困难又达不到法律援助条件的家庭暴力受害人减免法律服务费用。
鼓励与支持事项
-/
def check_81c2dab4fc19_22 : Rule := ⟨.both, "", none, "法律服务机构对经济困难又达不到法律援助条件的家庭暴力受害人减免法律服务费用"⟩
theorem rule_81c2dab4fc19_22 (e : Evidence) (c : Claim) :
    review check_81c2dab4fc19_22 e c = .matchesText ↔ applies check_81c2dab4fc19_22 e c :=
  matches_iff check_81c2dab4fc19_22 e c
example : tests check_81c2dab4fc19_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二十七条（节选）　鼓励用人单位为高等学校、职业院校和技工院校的学生提供实习场所和实习指导教师。
鼓励事项
-/
def check_6a0607183667_27 : Rule := ⟨.encourage, "", none, "用人单位为高等学校、职业院校和技工院校的学生提供实习场所和实习指导教师"⟩
theorem rule_6a0607183667_27 (e : Evidence) (c : Claim) :
    review check_6a0607183667_27 e c = .matchesText ↔ applies check_6a0607183667_27 e c :=
  matches_iff check_6a0607183667_27 e c
example : tests check_6a0607183667_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十三条（节选）　鼓励采用工程保函替代保证金。
鼓励事项
-/
def check_b7b396a2af4b_23 : Rule := ⟨.encourage, "", none, "采用工程保函替代保证金"⟩
theorem rule_b7b396a2af4b_23 (e : Evidence) (c : Claim) :
    review check_b7b396a2af4b_23 e c = .matchesText ↔ applies check_b7b396a2af4b_23 e c :=
  matches_iff check_b7b396a2af4b_23 e c
example : tests check_b7b396a2af4b_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十四条（节选）　鼓励建设单位委托咨询单位提供招标代理、勘察、设计、监理、造价、项目管理等全过程咨询服务。
鼓励事项
-/
def check_b7b396a2af4b_24 : Rule := ⟨.encourage, "", none, "建设单位委托咨询单位提供招标代理、勘察、设计、监理、造价、项目管理等全过程咨询服务"⟩
theorem rule_b7b396a2af4b_24 (e : Evidence) (c : Claim) :
    review check_b7b396a2af4b_24 e c = .matchesText ↔ applies check_b7b396a2af4b_24 e c :=
  matches_iff check_b7b396a2af4b_24 e c
example : tests check_b7b396a2af4b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十三条（节选）　鼓励国内外企业和个人在开发区依法设立信用担保机构和风险投资机构。
鼓励事项
-/
def check_ce976d69f611_33 : Rule := ⟨.encourage, "", none, "国内外企业和个人在开发区依法设立信用担保机构和风险投资机构"⟩
theorem rule_ce976d69f611_33 (e : Evidence) (c : Claim) :
    review check_ce976d69f611_33 e c = .matchesText ↔ applies check_ce976d69f611_33 e c :=
  matches_iff check_ce976d69f611_33 e c
example : tests check_ce976d69f611_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十四条（节选）　鼓励未成年人的父母或者其他监护人与未成年人共同参加志愿服务活动。
鼓励事项
-/
def check_ff656b7e3f30_14 : Rule := ⟨.encourage, "", none, "未成年人的父母或者其他监护人与未成年人共同参加志愿服务活动"⟩
theorem rule_ff656b7e3f30_14 (e : Evidence) (c : Claim) :
    review check_ff656b7e3f30_14 e c = .matchesText ↔ applies check_ff656b7e3f30_14 e c :=
  matches_iff check_ff656b7e3f30_14 e c
example : tests check_ff656b7e3f30_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十六条（节选）　鼓励志愿者、志愿服务组织优先为老年人、残疾人、未成年人和其他有特殊困难的社会群体以及个人提供志愿服务。
鼓励事项
-/
def check_ff656b7e3f30_16 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织优先为老年人、残疾人、未成年人和其他有特殊困难的社会群体以及个人提供志愿服务"⟩
theorem rule_ff656b7e3f30_16 (e : Evidence) (c : Claim) :
    review check_ff656b7e3f30_16 e c = .matchesText ↔ applies check_ff656b7e3f30_16 e c :=
  matches_iff check_ff656b7e3f30_16 e c
example : tests check_ff656b7e3f30_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第三十条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_ff656b7e3f30_30 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_ff656b7e3f30_30 (e : Evidence) (c : Claim) :
    review check_ff656b7e3f30_30 e c = .matchesText ↔ applies check_ff656b7e3f30_30 e c :=
  matches_iff check_ff656b7e3f30_30 e c
example : tests check_ff656b7e3f30_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十三条（节选）　鼓励会展场所、体育场馆、车站、码头、机场、公园、商场、广场等公共场所经营管理者为慈善活动提供场所和便利。
鼓励事项
-/
def check_62dfd32adbe0_23 : Rule := ⟨.encourage, "", none, "会展场所、体育场馆、车站、码头、机场、公园、商场、广场等公共场所经营管理者为慈善活动提供场所和便利"⟩
theorem rule_62dfd32adbe0_23 (e : Evidence) (c : Claim) :
    review check_62dfd32adbe0_23 e c = .matchesText ↔ applies check_62dfd32adbe0_23 e c :=
  matches_iff check_62dfd32adbe0_23 e c
example : tests check_62dfd32adbe0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第五条（节选）　鼓励和支持学生、家长、教师和其他社会公众以及社会组织依法参与教育督导相关活动。
鼓励与支持事项
-/
def check_27bb3d4d71c2_5 : Rule := ⟨.both, "", none, "学生、家长、教师和其他社会公众以及社会组织依法参与教育督导相关活动"⟩
theorem rule_27bb3d4d71c2_5 (e : Evidence) (c : Claim) :
    review check_27bb3d4d71c2_5 e c = .matchesText ↔ applies check_27bb3d4d71c2_5 e c :=
  matches_iff check_27bb3d4d71c2_5 e c
example : tests check_27bb3d4d71c2_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第九条（节选）　鼓励和支持各类市场主体参与数字基础设施投资建设、数字产业化发展、产业数字化转型、数字化治理和服务以及数据资源开发利用等。
鼓励与支持事项
-/
def check_a5742c337488_9 : Rule := ⟨.both, "", none, "各类市场主体参与数字基础设施投资建设、数字产业化发展、产业数字化转型、数字化治理和服务以及数据资源开发利用等"⟩
theorem rule_a5742c337488_9 (e : Evidence) (c : Claim) :
    review check_a5742c337488_9 e c = .matchesText ↔ applies check_a5742c337488_9 e c :=
  matches_iff check_a5742c337488_9 e c
example : tests check_a5742c337488_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第五十七条（节选）　支持符合条件的数字经济企业上市融资。
支持事项
-/
def check_a5742c337488_57 : Rule := ⟨.support, "", some "符合条件的", "数字经济企业上市融资"⟩
theorem rule_a5742c337488_57 (e : Evidence) (c : Claim) :
    review check_a5742c337488_57 e c = .matchesText ↔ applies check_a5742c337488_57 e c :=
  matches_iff check_a5742c337488_57 e c
example : tests check_a5742c337488_57 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十九条（节选）　鼓励和支持在整沟治理中的碳汇能力建设和碳交易。
鼓励与支持事项
-/
def check_7fc4d16f0a1f_19 : Rule := ⟨.both, "", none, "在整沟治理中的碳汇能力建设和碳交易"⟩
theorem rule_7fc4d16f0a1f_19 (e : Evidence) (c : Claim) :
    review check_7fc4d16f0a1f_19 e c = .matchesText ↔ applies check_7fc4d16f0a1f_19 e c :=
  matches_iff check_7fc4d16f0a1f_19 e c
example : tests check_7fc4d16f0a1f_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十八条（节选）　鼓励国有博物馆、文物鉴定评估机构等单位为公民、组织提供公益性文物咨询服务。
鼓励事项
-/
def check_b8ccdbd0218a_38 : Rule := ⟨.encourage, "", none, "国有博物馆、文物鉴定评估机构等单位为公民、组织提供公益性文物咨询服务"⟩
theorem rule_b8ccdbd0218a_38 (e : Evidence) (c : Claim) :
    review check_b8ccdbd0218a_38 e c = .matchesText ↔ applies check_b8ccdbd0218a_38 e c :=
  matches_iff check_b8ccdbd0218a_38 e c
example : tests check_b8ccdbd0218a_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第四十二条（节选）　鼓励公民、组织将合法取得的文物捐赠、转让给国有文物收藏单位。
鼓励事项
-/
def check_b8ccdbd0218a_42 : Rule := ⟨.encourage, "", none, "公民、组织将合法取得的文物捐赠、转让给国有文物收藏单位"⟩
theorem rule_b8ccdbd0218a_42 (e : Evidence) (c : Claim) :
    review check_b8ccdbd0218a_42 e c = .matchesText ↔ applies check_b8ccdbd0218a_42 e c :=
  matches_iff check_b8ccdbd0218a_42 e c
example : tests check_b8ccdbd0218a_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四十二条（节选）　鼓励和支持旅游志愿者开展旅游咨询、翻译接待、文明旅游引导、景区游览讲解和旅游应急救援等服务。
鼓励与支持事项
-/
def check_42fac611b41c_42 : Rule := ⟨.both, "", none, "旅游志愿者开展旅游咨询、翻译接待、文明旅游引导、景区游览讲解和旅游应急救援等服务"⟩
theorem rule_42fac611b41c_42 (e : Evidence) (c : Claim) :
    review check_42fac611b41c_42 e c = .matchesText ↔ applies check_42fac611b41c_42 e c :=
  matches_iff check_42fac611b41c_42 e c
example : tests check_42fac611b41c_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第六条（节选）　鼓励设区的市建立林木种子储备制度。
鼓励事项
-/
def check_a376b6d26471_6 : Rule := ⟨.encourage, "", none, "设区的市建立林木种子储备制度"⟩
theorem rule_a376b6d26471_6 (e : Evidence) (c : Claim) :
    review check_a376b6d26471_6 e c = .matchesText ↔ applies check_a376b6d26471_6 e c :=
  matches_iff check_a376b6d26471_6 e c
example : tests check_a376b6d26471_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十七条（节选）　鼓励取得良好实施效益的团体标准、企业标准转化为地方标准；
鼓励事项
-/
def check_53ed42c2849c_17 : Rule := ⟨.encourage, "", none, "取得良好实施效益的团体标准、企业标准转化为地方标准"⟩
theorem rule_53ed42c2849c_17 (e : Evidence) (c : Claim) :
    review check_53ed42c2849c_17 e c = .matchesText ↔ applies check_53ed42c2849c_17 e c :=
  matches_iff check_53ed42c2849c_17 e c
example : tests check_53ed42c2849c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十八条（节选）　鼓励和支持本省地方标准、团体标准、企业标准通过认证等方式获得国际认可。
鼓励与支持事项
-/
def check_53ed42c2849c_28 : Rule := ⟨.both, "", none, "本省地方标准、团体标准、企业标准通过认证等方式获得国际认可"⟩
theorem rule_53ed42c2849c_28 (e : Evidence) (c : Claim) :
    review check_53ed42c2849c_28 e c = .matchesText ↔ applies check_53ed42c2849c_28 e c :=
  matches_iff check_53ed42c2849c_28 e c
example : tests check_53ed42c2849c_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十六条（节选）　鼓励企业、社会团体以及教育、科研机构等参与和提供标准技术咨询、专业服务。
鼓励事项
-/
def check_53ed42c2849c_36 : Rule := ⟨.encourage, "", none, "企业、社会团体以及教育、科研机构等参与和提供标准技术咨询、专业服务"⟩
theorem rule_53ed42c2849c_36 (e : Evidence) (c : Claim) :
    review check_53ed42c2849c_36 e c = .matchesText ↔ applies check_53ed42c2849c_36 e c :=
  matches_iff check_53ed42c2849c_36 e c
example : tests check_53ed42c2849c_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十八条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织开展数字档案室建设。
鼓励与支持事项
-/
def check_41982529919a_28 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位和其他组织开展数字档案室建设"⟩
theorem rule_41982529919a_28 (e : Evidence) (c : Claim) :
    review check_41982529919a_28 e c = .matchesText ↔ applies check_41982529919a_28 e c :=
  matches_iff check_41982529919a_28 e c
example : tests check_41982529919a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十九条（节选）　鼓励企业、事业单位、社会团体和个人参与建设、经营森林公园景区（点）旅游开发项目。
鼓励事项
-/
def check_11f5a6be7026_29 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人参与建设、经营森林公园景区（点）旅游开发项目"⟩
theorem rule_11f5a6be7026_29 (e : Evidence) (c : Claim) :
    review check_11f5a6be7026_29 e c = .matchesText ↔ applies check_11f5a6be7026_29 e c :=
  matches_iff check_11f5a6be7026_29 e c
example : tests check_11f5a6be7026_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二条（节选）　鼓励残疾人自尊、自信、自强、自立。
鼓励事项
-/
def check_1f7b732711b3_2 : Rule := ⟨.encourage, "", none, "残疾人自尊、自信、自强、自立"⟩
theorem rule_1f7b732711b3_2 (e : Evidence) (c : Claim) :
    review check_1f7b732711b3_2 e c = .matchesText ↔ applies check_1f7b732711b3_2 e c :=
  matches_iff check_1f7b732711b3_2 e c
example : tests check_1f7b732711b3_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第十一条（节选）　鼓励社会组织和个人为残疾人提供捐助和服务。
鼓励事项
-/
def check_1f7b732711b3_11 : Rule := ⟨.encourage, "", none, "社会组织和个人为残疾人提供捐助和服务"⟩
theorem rule_1f7b732711b3_11 (e : Evidence) (c : Claim) :
    review check_1f7b732711b3_11 e c = .matchesText ↔ applies check_1f7b732711b3_11 e c :=
  matches_iff check_1f7b732711b3_11 e c
example : tests check_1f7b732711b3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第十五条（节选）　鼓励单位和个人安装和使用太阳能热水系统、太阳能供热采暖和制冷系统、太阳能光伏发电系统等太阳能利用系统。
鼓励事项
-/
def check_8722c52b9c5c_15 : Rule := ⟨.encourage, "", none, "单位和个人安装和使用太阳能热水系统、太阳能供热采暖和制冷系统、太阳能光伏发电系统等太阳能利用系统"⟩
theorem rule_8722c52b9c5c_15 (e : Evidence) (c : Claim) :
    review check_8722c52b9c5c_15 e c = .matchesText ↔ applies check_8722c52b9c5c_15 e c :=
  matches_iff check_8722c52b9c5c_15 e c
example : tests check_8722c52b9c5c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三十条（节选）　鼓励畜禽粪污处理后还田以及种养结合消纳粪污。
鼓励事项
-/
def check_13905b1b4cad_30 : Rule := ⟨.encourage, "", none, "畜禽粪污处理后还田以及种养结合消纳粪污"⟩
theorem rule_13905b1b4cad_30 (e : Evidence) (c : Claim) :
    review check_13905b1b4cad_30 e c = .matchesText ↔ applies check_13905b1b4cad_30 e c :=
  matches_iff check_13905b1b4cad_30 e c
example : tests check_13905b1b4cad_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第四十一条（节选）　鼓励和支持单位与个人实施地下水污染防治。
鼓励与支持事项
-/
def check_13905b1b4cad_41 : Rule := ⟨.both, "", none, "单位与个人实施地下水污染防治"⟩
theorem rule_13905b1b4cad_41 (e : Evidence) (c : Claim) :
    review check_13905b1b4cad_41 e c = .matchesText ↔ applies check_13905b1b4cad_41 e c :=
  matches_iff check_13905b1b4cad_41 e c
example : tests check_13905b1b4cad_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第十三条（节选）　鼓励对空中水、小泉、小水和浅层地下微咸水资源的开发利用。
鼓励事项
-/
def check_1afa8a0a96d5_13 : Rule := ⟨.encourage, "", none, "对空中水、小泉、小水和浅层地下微咸水资源的开发利用"⟩
theorem rule_1afa8a0a96d5_13 (e : Evidence) (c : Claim) :
    review check_1afa8a0a96d5_13 e c = .matchesText ↔ applies check_1afa8a0a96d5_13 e c :=
  matches_iff check_1afa8a0a96d5_13 e c
example : tests check_1afa8a0a96d5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十七条（节选）　鼓励社会组织和个人以捐助、捐资等形式参与永久性生态公益林的保护。
鼓励事项
-/
def check_52ff6c746df4_27 : Rule := ⟨.encourage, "", none, "社会组织和个人以捐助、捐资等形式参与永久性生态公益林的保护"⟩
theorem rule_52ff6c746df4_27 (e : Evidence) (c : Claim) :
    review check_52ff6c746df4_27 e c = .matchesText ↔ applies check_52ff6c746df4_27 e c :=
  matches_iff check_52ff6c746df4_27 e c
example : tests check_52ff6c746df4_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第二十四条（节选）　鼓励实体店经营者提供线下购物无理由退货和异地异店退货服务。
鼓励事项
-/
def check_1e40c6ff9d63_24 : Rule := ⟨.encourage, "", none, "实体店经营者提供线下购物无理由退货和异地异店退货服务"⟩
theorem rule_1e40c6ff9d63_24 (e : Evidence) (c : Claim) :
    review check_1e40c6ff9d63_24 e c = .matchesText ↔ applies check_1e40c6ff9d63_24 e c :=
  matches_iff check_1e40c6ff9d63_24 e c
example : tests check_1e40c6ff9d63_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第四十条（节选）　鼓励经营者、商品交易市场的经营管理者制定先行赔付保障措施、在线纠纷解决等消费争议处理机制。
鼓励事项
-/
def check_1e40c6ff9d63_40 : Rule := ⟨.encourage, "", none, "经营者、商品交易市场的经营管理者制定先行赔付保障措施、在线纠纷解决等消费争议处理机制"⟩
theorem rule_1e40c6ff9d63_40 (e : Evidence) (c : Claim) :
    review check_1e40c6ff9d63_40 e c = .matchesText ↔ applies check_1e40c6ff9d63_40 e c :=
  matches_iff check_1e40c6ff9d63_40 e c
example : tests check_1e40c6ff9d63_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第八条（节选）　鼓励、支持公民、法人和其他组织参与湿地保护、修复。
鼓励与支持事项
-/
def check_fc7b5e9e58a3_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与湿地保护、修复"⟩
theorem rule_fc7b5e9e58a3_8 (e : Evidence) (c : Claim) :
    review check_fc7b5e9e58a3_8 e c = .matchesText ↔ applies check_fc7b5e9e58a3_8 e c :=
  matches_iff check_fc7b5e9e58a3_8 e c
example : tests check_fc7b5e9e58a3_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十八条（节选）　支持煤化工企业利用煤炭生产高端炭材料、煤制油、碳基合成新材料和终端产品。
支持事项
-/
def check_0606e41092f9_18 : Rule := ⟨.support, "", none, "煤化工企业利用煤炭生产高端炭材料、煤制油、碳基合成新材料和终端产品"⟩
theorem rule_0606e41092f9_18 (e : Evidence) (c : Claim) :
    review check_0606e41092f9_18 e c = .matchesText ↔ applies check_0606e41092f9_18 e c :=
  matches_iff check_0606e41092f9_18 e c
example : tests check_0606e41092f9_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十二条（节选）　鼓励企业、科研机构、高等院校在煤与共伴生资源共采、煤炭高效燃烧发电、煤炭洁净高效转化等领域开展技术研究和推广。
鼓励事项
-/
def check_0606e41092f9_22 : Rule := ⟨.encourage, "", none, "企业、科研机构、高等院校在煤与共伴生资源共采、煤炭高效燃烧发电、煤炭洁净高效转化等领域开展技术研究和推广"⟩
theorem rule_0606e41092f9_22 (e : Evidence) (c : Claim) :
    review check_0606e41092f9_22 e c = .matchesText ↔ applies check_0606e41092f9_22 e c :=
  matches_iff check_0606e41092f9_22 e c
example : tests check_0606e41092f9_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十三条（节选）　鼓励燃煤发电、焦化、煤化工、钢铁冶炼等企业开展二氧化碳规模化捕集、封存、利用的技术研发、全流程示范和产业化应用。
鼓励事项
-/
def check_0606e41092f9_23 : Rule := ⟨.encourage, "", none, "燃煤发电、焦化、煤化工、钢铁冶炼等企业开展二氧化碳规模化捕集、封存、利用的技术研发、全流程示范和产业化应用"⟩
theorem rule_0606e41092f9_23 (e : Evidence) (c : Claim) :
    review check_0606e41092f9_23 e c = .matchesText ↔ applies check_0606e41092f9_23 e c :=
  matches_iff check_0606e41092f9_23 e c
example : tests check_0606e41092f9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十四条（节选）　支持企业、科研机构、高等院校研究和开发煤电与新能源的耦合利用技术和装备。
支持事项
-/
def check_0606e41092f9_24 : Rule := ⟨.support, "", none, "企业、科研机构、高等院校研究和开发煤电与新能源的耦合利用技术和装备"⟩
theorem rule_0606e41092f9_24 (e : Evidence) (c : Claim) :
    review check_0606e41092f9_24 e c = .matchesText ↔ applies check_0606e41092f9_24 e c :=
  matches_iff check_0606e41092f9_24 e c
example : tests check_0606e41092f9_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十七条（节选）　鼓励燃气经营企业和燃气用户投保相关责任保险。
鼓励事项
-/
def check_4af4c06e380b_47 : Rule := ⟨.encourage, "", none, "燃气经营企业和燃气用户投保相关责任保险"⟩
theorem rule_4af4c06e380b_47 (e : Evidence) (c : Claim) :
    review check_4af4c06e380b_47 e c = .matchesText ↔ applies check_4af4c06e380b_47 e c :=
  matches_iff check_4af4c06e380b_47 e c
example : tests check_4af4c06e380b_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第十二条（节选）　鼓励电动自行车所有人购买电动自行车第三者责任保险、驾乘人员人身意外伤害保险、财产损失保险等险种。
鼓励事项
-/
def check_dadaa28b07cc_12 : Rule := ⟨.encourage, "", none, "电动自行车所有人购买电动自行车第三者责任保险、驾乘人员人身意外伤害保险、财产损失保险等险种"⟩
theorem rule_dadaa28b07cc_12 (e : Evidence) (c : Claim) :
    review check_dadaa28b07cc_12 e c = .matchesText ↔ applies check_dadaa28b07cc_12 e c :=
  matches_iff check_dadaa28b07cc_12 e c
example : tests check_dadaa28b07cc_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第十三条（节选）　鼓励电动自行车生产者、销售者采取折价回购、旧车置换等方式回收废旧电动自行车和不符合国家标准的电动自行车。
鼓励事项
-/
def check_dadaa28b07cc_13 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取折价回购、旧车置换等方式回收废旧电动自行车和不符合国家标准的电动自行车"⟩
theorem rule_dadaa28b07cc_13 (e : Evidence) (c : Claim) :
    review check_dadaa28b07cc_13 e c = .matchesText ↔ applies check_dadaa28b07cc_13 e c :=
  matches_iff check_dadaa28b07cc_13 e c
example : tests check_dadaa28b07cc_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十八条（节选）　鼓励和支持行业协会、知识产权服务机构开展知识产权托管业务。
鼓励与支持事项
-/
def check_89a4654f3225_38 : Rule := ⟨.both, "", none, "行业协会、知识产权服务机构开展知识产权托管业务"⟩
theorem rule_89a4654f3225_38 (e : Evidence) (c : Claim) :
    review check_89a4654f3225_38 e c = .matchesText ↔ applies check_89a4654f3225_38 e c :=
  matches_iff check_89a4654f3225_38 e c
example : tests check_89a4654f3225_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十九条（节选）　鼓励银行、证券、保险、信托、担保等机构开展知识产权金融服务创新活动。
鼓励事项
-/
def check_89a4654f3225_39 : Rule := ⟨.encourage, "", none, "银行、证券、保险、信托、担保等机构开展知识产权金融服务创新活动"⟩
theorem rule_89a4654f3225_39 (e : Evidence) (c : Claim) :
    review check_89a4654f3225_39 e c = .matchesText ↔ applies check_89a4654f3225_39 e c :=
  matches_iff check_89a4654f3225_39 e c
example : tests check_89a4654f3225_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十二条（节选）　鼓励社会力量参与信用管理、服务和监督等活动。
鼓励事项
-/
def check_6a9c7b1d79ed_12 : Rule := ⟨.encourage, "", none, "社会力量参与信用管理、服务和监督等活动"⟩
theorem rule_6a9c7b1d79ed_12 (e : Evidence) (c : Claim) :
    review check_6a9c7b1d79ed_12 e c = .matchesText ↔ applies check_6a9c7b1d79ed_12 e c :=
  matches_iff check_6a9c7b1d79ed_12 e c
example : tests check_6a9c7b1d79ed_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十七条（节选）　鼓励有关部门和单位在行政管理和公共服务中使用信用服务机构的信用产品和服务。
鼓励事项
-/
def check_6a9c7b1d79ed_37 : Rule := ⟨.encourage, "", none, "有关部门和单位在行政管理和公共服务中使用信用服务机构的信用产品和服务"⟩
theorem rule_6a9c7b1d79ed_37 (e : Evidence) (c : Claim) :
    review check_6a9c7b1d79ed_37 e c = .matchesText ↔ applies check_6a9c7b1d79ed_37 e c :=
  matches_iff check_6a9c7b1d79ed_37 e c
example : tests check_6a9c7b1d79ed_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第七条（节选）　鼓励志愿服务组织、社会工作者、志愿者参与社区居家养老服务。
鼓励事项
-/
def check_c63211af4537_7 : Rule := ⟨.encourage, "", none, "志愿服务组织、社会工作者、志愿者参与社区居家养老服务"⟩
theorem rule_c63211af4537_7 (e : Evidence) (c : Claim) :
    review check_c63211af4537_7 e c = .matchesText ↔ applies check_c63211af4537_7 e c :=
  matches_iff check_c63211af4537_7 e c
example : tests check_c63211af4537_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第十一条（节选）　鼓励设区的市、县（市、区）人民政府探索建立环卫保洁人员、交通协管人员、保安人员、志愿者参与公共场所随地吐痰监督管理的工作机制。
鼓励事项
-/
def check_9e62fb888857_11 : Rule := ⟨.encourage, "", none, "设区的市、县（市、区）人民政府探索建立环卫保洁人员、交通协管人员、保安人员、志愿者参与公共场所随地吐痰监督管理的工作机制"⟩
theorem rule_9e62fb888857_11 (e : Evidence) (c : Claim) :
    review check_9e62fb888857_11 e c = .matchesText ↔ applies check_9e62fb888857_11 e c :=
  matches_iff check_9e62fb888857_11 e c
example : tests check_9e62fb888857_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第八条（节选）　鼓励社会力量在本省设立科学技术奖项。
鼓励事项
-/
def check_ffcac9ec235b_8 : Rule := ⟨.encourage, "", none, "社会力量在本省设立科学技术奖项"⟩
theorem rule_ffcac9ec235b_8 (e : Evidence) (c : Claim) :
    review check_ffcac9ec235b_8 e c = .matchesText ↔ applies check_ffcac9ec235b_8 e c :=
  matches_iff check_ffcac9ec235b_8 e c
example : tests check_ffcac9ec235b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第十二条（节选）　鼓励社会力量通过多种方式投入省级自然科学基金。
鼓励事项
-/
def check_ffcac9ec235b_12 : Rule := ⟨.encourage, "", none, "社会力量通过多种方式投入省级自然科学基金"⟩
theorem rule_ffcac9ec235b_12 (e : Evidence) (c : Claim) :
    review check_ffcac9ec235b_12 e c = .matchesText ↔ applies check_ffcac9ec235b_12 e c :=
  matches_iff check_ffcac9ec235b_12 e c
example : tests check_ffcac9ec235b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第十八条（节选）　支持科学技术研究开发机构、高等学校开展科技成果使用权、处置权和收益权改革。
支持事项
-/
def check_ffcac9ec235b_18 : Rule := ⟨.support, "", none, "科学技术研究开发机构、高等学校开展科技成果使用权、处置权和收益权改革"⟩
theorem rule_ffcac9ec235b_18 (e : Evidence) (c : Claim) :
    review check_ffcac9ec235b_18 e c = .matchesText ↔ applies check_ffcac9ec235b_18 e c :=
  matches_iff check_ffcac9ec235b_18 e c
example : tests check_ffcac9ec235b_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第八条（节选）　鼓励和支持乡镇（街道）、村（社区）、学校、医疗机构、企业事业单位以及其他组织建立红十字会基层组织。
鼓励与支持事项
-/
def check_ff18f64d3188_8 : Rule := ⟨.both, "", none, "乡镇（街道）、村（社区）、学校、医疗机构、企业事业单位以及其他组织建立红十字会基层组织"⟩
theorem rule_ff18f64d3188_8 (e : Evidence) (c : Claim) :
    review check_ff18f64d3188_8 e c = .matchesText ↔ applies check_ff18f64d3188_8 e c :=
  matches_iff check_ff18f64d3188_8 e c
example : tests check_ff18f64d3188_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三十四条（节选）　鼓励和支持具备应急救援能力的组织和具有应急救护技能的个人参与紧急救援、应急救护服务。
鼓励与支持事项
-/
def check_ff18f64d3188_34 : Rule := ⟨.both, "", none, "具备应急救援能力的组织和具有应急救护技能的个人参与紧急救援、应急救护服务"⟩
theorem rule_ff18f64d3188_34 (e : Evidence) (c : Claim) :
    review check_ff18f64d3188_34 e c = .matchesText ↔ applies check_ff18f64d3188_34 e c :=
  matches_iff check_ff18f64d3188_34 e c
example : tests check_ff18f64d3188_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第二十条（节选）　支持多种类型的新型服务主体开展代耕代种、联耕联种、土地托管等专业化、规模化服务。
支持事项
-/
def check_9ec36233b1da_20 : Rule := ⟨.support, "", none, "多种类型的新型服务主体开展代耕代种、联耕联种、土地托管等专业化、规模化服务"⟩
theorem rule_9ec36233b1da_20 (e : Evidence) (c : Claim) :
    review check_9ec36233b1da_20 e c = .matchesText ↔ applies check_9ec36233b1da_20 e c :=
  matches_iff check_9ec36233b1da_20 e c
example : tests check_9ec36233b1da_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第三十二条（节选）　支持专业技术人员到经济林企业挂职或者参与项目合作。
支持事项
-/
def check_9ec36233b1da_32 : Rule := ⟨.support, "", none, "专业技术人员到经济林企业挂职或者参与项目合作"⟩
theorem rule_9ec36233b1da_32 (e : Evidence) (c : Claim) :
    review check_9ec36233b1da_32 e c = .matchesText ↔ applies check_9ec36233b1da_32 e c :=
  matches_iff check_9ec36233b1da_32 e c
example : tests check_9ec36233b1da_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第七条（节选）　鼓励和支持县级人民政府向乡（镇）人民政府、街道办事处派出统计员。
鼓励与支持事项
-/
def check_53e5fc70fc1e_7 : Rule := ⟨.both, "", none, "县级人民政府向乡（镇）人民政府、街道办事处派出统计员"⟩
theorem rule_53e5fc70fc1e_7 (e : Evidence) (c : Claim) :
    review check_53e5fc70fc1e_7 e c = .matchesText ↔ applies check_53e5fc70fc1e_7 e c :=
  matches_iff check_53e5fc70fc1e_7 e c
example : tests check_53e5fc70fc1e_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第七条（节选）　鼓励绿色建筑按照超低能耗、近零能耗、零能耗、低碳、零碳等要求进行建设。
鼓励事项
-/
def check_604cbc00275b_7 : Rule := ⟨.encourage, "", none, "绿色建筑按照超低能耗、近零能耗、零能耗、低碳、零碳等要求进行建设"⟩
theorem rule_604cbc00275b_7 (e : Evidence) (c : Claim) :
    review check_604cbc00275b_7 e c = .matchesText ↔ applies check_604cbc00275b_7 e c :=
  matches_iff check_604cbc00275b_7 e c
example : tests check_604cbc00275b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第二十五条（节选）　鼓励使用循环用水技术、工艺、设备和产品。
鼓励事项
-/
def check_5aade6f0fe33_25 : Rule := ⟨.encourage, "", none, "使用循环用水技术、工艺、设备和产品"⟩
theorem rule_5aade6f0fe33_25 (e : Evidence) (c : Claim) :
    review check_5aade6f0fe33_25 e c = .matchesText ↔ applies check_5aade6f0fe33_25 e c :=
  matches_iff check_5aade6f0fe33_25 e c
example : tests check_5aade6f0fe33_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十二条（节选）　鼓励企业开展节能产品认证。
鼓励事项
-/
def check_97994a3462b1_32 : Rule := ⟨.encourage, "", none, "企业开展节能产品认证"⟩
theorem rule_97994a3462b1_32 (e : Evidence) (c : Claim) :
    review check_97994a3462b1_32 e c = .matchesText ↔ applies check_97994a3462b1_32 e c :=
  matches_iff check_97994a3462b1_32 e c
example : tests check_97994a3462b1_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十三条（节选）　鼓励多渠道开展国际、国内节能信息、技术交流与合作。
鼓励事项
-/
def check_97994a3462b1_33 : Rule := ⟨.encourage, "", none, "多渠道开展国际、国内节能信息、技术交流与合作"⟩
theorem rule_97994a3462b1_33 (e : Evidence) (c : Claim) :
    review check_97994a3462b1_33 e c = .matchesText ↔ applies check_97994a3462b1_33 e c :=
  matches_iff check_97994a3462b1_33 e c
example : tests check_97994a3462b1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十六条（节选）　鼓励民间资本依法投入节能行业。
鼓励事项
-/
def check_97994a3462b1_36 : Rule := ⟨.encourage, "", none, "民间资本依法投入节能行业"⟩
theorem rule_97994a3462b1_36 (e : Evidence) (c : Claim) :
    review check_97994a3462b1_36 e c = .matchesText ↔ applies check_97994a3462b1_36 e c :=
  matches_iff check_97994a3462b1_36 e c
example : tests check_97994a3462b1_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十四条（节选）　鼓励见义勇为人员所在单位、居民委员会、村民委员会对见义勇为人员给予奖励。
鼓励事项
-/
def check_bc1593e02c5e_24 : Rule := ⟨.encourage, "", none, "见义勇为人员所在单位、居民委员会、村民委员会对见义勇为人员给予奖励"⟩
theorem rule_bc1593e02c5e_24 (e : Evidence) (c : Claim) :
    review check_bc1593e02c5e_24 e c = .matchesText ↔ applies check_bc1593e02c5e_24 e c :=
  matches_iff check_bc1593e02c5e_24 e c
example : tests check_bc1593e02c5e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第九条（节选）　鼓励民间资本按照国家有关规定参与通信设施的建设与保护。
鼓励事项
-/
def check_c877cf91a0ca_9 : Rule := ⟨.encourage, "", none, "民间资本按照国家有关规定参与通信设施的建设与保护"⟩
theorem rule_c877cf91a0ca_9 (e : Evidence) (c : Claim) :
    review check_c877cf91a0ca_9 e c = .matchesText ↔ applies check_c877cf91a0ca_9 e c :=
  matches_iff check_c877cf91a0ca_9 e c
example : tests check_c877cf91a0ca_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第七条（节选）　鼓励采用集装箱、封闭厢式车运输等方式从事道路货物运输。
鼓励事项
-/
def check_299b4f41a4cb_7 : Rule := ⟨.encourage, "", none, "采用集装箱、封闭厢式车运输等方式从事道路货物运输"⟩
theorem rule_299b4f41a4cb_7 (e : Evidence) (c : Claim) :
    review check_299b4f41a4cb_7 e c = .matchesText ↔ applies check_299b4f41a4cb_7 e c :=
  matches_iff check_299b4f41a4cb_7 e c
example : tests check_299b4f41a4cb_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第二十七条（节选）　鼓励高等院校、科研机构开展非物质文化遗产研究工作。
鼓励事项
-/
def check_44f8e6b58630_27 : Rule := ⟨.encourage, "", none, "高等院校、科研机构开展非物质文化遗产研究工作"⟩
theorem rule_44f8e6b58630_27 (e : Evidence) (c : Claim) :
    review check_44f8e6b58630_27 e c = .matchesText ↔ applies check_44f8e6b58630_27 e c :=
  matches_iff check_44f8e6b58630_27 e c
example : tests check_44f8e6b58630_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十一条（节选）　鼓励餐饮服务经营者免费提供分餐服务和符合卫生环保标准的打包餐盒。
鼓励事项
-/
def check_d1ab33cc2c2b_11 : Rule := ⟨.encourage, "", none, "餐饮服务经营者免费提供分餐服务和符合卫生环保标准的打包餐盒"⟩
theorem rule_d1ab33cc2c2b_11 (e : Evidence) (c : Claim) :
    review check_d1ab33cc2c2b_11 e c = .matchesText ↔ applies check_d1ab33cc2c2b_11 e c :=
  matches_iff check_d1ab33cc2c2b_11 e c
example : tests check_d1ab33cc2c2b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十六条（节选）　鼓励运用新技术、新工艺、新装备推进预防和制止餐饮浪费工作。
鼓励事项
-/
def check_d1ab33cc2c2b_16 : Rule := ⟨.encourage, "", none, "运用新技术、新工艺、新装备推进预防和制止餐饮浪费工作"⟩
theorem rule_d1ab33cc2c2b_16 (e : Evidence) (c : Claim) :
    review check_d1ab33cc2c2b_16 e c = .matchesText ↔ applies check_d1ab33cc2c2b_16 e c :=
  matches_iff check_d1ab33cc2c2b_16 e c
example : tests check_d1ab33cc2c2b_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十九条（节选）　鼓励、支持志愿组织、志愿者开展预防和制止餐饮浪费的宣传教育。
鼓励与支持事项
-/
def check_d1ab33cc2c2b_19 : Rule := ⟨.both, "", none, "志愿组织、志愿者开展预防和制止餐饮浪费的宣传教育"⟩
theorem rule_d1ab33cc2c2b_19 (e : Evidence) (c : Claim) :
    review check_d1ab33cc2c2b_19 e c = .matchesText ↔ applies check_d1ab33cc2c2b_19 e c :=
  matches_iff check_d1ab33cc2c2b_19 e c
example : tests check_d1ab33cc2c2b_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十五条（节选）　鼓励各类投资者、经营者按照风景名胜区规划从事宾馆、餐饮等服务项目的建设、经营和作业。
鼓励事项
-/
def check_3b799e172a21_35 : Rule := ⟨.encourage, "", none, "各类投资者、经营者按照风景名胜区规划从事宾馆、餐饮等服务项目的建设、经营和作业"⟩
theorem rule_3b799e172a21_35 (e : Evidence) (c : Claim) :
    review check_3b799e172a21_35 e c = .matchesText ↔ applies check_3b799e172a21_35 e c :=
  matches_iff check_3b799e172a21_35 e c
example : tests check_3b799e172a21_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
