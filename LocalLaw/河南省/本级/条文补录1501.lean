import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四条（节选）　鼓励具备条件的区域探索建设自贸试验区开放创新联动区。
鼓励事项
-/
def check_47349151b751_4 : Rule := ⟨.encourage, "", some "具备条件的", "区域探索建设自贸试验区开放创新联动区"⟩
theorem rule_47349151b751_4 (e : Evidence) (c : Claim) :
    review check_47349151b751_4 e c = .matchesText ↔ applies check_47349151b751_4 e c :=
  matches_iff check_47349151b751_4 e c
example : tests check_47349151b751_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十六条（节选）　鼓励法律、会计、税务、知识产权、检验认证、公证、鉴定、信用服务等第三方专业机构在自贸试验区开展业务。
鼓励事项
-/
def check_47349151b751_26 : Rule := ⟨.encourage, "", none, "法律、会计、税务、知识产权、检验认证、公证、鉴定、信用服务等第三方专业机构在自贸试验区开展业务"⟩
theorem rule_47349151b751_26 (e : Evidence) (c : Claim) :
    review check_47349151b751_26 e c = .matchesText ↔ applies check_47349151b751_26 e c :=
  matches_iff check_47349151b751_26 e c
example : tests check_47349151b751_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十二条（节选）　支持自贸试验区企业开发具有丝绸之路特色的旅游线路和产品,开展人文交流合作。
支持事项
-/
def check_47349151b751_42 : Rule := ⟨.support, "", none, "自贸试验区企业开发具有丝绸之路特色的旅游线路和产品,开展人文交流合作"⟩
theorem rule_47349151b751_42 (e : Evidence) (c : Claim) :
    review check_47349151b751_42 e c = .matchesText ↔ applies check_47349151b751_42 e c :=
  matches_iff check_47349151b751_42 e c
example : tests check_47349151b751_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十条（节选）　支持社会力量举办中医医疗机构。
支持事项
-/
def check_43f39eac41b4_10 : Rule := ⟨.support, "", none, "社会力量举办中医医疗机构"⟩
theorem rule_43f39eac41b4_10 (e : Evidence) (c : Claim) :
    review check_43f39eac41b4_10 e c = .matchesText ↔ applies check_43f39eac41b4_10 e c :=
  matches_iff check_43f39eac41b4_10 e c
example : tests check_43f39eac41b4_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十七条（节选）　支持社区卫生服务中心、乡镇卫生院、社区卫生服务站、村卫生室及其他基层医疗机构的医务人员学习、运用和推广适宜的中医药技术方法。
支持事项
-/
def check_43f39eac41b4_17 : Rule := ⟨.support, "", none, "社区卫生服务中心、乡镇卫生院、社区卫生服务站、村卫生室及其他基层医疗机构的医务人员学习、运用和推广适宜的中医药技术方法"⟩
theorem rule_43f39eac41b4_17 (e : Evidence) (c : Claim) :
    review check_43f39eac41b4_17 e c = .matchesText ↔ applies check_43f39eac41b4_17 e c :=
  matches_iff check_43f39eac41b4_17 e c
example : tests check_43f39eac41b4_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十八条（节选）　鼓励和支持有条件的医疗机构和中医医师运用互联网等技术依法开展中医远程医疗、移动医疗、智慧医疗服务。
鼓励与支持事项
-/
def check_43f39eac41b4_18 : Rule := ⟨.both, "", some "有条件的", "医疗机构和中医医师运用互联网等技术依法开展中医远程医疗、移动医疗、智慧医疗服务"⟩
theorem rule_43f39eac41b4_18 (e : Evidence) (c : Claim) :
    review check_43f39eac41b4_18 e c = .matchesText ↔ applies check_43f39eac41b4_18 e c :=
  matches_iff check_43f39eac41b4_18 e c
example : tests check_43f39eac41b4_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十八条（节选）　鼓励社会组织和个人创作中医药文化和科普作品。
鼓励事项
-/
def check_43f39eac41b4_48 : Rule := ⟨.encourage, "", none, "社会组织和个人创作中医药文化和科普作品"⟩
theorem rule_43f39eac41b4_48 (e : Evidence) (c : Claim) :
    review check_43f39eac41b4_48 e c = .matchesText ↔ applies check_43f39eac41b4_48 e c :=
  matches_iff check_43f39eac41b4_48 e c
example : tests check_43f39eac41b4_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十八条（节选）　支持中原农谷常态化畅通人才引进绿色通道。
支持事项
-/
def check_1fe9cc259ca2_38 : Rule := ⟨.support, "", none, "中原农谷常态化畅通人才引进绿色通道"⟩
theorem rule_1fe9cc259ca2_38 (e : Evidence) (c : Claim) :
    review check_1fe9cc259ca2_38 e c = .matchesText ↔ applies check_1fe9cc259ca2_38 e c :=
  matches_iff check_1fe9cc259ca2_38 e c
example : tests check_1fe9cc259ca2_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十二条（节选）　支持将中原农谷优质企业纳入上市后备企业资源库重点培育。
支持事项
-/
def check_1fe9cc259ca2_42 : Rule := ⟨.support, "", none, "将中原农谷优质企业纳入上市后备企业资源库重点培育"⟩
theorem rule_1fe9cc259ca2_42 (e : Evidence) (c : Claim) :
    review check_1fe9cc259ca2_42 e c = .matchesText ↔ applies check_1fe9cc259ca2_42 e c :=
  matches_iff check_1fe9cc259ca2_42 e c
example : tests check_1fe9cc259ca2_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十四条（节选）　支持金融机构和地方金融组织依法为中小微企业提供以知识产权、数据资产、股权、原材料、半成品、成品、生产设备等为担保财产的担保融资。
支持事项
-/
def check_5c94361fb9ef_14 : Rule := ⟨.support, "", none, "金融机构和地方金融组织依法为中小微企业提供以知识产权、数据资产、股权、原材料、半成品、成品、生产设备等为担保财产的担保融资"⟩
theorem rule_5c94361fb9ef_14 (e : Evidence) (c : Claim) :
    review check_5c94361fb9ef_14 e c = .matchesText ↔ applies check_5c94361fb9ef_14 e c :=
  matches_iff check_5c94361fb9ef_14 e c
example : tests check_5c94361fb9ef_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十八条（节选）　支持公益二类事业单位公平参与承接政府购买服务。
支持事项
-/
def check_c5bf98457382_18 : Rule := ⟨.support, "", none, "公益二类事业单位公平参与承接政府购买服务"⟩
theorem rule_c5bf98457382_18 (e : Evidence) (c : Claim) :
    review check_c5bf98457382_18 e c = .matchesText ↔ applies check_c5bf98457382_18 e c :=
  matches_iff check_c5bf98457382_18 e c
example : tests check_c5bf98457382_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第二十条（节选）　鼓励金融机构为诚信经营、符合信用贷款条件的经营主体提供无担保信用贷款。
鼓励事项
-/
def check_691b26ad3739_20 : Rule := ⟨.encourage, "", none, "金融机构为诚信经营、符合信用贷款条件的经营主体提供无担保信用贷款"⟩
theorem rule_691b26ad3739_20 (e : Evidence) (c : Claim) :
    review check_691b26ad3739_20 e c = .matchesText ↔ applies check_691b26ad3739_20 e c :=
  matches_iff check_691b26ad3739_20 e c
example : tests check_691b26ad3739_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十八条（节选）　鼓励和支持在法治框架内积极探索优化营商环境的改革措施。
鼓励与支持事项
-/
def check_691b26ad3739_58 : Rule := ⟨.both, "", none, "在法治框架内积极探索优化营商环境的改革措施"⟩
theorem rule_691b26ad3739_58 (e : Evidence) (c : Claim) :
    review check_691b26ad3739_58 e c = .matchesText ↔ applies check_691b26ad3739_58 e c :=
  matches_iff check_691b26ad3739_58 e c
example : tests check_691b26ad3739_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十七条（节选）　鼓励、支持体育运动项目实行协会制和俱乐部制。
鼓励与支持事项
-/
def check_4568346432a9_27 : Rule := ⟨.both, "", none, "体育运动项目实行协会制和俱乐部制"⟩
theorem rule_4568346432a9_27 (e : Evidence) (c : Claim) :
    review check_4568346432a9_27 e c = .matchesText ↔ applies check_4568346432a9_27 e c :=
  matches_iff check_4568346432a9_27 e c
example : tests check_4568346432a9_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三十一条（节选）　鼓励社会各界采取多种形式培养体育竞技后备人才。
鼓励事项
-/
def check_4568346432a9_31 : Rule := ⟨.encourage, "", none, "社会各界采取多种形式培养体育竞技后备人才"⟩
theorem rule_4568346432a9_31 (e : Evidence) (c : Claim) :
    review check_4568346432a9_31 e c = .matchesText ↔ applies check_4568346432a9_31 e c :=
  matches_iff check_4568346432a9_31 e c
example : tests check_4568346432a9_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三十六条（节选）　鼓励、支持发展少林武术、太极拳等具有本省特色的体育赛事和产业。
鼓励与支持事项
-/
def check_4568346432a9_36 : Rule := ⟨.both, "", none, "发展少林武术、太极拳等具有本省特色的体育赛事和产业"⟩
theorem rule_4568346432a9_36 (e : Evidence) (c : Claim) :
    review check_4568346432a9_36 e c = .matchesText ↔ applies check_4568346432a9_36 e c :=
  matches_iff check_4568346432a9_36 e c
example : tests check_4568346432a9_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第四十六条（节选）　鼓励国家机关、学校等单位向公众开放内部的体育设施。
鼓励事项
-/
def check_4568346432a9_46 : Rule := ⟨.encourage, "", none, "国家机关、学校等单位向公众开放内部的体育设施"⟩
theorem rule_4568346432a9_46 (e : Evidence) (c : Claim) :
    review check_4568346432a9_46 e c = .matchesText ↔ applies check_4568346432a9_46 e c :=
  matches_iff check_4568346432a9_46 e c
example : tests check_4568346432a9_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第四十八条（节选）　鼓励企业事业单位、社会团体和公民等社会力量投资体育场地设施项目建设。
鼓励事项
-/
def check_4568346432a9_48 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体和公民等社会力量投资体育场地设施项目建设"⟩
theorem rule_4568346432a9_48 (e : Evidence) (c : Claim) :
    review check_4568346432a9_48 e c = .matchesText ↔ applies check_4568346432a9_48 e c :=
  matches_iff check_4568346432a9_48 e c
example : tests check_4568346432a9_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十七条（节选）　鼓励供销合作社行业协会积极参与标准制定、政策咨询和市场服务等。
鼓励事项
-/
def check_c61d383ebe2d_27 : Rule := ⟨.encourage, "", none, "供销合作社行业协会积极参与标准制定、政策咨询和市场服务等"⟩
theorem rule_c61d383ebe2d_27 (e : Evidence) (c : Claim) :
    review check_c61d383ebe2d_27 e c = .matchesText ↔ applies check_c61d383ebe2d_27 e c :=
  matches_iff check_c61d383ebe2d_27 e c
example : tests check_c61d383ebe2d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第五条（节选）　鼓励研究开发机构、高等院校等组织和个人以多种形式与企业结合实施科技成果转化。
鼓励事项
-/
def check_42ea0b1b1720_5 : Rule := ⟨.encourage, "", none, "研究开发机构、高等院校等组织和个人以多种形式与企业结合实施科技成果转化"⟩
theorem rule_42ea0b1b1720_5 (e : Evidence) (c : Claim) :
    review check_42ea0b1b1720_5 e c = .matchesText ↔ applies check_42ea0b1b1720_5 e c :=
  matches_iff check_42ea0b1b1720_5 e c
example : tests check_42ea0b1b1720_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十八条（节选）　鼓励创业投资机构投资科技成果转化项目。
鼓励事项
-/
def check_42ea0b1b1720_28 : Rule := ⟨.encourage, "", none, "创业投资机构投资科技成果转化项目"⟩
theorem rule_42ea0b1b1720_28 (e : Evidence) (c : Claim) :
    review check_42ea0b1b1720_28 e c = .matchesText ↔ applies check_42ea0b1b1720_28 e c :=
  matches_iff check_42ea0b1b1720_28 e c
example : tests check_42ea0b1b1720_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十四条（节选）　鼓励保险机构根据高新技术产业发展的需要开发保险品种。
鼓励事项
-/
def check_5e5278600723_44 : Rule := ⟨.encourage, "", none, "保险机构根据高新技术产业发展的需要开发保险品种"⟩
theorem rule_5e5278600723_44 (e : Evidence) (c : Claim) :
    review check_5e5278600723_44 e c = .matchesText ↔ applies check_5e5278600723_44 e c :=
  matches_iff check_5e5278600723_44 e c
example : tests check_5e5278600723_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十五条（节选）　鼓励县（市、区）人民政府设立创业投资引导基金。
鼓励事项
-/
def check_5e5278600723_45 : Rule := ⟨.encourage, "", none, "县（市、区）人民政府设立创业投资引导基金"⟩
theorem rule_5e5278600723_45 (e : Evidence) (c : Claim) :
    review check_5e5278600723_45 e c = .matchesText ↔ applies check_5e5278600723_45 e c :=
  matches_iff check_5e5278600723_45 e c
example : tests check_5e5278600723_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第九条（节选）　鼓励居民住宅区根据实际情况安装相应的技防系统。
鼓励事项
-/
def check_c5560bdb8e23_9 : Rule := ⟨.encourage, "", none, "居民住宅区根据实际情况安装相应的技防系统"⟩
theorem rule_c5560bdb8e23_9 (e : Evidence) (c : Claim) :
    review check_c5560bdb8e23_9 e c = .matchesText ↔ applies check_c5560bdb8e23_9 e c :=
  matches_iff check_c5560bdb8e23_9 e c
example : tests check_c5560bdb8e23_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第二十八条（节选）　鼓励公共文化设施提供夜间文化服务或者采取其他方式延长开放时间。
鼓励事项
-/
def check_b66457cdcfc8_28 : Rule := ⟨.encourage, "", none, "公共文化设施提供夜间文化服务或者采取其他方式延长开放时间"⟩
theorem rule_b66457cdcfc8_28 (e : Evidence) (c : Claim) :
    review check_b66457cdcfc8_28 e c = .matchesText ↔ applies check_b66457cdcfc8_28 e c :=
  matches_iff check_b66457cdcfc8_28 e c
example : tests check_b66457cdcfc8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第二十九条（节选）　鼓励机关、学校和其他企业事业单位的文化体育设施向社会公众开放。
鼓励事项
-/
def check_b66457cdcfc8_29 : Rule := ⟨.encourage, "", none, "机关、学校和其他企业事业单位的文化体育设施向社会公众开放"⟩
theorem rule_b66457cdcfc8_29 (e : Evidence) (c : Claim) :
    review check_b66457cdcfc8_29 e c = .matchesText ↔ applies check_b66457cdcfc8_29 e c :=
  matches_iff check_b66457cdcfc8_29 e c
example : tests check_b66457cdcfc8_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第五十三条（节选）　鼓励公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆等公共文化场所开展文化创意产品研发。
鼓励事项
-/
def check_b66457cdcfc8_53 : Rule := ⟨.encourage, "", none, "公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆等公共文化场所开展文化创意产品研发"⟩
theorem rule_b66457cdcfc8_53 (e : Evidence) (c : Claim) :
    review check_b66457cdcfc8_53 e c = .matchesText ↔ applies check_b66457cdcfc8_53 e c :=
  matches_iff check_b66457cdcfc8_53 e c
example : tests check_b66457cdcfc8_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第九条（节选）　支持家庭承担养老功能。
支持事项
-/
def check_6c7ad6bbc85f_9 : Rule := ⟨.support, "", none, "家庭承担养老功能"⟩
theorem rule_6c7ad6bbc85f_9 (e : Evidence) (c : Claim) :
    review check_6c7ad6bbc85f_9 e c = .matchesText ↔ applies check_6c7ad6bbc85f_9 e c :=
  matches_iff check_6c7ad6bbc85f_9 e c
example : tests check_6c7ad6bbc85f_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五十条（节选）　支持医师、护士和退休医务人员到养老机构内设置的医疗卫生机构执业。
支持事项
-/
def check_6c7ad6bbc85f_50 : Rule := ⟨.support, "", none, "医师、护士和退休医务人员到养老机构内设置的医疗卫生机构执业"⟩
theorem rule_6c7ad6bbc85f_50 (e : Evidence) (c : Claim) :
    review check_6c7ad6bbc85f_50 e c = .matchesText ↔ applies check_6c7ad6bbc85f_50 e c :=
  matches_iff check_6c7ad6bbc85f_50 e c
example : tests check_6c7ad6bbc85f_50 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十三条（节选）　鼓励商业保险机构对军人、军人家属和烈士、因公牺牲军人、病故军人的遗属购买非专属保险产品给予适度优惠。
鼓励事项
-/
def check_8de74ae6bae2_23 : Rule := ⟨.encourage, "", none, "商业保险机构对军人、军人家属和烈士、因公牺牲军人、病故军人的遗属购买非专属保险产品给予适度优惠"⟩
theorem rule_8de74ae6bae2_23 (e : Evidence) (c : Claim) :
    review check_8de74ae6bae2_23 e c = .matchesText ↔ applies check_8de74ae6bae2_23 e c :=
  matches_iff check_8de74ae6bae2_23 e c
example : tests check_8de74ae6bae2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十九条（节选）　鼓励有关院校和各类职业技能培训机构为农业机械使用、维修、管理等人员提供培训服务。
鼓励事项
-/
def check_479d8f8e07ee_29 : Rule := ⟨.encourage, "", none, "有关院校和各类职业技能培训机构为农业机械使用、维修、管理等人员提供培训服务"⟩
theorem rule_479d8f8e07ee_29 (e : Evidence) (c : Claim) :
    review check_479d8f8e07ee_29 e c = .matchesText ↔ applies check_479d8f8e07ee_29 e c :=
  matches_iff check_479d8f8e07ee_29 e c
example : tests check_479d8f8e07ee_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十四条（节选）　支持农村集体经济组织、家庭农场领办创办或者加入农民专业合作社。
支持事项
-/
def check_7d6005b5c16f_14 : Rule := ⟨.support, "", none, "农村集体经济组织、家庭农场领办创办或者加入农民专业合作社"⟩
theorem rule_7d6005b5c16f_14 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_14 e c = .matchesText ↔ applies check_7d6005b5c16f_14 e c :=
  matches_iff check_7d6005b5c16f_14 e c
example : tests check_7d6005b5c16f_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十八条（节选）　支持高等学校、职业学校和科研院所与农民专业合作社开展技术合作。
支持事项
-/
def check_7d6005b5c16f_48 : Rule := ⟨.support, "", none, "高等学校、职业学校和科研院所与农民专业合作社开展技术合作"⟩
theorem rule_7d6005b5c16f_48 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_48 e c = .matchesText ↔ applies check_7d6005b5c16f_48 e c :=
  matches_iff check_7d6005b5c16f_48 e c
example : tests check_7d6005b5c16f_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十九条（节选）　鼓励和支持高等学校、职业学校毕业生和其他管理、技术人员到农民专业合作社就业。
鼓励与支持事项
-/
def check_7d6005b5c16f_49 : Rule := ⟨.both, "", none, "高等学校、职业学校毕业生和其他管理、技术人员到农民专业合作社就业"⟩
theorem rule_7d6005b5c16f_49 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_49 e c = .matchesText ↔ applies check_7d6005b5c16f_49 e c :=
  matches_iff check_7d6005b5c16f_49 e c
example : tests check_7d6005b5c16f_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十一条（节选）　支持省医学科学院建设研究生院。
支持事项
-/
def check_724feb0f9d73_41 : Rule := ⟨.support, "", none, "省医学科学院建设研究生院"⟩
theorem rule_724feb0f9d73_41 (e : Evidence) (c : Claim) :
    review check_724feb0f9d73_41 e c = .matchesText ↔ applies check_724feb0f9d73_41 e c :=
  matches_iff check_724feb0f9d73_41 e c
example : tests check_724feb0f9d73_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第四条（节选）　鼓励和支持社会各界以捐赠、资助等方式参与历史文化名城的保护工作。
鼓励与支持事项
-/
def check_053fc9e6f8cb_4 : Rule := ⟨.both, "", none, "社会各界以捐赠、资助等方式参与历史文化名城的保护工作"⟩
theorem rule_053fc9e6f8cb_4 (e : Evidence) (c : Claim) :
    review check_053fc9e6f8cb_4 e c = .matchesText ↔ applies check_053fc9e6f8cb_4 e c :=
  matches_iff check_053fc9e6f8cb_4 e c
example : tests check_053fc9e6f8cb_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第九条（节选）　鼓励高等院校和中等专业学校毕业生、社会团体和企业事业单位的科技人员、离休退休和非在职的科技人员创办、领办民营科技企业或到民营科技企业工作。
鼓励事项
-/
def check_dbcb42a5546b_9 : Rule := ⟨.encourage, "", none, "高等院校和中等专业学校毕业生、社会团体和企业事业单位的科技人员、离休退休和非在职的科技人员创办、领办民营科技企业或到民营科技企业工作"⟩
theorem rule_dbcb42a5546b_9 (e : Evidence) (c : Claim) :
    review check_dbcb42a5546b_9 e c = .matchesText ↔ applies check_dbcb42a5546b_9 e c :=
  matches_iff check_dbcb42a5546b_9 e c
example : tests check_dbcb42a5546b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第八条（节选）　鼓励养老服务机构开办老年食堂并向周边社区开放。
鼓励事项
-/
def check_29f7a5152ef7_8 : Rule := ⟨.encourage, "", none, "养老服务机构开办老年食堂并向周边社区开放"⟩
theorem rule_29f7a5152ef7_8 (e : Evidence) (c : Claim) :
    review check_29f7a5152ef7_8 e c = .matchesText ↔ applies check_29f7a5152ef7_8 e c :=
  matches_iff check_29f7a5152ef7_8 e c
example : tests check_29f7a5152ef7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十条（节选）　支持老年助餐服务场所运营主体利用物流网络提供送餐服务。
支持事项
-/
def check_29f7a5152ef7_10 : Rule := ⟨.support, "", none, "老年助餐服务场所运营主体利用物流网络提供送餐服务"⟩
theorem rule_29f7a5152ef7_10 (e : Evidence) (c : Claim) :
    review check_29f7a5152ef7_10 e c = .matchesText ↔ applies check_29f7a5152ef7_10 e c :=
  matches_iff check_29f7a5152ef7_10 e c
example : tests check_29f7a5152ef7_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十四条（节选）　鼓励金融机构为老年助餐服务场所运营主体提供结算、贷款等优惠。
鼓励事项
-/
def check_29f7a5152ef7_14 : Rule := ⟨.encourage, "", none, "金融机构为老年助餐服务场所运营主体提供结算、贷款等优惠"⟩
theorem rule_29f7a5152ef7_14 (e : Evidence) (c : Claim) :
    review check_29f7a5152ef7_14 e c = .matchesText ↔ applies check_29f7a5152ef7_14 e c :=
  matches_iff check_29f7a5152ef7_14 e c
example : tests check_29f7a5152ef7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十五条（节选）　鼓励单位和个人向当地人民政府及相关部门提供地质灾害前兆信息。
鼓励事项
-/
def check_c9dd69faef50_25 : Rule := ⟨.encourage, "", none, "单位和个人向当地人民政府及相关部门提供地质灾害前兆信息"⟩
theorem rule_c9dd69faef50_25 (e : Evidence) (c : Claim) :
    review check_c9dd69faef50_25 e c = .matchesText ↔ applies check_c9dd69faef50_25 e c :=
  matches_iff check_c9dd69faef50_25 e c
example : tests check_c9dd69faef50_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第六条（节选）　鼓励境内外单位和个人对基本农田农业开发的各项事业进行投资。
鼓励事项
-/
def check_f35c2731f1ab_6 : Rule := ⟨.encourage, "", none, "境内外单位和个人对基本农田农业开发的各项事业进行投资"⟩
theorem rule_f35c2731f1ab_6 (e : Evidence) (c : Claim) :
    review check_f35c2731f1ab_6 e c = .matchesText ↔ applies check_f35c2731f1ab_6 e c :=
  matches_iff check_f35c2731f1ab_6 e c
example : tests check_f35c2731f1ab_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第三十条（节选）　各级人民政府支持开发适合基层应用的医疗卫生技术。
支持事项
-/
def check_d03b0556b916_30 : Rule := ⟨.support, "各级人民政府", none, "开发适合基层应用的医疗卫生技术"⟩
theorem rule_d03b0556b916_30 (e : Evidence) (c : Claim) :
    review check_d03b0556b916_30 e c = .matchesText ↔ applies check_d03b0556b916_30 e c :=
  matches_iff check_d03b0556b916_30 e c
example : tests check_d03b0556b916_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第三十一条（节选）　鼓励社会力量举办的医疗卫生机构参与医疗服务合作机制。
鼓励事项
-/
def check_d03b0556b916_31 : Rule := ⟨.encourage, "", none, "社会力量举办的医疗卫生机构参与医疗服务合作机制"⟩
theorem rule_d03b0556b916_31 (e : Evidence) (c : Claim) :
    review check_d03b0556b916_31 e c = .matchesText ↔ applies check_d03b0556b916_31 e c :=
  matches_iff check_d03b0556b916_31 e c
example : tests check_d03b0556b916_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四十六条（节选）　鼓励学校开展教科书循环使用工作。
鼓励事项
-/
def check_4f5560a58513_46 : Rule := ⟨.encourage, "", none, "学校开展教科书循环使用工作"⟩
theorem rule_4f5560a58513_46 (e : Evidence) (c : Claim) :
    review check_4f5560a58513_46 e c = .matchesText ↔ applies check_4f5560a58513_46 e c :=
  matches_iff check_4f5560a58513_46 e c
example : tests check_4f5560a58513_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十一条（节选）　鼓励到小城镇和示范区兴办乡镇企业。
鼓励事项
-/
def check_40d2b33f9872_21 : Rule := ⟨.encourage, "", none, "到小城镇和示范区兴办乡镇企业"⟩
theorem rule_40d2b33f9872_21 (e : Evidence) (c : Claim) :
    review check_40d2b33f9872_21 e c = .matchesText ↔ applies check_40d2b33f9872_21 e c :=
  matches_iff check_40d2b33f9872_21 e c
example : tests check_40d2b33f9872_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十五条（节选）　鼓励乡镇企业依法利用多种形式筹集资金；
鼓励事项
-/
def check_40d2b33f9872_25 : Rule := ⟨.encourage, "", none, "乡镇企业依法利用多种形式筹集资金"⟩
theorem rule_40d2b33f9872_25 (e : Evidence) (c : Claim) :
    review check_40d2b33f9872_25 e c = .matchesText ↔ applies check_40d2b33f9872_25 e c :=
  matches_iff check_40d2b33f9872_25 e c
example : tests check_40d2b33f9872_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第六条（节选）　鼓励和支持农业劳动者参与农业技术推广活动。
鼓励与支持事项
-/
def check_961dcc051eac_6 : Rule := ⟨.both, "", none, "农业劳动者参与农业技术推广活动"⟩
theorem rule_961dcc051eac_6 (e : Evidence) (c : Claim) :
    review check_961dcc051eac_6 e c = .matchesText ↔ applies check_961dcc051eac_6 e c :=
  matches_iff check_961dcc051eac_6 e c
example : tests check_961dcc051eac_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第九条（节选）　鼓励台湾同胞投资者用投资获得的收益进行再投资。
鼓励事项
-/
def check_2ff30bc3e53e_9 : Rule := ⟨.encourage, "", none, "台湾同胞投资者用投资获得的收益进行再投资"⟩
theorem rule_2ff30bc3e53e_9 (e : Evidence) (c : Claim) :
    review check_2ff30bc3e53e_9 e c = .matchesText ↔ applies check_2ff30bc3e53e_9 e c :=
  matches_iff check_2ff30bc3e53e_9 e c
example : tests check_2ff30bc3e53e_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第二十六条（节选）　鼓励社会主体依法参与土地综合整治。
鼓励事项
-/
def check_c587b7d92cc5_26 : Rule := ⟨.encourage, "", none, "社会主体依法参与土地综合整治"⟩
theorem rule_c587b7d92cc5_26 (e : Evidence) (c : Claim) :
    review check_c587b7d92cc5_26 e c = .matchesText ↔ applies check_c587b7d92cc5_26 e c :=
  matches_iff check_c587b7d92cc5_26 e c
example : tests check_c587b7d92cc5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第十二条（节选）　鼓励取得较高学历层次的教师到学历层次要求较低的学校任教。
鼓励事项
-/
def check_4b1068a9293d_12 : Rule := ⟨.encourage, "", none, "取得较高学历层次的教师到学历层次要求较低的学校任教"⟩
theorem rule_4b1068a9293d_12 (e : Evidence) (c : Claim) :
    review check_4b1068a9293d_12 e c = .matchesText ↔ applies check_4b1068a9293d_12 e c :=
  matches_iff check_4b1068a9293d_12 e c
example : tests check_4b1068a9293d_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第九条（节选）　鼓励志愿者参与文物保护工作。
鼓励事项
-/
def check_25ba3f7da0ea_9 : Rule := ⟨.encourage, "", none, "志愿者参与文物保护工作"⟩
theorem rule_25ba3f7da0ea_9 (e : Evidence) (c : Claim) :
    review check_25ba3f7da0ea_9 e c = .matchesText ↔ applies check_25ba3f7da0ea_9 e c :=
  matches_iff check_25ba3f7da0ea_9 e c
example : tests check_25ba3f7da0ea_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十一条（节选）　鼓励单位和个人通过承包、拍卖、租赁等形式在宜林荒山荒地及村旁、水旁、路旁和村内隙地上按照当地人民政府的造林规划造林。
鼓励事项
-/
def check_e22dfacb51db_31 : Rule := ⟨.encourage, "", none, "单位和个人通过承包、拍卖、租赁等形式在宜林荒山荒地及村旁、水旁、路旁和村内隙地上按照当地人民政府的造林规划造林"⟩
theorem rule_e22dfacb51db_31 (e : Evidence) (c : Claim) :
    review check_e22dfacb51db_31 e c = .matchesText ↔ applies check_e22dfacb51db_31 e c :=
  matches_iff check_e22dfacb51db_31 e c
example : tests check_e22dfacb51db_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十五条（节选）　鼓励、支持社会力量开办聋儿听力语言训练班。
鼓励与支持事项
-/
def check_69a281abd2c7_15 : Rule := ⟨.both, "", none, "社会力量开办聋儿听力语言训练班"⟩
theorem rule_69a281abd2c7_15 (e : Evidence) (c : Claim) :
    review check_69a281abd2c7_15 e c = .matchesText ↔ applies check_69a281abd2c7_15 e c :=
  matches_iff check_69a281abd2c7_15 e c
example : tests check_69a281abd2c7_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十六条（节选）　支持、鼓励社会力量兴办残疾人福利企业、盲人按摩机构和其他福利性单位。
鼓励与支持事项
-/
def check_69a281abd2c7_26 : Rule := ⟨.both, "", none, "社会力量兴办残疾人福利企业、盲人按摩机构和其他福利性单位"⟩
theorem rule_69a281abd2c7_26 (e : Evidence) (c : Claim) :
    review check_69a281abd2c7_26 e c = .matchesText ↔ applies check_69a281abd2c7_26 e c :=
  matches_iff check_69a281abd2c7_26 e c
example : tests check_69a281abd2c7_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十条（节选）　鼓励乡镇企业、各类经济组织和有专门技能的人员带动残疾人发展生产。
鼓励事项
-/
def check_69a281abd2c7_30 : Rule := ⟨.encourage, "", none, "乡镇企业、各类经济组织和有专门技能的人员带动残疾人发展生产"⟩
theorem rule_69a281abd2c7_30 (e : Evidence) (c : Claim) :
    review check_69a281abd2c7_30 e c = .matchesText ↔ applies check_69a281abd2c7_30 e c :=
  matches_iff check_69a281abd2c7_30 e c
example : tests check_69a281abd2c7_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第四条（节选）　鼓励和支持依法开发、利用、节约、保护水资源和防治水害的各项事业。
鼓励与支持事项
-/
def check_3241d34b8d9a_4 : Rule := ⟨.both, "", none, "依法开发、利用、节约、保护水资源和防治水害的各项事业"⟩
theorem rule_3241d34b8d9a_4 (e : Evidence) (c : Claim) :
    review check_3241d34b8d9a_4 e c = .matchesText ↔ applies check_3241d34b8d9a_4 e c :=
  matches_iff check_3241d34b8d9a_4 e c
example : tests check_3241d34b8d9a_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九条（节选）　鼓励、支持单位和个人参与黄河流域生态保护和高质量发展相关活动。
鼓励与支持事项
-/
def check_4cc19201a494_9 : Rule := ⟨.both, "", none, "单位和个人参与黄河流域生态保护和高质量发展相关活动"⟩
theorem rule_4cc19201a494_9 (e : Evidence) (c : Claim) :
    review check_4cc19201a494_9 e c = .matchesText ↔ applies check_4cc19201a494_9 e c :=
  matches_iff check_4cc19201a494_9 e c
example : tests check_4cc19201a494_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十一条（节选）　鼓励和支持在黄河流域开展用水权市场化交易。
鼓励与支持事项
-/
def check_4cc19201a494_61 : Rule := ⟨.both, "", none, "在黄河流域开展用水权市场化交易"⟩
theorem rule_4cc19201a494_61 (e : Evidence) (c : Claim) :
    review check_4cc19201a494_61 e c = .matchesText ↔ applies check_4cc19201a494_61 e c :=
  matches_iff check_4cc19201a494_61 e c
example : tests check_4cc19201a494_61 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第十二条（节选）　鼓励和支持高校毕业生到城乡基层、非公有制企业和中小企业就业。
鼓励与支持事项
-/
def check_c4e74e50d9c5_12 : Rule := ⟨.both, "", none, "高校毕业生到城乡基层、非公有制企业和中小企业就业"⟩
theorem rule_c4e74e50d9c5_12 (e : Evidence) (c : Claim) :
    review check_c4e74e50d9c5_12 e c = .matchesText ↔ applies check_c4e74e50d9c5_12 e c :=
  matches_iff check_c4e74e50d9c5_12 e c
example : tests check_c4e74e50d9c5_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第二十四条（节选）　支持开发区与行政事业单位之间依法开展人才流动。
支持事项
-/
def check_1674a4dea68b_24 : Rule := ⟨.support, "", none, "开发区与行政事业单位之间依法开展人才流动"⟩
theorem rule_1674a4dea68b_24 (e : Evidence) (c : Claim) :
    review check_1674a4dea68b_24 e c = .matchesText ↔ applies check_1674a4dea68b_24 e c :=
  matches_iff check_1674a4dea68b_24 e c
example : tests check_1674a4dea68b_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十一条（节选）　县级以上人民政府支持开发区建立创新容错机制。
支持事项
-/
def check_1674a4dea68b_61 : Rule := ⟨.support, "县级以上人民政府", none, "开发区建立创新容错机制"⟩
theorem rule_1674a4dea68b_61 (e : Evidence) (c : Claim) :
    review check_1674a4dea68b_61 e c = .matchesText ↔ applies check_1674a4dea68b_61 e c :=
  matches_iff check_1674a4dea68b_61 e c
example : tests check_1674a4dea68b_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第六条（节选）　鼓励社会各界和广大公民参加志愿服务活动。
鼓励事项
-/
def check_e57ef731a3a7_6 : Rule := ⟨.encourage, "", none, "社会各界和广大公民参加志愿服务活动"⟩
theorem rule_e57ef731a3a7_6 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_6 e c = .matchesText ↔ applies check_e57ef731a3a7_6 e c :=
  matches_iff check_e57ef731a3a7_6 e c
example : tests check_e57ef731a3a7_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第八条（节选）　鼓励未成年人的父母或者其他监护人与未成年人共同参加志愿服务活动。
鼓励事项
-/
def check_e57ef731a3a7_8 : Rule := ⟨.encourage, "", none, "未成年人的父母或者其他监护人与未成年人共同参加志愿服务活动"⟩
theorem rule_e57ef731a3a7_8 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_8 e c = .matchesText ↔ applies check_e57ef731a3a7_8 e c :=
  matches_iff check_e57ef731a3a7_8 e c
example : tests check_e57ef731a3a7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十八条（节选）　鼓励和支持教育、科技、文化旅游、卫生健康、农业农村、交通运输、社会保障、生态环境等部门组织有专业知识技能的志愿者开展专业志愿服务活动。
鼓励与支持事项
-/
def check_e57ef731a3a7_28 : Rule := ⟨.both, "", none, "教育、科技、文化旅游、卫生健康、农业农村、交通运输、社会保障、生态环境等部门组织有专业知识技能的志愿者开展专业志愿服务活动"⟩
theorem rule_e57ef731a3a7_28 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_28 e c = .matchesText ↔ applies check_e57ef731a3a7_28 e c :=
  matches_iff check_e57ef731a3a7_28 e c
example : tests check_e57ef731a3a7_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十五条（节选）　鼓励和支持企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励与支持事项
-/
def check_e57ef731a3a7_35 : Rule := ⟨.both, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_e57ef731a3a7_35 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_35 e c = .matchesText ↔ applies check_e57ef731a3a7_35 e c :=
  matches_iff check_e57ef731a3a7_35 e c
example : tests check_e57ef731a3a7_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十九条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_e57ef731a3a7_39 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_e57ef731a3a7_39 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_39 e c = .matchesText ↔ applies check_e57ef731a3a7_39 e c :=
  matches_iff check_e57ef731a3a7_39 e c
example : tests check_e57ef731a3a7_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十五条（节选）　支持有条件的企业依法设立扶贫公益基金和开展扶贫公益信托。
支持事项
-/
def check_67d22869f36d_35 : Rule := ⟨.support, "", some "有条件的", "企业依法设立扶贫公益基金和开展扶贫公益信托"⟩
theorem rule_67d22869f36d_35 (e : Evidence) (c : Claim) :
    review check_67d22869f36d_35 e c = .matchesText ↔ applies check_67d22869f36d_35 e c :=
  matches_iff check_67d22869f36d_35 e c
example : tests check_67d22869f36d_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十八条（节选）　鼓励、支持大中专毕业生到贫困地区创业就业。
鼓励与支持事项
-/
def check_67d22869f36d_38 : Rule := ⟨.both, "", none, "大中专毕业生到贫困地区创业就业"⟩
theorem rule_67d22869f36d_38 (e : Evidence) (c : Claim) :
    review check_67d22869f36d_38 e c = .matchesText ↔ applies check_67d22869f36d_38 e c :=
  matches_iff check_67d22869f36d_38 e c
example : tests check_67d22869f36d_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第六条（节选）　鼓励、支持学生及其家长、社会组织、社会公众依法有序参与教育督导活动。
鼓励与支持事项
-/
def check_7fe741706a5f_6 : Rule := ⟨.both, "", none, "学生及其家长、社会组织、社会公众依法有序参与教育督导活动"⟩
theorem rule_7fe741706a5f_6 (e : Evidence) (c : Claim) :
    review check_7fe741706a5f_6 e c = .matchesText ↔ applies check_7fe741706a5f_6 e c :=
  matches_iff check_7fe741706a5f_6 e c
example : tests check_7fe741706a5f_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十六条（节选）　支持开展扶贫、济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等各类慈善公益活动。
支持事项
-/
def check_ac54bbdeaf28_26 : Rule := ⟨.support, "", none, "开展扶贫、济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等各类慈善公益活动"⟩
theorem rule_ac54bbdeaf28_26 (e : Evidence) (c : Claim) :
    review check_ac54bbdeaf28_26 e c = .matchesText ↔ applies check_ac54bbdeaf28_26 e c :=
  matches_iff check_ac54bbdeaf28_26 e c
example : tests check_ac54bbdeaf28_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十九条（节选）　鼓励单位、个人开展中华优秀传统文化、红色文化、社会主义先进文化传播和科学普及活动。
鼓励事项
-/
def check_ac54bbdeaf28_29 : Rule := ⟨.encourage, "", none, "单位、个人开展中华优秀传统文化、红色文化、社会主义先进文化传播和科学普及活动"⟩
theorem rule_ac54bbdeaf28_29 (e : Evidence) (c : Claim) :
    review check_ac54bbdeaf28_29 e c = .matchesText ↔ applies check_ac54bbdeaf28_29 e c :=
  matches_iff check_ac54bbdeaf28_29 e c
example : tests check_ac54bbdeaf28_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十四条（节选）　鼓励机关、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等。
鼓励事项
-/
def check_ac54bbdeaf28_34 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等"⟩
theorem rule_ac54bbdeaf28_34 (e : Evidence) (c : Claim) :
    review check_ac54bbdeaf28_34 e c = .matchesText ↔ applies check_ac54bbdeaf28_34 e c :=
  matches_iff check_ac54bbdeaf28_34 e c
example : tests check_ac54bbdeaf28_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十八条（节选）　鼓励机关、企业事业单位和其他社会组织对其职工、成员的文明行为进行奖励。
鼓励事项
-/
def check_ac54bbdeaf28_38 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和其他社会组织对其职工、成员的文明行为进行奖励"⟩
theorem rule_ac54bbdeaf28_38 (e : Evidence) (c : Claim) :
    review check_ac54bbdeaf28_38 e c = .matchesText ↔ applies check_ac54bbdeaf28_38 e c :=
  matches_iff check_ac54bbdeaf28_38 e c
example : tests check_ac54bbdeaf28_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四十三条（节选）　鼓励和支持公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作。
鼓励与支持事项
-/
def check_ac54bbdeaf28_43 : Rule := ⟨.both, "", none, "公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作"⟩
theorem rule_ac54bbdeaf28_43 (e : Evidence) (c : Claim) :
    review check_ac54bbdeaf28_43 e c = .matchesText ↔ applies check_ac54bbdeaf28_43 e c :=
  matches_iff check_ac54bbdeaf28_43 e c
example : tests check_ac54bbdeaf28_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第二十二条（节选）　鼓励旅游经营者开发自驾旅游产品。
鼓励事项
-/
def check_3a12a0ee0679_22 : Rule := ⟨.encourage, "", none, "旅游经营者开发自驾旅游产品"⟩
theorem rule_3a12a0ee0679_22 (e : Evidence) (c : Claim) :
    review check_3a12a0ee0679_22 e c = .matchesText ↔ applies check_3a12a0ee0679_22 e c :=
  matches_iff check_3a12a0ee0679_22 e c
example : tests check_3a12a0ee0679_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第八条（节选）　鼓励企业、社会团体、产业组织和教育、科研机构等开展或者参与标准化工作。
鼓励事项
-/
def check_e1751eec006a_8 : Rule := ⟨.encourage, "", none, "企业、社会团体、产业组织和教育、科研机构等开展或者参与标准化工作"⟩
theorem rule_e1751eec006a_8 (e : Evidence) (c : Claim) :
    review check_e1751eec006a_8 e c = .matchesText ↔ applies check_e1751eec006a_8 e c :=
  matches_iff check_e1751eec006a_8 e c
example : tests check_e1751eec006a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十九条（节选）　支持消费者和中小企业代表参与团体标准制定。
支持事项
-/
def check_e1751eec006a_19 : Rule := ⟨.support, "", none, "消费者和中小企业代表参与团体标准制定"⟩
theorem rule_e1751eec006a_19 (e : Evidence) (c : Claim) :
    review check_e1751eec006a_19 e c = .matchesText ↔ applies check_e1751eec006a_19 e c :=
  matches_iff check_e1751eec006a_19 e c
example : tests check_e1751eec006a_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十一条（节选）　鼓励和支持部门档案馆、企业事业单位档案馆向社会开放档案。
鼓励与支持事项
-/
def check_072672fd3846_31 : Rule := ⟨.both, "", none, "部门档案馆、企业事业单位档案馆向社会开放档案"⟩
theorem rule_072672fd3846_31 (e : Evidence) (c : Claim) :
    review check_072672fd3846_31 e c = .matchesText ↔ applies check_072672fd3846_31 e c :=
  matches_iff check_072672fd3846_31 e c
example : tests check_072672fd3846_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十一条（节选）　鼓励和支持有条件的档案馆（室）建设数字档案馆（室）。
鼓励与支持事项
-/
def check_072672fd3846_51 : Rule := ⟨.both, "", some "有条件的", "档案馆（室）建设数字档案馆（室）"⟩
theorem rule_072672fd3846_51 (e : Evidence) (c : Claim) :
    review check_072672fd3846_51 e c = .matchesText ↔ applies check_072672fd3846_51 e c :=
  matches_iff check_072672fd3846_51 e c
example : tests check_072672fd3846_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过保险形式防御气象灾害风险。
鼓励事项
-/
def check_c040931188e8_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过保险形式防御气象灾害风险"⟩
theorem rule_c040931188e8_7 (e : Evidence) (c : Claim) :
    review check_c040931188e8_7 e c = .matchesText ↔ applies check_c040931188e8_7 e c :=
  matches_iff check_c040931188e8_7 e c
example : tests check_c040931188e8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第八条（节选）　支持符合条件的志愿者参与法律援助工作。
支持事项
-/
def check_72ee10df47e5_8 : Rule := ⟨.support, "", some "符合条件的", "志愿者参与法律援助工作"⟩
theorem rule_72ee10df47e5_8 (e : Evidence) (c : Claim) :
    review check_72ee10df47e5_8 e c = .matchesText ↔ applies check_72ee10df47e5_8 e c :=
  matches_iff check_72ee10df47e5_8 e c
example : tests check_72ee10df47e5_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第七条（节选）　鼓励、支持社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动。
鼓励与支持事项
-/
def check_c61207ddad50_7 : Rule := ⟨.both, "", none, "社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动"⟩
theorem rule_c61207ddad50_7 (e : Evidence) (c : Claim) :
    review check_c61207ddad50_7 e c = .matchesText ↔ applies check_c61207ddad50_7 e c :=
  matches_iff check_c61207ddad50_7 e c
example : tests check_c61207ddad50_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十六条（节选）　鼓励煤矿企业进行复采或者开采极薄煤层和边角残煤。
鼓励事项
-/
def check_8ea8d7d183af_16 : Rule := ⟨.encourage, "", none, "煤矿企业进行复采或者开采极薄煤层和边角残煤"⟩
theorem rule_8ea8d7d183af_16 (e : Evidence) (c : Claim) :
    review check_8ea8d7d183af_16 e c = .matchesText ↔ applies check_8ea8d7d183af_16 e c :=
  matches_iff check_8ea8d7d183af_16 e c
example : tests check_8ea8d7d183af_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十七条（节选）　鼓励燃气经营企业和燃气用户投保相关责任保险。
鼓励事项
-/
def check_1132a22bf4fd_37 : Rule := ⟨.encourage, "", none, "燃气经营企业和燃气用户投保相关责任保险"⟩
theorem rule_1132a22bf4fd_37 (e : Evidence) (c : Claim) :
    review check_1132a22bf4fd_37 e c = .matchesText ↔ applies check_1132a22bf4fd_37 e c :=
  matches_iff check_1132a22bf4fd_37 e c
example : tests check_1132a22bf4fd_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五条（节选）　鼓励和支持机关、企业事业等单位小区的物业管理向市场化、专业化、法治化方向发展。
鼓励与支持事项
-/
def check_f97e84ca3def_5 : Rule := ⟨.both, "", none, "机关、企业事业等单位小区的物业管理向市场化、专业化、法治化方向发展"⟩
theorem rule_f97e84ca3def_5 (e : Evidence) (c : Claim) :
    review check_f97e84ca3def_5 e c = .matchesText ↔ applies check_f97e84ca3def_5 e c :=
  matches_iff check_f97e84ca3def_5 e c
example : tests check_f97e84ca3def_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三条（节选）　鼓励适龄健康公民多次、定期献血；
鼓励事项
-/
def check_0b11df94ac09_3 : Rule := ⟨.encourage, "", none, "适龄健康公民多次、定期献血"⟩
theorem rule_0b11df94ac09_3 (e : Evidence) (c : Claim) :
    review check_0b11df94ac09_3 e c = .matchesText ↔ applies check_0b11df94ac09_3 e c :=
  matches_iff check_0b11df94ac09_3 e c
example : tests check_0b11df94ac09_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十五条（节选）　鼓励单位和个人对献血公益事业进行捐赠。
鼓励事项
-/
def check_0b11df94ac09_15 : Rule := ⟨.encourage, "", none, "单位和个人对献血公益事业进行捐赠"⟩
theorem rule_0b11df94ac09_15 (e : Evidence) (c : Claim) :
    review check_0b11df94ac09_15 e c = .matchesText ↔ applies check_0b11df94ac09_15 e c :=
  matches_iff check_0b11df94ac09_15 e c
example : tests check_0b11df94ac09_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十二条（节选）　鼓励推行电子无偿献血证。
鼓励事项
-/
def check_0b11df94ac09_22 : Rule := ⟨.encourage, "", none, "推行电子无偿献血证"⟩
theorem rule_0b11df94ac09_22 (e : Evidence) (c : Claim) :
    review check_0b11df94ac09_22 e c = .matchesText ↔ applies check_0b11df94ac09_22 e c :=
  matches_iff check_0b11df94ac09_22 e c
example : tests check_0b11df94ac09_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十一条（节选）　鼓励社会各界为无偿献血者提供优待。
鼓励事项
-/
def check_0b11df94ac09_31 : Rule := ⟨.encourage, "", none, "社会各界为无偿献血者提供优待"⟩
theorem rule_0b11df94ac09_31 (e : Evidence) (c : Claim) :
    review check_0b11df94ac09_31 e c = .matchesText ↔ applies check_0b11df94ac09_31 e c :=
  matches_iff check_0b11df94ac09_31 e c
example : tests check_0b11df94ac09_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十六条（节选）　鼓励社会力量开办专业化、职业化的调解员培训机构。
鼓励事项
-/
def check_2b4ffb3c0643_46 : Rule := ⟨.encourage, "", none, "社会力量开办专业化、职业化的调解员培训机构"⟩
theorem rule_2b4ffb3c0643_46 (e : Evidence) (c : Claim) :
    review check_2b4ffb3c0643_46 e c = .matchesText ↔ applies check_2b4ffb3c0643_46 e c :=
  matches_iff check_2b4ffb3c0643_46 e c
example : tests check_2b4ffb3c0643_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十条（节选）　鼓励财政资助的社会科学研究项目承担者结合研究成果开展社会科学普及活动。
鼓励事项
-/
def check_6dc7fcfb8e83_20 : Rule := ⟨.encourage, "", none, "财政资助的社会科学研究项目承担者结合研究成果开展社会科学普及活动"⟩
theorem rule_6dc7fcfb8e83_20 (e : Evidence) (c : Claim) :
    review check_6dc7fcfb8e83_20 e c = .matchesText ↔ applies check_6dc7fcfb8e83_20 e c :=
  matches_iff check_6dc7fcfb8e83_20 e c
example : tests check_6dc7fcfb8e83_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十八条（节选）　鼓励社会组织和个人对社会科学普及事业进行捐赠。
鼓励事项
-/
def check_6dc7fcfb8e83_28 : Rule := ⟨.encourage, "", none, "社会组织和个人对社会科学普及事业进行捐赠"⟩
theorem rule_6dc7fcfb8e83_28 (e : Evidence) (c : Claim) :
    review check_6dc7fcfb8e83_28 e c = .matchesText ↔ applies check_6dc7fcfb8e83_28 e c :=
  matches_iff check_6dc7fcfb8e83_28 e c
example : tests check_6dc7fcfb8e83_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十一条（节选）　鼓励社会团体、行业组织、企业制定并执行高于行业标准、地方标准等相关技术要求的可降解替代材料和制品团体标准、企业标准。
鼓励事项
-/
def check_ac3f254e8c13_11 : Rule := ⟨.encourage, "", none, "社会团体、行业组织、企业制定并执行高于行业标准、地方标准等相关技术要求的可降解替代材料和制品团体标准、企业标准"⟩
theorem rule_ac3f254e8c13_11 (e : Evidence) (c : Claim) :
    review check_ac3f254e8c13_11 e c = .matchesText ↔ applies check_ac3f254e8c13_11 e c :=
  matches_iff check_ac3f254e8c13_11 e c
example : tests check_ac3f254e8c13_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第四十三条（节选）　鼓励社会工作服务类社会组织、志愿服务组织以及其他单位和个人参与禁毒预防、宣传教育、科学研究和戒毒社会服务等工作。
鼓励事项
-/
def check_cfdbd5f9f651_43 : Rule := ⟨.encourage, "", none, "社会工作服务类社会组织、志愿服务组织以及其他单位和个人参与禁毒预防、宣传教育、科学研究和戒毒社会服务等工作"⟩
theorem rule_cfdbd5f9f651_43 (e : Evidence) (c : Claim) :
    review check_cfdbd5f9f651_43 e c = .matchesText ↔ applies check_cfdbd5f9f651_43 e c :=
  matches_iff check_cfdbd5f9f651_43 e c
example : tests check_cfdbd5f9f651_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十五条（节选）　鼓励社会力量兴办科普事业。
鼓励事项
-/
def check_0f80bf35f19a_25 : Rule := ⟨.encourage, "", none, "社会力量兴办科普事业"⟩
theorem rule_0f80bf35f19a_25 (e : Evidence) (c : Claim) :
    review check_0f80bf35f19a_25 e c = .matchesText ↔ applies check_0f80bf35f19a_25 e c :=
  matches_iff check_0f80bf35f19a_25 e c
example : tests check_0f80bf35f19a_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十三条（节选）　各级人民政府鼓励研究开发新技术、新产品、新材料、新工艺。
鼓励事项
-/
def check_5f8c0b41b568_13 : Rule := ⟨.encourage, "各级人民政府", none, "研究开发新技术、新产品、新材料、新工艺"⟩
theorem rule_5f8c0b41b568_13 (e : Evidence) (c : Claim) :
    review check_5f8c0b41b568_13 e c = .matchesText ↔ applies check_5f8c0b41b568_13 e c :=
  matches_iff check_5f8c0b41b568_13 e c
example : tests check_5f8c0b41b568_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十条（节选）　鼓励农民自建住宅参照绿色建筑标准建设。
鼓励事项
-/
def check_9e22f5844bb1_20 : Rule := ⟨.encourage, "", none, "农民自建住宅参照绿色建筑标准建设"⟩
theorem rule_9e22f5844bb1_20 (e : Evidence) (c : Claim) :
    review check_9e22f5844bb1_20 e c = .matchesText ↔ applies check_9e22f5844bb1_20 e c :=
  matches_iff check_9e22f5844bb1_20 e c
example : tests check_9e22f5844bb1_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十七条（节选）　鼓励在地热资源富集地区推进地热能开发利用。
鼓励事项
-/
def check_9e22f5844bb1_27 : Rule := ⟨.encourage, "", none, "在地热资源富集地区推进地热能开发利用"⟩
theorem rule_9e22f5844bb1_27 (e : Evidence) (c : Claim) :
    review check_9e22f5844bb1_27 e c = .matchesText ↔ applies check_9e22f5844bb1_27 e c :=
  matches_iff check_9e22f5844bb1_27 e c
example : tests check_9e22f5844bb1_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十六条（节选）　鼓励在农村建设自助式、互助式养老服务设施。
鼓励事项
-/
def check_74d5716a033c_36 : Rule := ⟨.encourage, "", none, "在农村建设自助式、互助式养老服务设施"⟩
theorem rule_74d5716a033c_36 (e : Evidence) (c : Claim) :
    review check_74d5716a033c_36 e c = .matchesText ↔ applies check_74d5716a033c_36 e c :=
  matches_iff check_74d5716a033c_36 e c
example : tests check_74d5716a033c_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十九条（节选）　鼓励社会力量投资兴办的文化、旅游等设施对老年人免费或者优惠开放。
鼓励事项
-/
def check_74d5716a033c_49 : Rule := ⟨.encourage, "", none, "社会力量投资兴办的文化、旅游等设施对老年人免费或者优惠开放"⟩
theorem rule_74d5716a033c_49 (e : Evidence) (c : Claim) :
    review check_74d5716a033c_49 e c = .matchesText ↔ applies check_74d5716a033c_49 e c :=
  matches_iff check_74d5716a033c_49 e c
example : tests check_74d5716a033c_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十三条（节选）　鼓励非常规水源利用工程建设以及节水型单位、企业、居民小区等节水型载体建设。
鼓励事项
-/
def check_4e4c26197269_43 : Rule := ⟨.encourage, "", none, "非常规水源利用工程建设以及节水型单位、企业、居民小区等节水型载体建设"⟩
theorem rule_4e4c26197269_43 (e : Evidence) (c : Claim) :
    review check_4e4c26197269_43 e c = .matchesText ↔ applies check_4e4c26197269_43 e c :=
  matches_iff check_4e4c26197269_43 e c
example : tests check_4e4c26197269_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第十五条（节选）　鼓励企业制定严于国家标准、行业标准和地方标准的企业节能标准。
鼓励事项
-/
def check_2c3736ee30c7_15 : Rule := ⟨.encourage, "", none, "企业制定严于国家标准、行业标准和地方标准的企业节能标准"⟩
theorem rule_2c3736ee30c7_15 (e : Evidence) (c : Claim) :
    review check_2c3736ee30c7_15 e c = .matchesText ↔ applies check_2c3736ee30c7_15 e c :=
  matches_iff check_2c3736ee30c7_15 e c
example : tests check_2c3736ee30c7_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第七条（节选）　鼓励单位和个人向见义勇为基金会、见义勇为人员及其配偶、父母、子女捐赠或者捐助。
鼓励事项
-/
def check_2ddc3bb664dd_7 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为基金会、见义勇为人员及其配偶、父母、子女捐赠或者捐助"⟩
theorem rule_2ddc3bb664dd_7 (e : Evidence) (c : Claim) :
    review check_2ddc3bb664dd_7 e c = .matchesText ↔ applies check_2ddc3bb664dd_7 e c :=
  matches_iff check_2ddc3bb664dd_7 e c
example : tests check_2ddc3bb664dd_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十六条（节选）　支持符合条件的优秀豫剧人才申报国家和省级人才计划（项目）。
支持事项
-/
def check_53b46cfad359_16 : Rule := ⟨.support, "", some "符合条件的", "优秀豫剧人才申报国家和省级人才计划（项目）"⟩
theorem rule_53b46cfad359_16 (e : Evidence) (c : Claim) :
    review check_53b46cfad359_16 e c = .matchesText ↔ applies check_53b46cfad359_16 e c :=
  matches_iff check_53b46cfad359_16 e c
example : tests check_53b46cfad359_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第三十四条（节选）　鼓励使用务工人员的单位和个人按规定缴存住房公积金。
鼓励事项
-/
def check_22cf6d0080c0_34 : Rule := ⟨.encourage, "", none, "使用务工人员的单位和个人按规定缴存住房公积金"⟩
theorem rule_22cf6d0080c0_34 (e : Evidence) (c : Claim) :
    review check_22cf6d0080c0_34 e c = .matchesText ↔ applies check_22cf6d0080c0_34 e c :=
  matches_iff check_22cf6d0080c0_34 e c
example : tests check_22cf6d0080c0_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第十六条（节选）　支持已有露天矿山按照绿色矿山的标准和要求进行升级改造。
支持事项
-/
def check_b8bf1e4c36dc_16 : Rule := ⟨.support, "", none, "已有露天矿山按照绿色矿山的标准和要求进行升级改造"⟩
theorem rule_b8bf1e4c36dc_16 (e : Evidence) (c : Claim) :
    review check_b8bf1e4c36dc_16 e c = .matchesText ↔ applies check_b8bf1e4c36dc_16 e c :=
  matches_iff check_b8bf1e4c36dc_16 e c
example : tests check_b8bf1e4c36dc_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第九条（节选）　鼓励支持大别山、太行重点革命老区建设区域中心城市。
鼓励与支持事项
-/
def check_55b46a71c163_9 : Rule := ⟨.both, "", none, "大别山、太行重点革命老区建设区域中心城市"⟩
theorem rule_55b46a71c163_9 (e : Evidence) (c : Claim) :
    review check_55b46a71c163_9 e c = .matchesText ↔ applies check_55b46a71c163_9 e c :=
  matches_iff check_55b46a71c163_9 e c
example : tests check_55b46a71c163_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三十七条（节选）　鼓励中小学生、大中专学生到红色教育基地开展学习教育。
鼓励事项
-/
def check_55b46a71c163_37 : Rule := ⟨.encourage, "", none, "中小学生、大中专学生到红色教育基地开展学习教育"⟩
theorem rule_55b46a71c163_37 (e : Evidence) (c : Claim) :
    review check_55b46a71c163_37 e c = .matchesText ↔ applies check_55b46a71c163_37 e c :=
  matches_iff check_55b46a71c163_37 e c
example : tests check_55b46a71c163_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第六条（节选）　鼓励建设特色食品街区。
鼓励事项
-/
def check_a3d89c95c867_6 : Rule := ⟨.encourage, "", none, "建设特色食品街区"⟩
theorem rule_a3d89c95c867_6 (e : Evidence) (c : Claim) :
    review check_a3d89c95c867_6 e c = .matchesText ↔ applies check_a3d89c95c867_6 e c :=
  matches_iff check_a3d89c95c867_6 e c
example : tests check_a3d89c95c867_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十二条（节选）　鼓励小摊点进入集中交易市场、门店等固定场所经营。
鼓励事项
-/
def check_a3d89c95c867_32 : Rule := ⟨.encourage, "", none, "小摊点进入集中交易市场、门店等固定场所经营"⟩
theorem rule_a3d89c95c867_32 (e : Evidence) (c : Claim) :
    review check_a3d89c95c867_32 e c = .matchesText ↔ applies check_a3d89c95c867_32 e c :=
  matches_iff check_a3d89c95c867_32 e c
example : tests check_a3d89c95c867_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十七条（节选）　支持优质教育、卫生、文化、体育等公共服务资源优先布局；
支持事项
-/
def check_06a9b1e47c9b_17 : Rule := ⟨.support, "", none, "优质教育、卫生、文化、体育等公共服务资源优先布局"⟩
theorem rule_06a9b1e47c9b_17 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_17 e c = .matchesText ↔ applies check_06a9b1e47c9b_17 e c :=
  matches_iff check_06a9b1e47c9b_17 e c
example : tests check_06a9b1e47c9b_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十二条（节选）　支持通过政府投资、吸引社会资本参与等方式做大产业发展基金规模。
支持事项
-/
def check_06a9b1e47c9b_22 : Rule := ⟨.support, "", none, "通过政府投资、吸引社会资本参与等方式做大产业发展基金规模"⟩
theorem rule_06a9b1e47c9b_22 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_22 e c = .matchesText ↔ applies check_06a9b1e47c9b_22 e c :=
  matches_iff check_06a9b1e47c9b_22 e c
example : tests check_06a9b1e47c9b_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十三条（节选）　鼓励银行、证券、保险、信托等金融机构与实验区签订长期战略合作协议。
鼓励事项
-/
def check_06a9b1e47c9b_33 : Rule := ⟨.encourage, "", none, "银行、证券、保险、信托等金融机构与实验区签订长期战略合作协议"⟩
theorem rule_06a9b1e47c9b_33 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_33 e c = .matchesText ↔ applies check_06a9b1e47c9b_33 e c :=
  matches_iff check_06a9b1e47c9b_33 e c
example : tests check_06a9b1e47c9b_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十四条（节选）　支持实验区与长江经济带、京津冀地区、粤港澳大湾区等区域开展多层次国内合作。
支持事项
-/
def check_06a9b1e47c9b_44 : Rule := ⟨.support, "", none, "实验区与长江经济带、京津冀地区、粤港澳大湾区等区域开展多层次国内合作"⟩
theorem rule_06a9b1e47c9b_44 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_44 e c = .matchesText ↔ applies check_06a9b1e47c9b_44 e c :=
  matches_iff check_06a9b1e47c9b_44 e c
example : tests check_06a9b1e47c9b_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十七条（节选）　支持实验区优先安排建设领事馆区、国际社区、国际医院、国际学校与国际商贸、文化、技术、信息、人才交流中心。
支持事项
-/
def check_06a9b1e47c9b_47 : Rule := ⟨.support, "", none, "实验区优先安排建设领事馆区、国际社区、国际医院、国际学校与国际商贸、文化、技术、信息、人才交流中心"⟩
theorem rule_06a9b1e47c9b_47 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_47 e c = .matchesText ↔ applies check_06a9b1e47c9b_47 e c :=
  matches_iff check_06a9b1e47c9b_47 e c
example : tests check_06a9b1e47c9b_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十一条（节选）　支持实验区建立以用人主体认可、业内认同和业绩薪酬为导向、科技成果转化为重要指标的综合人才评价机制。
支持事项
-/
def check_06a9b1e47c9b_51 : Rule := ⟨.support, "", none, "实验区建立以用人主体认可、业内认同和业绩薪酬为导向、科技成果转化为重要指标的综合人才评价机制"⟩
theorem rule_06a9b1e47c9b_51 (e : Evidence) (c : Claim) :
    review check_06a9b1e47c9b_51 e c = .matchesText ↔ applies check_06a9b1e47c9b_51 e c :=
  matches_iff check_06a9b1e47c9b_51 e c
example : tests check_06a9b1e47c9b_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十五条（节选）　鼓励符合条件的创新合作组织依法办理法人登记。
鼓励事项
-/
def check_031ee4911312_25 : Rule := ⟨.encourage, "", some "符合条件的", "创新合作组织依法办理法人登记"⟩
theorem rule_031ee4911312_25 (e : Evidence) (c : Claim) :
    review check_031ee4911312_25 e c = .matchesText ↔ applies check_031ee4911312_25 e c :=
  matches_iff check_031ee4911312_25 e c
example : tests check_031ee4911312_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十四条（节选）　支持境内外企业、高等院校和科研机构在自主创新示范区设立或者合作设立符合产业发展方向的研究开发机构、技术转移机构等。
支持事项
-/
def check_031ee4911312_34 : Rule := ⟨.support, "", none, "境内外企业、高等院校和科研机构在自主创新示范区设立或者合作设立符合产业发展方向的研究开发机构、技术转移机构等"⟩
theorem rule_031ee4911312_34 (e : Evidence) (c : Claim) :
    review check_031ee4911312_34 e c = .matchesText ↔ applies check_031ee4911312_34 e c :=
  matches_iff check_031ee4911312_34 e c
example : tests check_031ee4911312_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十五条（节选）　鼓励自主创新示范区内的企业境外参展、申请产品国际认证、申请境外专利、注册国际商标、参加境外投（议）标、收购或者许可实施境外先进专利技术。
鼓励事项
-/
def check_031ee4911312_35 : Rule := ⟨.encourage, "", none, "自主创新示范区内的企业境外参展、申请产品国际认证、申请境外专利、注册国际商标、参加境外投（议）标、收购或者许可实施境外先进专利技术"⟩
theorem rule_031ee4911312_35 (e : Evidence) (c : Claim) :
    review check_031ee4911312_35 e c = .matchesText ↔ applies check_031ee4911312_35 e c :=
  matches_iff check_031ee4911312_35 e c
example : tests check_031ee4911312_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十九条（节选）　支持企业、高等院校、科研机构和新型研发机构在自主创新示范区合作建立人才培养机构。
支持事项
-/
def check_031ee4911312_39 : Rule := ⟨.support, "", none, "企业、高等院校、科研机构和新型研发机构在自主创新示范区合作建立人才培养机构"⟩
theorem rule_031ee4911312_39 (e : Evidence) (c : Claim) :
    review check_031ee4911312_39 e c = .matchesText ↔ applies check_031ee4911312_39 e c :=
  matches_iff check_031ee4911312_39 e c
example : tests check_031ee4911312_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十条（节选）　支持自主创新示范区内的高等院校和科研机构聘请有创新实践经验的企业家和企业科技人才兼职。
支持事项
-/
def check_031ee4911312_40 : Rule := ⟨.support, "", none, "自主创新示范区内的高等院校和科研机构聘请有创新实践经验的企业家和企业科技人才兼职"⟩
theorem rule_031ee4911312_40 (e : Evidence) (c : Claim) :
    review check_031ee4911312_40 e c = .matchesText ↔ applies check_031ee4911312_40 e c :=
  matches_iff check_031ee4911312_40 e c
example : tests check_031ee4911312_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十七条（节选）　支持境内外证券机构为科技型企业提供股权债权融资、上市培育、并购交易等一体化服务。
支持事项
-/
def check_031ee4911312_47 : Rule := ⟨.support, "", none, "境内外证券机构为科技型企业提供股权债权融资、上市培育、并购交易等一体化服务"⟩
theorem rule_031ee4911312_47 (e : Evidence) (c : Claim) :
    review check_031ee4911312_47 e c = .matchesText ↔ applies check_031ee4911312_47 e c :=
  matches_iff check_031ee4911312_47 e c
example : tests check_031ee4911312_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
