import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第四十五条（节选）　鼓励行业协会、商会等提供专利政策研究、宣传培训、人才培养、对外交流、协同创新运营和监测预警等服务。
鼓励事项
-/
def check_732d5ae21aba_45 : Rule := ⟨.encourage, "", none, "行业协会、商会等提供专利政策研究、宣传培训、人才培养、对外交流、协同创新运营和监测预警等服务"⟩
theorem rule_732d5ae21aba_45 (e : Evidence) (c : Claim) :
    review check_732d5ae21aba_45 e c = .matchesText ↔ applies check_732d5ae21aba_45 e c :=
  matches_iff check_732d5ae21aba_45 e c
example : tests check_732d5ae21aba_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十条（节选）　鼓励国内外组织和个人通过捐资、投资、技术合作等方式扶持中医药事业发展。
鼓励事项
-/
def check_ee63266b09b3_20 : Rule := ⟨.encourage, "", none, "国内外组织和个人通过捐资、投资、技术合作等方式扶持中医药事业发展"⟩
theorem rule_ee63266b09b3_20 (e : Evidence) (c : Claim) :
    review check_ee63266b09b3_20 e c = .matchesText ↔ applies check_ee63266b09b3_20 e c :=
  matches_iff check_ee63266b09b3_20 e c
example : tests check_ee63266b09b3_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十一条（节选）　鼓励旗县级以上公立中医医疗机构聘用离退休的中医药知名专家。
鼓励事项
-/
def check_ee63266b09b3_31 : Rule := ⟨.encourage, "", none, "旗县级以上公立中医医疗机构聘用离退休的中医药知名专家"⟩
theorem rule_ee63266b09b3_31 (e : Evidence) (c : Claim) :
    review check_ee63266b09b3_31 e c = .matchesText ↔ applies check_ee63266b09b3_31 e c :=
  matches_iff check_ee63266b09b3_31 e c
example : tests check_ee63266b09b3_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二十条（节选）　鼓励有条件的地方对中小企业上市挂牌、发行债券等产生的相关费用给予补助。
鼓励事项
-/
def check_f5d37619ae8b_20 : Rule := ⟨.encourage, "", some "有条件的", "地方对中小企业上市挂牌、发行债券等产生的相关费用给予补助"⟩
theorem rule_f5d37619ae8b_20 (e : Evidence) (c : Claim) :
    review check_f5d37619ae8b_20 e c = .matchesText ↔ applies check_f5d37619ae8b_20 e c :=
  matches_iff check_f5d37619ae8b_20 e c
example : tests check_f5d37619ae8b_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二十五条（节选）　支持中小企业高标准厂房按幢、层等固定界限为基本单元分割登记和转让。
支持事项
-/
def check_f5d37619ae8b_25 : Rule := ⟨.support, "", none, "中小企业高标准厂房按幢、层等固定界限为基本单元分割登记和转让"⟩
theorem rule_f5d37619ae8b_25 (e : Evidence) (c : Claim) :
    review check_f5d37619ae8b_25 e c = .matchesText ↔ applies check_f5d37619ae8b_25 e c :=
  matches_iff check_f5d37619ae8b_25 e c
example : tests check_f5d37619ae8b_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二十八条（节选）　鼓励中小企业及有关行业组织参与国际标准、国家标准、行业标准和地方标准的制定。
鼓励事项
-/
def check_f5d37619ae8b_28 : Rule := ⟨.encourage, "", none, "中小企业及有关行业组织参与国际标准、国家标准、行业标准和地方标准的制定"⟩
theorem rule_f5d37619ae8b_28 (e : Evidence) (c : Claim) :
    review check_f5d37619ae8b_28 e c = .matchesText ↔ applies check_f5d37619ae8b_28 e c :=
  matches_iff check_f5d37619ae8b_28 e c
example : tests check_f5d37619ae8b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第三十二条（节选）　鼓励企业、科研机构、高等院校和科技人员领办、创办各类科技企业孵化器、众创空间等创新载体以及科技型中小企业。
鼓励事项
-/
def check_f5d37619ae8b_32 : Rule := ⟨.encourage, "", none, "企业、科研机构、高等院校和科技人员领办、创办各类科技企业孵化器、众创空间等创新载体以及科技型中小企业"⟩
theorem rule_f5d37619ae8b_32 (e : Evidence) (c : Claim) :
    review check_f5d37619ae8b_32 e c = .matchesText ↔ applies check_f5d37619ae8b_32 e c :=
  matches_iff check_f5d37619ae8b_32 e c
example : tests check_f5d37619ae8b_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十三条（节选）　鼓励采用集装箱运输。
鼓励事项
-/
def check_53686dbd0bf8_13 : Rule := ⟨.encourage, "", none, "采用集装箱运输"⟩
theorem rule_53686dbd0bf8_13 (e : Evidence) (c : Claim) :
    review check_53686dbd0bf8_13 e c = .matchesText ↔ applies check_53686dbd0bf8_13 e c :=
  matches_iff check_53686dbd0bf8_13 e c
example : tests check_53686dbd0bf8_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十三条（节选）　鼓励利用工业固体废物生产水泥。
鼓励事项
-/
def check_53686dbd0bf8_23 : Rule := ⟨.encourage, "", none, "利用工业固体废物生产水泥"⟩
theorem rule_53686dbd0bf8_23 (e : Evidence) (c : Claim) :
    review check_53686dbd0bf8_23 e c = .matchesText ↔ applies check_53686dbd0bf8_23 e c :=
  matches_iff check_53686dbd0bf8_23 e c
example : tests check_53686dbd0bf8_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十五条（节选）　鼓励实施烧结机头烟气循环。
鼓励事项
-/
def check_53686dbd0bf8_25 : Rule := ⟨.encourage, "", none, "实施烧结机头烟气循环"⟩
theorem rule_53686dbd0bf8_25 (e : Evidence) (c : Claim) :
    review check_53686dbd0bf8_25 e c = .matchesText ↔ applies check_53686dbd0bf8_25 e c :=
  matches_iff check_53686dbd0bf8_25 e c
example : tests check_53686dbd0bf8_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三十六条（节选）　鼓励和支持用人单位采取技术指导、兼职服务、项目合作、咨询论证等方式柔性引进高层次人才。
鼓励与支持事项
-/
def check_1ae0a7d47f2d_36 : Rule := ⟨.both, "", none, "用人单位采取技术指导、兼职服务、项目合作、咨询论证等方式柔性引进高层次人才"⟩
theorem rule_1ae0a7d47f2d_36 (e : Evidence) (c : Claim) :
    review check_1ae0a7d47f2d_36 e c = .matchesText ↔ applies check_1ae0a7d47f2d_36 e c :=
  matches_iff check_1ae0a7d47f2d_36 e c
example : tests check_1ae0a7d47f2d_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三十八条（节选）　自治区鼓励和支持人才向艰苦边远地区、边境地区以及基层一线流动。
鼓励与支持事项
-/
def check_1ae0a7d47f2d_38 : Rule := ⟨.both, "自治区", none, "人才向艰苦边远地区、边境地区以及基层一线流动"⟩
theorem rule_1ae0a7d47f2d_38 (e : Evidence) (c : Claim) :
    review check_1ae0a7d47f2d_38 e c = .matchesText ↔ applies check_1ae0a7d47f2d_38 e c :=
  matches_iff check_1ae0a7d47f2d_38 e c
example : tests check_1ae0a7d47f2d_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第七条（节选）　自治区鼓励、支持优秀民族、民间、民俗传统体育项目的产业开发和经营发展。
鼓励与支持事项
-/
def check_89fee36667d9_7 : Rule := ⟨.both, "自治区", none, "优秀民族、民间、民俗传统体育项目的产业开发和经营发展"⟩
theorem rule_89fee36667d9_7 (e : Evidence) (c : Claim) :
    review check_89fee36667d9_7 e c = .matchesText ↔ applies check_89fee36667d9_7 e c :=
  matches_iff check_89fee36667d9_7 e c
example : tests check_89fee36667d9_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十四条（节选）　鼓励企业吸纳当地各族群众就业。
鼓励事项
-/
def check_097263a8fa0a_34 : Rule := ⟨.encourage, "", none, "企业吸纳当地各族群众就业"⟩
theorem rule_097263a8fa0a_34 (e : Evidence) (c : Claim) :
    review check_097263a8fa0a_34 e c = .matchesText ↔ applies check_097263a8fa0a_34 e c :=
  matches_iff check_097263a8fa0a_34 e c
example : tests check_097263a8fa0a_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十一条（节选）　鼓励嘎查村民委员会、居民委员会将民族团结进步内容纳入村规民约、居民公约。
鼓励事项
-/
def check_097263a8fa0a_51 : Rule := ⟨.encourage, "", none, "嘎查村民委员会、居民委员会将民族团结进步内容纳入村规民约、居民公约"⟩
theorem rule_097263a8fa0a_51 (e : Evidence) (c : Claim) :
    review check_097263a8fa0a_51 e c = .matchesText ↔ applies check_097263a8fa0a_51 e c :=
  matches_iff check_097263a8fa0a_51 e c
example : tests check_097263a8fa0a_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十七条（节选）　鼓励企业以及社会组织的科研人员到研究开发机构、高等院校等事业单位兼职从事教学和科研工作。
鼓励事项
-/
def check_f430d07044b0_17 : Rule := ⟨.encourage, "", none, "企业以及社会组织的科研人员到研究开发机构、高等院校等事业单位兼职从事教学和科研工作"⟩
theorem rule_f430d07044b0_17 (e : Evidence) (c : Claim) :
    review check_f430d07044b0_17 e c = .matchesText ↔ applies check_f430d07044b0_17 e c :=
  matches_iff check_f430d07044b0_17 e c
example : tests check_f430d07044b0_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二十条（节选）　鼓励各类投资主体在自治区设立以促进科技成果转化为主要目的的创业投资机构。
鼓励事项
-/
def check_f430d07044b0_20 : Rule := ⟨.encourage, "", none, "各类投资主体在自治区设立以促进科技成果转化为主要目的的创业投资机构"⟩
theorem rule_f430d07044b0_20 (e : Evidence) (c : Claim) :
    review check_f430d07044b0_20 e c = .matchesText ↔ applies check_f430d07044b0_20 e c :=
  matches_iff check_f430d07044b0_20 e c
example : tests check_f430d07044b0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第三十七条（节选）　支持边境地区创建国家级和自治区级高新技术产业开发区、经济技术开发区、跨境电子商务综合试验区、物流和经济合作区；
支持事项
-/
def check_03e33d7493e5_37 : Rule := ⟨.support, "", none, "边境地区创建国家级和自治区级高新技术产业开发区、经济技术开发区、跨境电子商务综合试验区、物流和经济合作区"⟩
theorem rule_03e33d7493e5_37 (e : Evidence) (c : Claim) :
    review check_03e33d7493e5_37 e c = .matchesText ↔ applies check_03e33d7493e5_37 e c :=
  matches_iff check_03e33d7493e5_37 e c
example : tests check_03e33d7493e5_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十一条（节选）　鼓励当地居民从事与元上都遗址有关的旅游服务业。
鼓励事项
-/
def check_853764cc5acd_31 : Rule := ⟨.encourage, "", none, "当地居民从事与元上都遗址有关的旅游服务业"⟩
theorem rule_853764cc5acd_31 (e : Evidence) (c : Claim) :
    review check_853764cc5acd_31 e c = .matchesText ↔ applies check_853764cc5acd_31 e c :=
  matches_iff check_853764cc5acd_31 e c
example : tests check_853764cc5acd_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十九条（节选）　鼓励和支持公益社会体育指导员参加升级考核和评定。
鼓励与支持事项
-/
def check_1ed447b22618_39 : Rule := ⟨.both, "", none, "公益社会体育指导员参加升级考核和评定"⟩
theorem rule_1ed447b22618_39 (e : Evidence) (c : Claim) :
    review check_1ed447b22618_39 e c = .matchesText ↔ applies check_1ed447b22618_39 e c :=
  matches_iff check_1ed447b22618_39 e c
example : tests check_1ed447b22618_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十二条（节选）　鼓励和支持体育院校和设有体育专业的院校开设社会体育指导相关课程；
鼓励与支持事项
-/
def check_1ed447b22618_42 : Rule := ⟨.both, "", none, "体育院校和设有体育专业的院校开设社会体育指导相关课程"⟩
theorem rule_1ed447b22618_42 (e : Evidence) (c : Claim) :
    review check_1ed447b22618_42 e c = .matchesText ↔ applies check_1ed447b22618_42 e c :=
  matches_iff check_1ed447b22618_42 e c
example : tests check_1ed447b22618_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十八条（节选）　鼓励和支持有条件的组织和个人兴办体育健康咨询、体质监测、锻炼指导和运动康复等经营实体。
鼓励与支持事项
-/
def check_1ed447b22618_48 : Rule := ⟨.both, "", some "有条件的", "组织和个人兴办体育健康咨询、体质监测、锻炼指导和运动康复等经营实体"⟩
theorem rule_1ed447b22618_48 (e : Evidence) (c : Claim) :
    review check_1ed447b22618_48 e c = .matchesText ↔ applies check_1ed447b22618_48 e c :=
  matches_iff check_1ed447b22618_48 e c
example : tests check_1ed447b22618_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十一条（节选）　鼓励机关、社会团体、企业事业组织、其他组织和个人为全民健身事业捐赠资金和设施。
鼓励事项
-/
def check_1ed447b22618_51 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业组织、其他组织和个人为全民健身事业捐赠资金和设施"⟩
theorem rule_1ed447b22618_51 (e : Evidence) (c : Claim) :
    review check_1ed447b22618_51 e c = .matchesText ↔ applies check_1ed447b22618_51 e c :=
  matches_iff check_1ed447b22618_51 e c
example : tests check_1ed447b22618_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十三条（节选）　鼓励市场主体在生产经营、市场交易、企业管理、融资信贷、社会公益等活动中依法应用公共信用信息。
鼓励事项
-/
def check_d3c87271b1e8_23 : Rule := ⟨.encourage, "", none, "市场主体在生产经营、市场交易、企业管理、融资信贷、社会公益等活动中依法应用公共信用信息"⟩
theorem rule_d3c87271b1e8_23 (e : Evidence) (c : Claim) :
    review check_d3c87271b1e8_23 e c = .matchesText ↔ applies check_d3c87271b1e8_23 e c :=
  matches_iff check_d3c87271b1e8_23 e c
example : tests check_d3c87271b1e8_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第四十一条（节选）　鼓励中医（蒙医）、专科医疗机构开设老年病专科。
鼓励事项
-/
def check_91f81fe3da07_41 : Rule := ⟨.encourage, "", none, "中医（蒙医）、专科医疗机构开设老年病专科"⟩
theorem rule_91f81fe3da07_41 (e : Evidence) (c : Claim) :
    review check_91f81fe3da07_41 e c = .matchesText ↔ applies check_91f81fe3da07_41 e c :=
  matches_iff check_91f81fe3da07_41 e c
example : tests check_91f81fe3da07_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十六条（节选）　鼓励和支持有条件的盟、设区的市建设以种业为主导产业的现代农业产业园。
鼓励与支持事项
-/
def check_f5708e579131_36 : Rule := ⟨.both, "", some "有条件的", "盟、设区的市建设以种业为主导产业的现代农业产业园"⟩
theorem rule_f5708e579131_36 (e : Evidence) (c : Claim) :
    review check_f5708e579131_36 e c = .matchesText ↔ applies check_f5708e579131_36 e c :=
  matches_iff check_f5708e579131_36 e c
example : tests check_f5708e579131_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三十八条（节选）　鼓励设置智能限高、限宽设施。
鼓励事项
-/
def check_96b796410faf_38 : Rule := ⟨.encourage, "", none, "设置智能限高、限宽设施"⟩
theorem rule_96b796410faf_38 (e : Evidence) (c : Claim) :
    review check_96b796410faf_38 e c = .matchesText ↔ applies check_96b796410faf_38 e c :=
  matches_iff check_96b796410faf_38 e c
example : tests check_96b796410faf_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十三条（节选）　鼓励保险业参与农村牧区公路事业；
鼓励事项
-/
def check_96b796410faf_53 : Rule := ⟨.encourage, "", none, "保险业参与农村牧区公路事业"⟩
theorem rule_96b796410faf_53 (e : Evidence) (c : Claim) :
    review check_96b796410faf_53 e c = .matchesText ↔ applies check_96b796410faf_53 e c :=
  matches_iff check_96b796410faf_53 e c
example : tests check_96b796410faf_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第七条（节选）　鼓励研究、开发、应用和推广农村牧区饮用水供水的新技术、新工艺、新材料、新设备。
鼓励事项
-/
def check_0448ab8b6778_7 : Rule := ⟨.encourage, "", none, "研究、开发、应用和推广农村牧区饮用水供水的新技术、新工艺、新材料、新设备"⟩
theorem rule_0448ab8b6778_7 (e : Evidence) (c : Claim) :
    review check_0448ab8b6778_7 e c = .matchesText ↔ applies check_0448ab8b6778_7 e c :=
  matches_iff check_0448ab8b6778_7 e c
example : tests check_0448ab8b6778_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二十条（节选）　鼓励农牧民个人或者有关中介组织依法开展农牧业机械作业中介服务。
鼓励事项
-/
def check_f030eb92fbd2_20 : Rule := ⟨.encourage, "", none, "农牧民个人或者有关中介组织依法开展农牧业机械作业中介服务"⟩
theorem rule_f030eb92fbd2_20 (e : Evidence) (c : Claim) :
    review check_f030eb92fbd2_20 e c = .matchesText ↔ applies check_f030eb92fbd2_20 e c :=
  matches_iff check_f030eb92fbd2_20 e c
example : tests check_f030eb92fbd2_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第九条（节选）　鼓励和支持企业事业单位、社会组织或者个人为反家庭暴力工作提供捐赠或者志愿服务。
鼓励与支持事项
-/
def check_ac0b4c0a419e_9 : Rule := ⟨.both, "", none, "企业事业单位、社会组织或者个人为反家庭暴力工作提供捐赠或者志愿服务"⟩
theorem rule_ac0b4c0a419e_9 (e : Evidence) (c : Claim) :
    review check_ac0b4c0a419e_9 e c = .matchesText ↔ applies check_ac0b4c0a419e_9 e c :=
  matches_iff check_ac0b4c0a419e_9 e c
example : tests check_ac0b4c0a419e_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第九条（节选）　鼓励司法鉴定机构开展相关理论研究和技术研发。
鼓励事项
-/
def check_0db48b5bed72_9 : Rule := ⟨.encourage, "", none, "司法鉴定机构开展相关理论研究和技术研发"⟩
theorem rule_0db48b5bed72_9 (e : Evidence) (c : Claim) :
    review check_0db48b5bed72_9 e c = .matchesText ↔ applies check_0db48b5bed72_9 e c :=
  matches_iff check_0db48b5bed72_9 e c
example : tests check_0db48b5bed72_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第八条（节选）　自治区鼓励社会力量投资或者以其他方式参与保护区的建设和保护。
鼓励事项
-/
def check_67ce7b90eb86_8 : Rule := ⟨.encourage, "自治区", none, "社会力量投资或者以其他方式参与保护区的建设和保护"⟩
theorem rule_67ce7b90eb86_8 (e : Evidence) (c : Claim) :
    review check_67ce7b90eb86_8 e c = .matchesText ↔ applies check_67ce7b90eb86_8 e c :=
  matches_iff check_67ce7b90eb86_8 e c
example : tests check_67ce7b90eb86_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第十五条（节选）　鼓励和支持利用符合标准的尾矿、煤矸石、粉煤灰等工业固体废物对废弃矿坑、矿井采空区等进行回填或者充填利用。
鼓励与支持事项
-/
def check_36263f3e8730_15 : Rule := ⟨.both, "", none, "利用符合标准的尾矿、煤矸石、粉煤灰等工业固体废物对废弃矿坑、矿井采空区等进行回填或者充填利用"⟩
theorem rule_36263f3e8730_15 (e : Evidence) (c : Claim) :
    review check_36263f3e8730_15 e c = .matchesText ↔ applies check_36263f3e8730_15 e c :=
  matches_iff check_36263f3e8730_15 e c
example : tests check_36263f3e8730_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十七条（节选）　鼓励社会投资工程项目优先使用固体废物综合利用产品。
鼓励事项
-/
def check_36263f3e8730_47 : Rule := ⟨.encourage, "", none, "社会投资工程项目优先使用固体废物综合利用产品"⟩
theorem rule_36263f3e8730_47 (e : Evidence) (c : Claim) :
    review check_36263f3e8730_47 e c = .matchesText ↔ applies check_36263f3e8730_47 e c :=
  matches_iff check_36263f3e8730_47 e c
example : tests check_36263f3e8730_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二十三条（节选）　鼓励地方金融组织进行产品、技术、服务、管理、融资机制等方面的创新。
鼓励事项
-/
def check_a9879d8c88d0_23 : Rule := ⟨.encourage, "", none, "地方金融组织进行产品、技术、服务、管理、融资机制等方面的创新"⟩
theorem rule_a9879d8c88d0_23 (e : Evidence) (c : Claim) :
    review check_a9879d8c88d0_23 e c = .matchesText ↔ applies check_a9879d8c88d0_23 e c :=
  matches_iff check_a9879d8c88d0_23 e c
example : tests check_a9879d8c88d0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十条（节选）　鼓励适宜立体绿化的建筑物、构筑物、公共空间及边坡等实施多种形式的立体绿化。
鼓励事项
-/
def check_06852a159302_30 : Rule := ⟨.encourage, "", none, "适宜立体绿化的建筑物、构筑物、公共空间及边坡等实施多种形式的立体绿化"⟩
theorem rule_06852a159302_30 (e : Evidence) (c : Claim) :
    review check_06852a159302_30 e c = .matchesText ↔ applies check_06852a159302_30 e c :=
  matches_iff check_06852a159302_30 e c
example : tests check_06852a159302_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十一条（节选）　支持羊奶、马奶、驼奶等特色奶产品创新开发。
支持事项
-/
def check_2c16d4a8301a_31 : Rule := ⟨.support, "", none, "羊奶、马奶、驼奶等特色奶产品创新开发"⟩
theorem rule_2c16d4a8301a_31 (e : Evidence) (c : Claim) :
    review check_2c16d4a8301a_31 e c = .matchesText ↔ applies check_2c16d4a8301a_31 e c :=
  matches_iff check_2c16d4a8301a_31 e c
example : tests check_2c16d4a8301a_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第五十四条（节选）　鼓励发展商业性、互助性农业保险。
鼓励事项
-/
def check_fdeaff023468_54 : Rule := ⟨.encourage, "", none, "发展商业性、互助性农业保险"⟩
theorem rule_fdeaff023468_54 (e : Evidence) (c : Claim) :
    review check_fdeaff023468_54 e c = .matchesText ↔ applies check_fdeaff023468_54 e c :=
  matches_iff check_fdeaff023468_54 e c
example : tests check_fdeaff023468_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第五十条（节选）　鼓励保险机构开发、提供符合自治区体育事业发展的保险产品。
鼓励事项
-/
def check_35eaa63dfc74_50 : Rule := ⟨.encourage, "", none, "保险机构开发、提供符合自治区体育事业发展的保险产品"⟩
theorem rule_35eaa63dfc74_50 (e : Evidence) (c : Claim) :
    review check_35eaa63dfc74_50 e c = .matchesText ↔ applies check_35eaa63dfc74_50 e c :=
  matches_iff check_35eaa63dfc74_50 e c
example : tests check_35eaa63dfc74_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十二条（节选）　鼓励各民族学生互相学习语言文字。
鼓励事项
-/
def check_8b478eeaee30_12 : Rule := ⟨.encourage, "", none, "各民族学生互相学习语言文字"⟩
theorem rule_8b478eeaee30_12 (e : Evidence) (c : Claim) :
    review check_8b478eeaee30_12 e c = .matchesText ↔ applies check_8b478eeaee30_12 e c :=
  matches_iff check_8b478eeaee30_12 e c
example : tests check_8b478eeaee30_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十五条（节选）　鼓励采用长期租赁、先租后让、弹性年期供应等方式供应产业用地。
鼓励事项
-/
def check_6e04ed47fe64_45 : Rule := ⟨.encourage, "", none, "采用长期租赁、先租后让、弹性年期供应等方式供应产业用地"⟩
theorem rule_6e04ed47fe64_45 (e : Evidence) (c : Claim) :
    review check_6e04ed47fe64_45 e c = .matchesText ↔ applies check_6e04ed47fe64_45 e c :=
  matches_iff check_6e04ed47fe64_45 e c
example : tests check_6e04ed47fe64_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五十七条（节选）　鼓励嘎查村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_6e04ed47fe64_57 : Rule := ⟨.encourage, "", none, "嘎查村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_6e04ed47fe64_57 (e : Evidence) (c : Claim) :
    review check_6e04ed47fe64_57 e c = .matchesText ↔ applies check_6e04ed47fe64_57 e c :=
  matches_iff check_6e04ed47fe64_57 e c
example : tests check_6e04ed47fe64_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十二条（节选）　鼓励、支持组织和个人为维护妇女合法权益工作提供捐赠或者志愿服务。
鼓励与支持事项
-/
def check_f4b089e6a679_12 : Rule := ⟨.both, "", none, "组织和个人为维护妇女合法权益工作提供捐赠或者志愿服务"⟩
theorem rule_f4b089e6a679_12 (e : Evidence) (c : Claim) :
    review check_f4b089e6a679_12 e c = .matchesText ↔ applies check_f4b089e6a679_12 e c :=
  matches_iff check_f4b089e6a679_12 e c
example : tests check_f4b089e6a679_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第三十一条（节选）　鼓励探索建立多元化投入机制。
鼓励事项
-/
def check_b5fc6387a56f_31 : Rule := ⟨.encourage, "", none, "探索建立多元化投入机制"⟩
theorem rule_b5fc6387a56f_31 (e : Evidence) (c : Claim) :
    review check_b5fc6387a56f_31 e c = .matchesText ↔ applies check_b5fc6387a56f_31 e c :=
  matches_iff check_b5fc6387a56f_31 e c
example : tests check_b5fc6387a56f_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二十八条（节选）　鼓励用人单位超过规定比例安排残疾人就业。
鼓励事项
-/
def check_19b0aed66228_28 : Rule := ⟨.encourage, "", none, "用人单位超过规定比例安排残疾人就业"⟩
theorem rule_19b0aed66228_28 (e : Evidence) (c : Claim) :
    review check_19b0aed66228_28 e c = .matchesText ↔ applies check_19b0aed66228_28 e c :=
  matches_iff check_19b0aed66228_28 e c
example : tests check_19b0aed66228_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第五十条（节选）　鼓励邮政、快递企业为行动不便的残疾人提供上门收寄服务。
鼓励事项
-/
def check_19b0aed66228_50 : Rule := ⟨.encourage, "", none, "邮政、快递企业为行动不便的残疾人提供上门收寄服务"⟩
theorem rule_19b0aed66228_50 (e : Evidence) (c : Claim) :
    review check_19b0aed66228_50 e c = .matchesText ↔ applies check_19b0aed66228_50 e c :=
  matches_iff check_19b0aed66228_50 e c
example : tests check_19b0aed66228_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第九条（节选）　鼓励男女双方到有资质的医疗保健机构接受婚前卫生指导、婚前卫生咨询、婚前医学检查。
鼓励事项
-/
def check_1465f11e94df_9 : Rule := ⟨.encourage, "", none, "男女双方到有资质的医疗保健机构接受婚前卫生指导、婚前卫生咨询、婚前医学检查"⟩
theorem rule_1465f11e94df_9 (e : Evidence) (c : Claim) :
    review check_1465f11e94df_9 e c = .matchesText ↔ applies check_1465f11e94df_9 e c :=
  matches_iff check_1465f11e94df_9 e c
example : tests check_1465f11e94df_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五条（节选）　鼓励、支持一切组织和个人对损害消费者合法权益的行为进行监督。
鼓励与支持事项
-/
def check_ea70e8b522a3_5 : Rule := ⟨.both, "", none, "一切组织和个人对损害消费者合法权益的行为进行监督"⟩
theorem rule_ea70e8b522a3_5 (e : Evidence) (c : Claim) :
    review check_ea70e8b522a3_5 e c = .matchesText ↔ applies check_ea70e8b522a3_5 e c :=
  matches_iff check_ea70e8b522a3_5 e c
example : tests check_ea70e8b522a3_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第四条（节选）　鼓励适龄的健康公民多次、定期献血；
鼓励事项
-/
def check_e00354ccbff2_4 : Rule := ⟨.encourage, "", none, "适龄的健康公民多次、定期献血"⟩
theorem rule_e00354ccbff2_4 (e : Evidence) (c : Claim) :
    review check_e00354ccbff2_4 e c = .matchesText ↔ applies check_e00354ccbff2_4 e c :=
  matches_iff check_e00354ccbff2_4 e c
example : tests check_e00354ccbff2_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第四条（节选）　支持开发和利用新能源、可再生能源；
支持事项
-/
def check_bba3928a378a_4 : Rule := ⟨.support, "", none, "开发和利用新能源、可再生能源"⟩
theorem rule_bba3928a378a_4 (e : Evidence) (c : Claim) :
    review check_bba3928a378a_4 e c = .matchesText ↔ applies check_bba3928a378a_4 e c :=
  matches_iff check_bba3928a378a_4 e c
example : tests check_bba3928a378a_4 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第四十九条（节选）　鼓励和支持消费者购买和使用能源效率等级较高或者有节能认证标志的用能产品。
鼓励与支持事项
-/
def check_bba3928a378a_49 : Rule := ⟨.both, "", none, "消费者购买和使用能源效率等级较高或者有节能认证标志的用能产品"⟩
theorem rule_bba3928a378a_49 (e : Evidence) (c : Claim) :
    review check_bba3928a378a_49 e c = .matchesText ↔ applies check_bba3928a378a_49 e c :=
  matches_iff check_bba3928a378a_49 e c
example : tests check_bba3928a378a_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十条（节选）　鼓励用能单位与旗县级以上人民政府签订节能自愿协议。
鼓励事项
-/
def check_bba3928a378a_50 : Rule := ⟨.encourage, "", none, "用能单位与旗县级以上人民政府签订节能自愿协议"⟩
theorem rule_bba3928a378a_50 (e : Evidence) (c : Claim) :
    review check_bba3928a378a_50 e c = .matchesText ↔ applies check_bba3928a378a_50 e c :=
  matches_iff check_bba3928a378a_50 e c
example : tests check_bba3928a378a_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十六条（节选）　鼓励推广入户家访指导等适合农村牧区边远地区未成年人、困境未成年人的家庭教育服务模式。
鼓励事项
-/
def check_96cd3e3aa08c_46 : Rule := ⟨.encourage, "", none, "推广入户家访指导等适合农村牧区边远地区未成年人、困境未成年人的家庭教育服务模式"⟩
theorem rule_96cd3e3aa08c_46 (e : Evidence) (c : Claim) :
    review check_96cd3e3aa08c_46 e c = .matchesText ↔ applies check_96cd3e3aa08c_46 e c :=
  matches_iff check_96cd3e3aa08c_46 e c
example : tests check_96cd3e3aa08c_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十八条（节选）　鼓励、支持有条件的幼儿园为二至三周岁婴幼儿开设托班。
鼓励与支持事项
-/
def check_96cd3e3aa08c_48 : Rule := ⟨.both, "", some "有条件的", "幼儿园为二至三周岁婴幼儿开设托班"⟩
theorem rule_96cd3e3aa08c_48 (e : Evidence) (c : Claim) :
    review check_96cd3e3aa08c_48 e c = .matchesText ↔ applies check_96cd3e3aa08c_48 e c :=
  matches_iff check_96cd3e3aa08c_48 e c
example : tests check_96cd3e3aa08c_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十八条（节选）　自治区支持符合条件的地区设立相应类型的保税物流中心和综合保税区；
支持事项
-/
def check_2f8fc2b24433_28 : Rule := ⟨.support, "自治区", some "符合条件的", "地区设立相应类型的保税物流中心和综合保税区"⟩
theorem rule_2f8fc2b24433_28 (e : Evidence) (c : Claim) :
    review check_2f8fc2b24433_28 e c = .matchesText ↔ applies check_2f8fc2b24433_28 e c :=
  matches_iff check_2f8fc2b24433_28 e c
example : tests check_2f8fc2b24433_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四十七条（节选）　自治区支持企业深度参与全球产业分工和合作；
支持事项
-/
def check_2f8fc2b24433_47 : Rule := ⟨.support, "自治区", none, "企业深度参与全球产业分工和合作"⟩
theorem rule_2f8fc2b24433_47 (e : Evidence) (c : Claim) :
    review check_2f8fc2b24433_47 e c = .matchesText ↔ applies check_2f8fc2b24433_47 e c :=
  matches_iff check_2f8fc2b24433_47 e c
example : tests check_2f8fc2b24433_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十五条（节选）　鼓励专业化、国际化的社会组织和民间力量参与人文交流具体项目运作。
鼓励事项
-/
def check_2f8fc2b24433_65 : Rule := ⟨.encourage, "", none, "专业化、国际化的社会组织和民间力量参与人文交流具体项目运作"⟩
theorem rule_2f8fc2b24433_65 (e : Evidence) (c : Claim) :
    review check_2f8fc2b24433_65 e c = .matchesText ↔ applies check_2f8fc2b24433_65 e c :=
  matches_iff check_2f8fc2b24433_65 e c
example : tests check_2f8fc2b24433_65 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第九条（节选）　鼓励支持人民团体、企业事业单位、社会组织等社会各方面力量参与国家重要农畜产品生产基地建设。
鼓励与支持事项
-/
def check_27724aaca072_9 : Rule := ⟨.both, "", none, "人民团体、企业事业单位、社会组织等社会各方面力量参与国家重要农畜产品生产基地建设"⟩
theorem rule_27724aaca072_9 (e : Evidence) (c : Claim) :
    review check_27724aaca072_9 e c = .matchesText ↔ applies check_27724aaca072_9 e c :=
  matches_iff check_27724aaca072_9 e c
example : tests check_27724aaca072_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十七条（节选）　鼓励传统加油站、加气站建设油气电氢一体化综合交通能源服务站。
鼓励事项
-/
def check_ef5c8663406c_27 : Rule := ⟨.encourage, "", none, "传统加油站、加气站建设油气电氢一体化综合交通能源服务站"⟩
theorem rule_ef5c8663406c_27 (e : Evidence) (c : Claim) :
    review check_ef5c8663406c_27 e c = .matchesText ↔ applies check_ef5c8663406c_27 e c :=
  matches_iff check_ef5c8663406c_27 e c
example : tests check_ef5c8663406c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第八条（节选）　鼓励通信运营商、广告发布者、互联网信息服务提供者免费向社会发布志愿服务公益宣传信息。
鼓励事项
-/
def check_14c79919037a_8 : Rule := ⟨.encourage, "", none, "通信运营商、广告发布者、互联网信息服务提供者免费向社会发布志愿服务公益宣传信息"⟩
theorem rule_14c79919037a_8 (e : Evidence) (c : Claim) :
    review check_14c79919037a_8 e c = .matchesText ↔ applies check_14c79919037a_8 e c :=
  matches_iff check_14c79919037a_8 e c
example : tests check_14c79919037a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十二条（节选）　鼓励和支持企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励与支持事项
-/
def check_14c79919037a_42 : Rule := ⟨.both, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_14c79919037a_42 (e : Evidence) (c : Claim) :
    review check_14c79919037a_42 e c = .matchesText ↔ applies check_14c79919037a_42 e c :=
  matches_iff check_14c79919037a_42 e c
example : tests check_14c79919037a_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十九条（节选）　鼓励和支持会计师事务所、律师事务所等专业机构和组织为志愿服务组织提供免费的审计、法律咨询等服务。
鼓励与支持事项
-/
def check_14c79919037a_49 : Rule := ⟨.both, "", none, "会计师事务所、律师事务所等专业机构和组织为志愿服务组织提供免费的审计、法律咨询等服务"⟩
theorem rule_14c79919037a_49 (e : Evidence) (c : Claim) :
    review check_14c79919037a_49 e c = .matchesText ↔ applies check_14c79919037a_49 e c :=
  matches_iff check_14c79919037a_49 e c
example : tests check_14c79919037a_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五十条（节选）　鼓励和支持基金会、志愿服务行业组织、慈善行业组织等为参与可能发生人身危险的志愿服务活动的志愿者购买人身意外伤害保险。
鼓励与支持事项
-/
def check_14c79919037a_50 : Rule := ⟨.both, "", none, "基金会、志愿服务行业组织、慈善行业组织等为参与可能发生人身危险的志愿服务活动的志愿者购买人身意外伤害保险"⟩
theorem rule_14c79919037a_50 (e : Evidence) (c : Claim) :
    review check_14c79919037a_50 e c = .matchesText ↔ applies check_14c79919037a_50 e c :=
  matches_iff check_14c79919037a_50 e c
example : tests check_14c79919037a_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十七条（节选）　鼓励和支持数字经济行业协会、产业联盟和其他组织在数字经济发展中发挥技术指导和服务作用。
鼓励与支持事项
-/
def check_dcd531c30732_37 : Rule := ⟨.both, "", none, "数字经济行业协会、产业联盟和其他组织在数字经济发展中发挥技术指导和服务作用"⟩
theorem rule_dcd531c30732_37 (e : Evidence) (c : Claim) :
    review check_dcd531c30732_37 e c = .matchesText ↔ applies check_dcd531c30732_37 e c :=
  matches_iff check_dcd531c30732_37 e c
example : tests check_dcd531c30732_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第五十六条（节选）　鼓励和支持企业、社会组织等单位和个人参与治理数字化。
鼓励与支持事项
-/
def check_dcd531c30732_56 : Rule := ⟨.both, "", none, "企业、社会组织等单位和个人参与治理数字化"⟩
theorem rule_dcd531c30732_56 (e : Evidence) (c : Claim) :
    review check_dcd531c30732_56 e c = .matchesText ↔ applies check_dcd531c30732_56 e c :=
  matches_iff check_dcd531c30732_56 e c
example : tests check_dcd531c30732_56 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十八条（节选）　鼓励临街国家机关、企业事业单位、商铺等将其内部厕所免费向社会开放。
鼓励事项
-/
def check_65c2a0754ffb_28 : Rule := ⟨.encourage, "", none, "临街国家机关、企业事业单位、商铺等将其内部厕所免费向社会开放"⟩
theorem rule_65c2a0754ffb_28 (e : Evidence) (c : Claim) :
    review check_65c2a0754ffb_28 e c = .matchesText ↔ applies check_65c2a0754ffb_28 e c :=
  matches_iff check_65c2a0754ffb_28 e c
example : tests check_65c2a0754ffb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第九条（节选）　鼓励有条件的地区实行多规合一。
鼓励事项
-/
def check_0a3696357db0_9 : Rule := ⟨.encourage, "", some "有条件的", "地区实行多规合一"⟩
theorem rule_0a3696357db0_9 (e : Evidence) (c : Claim) :
    review check_0a3696357db0_9 e c = .matchesText ↔ applies check_0a3696357db0_9 e c :=
  matches_iff check_0a3696357db0_9 e c
example : tests check_0a3696357db0_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十条（节选）　自治区鼓励将人工智能技术创新应用于无障碍环境建设领域。
鼓励事项
-/
def check_98fb0441b9e6_10 : Rule := ⟨.encourage, "自治区", none, "将人工智能技术创新应用于无障碍环境建设领域"⟩
theorem rule_98fb0441b9e6_10 (e : Evidence) (c : Claim) :
    review check_98fb0441b9e6_10 e c = .matchesText ↔ applies check_98fb0441b9e6_10 e c :=
  matches_iff check_98fb0441b9e6_10 e c
example : tests check_98fb0441b9e6_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十九条（节选）　鼓励有条件的旅游景区、酒店、宾馆按照无障碍设施工程建设标准进行无障碍设施建设或者改造。
鼓励事项
-/
def check_98fb0441b9e6_19 : Rule := ⟨.encourage, "", some "有条件的", "旅游景区、酒店、宾馆按照无障碍设施工程建设标准进行无障碍设施建设或者改造"⟩
theorem rule_98fb0441b9e6_19 (e : Evidence) (c : Claim) :
    review check_98fb0441b9e6_19 e c = .matchesText ↔ applies check_98fb0441b9e6_19 e c :=
  matches_iff check_98fb0441b9e6_19 e c
example : tests check_98fb0441b9e6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十七条（节选）　鼓励有条件的影剧院、图书馆、文化馆、社区文化活动中心等单位定期开设无障碍活动专场。
鼓励事项
-/
def check_98fb0441b9e6_27 : Rule := ⟨.encourage, "", some "有条件的", "影剧院、图书馆、文化馆、社区文化活动中心等单位定期开设无障碍活动专场"⟩
theorem rule_98fb0441b9e6_27 (e : Evidence) (c : Claim) :
    review check_98fb0441b9e6_27 e c = .matchesText ↔ applies check_98fb0441b9e6_27 e c :=
  matches_iff check_98fb0441b9e6_27 e c
example : tests check_98fb0441b9e6_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十五条（节选）　自治区鼓励志愿者、志愿服务组织和其他组织为残疾人、老年人等有无障碍需求的社会成员使用无障碍设施、便利出行、交流信息和获取社会服务等提供志愿服务。
鼓励事项
-/
def check_98fb0441b9e6_35 : Rule := ⟨.encourage, "自治区", none, "志愿者、志愿服务组织和其他组织为残疾人、老年人等有无障碍需求的社会成员使用无障碍设施、便利出行、交流信息和获取社会服务等提供志愿服务"⟩
theorem rule_98fb0441b9e6_35 (e : Evidence) (c : Claim) :
    review check_98fb0441b9e6_35 e c = .matchesText ↔ applies check_98fb0441b9e6_35 e c :=
  matches_iff check_98fb0441b9e6_35 e c
example : tests check_98fb0441b9e6_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十五条（节选）　鼓励和支持医疗卫生机构、高等学校等单位开展未成年人沉迷网络所致精神障碍和心理行为问题的基础研究和筛查评估、诊断、预防、干预等应用研究。
鼓励与支持事项
-/
def check_061993441a02_45 : Rule := ⟨.both, "", none, "医疗卫生机构、高等学校等单位开展未成年人沉迷网络所致精神障碍和心理行为问题的基础研究和筛查评估、诊断、预防、干预等应用研究"⟩
theorem rule_061993441a02_45 (e : Evidence) (c : Claim) :
    review check_061993441a02_45 e c = .matchesText ↔ applies check_061993441a02_45 e c :=
  matches_iff check_061993441a02_45 e c
example : tests check_061993441a02_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十三条（节选）　鼓励将取得良好实施效果且符合地方标准管理要求的团体标准、企业标准转化为地方标准；
鼓励事项
-/
def check_b8d13eb8ca14_23 : Rule := ⟨.encourage, "", none, "将取得良好实施效果且符合地方标准管理要求的团体标准、企业标准转化为地方标准"⟩
theorem rule_b8d13eb8ca14_23 (e : Evidence) (c : Claim) :
    review check_b8d13eb8ca14_23 e c = .matchesText ↔ applies check_b8d13eb8ca14_23 e c :=
  matches_iff check_b8d13eb8ca14_23 e c
example : tests check_b8d13eb8ca14_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十七条（节选）　鼓励社会团体和企业通过全国标准信息公共服务平台向社会公开相关标准信息。
鼓励事项
-/
def check_b8d13eb8ca14_27 : Rule := ⟨.encourage, "", none, "社会团体和企业通过全国标准信息公共服务平台向社会公开相关标准信息"⟩
theorem rule_b8d13eb8ca14_27 (e : Evidence) (c : Claim) :
    review check_b8d13eb8ca14_27 e c = .matchesText ↔ applies check_b8d13eb8ca14_27 e c :=
  matches_iff check_b8d13eb8ca14_27 e c
example : tests check_b8d13eb8ca14_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十七条（节选）　鼓励和支持机关、团体、企业事业单位以及其他组织开展数字档案馆、数字档案室建设。
鼓励与支持事项
-/
def check_83290b3f8b79_47 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位以及其他组织开展数字档案馆、数字档案室建设"⟩
theorem rule_83290b3f8b79_47 (e : Evidence) (c : Claim) :
    review check_83290b3f8b79_47 e c = .matchesText ↔ applies check_83290b3f8b79_47 e c :=
  matches_iff check_83290b3f8b79_47 e c
example : tests check_83290b3f8b79_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十条（节选）　鼓励利用建筑垃圾、煤矸石、粉煤灰、炉渣、尾矿等固体废物为原料生产新型墙体材料和其他建筑材料。
鼓励事项
-/
def check_10b765ff0dd5_10 : Rule := ⟨.encourage, "", none, "利用建筑垃圾、煤矸石、粉煤灰、炉渣、尾矿等固体废物为原料生产新型墙体材料和其他建筑材料"⟩
theorem rule_10b765ff0dd5_10 (e : Evidence) (c : Claim) :
    review check_10b765ff0dd5_10 e c = .matchesText ↔ applies check_10b765ff0dd5_10 e c :=
  matches_iff check_10b765ff0dd5_10 e c
example : tests check_10b765ff0dd5_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十四条（节选）　鼓励自建中水回用设施或者利用市政中水。
鼓励事项
-/
def check_10b765ff0dd5_24 : Rule := ⟨.encourage, "", none, "自建中水回用设施或者利用市政中水"⟩
theorem rule_10b765ff0dd5_24 (e : Evidence) (c : Claim) :
    review check_10b765ff0dd5_24 e c = .matchesText ↔ applies check_10b765ff0dd5_24 e c :=
  matches_iff check_10b765ff0dd5_24 e c
example : tests check_10b765ff0dd5_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十九条（节选）　鼓励在围墙、管井、管沟、小区道路、广场、单层临建和地面停车场等工程中使用再生建筑材料。
鼓励事项
-/
def check_10b765ff0dd5_39 : Rule := ⟨.encourage, "", none, "在围墙、管井、管沟、小区道路、广场、单层临建和地面停车场等工程中使用再生建筑材料"⟩
theorem rule_10b765ff0dd5_39 (e : Evidence) (c : Claim) :
    review check_10b765ff0dd5_39 e c = .matchesText ↔ applies check_10b765ff0dd5_39 e c :=
  matches_iff check_10b765ff0dd5_39 e c
example : tests check_10b765ff0dd5_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十九条（节选）　自治区鼓励、支持民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用。
鼓励与支持事项
-/
def check_0905180b55ea_29 : Rule := ⟨.both, "自治区", none, "民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_0905180b55ea_29 (e : Evidence) (c : Claim) :
    review check_0905180b55ea_29 e c = .matchesText ↔ applies check_0905180b55ea_29 e c :=
  matches_iff check_0905180b55ea_29 e c
example : tests check_0905180b55ea_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十四条（节选）　鼓励民营经济组织参与数据中心、工业互联网等新型基础设施投资建设和应用创新。
鼓励事项
-/
def check_0905180b55ea_34 : Rule := ⟨.encourage, "", none, "民营经济组织参与数据中心、工业互联网等新型基础设施投资建设和应用创新"⟩
theorem rule_0905180b55ea_34 (e : Evidence) (c : Claim) :
    review check_0905180b55ea_34 e c = .matchesText ↔ applies check_0905180b55ea_34 e c :=
  matches_iff check_0905180b55ea_34 e c
example : tests check_0905180b55ea_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十八条（节选）　鼓励单位和个人进行气象灾害自救、互救活动。
鼓励事项
-/
def check_4fe28eddcb00_28 : Rule := ⟨.encourage, "", none, "单位和个人进行气象灾害自救、互救活动"⟩
theorem rule_4fe28eddcb00_28 (e : Evidence) (c : Claim) :
    review check_4fe28eddcb00_28 e c = .matchesText ↔ applies check_4fe28eddcb00_28 e c :=
  matches_iff check_4fe28eddcb00_28 e c
example : tests check_4fe28eddcb00_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第八条（节选）　鼓励、支持社会力量以出资、捐资、科学研究、志愿服务等方式参与河湖保护和治理。
鼓励与支持事项
-/
def check_9e9a8bd937d9_8 : Rule := ⟨.both, "", none, "社会力量以出资、捐资、科学研究、志愿服务等方式参与河湖保护和治理"⟩
theorem rule_9e9a8bd937d9_8 (e : Evidence) (c : Claim) :
    review check_9e9a8bd937d9_8 e c = .matchesText ↔ applies check_9e9a8bd937d9_8 e c :=
  matches_iff check_9e9a8bd937d9_8 e c
example : tests check_9e9a8bd937d9_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第八条（节选）　鼓励单位和个人对公共消防事业进行捐赠。
鼓励事项
-/
def check_f1006d1b24f5_8 : Rule := ⟨.encourage, "", none, "单位和个人对公共消防事业进行捐赠"⟩
theorem rule_f1006d1b24f5_8 (e : Evidence) (c : Claim) :
    review check_f1006d1b24f5_8 e c = .matchesText ↔ applies check_f1006d1b24f5_8 e c :=
  matches_iff check_f1006d1b24f5_8 e c
example : tests check_f1006d1b24f5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十六条（节选）　鼓励居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材。
鼓励事项
-/
def check_f1006d1b24f5_36 : Rule := ⟨.encourage, "", none, "居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材"⟩
theorem rule_f1006d1b24f5_36 (e : Evidence) (c : Claim) :
    review check_f1006d1b24f5_36 e c = .matchesText ↔ applies check_f1006d1b24f5_36 e c :=
  matches_iff check_f1006d1b24f5_36 e c
example : tests check_f1006d1b24f5_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第八条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励事项
-/
def check_a1bf5b9fc344_8 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_a1bf5b9fc344_8 (e : Evidence) (c : Claim) :
    review check_a1bf5b9fc344_8 e c = .matchesText ↔ applies check_a1bf5b9fc344_8 e c :=
  matches_iff check_a1bf5b9fc344_8 e c
example : tests check_a1bf5b9fc344_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二十五条（节选）　鼓励具备条件的企业开展二氧化碳捕集、利用与封存的技术研发、全流程示范和产业化应用。
鼓励事项
-/
def check_907ec407a9dd_25 : Rule := ⟨.encourage, "", some "具备条件的", "企业开展二氧化碳捕集、利用与封存的技术研发、全流程示范和产业化应用"⟩
theorem rule_907ec407a9dd_25 (e : Evidence) (c : Claim) :
    review check_907ec407a9dd_25 e c = .matchesText ↔ applies check_907ec407a9dd_25 e c :=
  matches_iff check_907ec407a9dd_25 e c
example : tests check_907ec407a9dd_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第四条（节选）　鼓励将生态环境保护的相关内容纳入村规民约、居民公约。
鼓励事项
-/
def check_9dc84a2dd00b_4 : Rule := ⟨.encourage, "", none, "将生态环境保护的相关内容纳入村规民约、居民公约"⟩
theorem rule_9dc84a2dd00b_4 (e : Evidence) (c : Claim) :
    review check_9dc84a2dd00b_4 e c = .matchesText ↔ applies check_9dc84a2dd00b_4 e c :=
  matches_iff check_9dc84a2dd00b_4 e c
example : tests check_9dc84a2dd00b_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十一条（节选）　鼓励和支持保险企业开展环境污染责任保险业务。
鼓励与支持事项
-/
def check_9dc84a2dd00b_51 : Rule := ⟨.both, "", none, "保险企业开展环境污染责任保险业务"⟩
theorem rule_9dc84a2dd00b_51 (e : Evidence) (c : Claim) :
    review check_9dc84a2dd00b_51 e c = .matchesText ↔ applies check_9dc84a2dd00b_51 e c :=
  matches_iff check_9dc84a2dd00b_51 e c
example : tests check_9dc84a2dd00b_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二十五条（节选）　鼓励电动自行车驾驶人和搭载人规范佩戴安全头盔。
鼓励事项
-/
def check_9139632c2e46_25 : Rule := ⟨.encourage, "", none, "电动自行车驾驶人和搭载人规范佩戴安全头盔"⟩
theorem rule_9139632c2e46_25 (e : Evidence) (c : Claim) :
    review check_9139632c2e46_25 e c = .matchesText ↔ applies check_9139632c2e46_25 e c :=
  matches_iff check_9139632c2e46_25 e c
example : tests check_9139632c2e46_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二十六条（节选）　鼓励电动自行车所有人投保驾乘人员人身意外伤害险、第三者责任险和财产损失险等保险。
鼓励事项
-/
def check_9139632c2e46_26 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保驾乘人员人身意外伤害险、第三者责任险和财产损失险等保险"⟩
theorem rule_9139632c2e46_26 (e : Evidence) (c : Claim) :
    review check_9139632c2e46_26 e c = .matchesText ↔ applies check_9139632c2e46_26 e c :=
  matches_iff check_9139632c2e46_26 e c
example : tests check_9139632c2e46_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十一条（节选）　鼓励公道正派、热心调解工作的社会人士和其他社会力量依法参与矛盾纠纷多元化解工作。
鼓励事项
-/
def check_e2f459ca545e_51 : Rule := ⟨.encourage, "", none, "公道正派、热心调解工作的社会人士和其他社会力量依法参与矛盾纠纷多元化解工作"⟩
theorem rule_e2f459ca545e_51 (e : Evidence) (c : Claim) :
    review check_e2f459ca545e_51 e c = .matchesText ↔ applies check_e2f459ca545e_51 e c :=
  matches_iff check_e2f459ca545e_51 e c
example : tests check_e2f459ca545e_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二十六条（节选）　鼓励社会组织和个人依法捐赠财物用于社会科学普及事业。
鼓励事项
-/
def check_2b2d1807d4ea_26 : Rule := ⟨.encourage, "", none, "社会组织和个人依法捐赠财物用于社会科学普及事业"⟩
theorem rule_2b2d1807d4ea_26 (e : Evidence) (c : Claim) :
    review check_2b2d1807d4ea_26 e c = .matchesText ↔ applies check_2b2d1807d4ea_26 e c :=
  matches_iff check_2b2d1807d4ea_26 e c
example : tests check_2b2d1807d4ea_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第二十二条（节选）　鼓励和支持科协依照有关规定建立学术交流专项资金、科学技术普及专项资金和奖励专项资金。
鼓励与支持事项
-/
def check_f5fc88e3f300_22 : Rule := ⟨.both, "", none, "科协依照有关规定建立学术交流专项资金、科学技术普及专项资金和奖励专项资金"⟩
theorem rule_f5fc88e3f300_22 (e : Evidence) (c : Claim) :
    review check_f5fc88e3f300_22 e c = .matchesText ↔ applies check_f5fc88e3f300_22 e c :=
  matches_iff check_f5fc88e3f300_22 e c
example : tests check_f5fc88e3f300_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第五十六条（节选）　支持科学技术研究开发机构、高等学校、企业事业单位和社会组织等统筹科研资金投入基础研究。
支持事项
-/
def check_455e1f8db19a_56 : Rule := ⟨.support, "", none, "科学技术研究开发机构、高等学校、企业事业单位和社会组织等统筹科研资金投入基础研究"⟩
theorem rule_455e1f8db19a_56 (e : Evidence) (c : Claim) :
    review check_455e1f8db19a_56 e c = .matchesText ↔ applies check_455e1f8db19a_56 e c :=
  matches_iff check_455e1f8db19a_56 e c
example : tests check_455e1f8db19a_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第五十八条（节选）　鼓励科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式融资。
鼓励事项
-/
def check_455e1f8db19a_58 : Rule := ⟨.encourage, "", none, "科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式融资"⟩
theorem rule_455e1f8db19a_58 (e : Evidence) (c : Claim) :
    review check_455e1f8db19a_58 e c = .matchesText ↔ applies check_455e1f8db19a_58 e c :=
  matches_iff check_455e1f8db19a_58 e c
example : tests check_455e1f8db19a_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十四条（节选）　鼓励创新主体将人工智能技术应用于科研攻关。
鼓励事项
-/
def check_455e1f8db19a_64 : Rule := ⟨.encourage, "", none, "创新主体将人工智能技术应用于科研攻关"⟩
theorem rule_455e1f8db19a_64 (e : Evidence) (c : Claim) :
    review check_455e1f8db19a_64 e c = .matchesText ↔ applies check_455e1f8db19a_64 e c :=
  matches_iff check_455e1f8db19a_64 e c
example : tests check_455e1f8db19a_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第六条（节选）　鼓励社会力量通过举办精神卫生医疗机构和精神障碍患者康复机构、慈善捐赠、提供志愿服务、安排就业等形式参与精神卫生工作。
鼓励事项
-/
def check_b498fa8ea938_6 : Rule := ⟨.encourage, "", none, "社会力量通过举办精神卫生医疗机构和精神障碍患者康复机构、慈善捐赠、提供志愿服务、安排就业等形式参与精神卫生工作"⟩
theorem rule_b498fa8ea938_6 (e : Evidence) (c : Claim) :
    review check_b498fa8ea938_6 e c = .matchesText ↔ applies check_b498fa8ea938_6 e c :=
  matches_iff check_b498fa8ea938_6 e c
example : tests check_b498fa8ea938_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第三十二条（节选）　鼓励地区间、取用水户间按照国家和自治区有关规定进行水权交易。
鼓励事项
-/
def check_ca4ab8dafed7_32 : Rule := ⟨.encourage, "", none, "地区间、取用水户间按照国家和自治区有关规定进行水权交易"⟩
theorem rule_ca4ab8dafed7_32 (e : Evidence) (c : Claim) :
    review check_ca4ab8dafed7_32 e c = .matchesText ↔ applies check_ca4ab8dafed7_32 e c :=
  matches_iff check_ca4ab8dafed7_32 e c
example : tests check_ca4ab8dafed7_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十条（节选）　鼓励支持草原使用者、草原承包经营者通过联户经营、合作经营等模式实施划区轮牧。
鼓励与支持事项
-/
def check_f8399a4da9b8_10 : Rule := ⟨.both, "", none, "草原使用者、草原承包经营者通过联户经营、合作经营等模式实施划区轮牧"⟩
theorem rule_f8399a4da9b8_10 (e : Evidence) (c : Claim) :
    review check_f8399a4da9b8_10 e c = .matchesText ↔ applies check_f8399a4da9b8_10 e c :=
  matches_iff check_f8399a4da9b8_10 e c
example : tests check_f8399a4da9b8_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第八条（节选）　自治区鼓励发展集装箱、封闭厢式和多轴重型汽车运输。
鼓励事项
-/
def check_71cb0ec0684f_8 : Rule := ⟨.encourage, "自治区", none, "发展集装箱、封闭厢式和多轴重型汽车运输"⟩
theorem rule_71cb0ec0684f_8 (e : Evidence) (c : Claim) :
    review check_71cb0ec0684f_8 e c = .matchesText ↔ applies check_71cb0ec0684f_8 e c :=
  matches_iff check_71cb0ec0684f_8 e c
example : tests check_71cb0ec0684f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第七条（节选）　鼓励倡导寄件人采取绿色寄递方式。
鼓励事项
-/
def check_af706742a885_7 : Rule := ⟨.encourage, "", none, "倡导寄件人采取绿色寄递方式"⟩
theorem rule_af706742a885_7 (e : Evidence) (c : Claim) :
    review check_af706742a885_7 e c = .matchesText ↔ applies check_af706742a885_7 e c :=
  matches_iff check_af706742a885_7 e c
example : tests check_af706742a885_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三十一条（节选）　自治区鼓励城市人民政府组织制定地震小区划图。
鼓励事项
-/
def check_92768b507d8b_31 : Rule := ⟨.encourage, "自治区", none, "城市人民政府组织制定地震小区划图"⟩
theorem rule_92768b507d8b_31 (e : Evidence) (c : Claim) :
    review check_92768b507d8b_31 e c = .matchesText ↔ applies check_92768b507d8b_31 e c :=
  matches_iff check_92768b507d8b_31 e c
example : tests check_92768b507d8b_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第八条（节选）　鼓励、支持公民、法人和其他组织参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_6aff1fe5dfaf_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与非物质文化遗产保护工作"⟩
theorem rule_6aff1fe5dfaf_8 (e : Evidence) (c : Claim) :
    review check_6aff1fe5dfaf_8 e c = .matchesText ↔ applies check_6aff1fe5dfaf_8 e c :=
  matches_iff check_6aff1fe5dfaf_8 e c
example : tests check_6aff1fe5dfaf_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十八条（节选）　鼓励、支持公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料。
鼓励与支持事项
-/
def check_6aff1fe5dfaf_48 : Rule := ⟨.both, "", none, "公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料"⟩
theorem rule_6aff1fe5dfaf_48 (e : Evidence) (c : Claim) :
    review check_6aff1fe5dfaf_48 e c = .matchesText ↔ applies check_6aff1fe5dfaf_48 e c :=
  matches_iff check_6aff1fe5dfaf_48 e c
example : tests check_6aff1fe5dfaf_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十条（节选）　鼓励、支持公民、法人和其他组织将其所有的非物质文化遗产资料、实物和场所捐赠或者委托给人民政府设立的非物质文化遗产收藏、研究机构以及其他文化机构收藏、保管、展出或者使用。
鼓励与支持事项
-/
def check_6aff1fe5dfaf_50 : Rule := ⟨.both, "", none, "公民、法人和其他组织将其所有的非物质文化遗产资料、实物和场所捐赠或者委托给人民政府设立的非物质文化遗产收藏、研究机构以及其他文化机构收藏、保管、展出或者使用"⟩
theorem rule_6aff1fe5dfaf_50 (e : Evidence) (c : Claim) :
    review check_6aff1fe5dfaf_50 e c = .matchesText ↔ applies check_6aff1fe5dfaf_50 e c :=
  matches_iff check_6aff1fe5dfaf_50 e c
example : tests check_6aff1fe5dfaf_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第八条（节选）　鼓励社会力量以投资、捐赠等方式参与胡杨林保护工作。
鼓励事项
-/
def check_8a02c131fe2b_8 : Rule := ⟨.encourage, "", none, "社会力量以投资、捐赠等方式参与胡杨林保护工作"⟩
theorem rule_8a02c131fe2b_8 (e : Evidence) (c : Claim) :
    review check_8a02c131fe2b_8 e c = .matchesText ↔ applies check_8a02c131fe2b_8 e c :=
  matches_iff check_8a02c131fe2b_8 e c
example : tests check_8a02c131fe2b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十条（节选）　鼓励和支持食品小作坊、小餐饮店、小食杂店和食品摊贩组建或者加入食品相关行业协会。
鼓励与支持事项
-/
def check_0c1b0e5c5225_10 : Rule := ⟨.both, "", none, "食品小作坊、小餐饮店、小食杂店和食品摊贩组建或者加入食品相关行业协会"⟩
theorem rule_0c1b0e5c5225_10 (e : Evidence) (c : Claim) :
    review check_0c1b0e5c5225_10 e c = .matchesText ↔ applies check_0c1b0e5c5225_10 e c :=
  matches_iff check_0c1b0e5c5225_10 e c
example : tests check_0c1b0e5c5225_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
