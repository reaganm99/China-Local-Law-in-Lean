import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十八条（节选）　鼓励和支持国内外投资者以资源、资金、技术等形式参与石化基地的建设和经营。
鼓励与支持事项
-/
def check_908c937e56f6_28 : Rule := ⟨.both, "", none, "国内外投资者以资源、资金、技术等形式参与石化基地的建设和经营"⟩
theorem rule_908c937e56f6_28 (e : Evidence) (c : Claim) :
    review check_908c937e56f6_28 e c = .matchesText ↔ applies check_908c937e56f6_28 e c :=
  matches_iff check_908c937e56f6_28 e c
example : tests check_908c937e56f6_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十九条（节选）　鼓励境内外金融机构、金融技术企业、金融信息服务企业在自贸试验区内参与大宗商品交易市场建设。
鼓励事项
-/
def check_908c937e56f6_29 : Rule := ⟨.encourage, "", none, "境内外金融机构、金融技术企业、金融信息服务企业在自贸试验区内参与大宗商品交易市场建设"⟩
theorem rule_908c937e56f6_29 (e : Evidence) (c : Claim) :
    review check_908c937e56f6_29 e c = .matchesText ↔ applies check_908c937e56f6_29 e c :=
  matches_iff check_908c937e56f6_29 e c
example : tests check_908c937e56f6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十六条（节选）　支持自贸试验区发展离岸贸易。
支持事项
-/
def check_908c937e56f6_36 : Rule := ⟨.support, "", none, "自贸试验区发展离岸贸易"⟩
theorem rule_908c937e56f6_36 (e : Evidence) (c : Claim) :
    review check_908c937e56f6_36 e c = .matchesText ↔ applies check_908c937e56f6_36 e c :=
  matches_iff check_908c937e56f6_36 e c
example : tests check_908c937e56f6_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十二条（节选）　支持宁波舟山港推进航道和锚地资源一体化利用、拖轮服务和引航管理一体化服务、口岸一体化监管。
支持事项
-/
def check_908c937e56f6_42 : Rule := ⟨.support, "", none, "宁波舟山港推进航道和锚地资源一体化利用、拖轮服务和引航管理一体化服务、口岸一体化监管"⟩
theorem rule_908c937e56f6_42 (e : Evidence) (c : Claim) :
    review check_908c937e56f6_42 e c = .matchesText ↔ applies check_908c937e56f6_42 e c :=
  matches_iff check_908c937e56f6_42 e c
example : tests check_908c937e56f6_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十一条（节选）　支持在自贸试验区开展合格境外有限合伙人试点。
支持事项
-/
def check_908c937e56f6_61 : Rule := ⟨.support, "", none, "在自贸试验区开展合格境外有限合伙人试点"⟩
theorem rule_908c937e56f6_61 (e : Evidence) (c : Claim) :
    review check_908c937e56f6_61 e c = .matchesText ↔ applies check_908c937e56f6_61 e c :=
  matches_iff check_908c937e56f6_61 e c
example : tests check_908c937e56f6_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十一条（节选）　支持跨境电子商务平台经营者、物流服务者等为跨境电子商务提供仓储物流、报关报检等服务。
支持事项
-/
def check_f257573178d3_21 : Rule := ⟨.support, "", none, "跨境电子商务平台经营者、物流服务者等为跨境电子商务提供仓储物流、报关报检等服务"⟩
theorem rule_f257573178d3_21 (e : Evidence) (c : Claim) :
    review check_f257573178d3_21 e c = .matchesText ↔ applies check_f257573178d3_21 e c :=
  matches_iff check_f257573178d3_21 e c
example : tests check_f257573178d3_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十条（节选）　鼓励境内外高端法律专业人才在义乌试验区依法开展法律服务。
鼓励事项
-/
def check_f257573178d3_30 : Rule := ⟨.encourage, "", none, "境内外高端法律专业人才在义乌试验区依法开展法律服务"⟩
theorem rule_f257573178d3_30 (e : Evidence) (c : Claim) :
    review check_f257573178d3_30 e c = .matchesText ↔ applies check_f257573178d3_30 e c :=
  matches_iff check_f257573178d3_30 e c
example : tests check_f257573178d3_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第二十二条（节选）　鼓励城郊融合类村庄按照管线入地要求开展管线建设。
鼓励事项
-/
def check_d8a1775960fc_22 : Rule := ⟨.encourage, "", none, "城郊融合类村庄按照管线入地要求开展管线建设"⟩
theorem rule_d8a1775960fc_22 (e : Evidence) (c : Claim) :
    review check_d8a1775960fc_22 e c = .matchesText ↔ applies check_d8a1775960fc_22 e c :=
  matches_iff check_d8a1775960fc_22 e c
example : tests check_d8a1775960fc_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十五条（节选）　鼓励农村集体经济组织对闲置住宅进行统一盘活利用。
鼓励事项
-/
def check_d8a1775960fc_35 : Rule := ⟨.encourage, "", none, "农村集体经济组织对闲置住宅进行统一盘活利用"⟩
theorem rule_d8a1775960fc_35 (e : Evidence) (c : Claim) :
    review check_d8a1775960fc_35 e c = .matchesText ↔ applies check_d8a1775960fc_35 e c :=
  matches_iff check_d8a1775960fc_35 e c
example : tests check_d8a1775960fc_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十九条（节选）　鼓励有条件的村庄建设乡风民俗展示馆、乡村博物馆、村史馆等基层文化阵地。
鼓励事项
-/
def check_d8a1775960fc_49 : Rule := ⟨.encourage, "", some "有条件的", "村庄建设乡风民俗展示馆、乡村博物馆、村史馆等基层文化阵地"⟩
theorem rule_d8a1775960fc_49 (e : Evidence) (c : Claim) :
    review check_d8a1775960fc_49 e c = .matchesText ↔ applies check_d8a1775960fc_49 e c :=
  matches_iff check_d8a1775960fc_49 e c
example : tests check_d8a1775960fc_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十二条（节选）　鼓励和支持金融机构开展专利权质押贷款、专利保险等业务。
鼓励与支持事项
-/
def check_22d3c53fcb99_12 : Rule := ⟨.both, "", none, "金融机构开展专利权质押贷款、专利保险等业务"⟩
theorem rule_22d3c53fcb99_12 (e : Evidence) (c : Claim) :
    review check_22d3c53fcb99_12 e c = .matchesText ↔ applies check_22d3c53fcb99_12 e c :=
  matches_iff check_22d3c53fcb99_12 e c
example : tests check_22d3c53fcb99_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四十一条（节选）　鼓励金融机构为中小微企业提供以应收账款、知识产权、存货、机器设备等权利或者动产为担保品的担保融资。
鼓励事项
-/
def check_11feac31dc92_41 : Rule := ⟨.encourage, "", none, "金融机构为中小微企业提供以应收账款、知识产权、存货、机器设备等权利或者动产为担保品的担保融资"⟩
theorem rule_11feac31dc92_41 (e : Evidence) (c : Claim) :
    review check_11feac31dc92_41 e c = .matchesText ↔ applies check_11feac31dc92_41 e c :=
  matches_iff check_11feac31dc92_41 e c
example : tests check_11feac31dc92_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四十九条（节选）　鼓励大型企业联合高等学校、职业学校、中小微企业、行业协会共同组建产教融合集团或者联盟。
鼓励事项
-/
def check_11feac31dc92_49 : Rule := ⟨.encourage, "", none, "大型企业联合高等学校、职业学校、中小微企业、行业协会共同组建产教融合集团或者联盟"⟩
theorem rule_11feac31dc92_49 (e : Evidence) (c : Claim) :
    review check_11feac31dc92_49 e c = .matchesText ↔ applies check_11feac31dc92_49 e c :=
  matches_iff check_11feac31dc92_49 e c
example : tests check_11feac31dc92_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十一条（节选）　支持有条件的地区和单位对高技能人才单独分组、单独评审。
支持事项
-/
def check_11feac31dc92_51 : Rule := ⟨.support, "", some "有条件的", "地区和单位对高技能人才单独分组、单独评审"⟩
theorem rule_11feac31dc92_51 (e : Evidence) (c : Claim) :
    review check_11feac31dc92_51 e c = .matchesText ↔ applies check_11feac31dc92_51 e c :=
  matches_iff check_11feac31dc92_51 e c
example : tests check_11feac31dc92_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第九条（节选）　鼓励科研机构、大专院校、企业、个人研究开发和推广应用散装水泥、预拌混凝土和预拌砂浆的新技术、新工艺、新产品。
鼓励事项
-/
def check_dfafabc849dc_9 : Rule := ⟨.encourage, "", none, "科研机构、大专院校、企业、个人研究开发和推广应用散装水泥、预拌混凝土和预拌砂浆的新技术、新工艺、新产品"⟩
theorem rule_dfafabc849dc_9 (e : Evidence) (c : Claim) :
    review check_dfafabc849dc_9 e c = .matchesText ↔ applies check_dfafabc849dc_9 e c :=
  matches_iff check_dfafabc849dc_9 e c
example : tests check_dfafabc849dc_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第九条（节选）　鼓励企业利用政府科技信息网络等公共服务平台发布科技成果及其转化合作等需求信息。
鼓励事项
-/
def check_5ba7229fe39b_9 : Rule := ⟨.encourage, "", none, "企业利用政府科技信息网络等公共服务平台发布科技成果及其转化合作等需求信息"⟩
theorem rule_5ba7229fe39b_9 (e : Evidence) (c : Claim) :
    review check_5ba7229fe39b_9 e c = .matchesText ↔ applies check_5ba7229fe39b_9 e c :=
  matches_iff check_5ba7229fe39b_9 e c
example : tests check_5ba7229fe39b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十条（节选）　支持企业承接研究开发机构、高等院校的科技成果并实施转化。
支持事项
-/
def check_5ba7229fe39b_10 : Rule := ⟨.support, "", none, "企业承接研究开发机构、高等院校的科技成果并实施转化"⟩
theorem rule_5ba7229fe39b_10 (e : Evidence) (c : Claim) :
    review check_5ba7229fe39b_10 e c = .matchesText ↔ applies check_5ba7229fe39b_10 e c :=
  matches_iff check_5ba7229fe39b_10 e c
example : tests check_5ba7229fe39b_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十条（节选）　支持在示范区建立金融信息共享合作机制。
支持事项
-/
def check_e6b96dfa6709_40 : Rule := ⟨.support, "", none, "在示范区建立金融信息共享合作机制"⟩
theorem rule_e6b96dfa6709_40 (e : Evidence) (c : Claim) :
    review check_e6b96dfa6709_40 e c = .matchesText ↔ applies check_e6b96dfa6709_40 e c :=
  matches_iff check_e6b96dfa6709_40 e c
example : tests check_e6b96dfa6709_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第四十一条（节选）　支持示范区推进知识产权跨区域联合保护和公共服务一体化。
支持事项
-/
def check_e6b96dfa6709_41 : Rule := ⟨.support, "", none, "示范区推进知识产权跨区域联合保护和公共服务一体化"⟩
theorem rule_e6b96dfa6709_41 (e : Evidence) (c : Claim) :
    review check_e6b96dfa6709_41 e c = .matchesText ↔ applies check_e6b96dfa6709_41 e c :=
  matches_iff check_e6b96dfa6709_41 e c
example : tests check_e6b96dfa6709_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十一条（节选）　鼓励和支持图书馆、文化馆、博物馆、美术馆、体育场馆等文化单位传承发展中华优秀传统文化。
鼓励与支持事项
-/
def check_32640ccc1c9a_21 : Rule := ⟨.both, "", none, "图书馆、文化馆、博物馆、美术馆、体育场馆等文化单位传承发展中华优秀传统文化"⟩
theorem rule_32640ccc1c9a_21 (e : Evidence) (c : Claim) :
    review check_32640ccc1c9a_21 e c = .matchesText ↔ applies check_32640ccc1c9a_21 e c :=
  matches_iff check_32640ccc1c9a_21 e c
example : tests check_32640ccc1c9a_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十三条（节选）　支持城乡居民开展健康文明的群众性文化体育活动。
支持事项
-/
def check_32640ccc1c9a_23 : Rule := ⟨.support, "", none, "城乡居民开展健康文明的群众性文化体育活动"⟩
theorem rule_32640ccc1c9a_23 (e : Evidence) (c : Claim) :
    review check_32640ccc1c9a_23 e c = .matchesText ↔ applies check_32640ccc1c9a_23 e c :=
  matches_iff check_32640ccc1c9a_23 e c
example : tests check_32640ccc1c9a_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施。
鼓励与支持事项
-/
def check_32640ccc1c9a_27 : Rule := ⟨.both, "", none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施"⟩
theorem rule_32640ccc1c9a_27 (e : Evidence) (c : Claim) :
    review check_32640ccc1c9a_27 e c = .matchesText ↔ applies check_32640ccc1c9a_27 e c :=
  matches_iff check_32640ccc1c9a_27 e c
example : tests check_32640ccc1c9a_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十六条（节选）　鼓励和支持律师事务所依法聘请外籍律师担任法律顾问。
鼓励与支持事项
-/
def check_27f7e175cdb4_26 : Rule := ⟨.both, "", none, "律师事务所依法聘请外籍律师担任法律顾问"⟩
theorem rule_27f7e175cdb4_26 (e : Evidence) (c : Claim) :
    review check_27f7e175cdb4_26 e c = .matchesText ↔ applies check_27f7e175cdb4_26 e c :=
  matches_iff check_27f7e175cdb4_26 e c
example : tests check_27f7e175cdb4_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十八条（节选）　鼓励取得法律职业资格的在职人员、具有法学专业知识的退休人员以及高等学校、科研院所法学专业的教学研究人员、学生等依法加入公共法律服务志愿者队伍。
鼓励事项
-/
def check_27f7e175cdb4_28 : Rule := ⟨.encourage, "", none, "取得法律职业资格的在职人员、具有法学专业知识的退休人员以及高等学校、科研院所法学专业的教学研究人员、学生等依法加入公共法律服务志愿者队伍"⟩
theorem rule_27f7e175cdb4_28 (e : Evidence) (c : Claim) :
    review check_27f7e175cdb4_28 e c = .matchesText ↔ applies check_27f7e175cdb4_28 e c :=
  matches_iff check_27f7e175cdb4_28 e c
example : tests check_27f7e175cdb4_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第十八条（节选）　鼓励设区的市、县（市、区）人民政府利用公益林建设公益性质的森林公园。
鼓励事项
-/
def check_2aee70f4b30d_18 : Rule := ⟨.encourage, "", none, "设区的市、县（市、区）人民政府利用公益林建设公益性质的森林公园"⟩
theorem rule_2aee70f4b30d_18 (e : Evidence) (c : Claim) :
    review check_2aee70f4b30d_18 e c = .matchesText ↔ applies check_2aee70f4b30d_18 e c :=
  matches_iff check_2aee70f4b30d_18 e c
example : tests check_2aee70f4b30d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第二十二条（节选）　鼓励公路管理机构、收费公路经营管理者投保公路公众责任保险、公路灾毁财产保险等险种。
鼓励事项
-/
def check_d18ec3078464_22 : Rule := ⟨.encourage, "", none, "公路管理机构、收费公路经营管理者投保公路公众责任保险、公路灾毁财产保险等险种"⟩
theorem rule_d18ec3078464_22 (e : Evidence) (c : Claim) :
    review check_d18ec3078464_22 e c = .matchesText ↔ applies check_d18ec3078464_22 e c :=
  matches_iff check_d18ec3078464_22 e c
example : tests check_d18ec3078464_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十三条（节选）　鼓励有用工需求的企业安置随军配偶就业。
鼓励事项
-/
def check_bf0e4d708f81_13 : Rule := ⟨.encourage, "", none, "有用工需求的企业安置随军配偶就业"⟩
theorem rule_bf0e4d708f81_13 (e : Evidence) (c : Claim) :
    review check_bf0e4d708f81_13 e c = .matchesText ↔ applies check_bf0e4d708f81_13 e c :=
  matches_iff check_bf0e4d708f81_13 e c
example : tests check_bf0e4d708f81_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第四十条（节选）　鼓励、支持农民和农业生产经营组织依法成立、参加农业机械作业专业合作社或者以其他形式合作经营农业机械作业服务。
鼓励与支持事项
-/
def check_a49a5e793ab8_40 : Rule := ⟨.both, "", none, "农民和农业生产经营组织依法成立、参加农业机械作业专业合作社或者以其他形式合作经营农业机械作业服务"⟩
theorem rule_a49a5e793ab8_40 (e : Evidence) (c : Claim) :
    review check_a49a5e793ab8_40 e c = .matchesText ↔ applies check_a49a5e793ab8_40 e c :=
  matches_iff check_a49a5e793ab8_40 e c
example : tests check_a49a5e793ab8_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十九条（节选）　鼓励举报人署名举报。
鼓励事项
-/
def check_6dd90267e2bc_19 : Rule := ⟨.encourage, "", none, "举报人署名举报"⟩
theorem rule_6dd90267e2bc_19 (e : Evidence) (c : Claim) :
    review check_6dd90267e2bc_19 e c = .matchesText ↔ applies check_6dd90267e2bc_19 e c :=
  matches_iff check_6dd90267e2bc_19 e c
example : tests check_6dd90267e2bc_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十五条（节选）　支持职工医疗互助有序发展。
支持事项
-/
def check_52971fd3a364_15 : Rule := ⟨.support, "", none, "职工医疗互助有序发展"⟩
theorem rule_52971fd3a364_15 (e : Evidence) (c : Claim) :
    review check_52971fd3a364_15 e c = .matchesText ↔ applies check_52971fd3a364_15 e c :=
  matches_iff check_52971fd3a364_15 e c
example : tests check_52971fd3a364_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十六条（节选）　支持华侨和华侨投资企业进行专利申请、商标注册、著作权登记等活动。
支持事项
-/
def check_eeb3a9097f59_16 : Rule := ⟨.support, "", none, "华侨和华侨投资企业进行专利申请、商标注册、著作权登记等活动"⟩
theorem rule_eeb3a9097f59_16 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_16 e c = .matchesText ↔ applies check_eeb3a9097f59_16 e c :=
  matches_iff check_eeb3a9097f59_16 e c
example : tests check_eeb3a9097f59_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十九条（节选）　鼓励利用历史建筑开设博物馆、陈列馆、纪念馆和传统作坊、传统商铺等,对历史文化遗产进行展示。
鼓励事项
-/
def check_40b7dda35bc5_39 : Rule := ⟨.encourage, "", none, "利用历史建筑开设博物馆、陈列馆、纪念馆和传统作坊、传统商铺等,对历史文化遗产进行展示"⟩
theorem rule_40b7dda35bc5_39 (e : Evidence) (c : Claim) :
    review check_40b7dda35bc5_39 e c = .matchesText ↔ applies check_40b7dda35bc5_39 e c :=
  matches_iff check_40b7dda35bc5_39 e c
example : tests check_40b7dda35bc5_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十二条（节选）　鼓励在开发区（园区）、产业集聚区、高教园区以及其他用能负荷集中区域发展可再生能源分布式发电系统。
鼓励事项
-/
def check_b1a3141355f3_22 : Rule := ⟨.encourage, "", none, "在开发区（园区）、产业集聚区、高教园区以及其他用能负荷集中区域发展可再生能源分布式发电系统"⟩
theorem rule_b1a3141355f3_22 (e : Evidence) (c : Claim) :
    review check_b1a3141355f3_22 e c = .matchesText ↔ applies check_b1a3141355f3_22 e c :=
  matches_iff check_b1a3141355f3_22 e c
example : tests check_b1a3141355f3_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十六条（节选）　鼓励已建民用建筑推广应用可再生能源。
鼓励事项
-/
def check_b1a3141355f3_26 : Rule := ⟨.encourage, "", none, "已建民用建筑推广应用可再生能源"⟩
theorem rule_b1a3141355f3_26 (e : Evidence) (c : Claim) :
    review check_b1a3141355f3_26 e c = .matchesText ↔ applies check_b1a3141355f3_26 e c :=
  matches_iff check_b1a3141355f3_26 e c
example : tests check_b1a3141355f3_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十条（节选）　鼓励高等院校、中等职业技术学校与台湾同胞投资企业进行人才培养、职业培训、实习实训等产学研合作。
鼓励事项
-/
def check_68e78f9bb642_10 : Rule := ⟨.encourage, "", none, "高等院校、中等职业技术学校与台湾同胞投资企业进行人才培养、职业培训、实习实训等产学研合作"⟩
theorem rule_68e78f9bb642_10 (e : Evidence) (c : Claim) :
    review check_68e78f9bb642_10 e c = .matchesText ↔ applies check_68e78f9bb642_10 e c :=
  matches_iff check_68e78f9bb642_10 e c
example : tests check_68e78f9bb642_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十六条（节选）　支持金融机构为台湾同胞投资企业提供专项授信。
支持事项
-/
def check_68e78f9bb642_16 : Rule := ⟨.support, "", none, "金融机构为台湾同胞投资企业提供专项授信"⟩
theorem rule_68e78f9bb642_16 (e : Evidence) (c : Claim) :
    review check_68e78f9bb642_16 e c = .matchesText ↔ applies check_68e78f9bb642_16 e c :=
  matches_iff check_68e78f9bb642_16 e c
example : tests check_68e78f9bb642_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十七条（节选）　鼓励台湾同胞投资企业集中的市、县（区）组织台湾同胞投资企业专场招聘会。
鼓励事项
-/
def check_68e78f9bb642_17 : Rule := ⟨.encourage, "", none, "台湾同胞投资企业集中的市、县（区）组织台湾同胞投资企业专场招聘会"⟩
theorem rule_68e78f9bb642_17 (e : Evidence) (c : Claim) :
    review check_68e78f9bb642_17 e c = .matchesText ↔ applies check_68e78f9bb642_17 e c :=
  matches_iff check_68e78f9bb642_17 e c
example : tests check_68e78f9bb642_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第五条（节选）　鼓励和支持高等学校、社会科学研究机构成立社会科学联合会。
鼓励与支持事项
-/
def check_847150fa57fb_5 : Rule := ⟨.both, "", none, "高等学校、社会科学研究机构成立社会科学联合会"⟩
theorem rule_847150fa57fb_5 (e : Evidence) (c : Claim) :
    review check_847150fa57fb_5 e c = .matchesText ↔ applies check_847150fa57fb_5 e c :=
  matches_iff check_847150fa57fb_5 e c
example : tests check_847150fa57fb_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十三条（节选）　鼓励和支持志愿服务组织和志愿者参与哲学社会科学普及活动。
鼓励与支持事项
-/
def check_847150fa57fb_23 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与哲学社会科学普及活动"⟩
theorem rule_847150fa57fb_23 (e : Evidence) (c : Claim) :
    review check_847150fa57fb_23 e c = .matchesText ↔ applies check_847150fa57fb_23 e c :=
  matches_iff check_847150fa57fb_23 e c
example : tests check_847150fa57fb_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十六条（节选）　本省支持哲学社会科学类社会组织规范发展。
支持事项
-/
def check_847150fa57fb_26 : Rule := ⟨.support, "本省", none, "哲学社会科学类社会组织规范发展"⟩
theorem rule_847150fa57fb_26 (e : Evidence) (c : Claim) :
    review check_847150fa57fb_26 e c = .matchesText ↔ applies check_847150fa57fb_26 e c :=
  matches_iff check_847150fa57fb_26 e c
example : tests check_847150fa57fb_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十五条（节选）　鼓励村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束。
鼓励事项
-/
def check_309bb9be6370_35 : Rule := ⟨.encourage, "", none, "村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束"⟩
theorem rule_309bb9be6370_35 (e : Evidence) (c : Claim) :
    review check_309bb9be6370_35 e c = .matchesText ↔ applies check_309bb9be6370_35 e c :=
  matches_iff check_309bb9be6370_35 e c
example : tests check_309bb9be6370_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十六条（节选）　鼓励、支持志愿服务组织和志愿者参与国防教育宣传活动。
鼓励与支持事项
-/
def check_f85d4123949c_26 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与国防教育宣传活动"⟩
theorem rule_f85d4123949c_26 (e : Evidence) (c : Claim) :
    review check_f85d4123949c_26 e c = .matchesText ↔ applies check_f85d4123949c_26 e c :=
  matches_iff check_f85d4123949c_26 e c
example : tests check_f85d4123949c_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十七条（节选）　鼓励村（居）民自行避让搬迁。
鼓励事项
-/
def check_ae19cd47572f_37 : Rule := ⟨.encourage, "", none, "村（居）民自行避让搬迁"⟩
theorem rule_ae19cd47572f_37 (e : Evidence) (c : Claim) :
    review check_ae19cd47572f_37 e c = .matchesText ↔ applies check_ae19cd47572f_37 e c :=
  matches_iff check_ae19cd47572f_37 e c
example : tests check_ae19cd47572f_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十五条（节选）　鼓励国家机关、事业单位、国有企业等将其所属的场所、设施向城镇社区居民开放共享、错时使用。
鼓励事项
-/
def check_a369c3f6ba6e_35 : Rule := ⟨.encourage, "", none, "国家机关、事业单位、国有企业等将其所属的场所、设施向城镇社区居民开放共享、错时使用"⟩
theorem rule_a369c3f6ba6e_35 (e : Evidence) (c : Claim) :
    review check_a369c3f6ba6e_35 e c = .matchesText ↔ applies check_a369c3f6ba6e_35 e c :=
  matches_iff check_a369c3f6ba6e_35 e c
example : tests check_a369c3f6ba6e_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十九条（节选）　鼓励单位和个人通过捐赠等方式设立大运河遗产保护基金。
鼓励事项
-/
def check_eba578d8fae2_29 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠等方式设立大运河遗产保护基金"⟩
theorem rule_eba578d8fae2_29 (e : Evidence) (c : Claim) :
    review check_eba578d8fae2_29 e c = .matchesText ↔ applies check_eba578d8fae2_29 e c :=
  matches_iff check_eba578d8fae2_29 e c
example : tests check_eba578d8fae2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第三十三条（节选）　鼓励研究开发机构、高等学校、企业对孕期、哺乳期女性科学技术人员延迟一年续聘考核。
鼓励事项
-/
def check_a5c2b52a8d2a_33 : Rule := ⟨.encourage, "", none, "研究开发机构、高等学校、企业对孕期、哺乳期女性科学技术人员延迟一年续聘考核"⟩
theorem rule_a5c2b52a8d2a_33 (e : Evidence) (c : Claim) :
    review check_a5c2b52a8d2a_33 e c = .matchesText ↔ applies check_a5c2b52a8d2a_33 e c :=
  matches_iff check_a5c2b52a8d2a_33 e c
example : tests check_a5c2b52a8d2a_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第八条（节选）　鼓励和支持社会力量依法举办民办幼儿园或者捐助学前教育事业。
鼓励与支持事项
-/
def check_0c1cdcfae74b_8 : Rule := ⟨.both, "", none, "社会力量依法举办民办幼儿园或者捐助学前教育事业"⟩
theorem rule_0c1cdcfae74b_8 (e : Evidence) (c : Claim) :
    review check_0c1cdcfae74b_8 e c = .matchesText ↔ applies check_0c1cdcfae74b_8 e c :=
  matches_iff check_0c1cdcfae74b_8 e c
example : tests check_0c1cdcfae74b_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四十五条（节选）　鼓励为学前教育活动提供场所和其他便利条件。
鼓励事项
-/
def check_0c1cdcfae74b_45 : Rule := ⟨.encourage, "", none, "为学前教育活动提供场所和其他便利条件"⟩
theorem rule_0c1cdcfae74b_45 (e : Evidence) (c : Claim) :
    review check_0c1cdcfae74b_45 e c = .matchesText ↔ applies check_0c1cdcfae74b_45 e c :=
  matches_iff check_0c1cdcfae74b_45 e c
example : tests check_0c1cdcfae74b_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第四十六条（节选）　鼓励和支持安全生产专家参与安全生产工作。
鼓励与支持事项
-/
def check_b5167ffa0dff_46 : Rule := ⟨.both, "", none, "安全生产专家参与安全生产工作"⟩
theorem rule_b5167ffa0dff_46 (e : Evidence) (c : Claim) :
    review check_b5167ffa0dff_46 e c = .matchesText ↔ applies check_b5167ffa0dff_46 e c :=
  matches_iff check_b5167ffa0dff_46 e c
example : tests check_b5167ffa0dff_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十九条（节选）　鼓励国内外组织和个人向体育事业捐赠资金和设施。
鼓励事项
-/
def check_f0cabe18ee21_19 : Rule := ⟨.encourage, "", none, "国内外组织和个人向体育事业捐赠资金和设施"⟩
theorem rule_f0cabe18ee21_19 (e : Evidence) (c : Claim) :
    review check_f0cabe18ee21_19 e c = .matchesText ↔ applies check_f0cabe18ee21_19 e c :=
  matches_iff check_f0cabe18ee21_19 e c
example : tests check_f0cabe18ee21_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第三十五条（节选）　鼓励、支持体育经营者参与实施全民健身计划和培养优秀运动员工作。
鼓励与支持事项
-/
def check_f0cabe18ee21_35 : Rule := ⟨.both, "", none, "体育经营者参与实施全民健身计划和培养优秀运动员工作"⟩
theorem rule_f0cabe18ee21_35 (e : Evidence) (c : Claim) :
    review check_f0cabe18ee21_35 e c = .matchesText ↔ applies check_f0cabe18ee21_35 e c :=
  matches_iff check_f0cabe18ee21_35 e c
example : tests check_f0cabe18ee21_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第九条（节选）　鼓励志愿服务组织、志愿者依法有序参加反电信网络诈骗宣传教育等工作。
鼓励事项
-/
def check_45d0e196758b_9 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿者依法有序参加反电信网络诈骗宣传教育等工作"⟩
theorem rule_45d0e196758b_9 (e : Evidence) (c : Claim) :
    review check_45d0e196758b_9 e c = .matchesText ↔ applies check_45d0e196758b_9 e c :=
  matches_iff check_45d0e196758b_9 e c
example : tests check_45d0e196758b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十四条（节选）　鼓励社会公众以电子支付或者其他合法的虚拟形式开展捐赠。
鼓励事项
-/
def check_1d33ab4920b9_14 : Rule := ⟨.encourage, "", none, "社会公众以电子支付或者其他合法的虚拟形式开展捐赠"⟩
theorem rule_1d33ab4920b9_14 (e : Evidence) (c : Claim) :
    review check_1d33ab4920b9_14 e c = .matchesText ↔ applies check_1d33ab4920b9_14 e c :=
  matches_iff check_1d33ab4920b9_14 e c
example : tests check_1d33ab4920b9_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十一条（节选）　鼓励和支持慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务。
鼓励与支持事项
-/
def check_1d33ab4920b9_21 : Rule := ⟨.both, "", none, "慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务"⟩
theorem rule_1d33ab4920b9_21 (e : Evidence) (c : Claim) :
    review check_1d33ab4920b9_21 e c = .matchesText ↔ applies check_1d33ab4920b9_21 e c :=
  matches_iff check_1d33ab4920b9_21 e c
example : tests check_1d33ab4920b9_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十四条（节选）　鼓励向老年福利事业进行捐赠。
鼓励事项
-/
def check_a606f180ae58_24 : Rule := ⟨.encourage, "", none, "向老年福利事业进行捐赠"⟩
theorem rule_a606f180ae58_24 (e : Evidence) (c : Claim) :
    review check_a606f180ae58_24 e c = .matchesText ↔ applies check_a606f180ae58_24 e c :=
  matches_iff check_a606f180ae58_24 e c
example : tests check_a606f180ae58_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十五条（节选）　鼓励、支持社会志愿者为老年人服务。
鼓励与支持事项
-/
def check_a606f180ae58_25 : Rule := ⟨.both, "", none, "社会志愿者为老年人服务"⟩
theorem rule_a606f180ae58_25 (e : Evidence) (c : Claim) :
    review check_a606f180ae58_25 e c = .matchesText ↔ applies check_a606f180ae58_25 e c :=
  matches_iff check_a606f180ae58_25 e c
example : tests check_a606f180ae58_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十一条（节选）　鼓励企业制定严于国家标准、行业标准或者地方标准的企业节能标准。
鼓励事项
-/
def check_c8c53797ea94_11 : Rule := ⟨.encourage, "", none, "企业制定严于国家标准、行业标准或者地方标准的企业节能标准"⟩
theorem rule_c8c53797ea94_11 (e : Evidence) (c : Claim) :
    review check_c8c53797ea94_11 e c = .matchesText ↔ applies check_c8c53797ea94_11 e c :=
  matches_iff check_c8c53797ea94_11 e c
example : tests check_c8c53797ea94_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二十六条（节选）　鼓励太阳能、地热能、沼气等可再生能源在民用建筑中的应用。
鼓励事项
-/
def check_c8c53797ea94_26 : Rule := ⟨.encourage, "", none, "太阳能、地热能、沼气等可再生能源在民用建筑中的应用"⟩
theorem rule_c8c53797ea94_26 (e : Evidence) (c : Claim) :
    review check_c8c53797ea94_26 e c = .matchesText ↔ applies check_c8c53797ea94_26 e c :=
  matches_iff check_c8c53797ea94_26 e c
example : tests check_c8c53797ea94_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第三十条（节选）　鼓励使用非机动交通工具出行。
鼓励事项
-/
def check_c8c53797ea94_30 : Rule := ⟨.encourage, "", none, "使用非机动交通工具出行"⟩
theorem rule_c8c53797ea94_30 (e : Evidence) (c : Claim) :
    review check_c8c53797ea94_30 e c = .matchesText ↔ applies check_c8c53797ea94_30 e c :=
  matches_iff check_c8c53797ea94_30 e c
example : tests check_c8c53797ea94_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第四十五条（节选）　鼓励和支持消费者购买和使用能源效率等级较高和取得节能产品认证标志的用能产品。
鼓励与支持事项
-/
def check_c8c53797ea94_45 : Rule := ⟨.both, "", none, "消费者购买和使用能源效率等级较高和取得节能产品认证标志的用能产品"⟩
theorem rule_c8c53797ea94_45 (e : Evidence) (c : Claim) :
    review check_c8c53797ea94_45 e c = .matchesText ↔ applies check_c8c53797ea94_45 e c :=
  matches_iff check_c8c53797ea94_45 e c
example : tests check_c8c53797ea94_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第二十九条（节选）　鼓励高等院校、家庭教育研究机构等开展家庭教育理论和应用研究。
鼓励事项
-/
def check_454992841977_29 : Rule := ⟨.encourage, "", none, "高等院校、家庭教育研究机构等开展家庭教育理论和应用研究"⟩
theorem rule_454992841977_29 (e : Evidence) (c : Claim) :
    review check_454992841977_29 e c = .matchesText ↔ applies check_454992841977_29 e c :=
  matches_iff check_454992841977_29 e c
example : tests check_454992841977_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十五条（节选）　鼓励家政服务用户通过家政服务机构聘请家政服务人员。
鼓励事项
-/
def check_78ffd45f68da_15 : Rule := ⟨.encourage, "", none, "家政服务用户通过家政服务机构聘请家政服务人员"⟩
theorem rule_78ffd45f68da_15 (e : Evidence) (c : Claim) :
    review check_78ffd45f68da_15 e c = .matchesText ↔ applies check_78ffd45f68da_15 e c :=
  matches_iff check_78ffd45f68da_15 e c
example : tests check_78ffd45f68da_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二十四条（节选）　支持民族地区职业学校和实训基地对少数民族未就业的初高中毕业生进行职业技能培训。
支持事项
-/
def check_adda88e9c657_24 : Rule := ⟨.support, "", none, "民族地区职业学校和实训基地对少数民族未就业的初高中毕业生进行职业技能培训"⟩
theorem rule_adda88e9c657_24 (e : Evidence) (c : Claim) :
    review check_adda88e9c657_24 e c = .matchesText ↔ applies check_adda88e9c657_24 e c :=
  matches_iff check_adda88e9c657_24 e c
example : tests check_adda88e9c657_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第二十五条（节选）　鼓励保险机构开发创业失败补偿类商业保险产品。
鼓励事项
-/
def check_14fe127ce9b8_25 : Rule := ⟨.encourage, "", none, "保险机构开发创业失败补偿类商业保险产品"⟩
theorem rule_14fe127ce9b8_25 (e : Evidence) (c : Claim) :
    review check_14fe127ce9b8_25 e c = .matchesText ↔ applies check_14fe127ce9b8_25 e c :=
  matches_iff check_14fe127ce9b8_25 e c
example : tests check_14fe127ce9b8_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十二条（节选）　鼓励和支持村、社区将平安建设有关内容依法纳入村规民约、居民公约。
鼓励与支持事项
-/
def check_444d655d7443_42 : Rule := ⟨.both, "", none, "村、社区将平安建设有关内容依法纳入村规民约、居民公约"⟩
theorem rule_444d655d7443_42 (e : Evidence) (c : Claim) :
    review check_444d655d7443_42 e c = .matchesText ↔ applies check_444d655d7443_42 e c :=
  matches_iff check_444d655d7443_42 e c
example : tests check_444d655d7443_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第四条（节选）　支持开发区率先在改革开放重要领域和关键环节创新探索、先行先试。
支持事项
-/
def check_5c1378a6bab0_4 : Rule := ⟨.support, "", none, "开发区率先在改革开放重要领域和关键环节创新探索、先行先试"⟩
theorem rule_5c1378a6bab0_4 (e : Evidence) (c : Claim) :
    review check_5c1378a6bab0_4 e c = .matchesText ↔ applies check_5c1378a6bab0_4 e c :=
  matches_iff check_5c1378a6bab0_4 e c
example : tests check_5c1378a6bab0_4 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第九条（节选）　鼓励已完成开发任务、工业或者新型产业用地比例低、产城融合程度高的开发区向城市综合功能区转型。
鼓励事项
-/
def check_5c1378a6bab0_9 : Rule := ⟨.encourage, "", none, "已完成开发任务、工业或者新型产业用地比例低、产城融合程度高的开发区向城市综合功能区转型"⟩
theorem rule_5c1378a6bab0_9 (e : Evidence) (c : Claim) :
    review check_5c1378a6bab0_9 e c = .matchesText ↔ applies check_5c1378a6bab0_9 e c :=
  matches_iff check_5c1378a6bab0_9 e c
example : tests check_5c1378a6bab0_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第二十一条（节选）　鼓励有条件的开发区建设高标准数字园区。
鼓励事项
-/
def check_5c1378a6bab0_21 : Rule := ⟨.encourage, "", some "有条件的", "开发区建设高标准数字园区"⟩
theorem rule_5c1378a6bab0_21 (e : Evidence) (c : Claim) :
    review check_5c1378a6bab0_21 e c = .matchesText ↔ applies check_5c1378a6bab0_21 e c :=
  matches_iff check_5c1378a6bab0_21 e c
example : tests check_5c1378a6bab0_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第二十七条（节选）　鼓励有条件的开发区建设零碳园区。
鼓励事项
-/
def check_5c1378a6bab0_27 : Rule := ⟨.encourage, "", some "有条件的", "开发区建设零碳园区"⟩
theorem rule_5c1378a6bab0_27 (e : Evidence) (c : Claim) :
    review check_5c1378a6bab0_27 e c = .matchesText ↔ applies check_5c1378a6bab0_27 e c :=
  matches_iff check_5c1378a6bab0_27 e c
example : tests check_5c1378a6bab0_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十二条（节选）　鼓励机关、团体、企业事业单位及其他组织和个人开展拥军优属活动。
鼓励事项
-/
def check_639556777e20_32 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位及其他组织和个人开展拥军优属活动"⟩
theorem rule_639556777e20_32 (e : Evidence) (c : Claim) :
    review check_639556777e20_32 e c = .matchesText ↔ applies check_639556777e20_32 e c :=
  matches_iff check_639556777e20_32 e c
example : tests check_639556777e20_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十六条（节选）　鼓励组织、个人对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_9333a2f21fd9_26 : Rule := ⟨.encourage, "", none, "组织、个人对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_9333a2f21fd9_26 (e : Evidence) (c : Claim) :
    review check_9333a2f21fd9_26 e c = .matchesText ↔ applies check_9333a2f21fd9_26 e c :=
  matches_iff check_9333a2f21fd9_26 e c
example : tests check_9333a2f21fd9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第三十条（节选）　鼓励国家机关、团体、企业事业单位和其他组织为志愿者提供便利和相应优惠待遇。
鼓励事项
-/
def check_9333a2f21fd9_30 : Rule := ⟨.encourage, "", none, "国家机关、团体、企业事业单位和其他组织为志愿者提供便利和相应优惠待遇"⟩
theorem rule_9333a2f21fd9_30 (e : Evidence) (c : Claim) :
    review check_9333a2f21fd9_30 e c = .matchesText ↔ applies check_9333a2f21fd9_30 e c :=
  matches_iff check_9333a2f21fd9_30 e c
example : tests check_9333a2f21fd9_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第十三条（节选）　鼓励快递经营企业对快递专用电动三轮车投保第三者责任险、驾驶人员人身意外伤害险。
鼓励事项
-/
def check_8621638f3179_13 : Rule := ⟨.encourage, "", none, "快递经营企业对快递专用电动三轮车投保第三者责任险、驾驶人员人身意外伤害险"⟩
theorem rule_8621638f3179_13 (e : Evidence) (c : Claim) :
    review check_8621638f3179_13 e c = .matchesText ↔ applies check_8621638f3179_13 e c :=
  matches_iff check_8621638f3179_13 e c
example : tests check_8621638f3179_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十四条（节选）　鼓励快递经营企业使用可循环利用或者可重复利用的包装箱、中转袋等包装产品。
鼓励事项
-/
def check_8621638f3179_24 : Rule := ⟨.encourage, "", none, "快递经营企业使用可循环利用或者可重复利用的包装箱、中转袋等包装产品"⟩
theorem rule_8621638f3179_24 (e : Evidence) (c : Claim) :
    review check_8621638f3179_24 e c = .matchesText ↔ applies check_8621638f3179_24 e c :=
  matches_iff check_8621638f3179_24 e c
example : tests check_8621638f3179_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十条（节选）　鼓励技术交易服务机构按照自愿、平等、公开的原则依法组建行业协会。
鼓励事项
-/
def check_ab5d506e1e08_10 : Rule := ⟨.encourage, "", none, "技术交易服务机构按照自愿、平等、公开的原则依法组建行业协会"⟩
theorem rule_ab5d506e1e08_10 (e : Evidence) (c : Claim) :
    review check_ab5d506e1e08_10 e c = .matchesText ↔ applies check_ab5d506e1e08_10 e c :=
  matches_iff check_ab5d506e1e08_10 e c
example : tests check_ab5d506e1e08_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第二十条（节选）　鼓励使用公共数据从事科学技术研究、咨询服务、产品开发、数据加工等活动。
鼓励事项
-/
def check_8874c67ea657_20 : Rule := ⟨.encourage, "", none, "使用公共数据从事科学技术研究、咨询服务、产品开发、数据加工等活动"⟩
theorem rule_8874c67ea657_20 (e : Evidence) (c : Claim) :
    review check_8874c67ea657_20 e c = .matchesText ↔ applies check_8874c67ea657_20 e c :=
  matches_iff check_8874c67ea657_20 e c
example : tests check_8874c67ea657_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第四十五条（节选）　鼓励和支持行业协会、产业联盟和其他组织在数字经济发展中发挥技术指导和服务作用。
鼓励与支持事项
-/
def check_8874c67ea657_45 : Rule := ⟨.both, "", none, "行业协会、产业联盟和其他组织在数字经济发展中发挥技术指导和服务作用"⟩
theorem rule_8874c67ea657_45 (e : Evidence) (c : Claim) :
    review check_8874c67ea657_45 e c = .matchesText ↔ applies check_8874c67ea657_45 e c :=
  matches_iff check_8874c67ea657_45 e c
example : tests check_8874c67ea657_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第八条（节选）　鼓励公民、法人及其他组织参与文物保护工作。
鼓励事项
-/
def check_50e39c7537f2_8 : Rule := ⟨.encourage, "", none, "公民、法人及其他组织参与文物保护工作"⟩
theorem rule_50e39c7537f2_8 (e : Evidence) (c : Claim) :
    review check_50e39c7537f2_8 e c = .matchesText ↔ applies check_50e39c7537f2_8 e c :=
  matches_iff check_50e39c7537f2_8 e c
example : tests check_50e39c7537f2_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第九条（节选）　鼓励志愿服务组织和志愿者为旅游者提供旅游咨询、文明引导、游览讲解、秩序维持、应急救护等公益服务。
鼓励事项
-/
def check_41aaf2065c3f_9 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者为旅游者提供旅游咨询、文明引导、游览讲解、秩序维持、应急救护等公益服务"⟩
theorem rule_41aaf2065c3f_9 (e : Evidence) (c : Claim) :
    review check_41aaf2065c3f_9 e c = .matchesText ↔ applies check_41aaf2065c3f_9 e c :=
  matches_iff check_41aaf2065c3f_9 e c
example : tests check_41aaf2065c3f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第十四条（节选）　支持创意设计、广播影视、出版传媒、工艺美术、动漫游戏、演艺创作等文化产业和旅游业融合发展。
支持事项
-/
def check_41aaf2065c3f_14 : Rule := ⟨.support, "", none, "创意设计、广播影视、出版传媒、工艺美术、动漫游戏、演艺创作等文化产业和旅游业融合发展"⟩
theorem rule_41aaf2065c3f_14 (e : Evidence) (c : Claim) :
    review check_41aaf2065c3f_14 e c = .matchesText ↔ applies check_41aaf2065c3f_14 e c :=
  matches_iff check_41aaf2065c3f_14 e c
example : tests check_41aaf2065c3f_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第二十六条（节选）　鼓励和支持实行集中用餐的学校的教职员工与学生同标准共同用餐。
鼓励与支持事项
-/
def check_ccccba7c81f0_26 : Rule := ⟨.both, "", none, "实行集中用餐的学校的教职员工与学生同标准共同用餐"⟩
theorem rule_ccccba7c81f0_26 (e : Evidence) (c : Claim) :
    review check_ccccba7c81f0_26 e c = .matchesText ↔ applies check_ccccba7c81f0_26 e c :=
  matches_iff check_ccccba7c81f0_26 e c
example : tests check_ccccba7c81f0_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十七条（节选）　鼓励机动车安全技术检验机构、营运车辆综合性能检验机构一并开展机动车排气污染检测。
鼓励事项
-/
def check_77ad534b25e0_17 : Rule := ⟨.encourage, "", none, "机动车安全技术检验机构、营运车辆综合性能检验机构一并开展机动车排气污染检测"⟩
theorem rule_77ad534b25e0_17 (e : Evidence) (c : Claim) :
    review check_77ad534b25e0_17 e c = .matchesText ↔ applies check_77ad534b25e0_17 e c :=
  matches_iff check_77ad534b25e0_17 e c
example : tests check_77ad534b25e0_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十二条（节选）　鼓励企业组建标准创新团队。
鼓励事项
-/
def check_93dc882ded32_22 : Rule := ⟨.encourage, "", none, "企业组建标准创新团队"⟩
theorem rule_93dc882ded32_22 (e : Evidence) (c : Claim) :
    review check_93dc882ded32_22 e c = .matchesText ↔ applies check_93dc882ded32_22 e c :=
  matches_iff check_93dc882ded32_22 e c
example : tests check_93dc882ded32_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十八条（节选）　支持企业在对外投资、商贸服务等活动中宣传和推广国家标准、行业标准和本省制定的地方标准、团体标准、企业标准。
支持事项
-/
def check_93dc882ded32_38 : Rule := ⟨.support, "", none, "企业在对外投资、商贸服务等活动中宣传和推广国家标准、行业标准和本省制定的地方标准、团体标准、企业标准"⟩
theorem rule_93dc882ded32_38 (e : Evidence) (c : Claim) :
    review check_93dc882ded32_38 e c = .matchesText ↔ applies check_93dc882ded32_38 e c :=
  matches_iff check_93dc882ded32_38 e c
example : tests check_93dc882ded32_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十二条（节选）　鼓励档案馆通过跟踪记录、口述历史、抢救性收集等方式采录档案材料。
鼓励事项
-/
def check_d499ecdbddb1_22 : Rule := ⟨.encourage, "", none, "档案馆通过跟踪记录、口述历史、抢救性收集等方式采录档案材料"⟩
theorem rule_d499ecdbddb1_22 (e : Evidence) (c : Claim) :
    review check_d499ecdbddb1_22 e c = .matchesText ↔ applies check_d499ecdbddb1_22 e c :=
  matches_iff check_d499ecdbddb1_22 e c
example : tests check_d499ecdbddb1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十八条（节选）　鼓励部门档案馆、企业事业单位档案馆向社会开放档案。
鼓励事项
-/
def check_d499ecdbddb1_28 : Rule := ⟨.encourage, "", none, "部门档案馆、企业事业单位档案馆向社会开放档案"⟩
theorem rule_d499ecdbddb1_28 (e : Evidence) (c : Claim) :
    review check_d499ecdbddb1_28 e c = .matchesText ↔ applies check_d499ecdbddb1_28 e c :=
  matches_iff check_d499ecdbddb1_28 e c
example : tests check_d499ecdbddb1_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十七条（节选）　鼓励和支持民营企业、其他组织等建设数字档案室。
鼓励与支持事项
-/
def check_d499ecdbddb1_37 : Rule := ⟨.both, "", none, "民营企业、其他组织等建设数字档案室"⟩
theorem rule_d499ecdbddb1_37 (e : Evidence) (c : Claim) :
    review check_d499ecdbddb1_37 e c = .matchesText ↔ applies check_d499ecdbddb1_37 e c :=
  matches_iff check_d499ecdbddb1_37 e c
example : tests check_d499ecdbddb1_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第七条（节选）　鼓励检验机构开展国内外机构间的技术交流与合作。
鼓励事项
-/
def check_07db8d648960_7 : Rule := ⟨.encourage, "", none, "检验机构开展国内外机构间的技术交流与合作"⟩
theorem rule_07db8d648960_7 (e : Evidence) (c : Claim) :
    review check_07db8d648960_7 e c = .matchesText ↔ applies check_07db8d648960_7 e c :=
  matches_iff check_07db8d648960_7 e c
example : tests check_07db8d648960_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十四条（节选）　鼓励单位和个人参加森林林木火灾保险。
鼓励事项
-/
def check_d5c92af4539d_34 : Rule := ⟨.encourage, "", none, "单位和个人参加森林林木火灾保险"⟩
theorem rule_d5c92af4539d_34 (e : Evidence) (c : Claim) :
    review check_d5c92af4539d_34 e c = .matchesText ↔ applies check_d5c92af4539d_34 e c :=
  matches_iff check_d5c92af4539d_34 e c
example : tests check_d5c92af4539d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第五条（节选）　鼓励残疾人自尊、自信、自强、自立。
鼓励事项
-/
def check_b8ea50ba8504_5 : Rule := ⟨.encourage, "", none, "残疾人自尊、自信、自强、自立"⟩
theorem rule_b8ea50ba8504_5 (e : Evidence) (c : Claim) :
    review check_b8ea50ba8504_5 e c = .matchesText ↔ applies check_b8ea50ba8504_5 e c :=
  matches_iff check_b8ea50ba8504_5 e c
example : tests check_b8ea50ba8504_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十七条（节选）　鼓励各类商业保险机构增设预防伤残风险和面向残疾人的专项险种。
鼓励事项
-/
def check_b8ea50ba8504_27 : Rule := ⟨.encourage, "", none, "各类商业保险机构增设预防伤残风险和面向残疾人的专项险种"⟩
theorem rule_b8ea50ba8504_27 (e : Evidence) (c : Claim) :
    review check_b8ea50ba8504_27 e c = .matchesText ↔ applies check_b8ea50ba8504_27 e c :=
  matches_iff check_b8ea50ba8504_27 e c
example : tests check_b8ea50ba8504_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十一条（节选）　鼓励从事营业性运输的船舶的所有人或者经营人投保第三者责任险和危险货物承运人责任险。
鼓励事项
-/
def check_b99909327e05_21 : Rule := ⟨.encourage, "", none, "从事营业性运输的船舶的所有人或者经营人投保第三者责任险和危险货物承运人责任险"⟩
theorem rule_b99909327e05_21 (e : Evidence) (c : Claim) :
    review check_b99909327e05_21 e c = .matchesText ↔ applies check_b99909327e05_21 e c :=
  matches_iff check_b99909327e05_21 e c
example : tests check_b99909327e05_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第八条（节选）　鼓励乡级、村级河湖长运用无人机航拍、视频监控等技术手段开展河湖巡查工作。
鼓励事项
-/
def check_f25a06d57161_8 : Rule := ⟨.encourage, "", none, "乡级、村级河湖长运用无人机航拍、视频监控等技术手段开展河湖巡查工作"⟩
theorem rule_f25a06d57161_8 (e : Evidence) (c : Claim) :
    review check_f25a06d57161_8 e c = .matchesText ↔ applies check_f25a06d57161_8 e c :=
  matches_iff check_f25a06d57161_8 e c
example : tests check_f25a06d57161_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第四条（节选）　鼓励社会对法律援助事业提供捐助。
鼓励事项
-/
def check_8bd008931384_4 : Rule := ⟨.encourage, "", none, "社会对法律援助事业提供捐助"⟩
theorem rule_8bd008931384_4 (e : Evidence) (c : Claim) :
    review check_8bd008931384_4 e c = .matchesText ↔ applies check_8bd008931384_4 e c :=
  matches_iff check_8bd008931384_4 e c
example : tests check_8bd008931384_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第六条（节选）　鼓励社会团体、其他组织和法律服务人员自愿对经济困难或者有其他特殊困难的当事人提供无偿的法律服务。
鼓励事项
-/
def check_8bd008931384_6 : Rule := ⟨.encourage, "", none, "社会团体、其他组织和法律服务人员自愿对经济困难或者有其他特殊困难的当事人提供无偿的法律服务"⟩
theorem rule_8bd008931384_6 (e : Evidence) (c : Claim) :
    review check_8bd008931384_6 e c = .matchesText ↔ applies check_8bd008931384_6 e c :=
  matches_iff check_8bd008931384_6 e c
example : tests check_8bd008931384_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十六条（节选）　鼓励单位和个人通过捐赠方式参与海塘工程建设。
鼓励事项
-/
def check_6ee22d207577_16 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠方式参与海塘工程建设"⟩
theorem rule_6ee22d207577_16 (e : Evidence) (c : Claim) :
    review check_6ee22d207577_16 e c = .matchesText ↔ applies check_6ee22d207577_16 e c :=
  matches_iff check_6ee22d207577_16 e c
example : tests check_6ee22d207577_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第六条（节选）　鼓励、支持社会力量开展消防公益活动和消防宣传、火灾预防等志愿服务活动。
鼓励与支持事项
-/
def check_3c86310b273e_6 : Rule := ⟨.both, "", none, "社会力量开展消防公益活动和消防宣传、火灾预防等志愿服务活动"⟩
theorem rule_3c86310b273e_6 (e : Evidence) (c : Claim) :
    review check_3c86310b273e_6 e c = .matchesText ↔ applies check_3c86310b273e_6 e c :=
  matches_iff check_3c86310b273e_6 e c
example : tests check_3c86310b273e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十六条（节选）　鼓励居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材。
鼓励事项
-/
def check_3c86310b273e_16 : Rule := ⟨.encourage, "", none, "居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材"⟩
theorem rule_3c86310b273e_16 (e : Evidence) (c : Claim) :
    review check_3c86310b273e_16 e c = .matchesText ↔ applies check_3c86310b273e_16 e c :=
  matches_iff check_3c86310b273e_16 e c
example : tests check_3c86310b273e_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第七条（节选）　鼓励渔业生产者依法成立或者参加渔业专业合作组织。
鼓励事项
-/
def check_1ff1733f35b3_7 : Rule := ⟨.encourage, "", none, "渔业生产者依法成立或者参加渔业专业合作组织"⟩
theorem rule_1ff1733f35b3_7 (e : Evidence) (c : Claim) :
    review check_1ff1733f35b3_7 e c = .matchesText ↔ applies check_1ff1733f35b3_7 e c :=
  matches_iff check_1ff1733f35b3_7 e c
example : tests check_1ff1733f35b3_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十四条（节选）　鼓励小型渔业船舶安装安全救助信息系统终端设备。
鼓励事项
-/
def check_1ff1733f35b3_24 : Rule := ⟨.encourage, "", none, "小型渔业船舶安装安全救助信息系统终端设备"⟩
theorem rule_1ff1733f35b3_24 (e : Evidence) (c : Claim) :
    review check_1ff1733f35b3_24 e c = .matchesText ↔ applies check_1ff1733f35b3_24 e c :=
  matches_iff check_1ff1733f35b3_24 e c
example : tests check_1ff1733f35b3_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十五条（节选）　鼓励用能单位通过使用绿色电力、购买绿色电力证书等提高可再生能源消费比重。
鼓励事项
-/
def check_6b589c75caf0_25 : Rule := ⟨.encourage, "", none, "用能单位通过使用绿色电力、购买绿色电力证书等提高可再生能源消费比重"⟩
theorem rule_6b589c75caf0_25 (e : Evidence) (c : Claim) :
    review check_6b589c75caf0_25 e c = .matchesText ↔ applies check_6b589c75caf0_25 e c :=
  matches_iff check_6b589c75caf0_25 e c
example : tests check_6b589c75caf0_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第四十一条（节选）　鼓励企业与高等院校、职业学校等开展绿色低碳领域人才订单式培养。
鼓励事项
-/
def check_6b589c75caf0_41 : Rule := ⟨.encourage, "", none, "企业与高等院校、职业学校等开展绿色低碳领域人才订单式培养"⟩
theorem rule_6b589c75caf0_41 (e : Evidence) (c : Claim) :
    review check_6b589c75caf0_41 e c = .matchesText ↔ applies check_6b589c75caf0_41 e c :=
  matches_iff check_6b589c75caf0_41 e c
example : tests check_6b589c75caf0_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第四十七条（节选）　鼓励保险业金融机构在绿色产品质量、绿色建筑性能、绿色技术首台（套）装备和首批次新材料应用等领域创新绿色保险业务。
鼓励事项
-/
def check_6b589c75caf0_47 : Rule := ⟨.encourage, "", none, "保险业金融机构在绿色产品质量、绿色建筑性能、绿色技术首台（套）装备和首批次新材料应用等领域创新绿色保险业务"⟩
theorem rule_6b589c75caf0_47 (e : Evidence) (c : Claim) :
    review check_6b589c75caf0_47 e c = .matchesText ↔ applies check_6b589c75caf0_47 e c :=
  matches_iff check_6b589c75caf0_47 e c
example : tests check_6b589c75caf0_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第十九条（节选）　支持符合条件的城市参与国际湿地城市认证。
支持事项
-/
def check_bb778b941e24_19 : Rule := ⟨.support, "", some "符合条件的", "城市参与国际湿地城市认证"⟩
theorem rule_bb778b941e24_19 (e : Evidence) (c : Claim) :
    review check_bb778b941e24_19 e c = .matchesText ↔ applies check_bb778b941e24_19 e c :=
  matches_iff check_bb778b941e24_19 e c
example : tests check_bb778b941e24_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十八条（节选）　鼓励公民、法人和其他组织对爱国卫生工作进行资助、捐赠。
鼓励事项
-/
def check_798d0aa54709_38 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对爱国卫生工作进行资助、捐赠"⟩
theorem rule_798d0aa54709_38 (e : Evidence) (c : Claim) :
    review check_798d0aa54709_38 e c = .matchesText ↔ applies check_798d0aa54709_38 e c :=
  matches_iff check_798d0aa54709_38 e c
example : tests check_798d0aa54709_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十五条（节选）　鼓励和支持社会资本参与生态环境修复。
鼓励与支持事项
-/
def check_2f965052cd82_25 : Rule := ⟨.both, "", none, "社会资本参与生态环境修复"⟩
theorem rule_2f965052cd82_25 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_25 e c = .matchesText ↔ applies check_2f965052cd82_25 e c :=
  matches_iff check_2f965052cd82_25 e c
example : tests check_2f965052cd82_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十七条（节选）　鼓励和支持从事铅蓄电池制造、皮革及其制品生产、化学原料及化学制品制造等具有高环境风险的企业投保环境污染责任保险。
鼓励与支持事项
-/
def check_2f965052cd82_27 : Rule := ⟨.both, "", none, "从事铅蓄电池制造、皮革及其制品生产、化学原料及化学制品制造等具有高环境风险的企业投保环境污染责任保险"⟩
theorem rule_2f965052cd82_27 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_27 e c = .matchesText ↔ applies check_2f965052cd82_27 e c :=
  matches_iff check_2f965052cd82_27 e c
example : tests check_2f965052cd82_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第四十四条（节选）　鼓励将山区、海岛县（市）确定为职工疗养目的地。
鼓励事项
-/
def check_2f965052cd82_44 : Rule := ⟨.encourage, "", none, "将山区、海岛县（市）确定为职工疗养目的地"⟩
theorem rule_2f965052cd82_44 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_44 e c = .matchesText ↔ applies check_2f965052cd82_44 e c :=
  matches_iff check_2f965052cd82_44 e c
example : tests check_2f965052cd82_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第四十五条（节选）　鼓励社会资本以投资、与政府合作等方式参与生态产品经营开发。
鼓励事项
-/
def check_2f965052cd82_45 : Rule := ⟨.encourage, "", none, "社会资本以投资、与政府合作等方式参与生态产品经营开发"⟩
theorem rule_2f965052cd82_45 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_45 e c = .matchesText ↔ applies check_2f965052cd82_45 e c :=
  matches_iff check_2f965052cd82_45 e c
example : tests check_2f965052cd82_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十三条（节选）　鼓励生态环境监测设施、污水集中处理设施、生活垃圾集中处理设施、危险废物和废弃电器电子产品集中处理设施向公众开放。
鼓励事项
-/
def check_2f965052cd82_53 : Rule := ⟨.encourage, "", none, "生态环境监测设施、污水集中处理设施、生活垃圾集中处理设施、危险废物和废弃电器电子产品集中处理设施向公众开放"⟩
theorem rule_2f965052cd82_53 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_53 e c = .matchesText ↔ applies check_2f965052cd82_53 e c :=
  matches_iff check_2f965052cd82_53 e c
example : tests check_2f965052cd82_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十八条（节选）　鼓励从事生态环境保护、再生资源回收利用等生产经营者针对特定类型的可回收物、有害垃圾设置专门的收集容器。
鼓励事项
-/
def check_8356279fe0f8_28 : Rule := ⟨.encourage, "", none, "从事生态环境保护、再生资源回收利用等生产经营者针对特定类型的可回收物、有害垃圾设置专门的收集容器"⟩
theorem rule_8356279fe0f8_28 (e : Evidence) (c : Claim) :
    review check_8356279fe0f8_28 e c = .matchesText ↔ applies check_8356279fe0f8_28 e c :=
  matches_iff check_8356279fe0f8_28 e c
example : tests check_8356279fe0f8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十四条（节选）　鼓励、支持已投入使用的住宅小区、公共建筑、公共停车场建设电动汽车充电设施。
鼓励与支持事项
-/
def check_db3c70e51283_24 : Rule := ⟨.both, "", none, "已投入使用的住宅小区、公共建筑、公共停车场建设电动汽车充电设施"⟩
theorem rule_db3c70e51283_24 (e : Evidence) (c : Claim) :
    review check_db3c70e51283_24 e c = .matchesText ↔ applies check_db3c70e51283_24 e c :=
  matches_iff check_db3c70e51283_24 e c
example : tests check_db3c70e51283_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第二十条（节选）　鼓励行业组织依法建立消费者投诉和维权第三方平台。
鼓励事项
-/
def check_c1d8ab18291e_20 : Rule := ⟨.encourage, "", none, "行业组织依法建立消费者投诉和维权第三方平台"⟩
theorem rule_c1d8ab18291e_20 (e : Evidence) (c : Claim) :
    review check_c1d8ab18291e_20 e c = .matchesText ↔ applies check_c1d8ab18291e_20 e c :=
  matches_iff check_c1d8ab18291e_20 e c
example : tests check_c1d8ab18291e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十二条（节选）　鼓励基层老年人协会参与社区居家养老服务照料中心的服务与管理。
鼓励事项
-/
def check_cc537830a43c_12 : Rule := ⟨.encourage, "", none, "基层老年人协会参与社区居家养老服务照料中心的服务与管理"⟩
theorem rule_cc537830a43c_12 (e : Evidence) (c : Claim) :
    review check_cc537830a43c_12 e c = .matchesText ↔ applies check_cc537830a43c_12 e c :=
  matches_iff check_cc537830a43c_12 e c
example : tests check_cc537830a43c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第七条（节选）　鼓励公民、法人和其他组织参与社会救助。
鼓励事项
-/
def check_f99aa438d81a_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与社会救助"⟩
theorem rule_f99aa438d81a_7 (e : Evidence) (c : Claim) :
    review check_f99aa438d81a_7 e c = .matchesText ↔ applies check_f99aa438d81a_7 e c :=
  matches_iff check_f99aa438d81a_7 e c
example : tests check_f99aa438d81a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十三条（节选）　鼓励依法设立的公益慈善类社会组织按照其章程参与社会救助。
鼓励事项
-/
def check_f99aa438d81a_43 : Rule := ⟨.encourage, "", none, "依法设立的公益慈善类社会组织按照其章程参与社会救助"⟩
theorem rule_f99aa438d81a_43 (e : Evidence) (c : Claim) :
    review check_f99aa438d81a_43 e c = .matchesText ↔ applies check_f99aa438d81a_43 e c :=
  matches_iff check_f99aa438d81a_43 e c
example : tests check_f99aa438d81a_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第五条（节选）　鼓励社会力量兴办科普事业。
鼓励事项
-/
def check_3d9c7892e2ec_5 : Rule := ⟨.encourage, "", none, "社会力量兴办科普事业"⟩
theorem rule_3d9c7892e2ec_5 (e : Evidence) (c : Claim) :
    review check_3d9c7892e2ec_5 e c = .matchesText ↔ applies check_3d9c7892e2ec_5 e c :=
  matches_iff check_3d9c7892e2ec_5 e c
example : tests check_3d9c7892e2ec_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第二十三条（节选）　支持有条件的工业遗产和闲置淘汰生产设施改建为科技博物馆、工业博物馆、安全体验场馆和科普创意园等科普设施。
支持事项
-/
def check_3d9c7892e2ec_23 : Rule := ⟨.support, "", some "有条件的", "工业遗产和闲置淘汰生产设施改建为科技博物馆、工业博物馆、安全体验场馆和科普创意园等科普设施"⟩
theorem rule_3d9c7892e2ec_23 (e : Evidence) (c : Claim) :
    review check_3d9c7892e2ec_23 e c = .matchesText ↔ applies check_3d9c7892e2ec_23 e c :=
  matches_iff check_3d9c7892e2ec_23 e c
example : tests check_3d9c7892e2ec_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第二十九条（节选）　鼓励旅游经营者利用科普资源开发体验式科普旅游项目和科普旅游线路。
鼓励事项
-/
def check_3d9c7892e2ec_29 : Rule := ⟨.encourage, "", none, "旅游经营者利用科普资源开发体验式科普旅游项目和科普旅游线路"⟩
theorem rule_3d9c7892e2ec_29 (e : Evidence) (c : Claim) :
    review check_3d9c7892e2ec_29 e c = .matchesText ↔ applies check_3d9c7892e2ec_29 e c :=
  matches_iff check_3d9c7892e2ec_29 e c
example : tests check_3d9c7892e2ec_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十四条（节选）　鼓励和支持老科技工作者参与科普工作。
鼓励与支持事项
-/
def check_3d9c7892e2ec_44 : Rule := ⟨.both, "", none, "老科技工作者参与科普工作"⟩
theorem rule_3d9c7892e2ec_44 (e : Evidence) (c : Claim) :
    review check_3d9c7892e2ec_44 e c = .matchesText ↔ applies check_3d9c7892e2ec_44 e c :=
  matches_iff check_3d9c7892e2ec_44 e c
example : tests check_3d9c7892e2ec_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第六十六条（节选）　支持科技型企业通过上市挂牌、发行债券、发行知识产权证券化产品等方式进行融资。
支持事项
-/
def check_84498656d85e_66 : Rule := ⟨.support, "", none, "科技型企业通过上市挂牌、发行债券、发行知识产权证券化产品等方式进行融资"⟩
theorem rule_84498656d85e_66 (e : Evidence) (c : Claim) :
    review check_84498656d85e_66 e c = .matchesText ↔ applies check_84498656d85e_66 e c :=
  matches_iff check_84498656d85e_66 e c
example : tests check_84498656d85e_66 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十三条（节选）　鼓励对严格管控类农用地采取调整种植结构等风险管控措施。
鼓励事项
-/
def check_eb63b04da706_13 : Rule := ⟨.encourage, "", none, "对严格管控类农用地采取调整种植结构等风险管控措施"⟩
theorem rule_eb63b04da706_13 (e : Evidence) (c : Claim) :
    review check_eb63b04da706_13 e c = .matchesText ↔ applies check_eb63b04da706_13 e c :=
  matches_iff check_eb63b04da706_13 e c
example : tests check_eb63b04da706_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第三十条（节选）　鼓励社会资金投资建设粮食流通基础设施。
鼓励事项
-/
def check_eb63b04da706_30 : Rule := ⟨.encourage, "", none, "社会资金投资建设粮食流通基础设施"⟩
theorem rule_eb63b04da706_30 (e : Evidence) (c : Claim) :
    review check_eb63b04da706_30 e c = .matchesText ↔ applies check_eb63b04da706_30 e c :=
  matches_iff check_eb63b04da706_30 e c
example : tests check_eb63b04da706_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十七条（节选）　鼓励具备应急救护技能的个人参与应急救护服务。
鼓励事项
-/
def check_2f95ac4c9517_37 : Rule := ⟨.encourage, "", none, "具备应急救护技能的个人参与应急救护服务"⟩
theorem rule_2f95ac4c9517_37 (e : Evidence) (c : Claim) :
    review check_2f95ac4c9517_37 e c = .matchesText ↔ applies check_2f95ac4c9517_37 e c :=
  matches_iff check_2f95ac4c9517_37 e c
example : tests check_2f95ac4c9517_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十一条（节选）　鼓励文艺工作者、文艺表演团体、演出场所经营单位等开展以红色资源为题材的小说、戏剧、音乐、美术、曲艺、影视等文学艺术作品创作、展演展映等活动。
鼓励事项
-/
def check_a0a93f3d2fce_31 : Rule := ⟨.encourage, "", none, "文艺工作者、文艺表演团体、演出场所经营单位等开展以红色资源为题材的小说、戏剧、音乐、美术、曲艺、影视等文学艺术作品创作、展演展映等活动"⟩
theorem rule_a0a93f3d2fce_31 (e : Evidence) (c : Claim) :
    review check_a0a93f3d2fce_31 e c = .matchesText ↔ applies check_a0a93f3d2fce_31 e c :=
  matches_iff check_a0a93f3d2fce_31 e c
example : tests check_a0a93f3d2fce_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十五条（节选）　鼓励在重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动。
鼓励事项
-/
def check_a0a93f3d2fce_35 : Rule := ⟨.encourage, "", none, "在重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动"⟩
theorem rule_a0a93f3d2fce_35 (e : Evidence) (c : Claim) :
    review check_a0a93f3d2fce_35 e c = .matchesText ↔ applies check_a0a93f3d2fce_35 e c :=
  matches_iff check_a0a93f3d2fce_35 e c
example : tests check_a0a93f3d2fce_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第三十条（节选）　鼓励设区的市、县(市、区)探索建立行政执法辅助人员统一管理制度,实现统一招录、统一培训、统一待遇、统一调配使用。
鼓励事项
-/
def check_b411474446e1_30 : Rule := ⟨.encourage, "", none, "设区的市、县(市、区)探索建立行政执法辅助人员统一管理制度,实现统一招录、统一培训、统一待遇、统一调配使用"⟩
theorem rule_b411474446e1_30 (e : Evidence) (c : Claim) :
    review check_b411474446e1_30 e c = .matchesText ↔ applies check_b411474446e1_30 e c :=
  matches_iff check_b411474446e1_30 e c
example : tests check_b411474446e1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十五条（节选）　鼓励用能单位通过使用绿色电力、购买绿色电力证书等提高可再生能源消费比重。
鼓励事项
-/
def check_d7b78ac9e847_25 : Rule := ⟨.encourage, "", none, "用能单位通过使用绿色电力、购买绿色电力证书等提高可再生能源消费比重"⟩
theorem rule_d7b78ac9e847_25 (e : Evidence) (c : Claim) :
    review check_d7b78ac9e847_25 e c = .matchesText ↔ applies check_d7b78ac9e847_25 e c :=
  matches_iff check_d7b78ac9e847_25 e c
example : tests check_d7b78ac9e847_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第四十一条（节选）　鼓励企业与高等院校、职业学校等开展绿色低碳领域人才订单式培养。
鼓励事项
-/
def check_d7b78ac9e847_41 : Rule := ⟨.encourage, "", none, "企业与高等院校、职业学校等开展绿色低碳领域人才订单式培养"⟩
theorem rule_d7b78ac9e847_41 (e : Evidence) (c : Claim) :
    review check_d7b78ac9e847_41 e c = .matchesText ↔ applies check_d7b78ac9e847_41 e c :=
  matches_iff check_d7b78ac9e847_41 e c
example : tests check_d7b78ac9e847_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第四十七条（节选）　鼓励保险业金融机构在绿色产品质量、绿色建筑性能、绿色技术首台（套）装备和首批次新材料应用等领域创新绿色保险业务。
鼓励事项
-/
def check_d7b78ac9e847_47 : Rule := ⟨.encourage, "", none, "保险业金融机构在绿色产品质量、绿色建筑性能、绿色技术首台（套）装备和首批次新材料应用等领域创新绿色保险业务"⟩
theorem rule_d7b78ac9e847_47 (e : Evidence) (c : Claim) :
    review check_d7b78ac9e847_47 e c = .matchesText ↔ applies check_d7b78ac9e847_47 e c :=
  matches_iff check_d7b78ac9e847_47 e c
example : tests check_d7b78ac9e847_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十六条（节选）　鼓励建筑节能服务机构为建筑运行和既有民用建筑节能改造提供合同能源管理服务。
鼓励事项
-/
def check_1084ab218d70_26 : Rule := ⟨.encourage, "", none, "建筑节能服务机构为建筑运行和既有民用建筑节能改造提供合同能源管理服务"⟩
theorem rule_1084ab218d70_26 (e : Evidence) (c : Claim) :
    review check_1084ab218d70_26 e c = .matchesText ↔ applies check_1084ab218d70_26 e c :=
  matches_iff check_1084ab218d70_26 e c
example : tests check_1084ab218d70_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十五条（节选）　鼓励和支持民用建筑在勘察、设计、施工和运营管理中推广应用建筑信息模型技术。
鼓励与支持事项
-/
def check_1084ab218d70_35 : Rule := ⟨.both, "", none, "民用建筑在勘察、设计、施工和运营管理中推广应用建筑信息模型技术"⟩
theorem rule_1084ab218d70_35 (e : Evidence) (c : Claim) :
    review check_1084ab218d70_35 e c = .matchesText ↔ applies check_1084ab218d70_35 e c :=
  matches_iff check_1084ab218d70_35 e c
example : tests check_1084ab218d70_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十九条（节选）　鼓励国家机关、学校、医院、大型商场、交通站场等单位在其建筑屋面安装分布式光伏发电系统。
鼓励事项
-/
def check_1084ab218d70_39 : Rule := ⟨.encourage, "", none, "国家机关、学校、医院、大型商场、交通站场等单位在其建筑屋面安装分布式光伏发电系统"⟩
theorem rule_1084ab218d70_39 (e : Evidence) (c : Claim) :
    review check_1084ab218d70_39 e c = .matchesText ↔ applies check_1084ab218d70_39 e c :=
  matches_iff check_1084ab218d70_39 e c
example : tests check_1084ab218d70_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四十条（节选）　鼓励利用建筑的外立面、结构层、屋面进行立体绿化。
鼓励事项
-/
def check_1084ab218d70_40 : Rule := ⟨.encourage, "", none, "利用建筑的外立面、结构层、屋面进行立体绿化"⟩
theorem rule_1084ab218d70_40 (e : Evidence) (c : Claim) :
    review check_1084ab218d70_40 e c = .matchesText ↔ applies check_1084ab218d70_40 e c :=
  matches_iff check_1084ab218d70_40 e c
example : tests check_1084ab218d70_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第七条（节选）　鼓励用人单位根据本单位实际情况为职工建立企业年金。
鼓励事项
-/
def check_e81b1a594a42_7 : Rule := ⟨.encourage, "", none, "用人单位根据本单位实际情况为职工建立企业年金"⟩
theorem rule_e81b1a594a42_7 (e : Evidence) (c : Claim) :
    review check_e81b1a594a42_7 e c = .matchesText ↔ applies check_e81b1a594a42_7 e c :=
  matches_iff check_e81b1a594a42_7 e c
example : tests check_e81b1a594a42_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第六条（节选）　鼓励和支持有关行业协（学）会在计量活动中发挥行业自律、专业技术指导、职业技术培训、信息咨询等作用。
鼓励与支持事项
-/
def check_1bc26374fed5_6 : Rule := ⟨.both, "", none, "有关行业协（学）会在计量活动中发挥行业自律、专业技术指导、职业技术培训、信息咨询等作用"⟩
theorem rule_1bc26374fed5_6 (e : Evidence) (c : Claim) :
    review check_1bc26374fed5_6 e c = .matchesText ↔ applies check_1bc26374fed5_6 e c :=
  matches_iff check_1bc26374fed5_6 e c
example : tests check_1bc26374fed5_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十一条（节选）　鼓励采用集装箱车辆、封闭厢式车辆和重型车辆以及甩挂运输方式从事道路货物运输经营。
鼓励事项
-/
def check_d5b278273081_31 : Rule := ⟨.encourage, "", none, "采用集装箱车辆、封闭厢式车辆和重型车辆以及甩挂运输方式从事道路货物运输经营"⟩
theorem rule_d5b278273081_31 (e : Evidence) (c : Claim) :
    review check_d5b278273081_31 e c = .matchesText ↔ applies check_d5b278273081_31 e c :=
  matches_iff check_d5b278273081_31 e c
example : tests check_d5b278273081_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十六条（节选）　鼓励道路运输经营者使用符合国家标准的新能源汽车从事道路运输。
鼓励事项
-/
def check_d5b278273081_36 : Rule := ⟨.encourage, "", none, "道路运输经营者使用符合国家标准的新能源汽车从事道路运输"⟩
theorem rule_d5b278273081_36 (e : Evidence) (c : Claim) :
    review check_d5b278273081_36 e c = .matchesText ↔ applies check_d5b278273081_36 e c :=
  matches_iff check_d5b278273081_36 e c
example : tests check_d5b278273081_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十三条（节选）　鼓励农村客运车辆和客运出租车安装智能视频监控报警装置。
鼓励事项
-/
def check_d5b278273081_43 : Rule := ⟨.encourage, "", none, "农村客运车辆和客运出租车安装智能视频监控报警装置"⟩
theorem rule_d5b278273081_43 (e : Evidence) (c : Claim) :
    review check_d5b278273081_43 e c = .matchesText ↔ applies check_d5b278273081_43 e c :=
  matches_iff check_d5b278273081_43 e c
example : tests check_d5b278273081_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十七条（节选）　鼓励值班救护车配备急救护士。
鼓励事项
-/
def check_eadb481e1c82_27 : Rule := ⟨.encourage, "", none, "值班救护车配备急救护士"⟩
theorem rule_eadb481e1c82_27 (e : Evidence) (c : Claim) :
    review check_eadb481e1c82_27 e c = .matchesText ↔ applies check_eadb481e1c82_27 e c :=
  matches_iff check_eadb481e1c82_27 e c
example : tests check_eadb481e1c82_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
