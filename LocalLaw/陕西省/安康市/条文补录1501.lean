import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第五条（节选）　鼓励和支持基层群众性自治组织、群众团体、社会组织等依法依规协助做好12345热线有关诉求办理工作。
鼓励与支持事项
-/
def check_59eb8441898c_5 : Rule := ⟨.both, "", none, "基层群众性自治组织、群众团体、社会组织等依法依规协助做好12345热线有关诉求办理工作"⟩
theorem rule_59eb8441898c_5 (e : Evidence) (c : Claim) :
    review check_59eb8441898c_5 e c = .matchesText ↔ applies check_59eb8441898c_5 e c :=
  matches_iff check_59eb8441898c_5 e c
example : tests check_59eb8441898c_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第十条（节选）　鼓励父母或者其他监护人陪同中小学生参与植树造林、垃圾分类等社会公益劳动和其他社会实践、志愿服务活动等。
鼓励事项
-/
def check_5861900f2674_10 : Rule := ⟨.encourage, "", none, "父母或者其他监护人陪同中小学生参与植树造林、垃圾分类等社会公益劳动和其他社会实践、志愿服务活动等"⟩
theorem rule_5861900f2674_10 (e : Evidence) (c : Claim) :
    review check_5861900f2674_10 e c = .matchesText ↔ applies check_5861900f2674_10 e c :=
  matches_iff check_5861900f2674_10 e c
example : tests check_5861900f2674_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第九条（节选）　鼓励和支持志愿组织、志愿者开展反餐饮浪费宣传教育。
鼓励与支持事项
-/
def check_c455d5cc0af8_9 : Rule := ⟨.both, "", none, "志愿组织、志愿者开展反餐饮浪费宣传教育"⟩
theorem rule_c455d5cc0af8_9 (e : Evidence) (c : Claim) :
    review check_c455d5cc0af8_9 e c = .matchesText ↔ applies check_c455d5cc0af8_9 e c :=
  matches_iff check_c455d5cc0af8_9 e c
example : tests check_c455d5cc0af8_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第二十一条（节选）　鼓励养犬人购买犬只责任保险。
鼓励事项
-/
def check_8bed1bcc9ebe_21 : Rule := ⟨.encourage, "", none, "养犬人购买犬只责任保险"⟩
theorem rule_8bed1bcc9ebe_21 (e : Evidence) (c : Claim) :
    review check_8bed1bcc9ebe_21 e c = .matchesText ↔ applies check_8bed1bcc9ebe_21 e c :=
  matches_iff check_8bed1bcc9ebe_21 e c
example : tests check_8bed1bcc9ebe_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第三十条（节选）　鼓励动物保护组织、单位或者个人依法领养犬只。
鼓励事项
-/
def check_8bed1bcc9ebe_30 : Rule := ⟨.encourage, "", none, "动物保护组织、单位或者个人依法领养犬只"⟩
theorem rule_8bed1bcc9ebe_30 (e : Evidence) (c : Claim) :
    review check_8bed1bcc9ebe_30 e c = .matchesText ↔ applies check_8bed1bcc9ebe_30 e c :=
  matches_iff check_8bed1bcc9ebe_30 e c
example : tests check_8bed1bcc9ebe_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十条（节选）　鼓励和支持社会力量因地制宜开展灵活多样的助餐服务。
鼓励与支持事项
-/
def check_7b9186209e1a_20 : Rule := ⟨.both, "", none, "社会力量因地制宜开展灵活多样的助餐服务"⟩
theorem rule_7b9186209e1a_20 (e : Evidence) (c : Claim) :
    review check_7b9186209e1a_20 e c = .matchesText ↔ applies check_7b9186209e1a_20 e c :=
  matches_iff check_7b9186209e1a_20 e c
example : tests check_7b9186209e1a_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十六条（节选）　支持家政、物流、餐饮、物业服务等企业为居家老年人提供寻访探视、紧急救援、助餐、助医、助洁、助浴、助行等服务。
支持事项
-/
def check_7b9186209e1a_26 : Rule := ⟨.support, "", none, "家政、物流、餐饮、物业服务等企业为居家老年人提供寻访探视、紧急救援、助餐、助医、助洁、助浴、助行等服务"⟩
theorem rule_7b9186209e1a_26 (e : Evidence) (c : Claim) :
    review check_7b9186209e1a_26 e c = .matchesText ↔ applies check_7b9186209e1a_26 e c :=
  matches_iff check_7b9186209e1a_26 e c
example : tests check_7b9186209e1a_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十三条（节选）　鼓励市场主体根据市场需求为老年人提供个性化的养老服务。
鼓励事项
-/
def check_7b9186209e1a_33 : Rule := ⟨.encourage, "", none, "市场主体根据市场需求为老年人提供个性化的养老服务"⟩
theorem rule_7b9186209e1a_33 (e : Evidence) (c : Claim) :
    review check_7b9186209e1a_33 e c = .matchesText ↔ applies check_7b9186209e1a_33 e c :=
  matches_iff check_7b9186209e1a_33 e c
example : tests check_7b9186209e1a_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十七条（节选）　鼓励国家机关和企业事业单位干部职工、村（社区）工作者、在校学生、低龄健康老年人等参加居家养老志愿服务。
鼓励事项
-/
def check_7b9186209e1a_37 : Rule := ⟨.encourage, "", none, "国家机关和企业事业单位干部职工、村（社区）工作者、在校学生、低龄健康老年人等参加居家养老志愿服务"⟩
theorem rule_7b9186209e1a_37 (e : Evidence) (c : Claim) :
    review check_7b9186209e1a_37 e c = .matchesText ↔ applies check_7b9186209e1a_37 e c :=
  matches_iff check_7b9186209e1a_37 e c
example : tests check_7b9186209e1a_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第二十四条（节选）　鼓励户外广告设施设置人为户外广告设施购买安全责任保险。
鼓励事项
-/
def check_551502af1f56_24 : Rule := ⟨.encourage, "", none, "户外广告设施设置人为户外广告设施购买安全责任保险"⟩
theorem rule_551502af1f56_24 (e : Evidence) (c : Claim) :
    review check_551502af1f56_24 e c = .matchesText ↔ applies check_551502af1f56_24 e c :=
  matches_iff check_551502af1f56_24 e c
example : tests check_551502af1f56_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十四条（节选）　鼓励国家机关、社会团体、企业事业单位和其他组织向社会公众开放本单位停车场、卫生间和文化体育设施。
鼓励事项
-/
def check_a08ed858e78d_34 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位和其他组织向社会公众开放本单位停车场、卫生间和文化体育设施"⟩
theorem rule_a08ed858e78d_34 (e : Evidence) (c : Claim) :
    review check_a08ed858e78d_34 e c = .matchesText ↔ applies check_a08ed858e78d_34 e c :=
  matches_iff check_a08ed858e78d_34 e c
example : tests check_a08ed858e78d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十八条（节选）　鼓励和支持村（居）民委员会组建应急救援队伍。
鼓励与支持事项
-/
def check_4936727d4114_18 : Rule := ⟨.both, "", none, "村（居）民委员会组建应急救援队伍"⟩
theorem rule_4936727d4114_18 (e : Evidence) (c : Claim) :
    review check_4936727d4114_18 e c = .matchesText ↔ applies check_4936727d4114_18 e c :=
  matches_iff check_4936727d4114_18 e c
example : tests check_4936727d4114_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第七条（节选）　鼓励社会资本依法参与公共停车场投资、建设、经营和管理。
鼓励事项
-/
def check_70263bde4585_7 : Rule := ⟨.encourage, "", none, "社会资本依法参与公共停车场投资、建设、经营和管理"⟩
theorem rule_70263bde4585_7 (e : Evidence) (c : Claim) :
    review check_70263bde4585_7 e c = .matchesText ↔ applies check_70263bde4585_7 e c :=
  matches_iff check_70263bde4585_7 e c
example : tests check_70263bde4585_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第八条（节选）　鼓励企业、社会组织和个人对汉江流域水质保护事业投资、捐赠。
鼓励事项
-/
def check_cd8b0bce80e4_8 : Rule := ⟨.encourage, "", none, "企业、社会组织和个人对汉江流域水质保护事业投资、捐赠"⟩
theorem rule_cd8b0bce80e4_8 (e : Evidence) (c : Claim) :
    review check_cd8b0bce80e4_8 e c = .matchesText ↔ applies check_cd8b0bce80e4_8 e c :=
  matches_iff check_cd8b0bce80e4_8 e c
example : tests check_cd8b0bce80e4_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第四十一条（节选）　鼓励县（市、区）之间建立生态保护补偿机制。
鼓励事项
-/
def check_cd8b0bce80e4_41 : Rule := ⟨.encourage, "", none, "县（市、区）之间建立生态保护补偿机制"⟩
theorem rule_cd8b0bce80e4_41 (e : Evidence) (c : Claim) :
    review check_cd8b0bce80e4_41 e c = .matchesText ↔ applies check_cd8b0bce80e4_41 e c :=
  matches_iff check_cd8b0bce80e4_41 e c
example : tests check_cd8b0bce80e4_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织参与汉调二黄艺术保护传承发展工作。
鼓励与支持事项
-/
def check_5b9ac36e4944_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与汉调二黄艺术保护传承发展工作"⟩
theorem rule_5b9ac36e4944_6 (e : Evidence) (c : Claim) :
    review check_5b9ac36e4944_6 e c = .matchesText ↔ applies check_5b9ac36e4944_6 e c :=
  matches_iff check_5b9ac36e4944_6 e c
example : tests check_5b9ac36e4944_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三十一条（节选）　鼓励凤堰梯田保护区域内的村集体经济组织及其村民依法利用凤堰梯田资源从事乡村旅游、餐饮住宿、民俗展示、农事体验、研学实践等经营活动。
鼓励事项
-/
def check_f31e7a2909a0_31 : Rule := ⟨.encourage, "", none, "凤堰梯田保护区域内的村集体经济组织及其村民依法利用凤堰梯田资源从事乡村旅游、餐饮住宿、民俗展示、农事体验、研学实践等经营活动"⟩
theorem rule_f31e7a2909a0_31 (e : Evidence) (c : Claim) :
    review check_f31e7a2909a0_31 e c = .matchesText ↔ applies check_f31e7a2909a0_31 e c :=
  matches_iff check_f31e7a2909a0_31 e c
example : tests check_f31e7a2909a0_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第九条（节选）　鼓励设立村级河湖长。
鼓励事项
-/
def check_37668a2b39dc_9 : Rule := ⟨.encourage, "", none, "设立村级河湖长"⟩
theorem rule_37668a2b39dc_9 (e : Evidence) (c : Claim) :
    review check_37668a2b39dc_9 e c = .matchesText ↔ applies check_37668a2b39dc_9 e c :=
  matches_iff check_37668a2b39dc_9 e c
example : tests check_37668a2b39dc_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六条（节选）　鼓励社会力量参与老旧小区、易地搬迁安置小区等的改造和服务。
鼓励事项
-/
def check_653562bb8a03_6 : Rule := ⟨.encourage, "", none, "社会力量参与老旧小区、易地搬迁安置小区等的改造和服务"⟩
theorem rule_653562bb8a03_6 (e : Evidence) (c : Claim) :
    review check_653562bb8a03_6 e c = .matchesText ↔ applies check_653562bb8a03_6 e c :=
  matches_iff check_653562bb8a03_6 e c
example : tests check_653562bb8a03_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十四条（节选）　鼓励和支持单位、个人开展可再生资源综合利用。
鼓励与支持事项
-/
def check_5d7e0c0b3893_34 : Rule := ⟨.both, "", none, "单位、个人开展可再生资源综合利用"⟩
theorem rule_5d7e0c0b3893_34 (e : Evidence) (c : Claim) :
    review check_5d7e0c0b3893_34 e c = .matchesText ↔ applies check_5d7e0c0b3893_34 e c :=
  matches_iff check_5d7e0c0b3893_34 e c
example : tests check_5d7e0c0b3893_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十九条（节选）　鼓励和支持用人单位与高等院校、科研机构等合作培养生态文明建设领域人才。
鼓励与支持事项
-/
def check_5d7e0c0b3893_49 : Rule := ⟨.both, "", none, "用人单位与高等院校、科研机构等合作培养生态文明建设领域人才"⟩
theorem rule_5d7e0c0b3893_49 (e : Evidence) (c : Claim) :
    review check_5d7e0c0b3893_49 e c = .matchesText ↔ applies check_5d7e0c0b3893_49 e c :=
  matches_iff check_5d7e0c0b3893_49 e c
example : tests check_5d7e0c0b3893_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十条（节选）　支持依法利用荒地、荒坡、荒滩、废弃矿山等开发生态旅游项目。
支持事项
-/
def check_4bfbf97d6eb8_20 : Rule := ⟨.support, "", none, "依法利用荒地、荒坡、荒滩、废弃矿山等开发生态旅游项目"⟩
theorem rule_4bfbf97d6eb8_20 (e : Evidence) (c : Claim) :
    review check_4bfbf97d6eb8_20 e c = .matchesText ↔ applies check_4bfbf97d6eb8_20 e c :=
  matches_iff check_4bfbf97d6eb8_20 e c
example : tests check_4bfbf97d6eb8_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十八条（节选）　鼓励和支持具备开放条件的红色文化遗存向社会公众开放。
鼓励与支持事项
-/
def check_279066df337a_28 : Rule := ⟨.both, "", none, "具备开放条件的红色文化遗存向社会公众开放"⟩
theorem rule_279066df337a_28 (e : Evidence) (c : Claim) :
    review check_279066df337a_28 e c = .matchesText ↔ applies check_279066df337a_28 e c :=
  matches_iff check_279066df337a_28 e c
example : tests check_279066df337a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十条（节选）　鼓励公民、法人和其他组织向市、县（市、区）文化主管部门提供陕南民歌资源信息。
鼓励事项
-/
def check_335dc8225a58_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向市、县（市、区）文化主管部门提供陕南民歌资源信息"⟩
theorem rule_335dc8225a58_10 (e : Evidence) (c : Claim) :
    review check_335dc8225a58_10 e c = .matchesText ↔ applies check_335dc8225a58_10 e c :=
  matches_iff check_335dc8225a58_10 e c
example : tests check_335dc8225a58_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
