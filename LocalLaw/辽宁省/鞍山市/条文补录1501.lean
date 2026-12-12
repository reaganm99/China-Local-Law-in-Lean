import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十三条（节选）　鼓励小额贷款公司、村镇银行、科技银行、私募股权投资机构、创业投资机构和金融租赁公司等新型金融机构依法为中小企业提供融资。
鼓励事项
-/
def check_0463d0d9bf6c_13 : Rule := ⟨.encourage, "", none, "小额贷款公司、村镇银行、科技银行、私募股权投资机构、创业投资机构和金融租赁公司等新型金融机构依法为中小企业提供融资"⟩
theorem rule_0463d0d9bf6c_13 (e : Evidence) (c : Claim) :
    review check_0463d0d9bf6c_13 e c = .matchesText ↔ applies check_0463d0d9bf6c_13 e c :=
  matches_iff check_0463d0d9bf6c_13 e c
example : tests check_0463d0d9bf6c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十八条（节选）　鼓励自然人或者法人依法以工业产权、非专利技术投资参与创办中小企业。
鼓励事项
-/
def check_0463d0d9bf6c_18 : Rule := ⟨.encourage, "", none, "自然人或者法人依法以工业产权、非专利技术投资参与创办中小企业"⟩
theorem rule_0463d0d9bf6c_18 (e : Evidence) (c : Claim) :
    review check_0463d0d9bf6c_18 e c = .matchesText ↔ applies check_0463d0d9bf6c_18 e c :=
  matches_iff check_0463d0d9bf6c_18 e c
example : tests check_0463d0d9bf6c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十六条（节选）　鼓励和支持中小工业企业参与兼并重组和海外并购。
鼓励与支持事项
-/
def check_0463d0d9bf6c_26 : Rule := ⟨.both, "", none, "中小工业企业参与兼并重组和海外并购"⟩
theorem rule_0463d0d9bf6c_26 (e : Evidence) (c : Claim) :
    review check_0463d0d9bf6c_26 e c = .matchesText ↔ applies check_0463d0d9bf6c_26 e c :=
  matches_iff check_0463d0d9bf6c_26 e c
example : tests check_0463d0d9bf6c_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十一条（节选）　鼓励中小企业引进国外专家和智力。
鼓励事项
-/
def check_0463d0d9bf6c_31 : Rule := ⟨.encourage, "", none, "中小企业引进国外专家和智力"⟩
theorem rule_0463d0d9bf6c_31 (e : Evidence) (c : Claim) :
    review check_0463d0d9bf6c_31 e c = .matchesText ↔ applies check_0463d0d9bf6c_31 e c :=
  matches_iff check_0463d0d9bf6c_31 e c
example : tests check_0463d0d9bf6c_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十条（节选）　鼓励露天停车场采取种植庇荫乔木、建设绿化隔离带、铺设植草地坪等绿化措施。
鼓励事项
-/
def check_b6151985deb4_20 : Rule := ⟨.encourage, "", none, "露天停车场采取种植庇荫乔木、建设绿化隔离带、铺设植草地坪等绿化措施"⟩
theorem rule_b6151985deb4_20 (e : Evidence) (c : Claim) :
    review check_b6151985deb4_20 e c = .matchesText ↔ applies check_b6151985deb4_20 e c :=
  matches_iff check_b6151985deb4_20 e c
example : tests check_b6151985deb4_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第六条（节选）　鼓励民间资本和社会资本参与工业遗产的保护和利用。
鼓励事项
-/
def check_217b2e9e0490_6 : Rule := ⟨.encourage, "", none, "民间资本和社会资本参与工业遗产的保护和利用"⟩
theorem rule_217b2e9e0490_6 (e : Evidence) (c : Claim) :
    review check_217b2e9e0490_6 e c = .matchesText ↔ applies check_217b2e9e0490_6 e c :=
  matches_iff check_217b2e9e0490_6 e c
example : tests check_217b2e9e0490_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第七条（节选）　鼓励单位和个人依法对破坏或者危害工业遗产的行为进行劝阻、检举或者控告。
鼓励事项
-/
def check_217b2e9e0490_7 : Rule := ⟨.encourage, "", none, "单位和个人依法对破坏或者危害工业遗产的行为进行劝阻、检举或者控告"⟩
theorem rule_217b2e9e0490_7 (e : Evidence) (c : Claim) :
    review check_217b2e9e0490_7 e c = .matchesText ↔ applies check_217b2e9e0490_7 e c :=
  matches_iff check_217b2e9e0490_7 e c
example : tests check_217b2e9e0490_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十条（节选）　鼓励工业遗产保护责任人将工业遗产向公众开放。
鼓励事项
-/
def check_217b2e9e0490_30 : Rule := ⟨.encourage, "", none, "工业遗产保护责任人将工业遗产向公众开放"⟩
theorem rule_217b2e9e0490_30 (e : Evidence) (c : Claim) :
    review check_217b2e9e0490_30 e c = .matchesText ↔ applies check_217b2e9e0490_30 e c :=
  matches_iff check_217b2e9e0490_30 e c
example : tests check_217b2e9e0490_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十二条（节选）　鼓励社会各界依法对工业遗产进行宣传推介。
鼓励事项
-/
def check_217b2e9e0490_32 : Rule := ⟨.encourage, "", none, "社会各界依法对工业遗产进行宣传推介"⟩
theorem rule_217b2e9e0490_32 (e : Evidence) (c : Claim) :
    review check_217b2e9e0490_32 e c = .matchesText ↔ applies check_217b2e9e0490_32 e c :=
  matches_iff check_217b2e9e0490_32 e c
example : tests check_217b2e9e0490_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十八条（节选）　鼓励为老年人、未成年人、残疾人、失业人员等有困难需要帮助的社会群体和个人提供志愿服务。
鼓励事项
-/
def check_984b0df7da74_18 : Rule := ⟨.encourage, "", none, "为老年人、未成年人、残疾人、失业人员等有困难需要帮助的社会群体和个人提供志愿服务"⟩
theorem rule_984b0df7da74_18 (e : Evidence) (c : Claim) :
    review check_984b0df7da74_18 e c = .matchesText ↔ applies check_984b0df7da74_18 e c :=
  matches_iff check_984b0df7da74_18 e c
example : tests check_984b0df7da74_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十九条（节选）　鼓励公民、法人或者其他组织捐赠、资助志愿服务组织和志愿服务活动。
鼓励事项
-/
def check_984b0df7da74_29 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织捐赠、资助志愿服务组织和志愿服务活动"⟩
theorem rule_984b0df7da74_29 (e : Evidence) (c : Claim) :
    review check_984b0df7da74_29 e c = .matchesText ↔ applies check_984b0df7da74_29 e c :=
  matches_iff check_984b0df7da74_29 e c
example : tests check_984b0df7da74_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十二条（节选）　鼓励技术交易服务机构为技术成果入股、企业技术创新过程中知识产权转让以及有技术参与的并购等提供服务。
鼓励事项
-/
def check_2b88db53c693_22 : Rule := ⟨.encourage, "", none, "技术交易服务机构为技术成果入股、企业技术创新过程中知识产权转让以及有技术参与的并购等提供服务"⟩
theorem rule_2b88db53c693_22 (e : Evidence) (c : Claim) :
    review check_2b88db53c693_22 e c = .matchesText ↔ applies check_2b88db53c693_22 e c :=
  matches_iff check_2b88db53c693_22 e c
example : tests check_2b88db53c693_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十三条（节选）　鼓励技术交易服务机构依法成立行业协会。
鼓励事项
-/
def check_2b88db53c693_23 : Rule := ⟨.encourage, "", none, "技术交易服务机构依法成立行业协会"⟩
theorem rule_2b88db53c693_23 (e : Evidence) (c : Claim) :
    review check_2b88db53c693_23 e c = .matchesText ↔ applies check_2b88db53c693_23 e c :=
  matches_iff check_2b88db53c693_23 e c
example : tests check_2b88db53c693_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第十九条（节选）　鼓励开展文明村镇、文明单位、文明家庭、文明校园创建活动。
鼓励事项
-/
def check_b1296230f444_19 : Rule := ⟨.encourage, "", none, "开展文明村镇、文明单位、文明家庭、文明校园创建活动"⟩
theorem rule_b1296230f444_19 (e : Evidence) (c : Claim) :
    review check_b1296230f444_19 e c = .matchesText ↔ applies check_b1296230f444_19 e c :=
  matches_iff check_b1296230f444_19 e c
example : tests check_b1296230f444_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十二条（节选）　鼓励扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动。
鼓励事项
-/
def check_b1296230f444_22 : Rule := ⟨.encourage, "", none, "扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动"⟩
theorem rule_b1296230f444_22 (e : Evidence) (c : Claim) :
    review check_b1296230f444_22 e c = .matchesText ↔ applies check_b1296230f444_22 e c :=
  matches_iff check_b1296230f444_22 e c
example : tests check_b1296230f444_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十八条（节选）　鼓励单位和个人参与气象灾害防御志愿服务。
鼓励事项
-/
def check_7edc535ebdf6_28 : Rule := ⟨.encourage, "", none, "单位和个人参与气象灾害防御志愿服务"⟩
theorem rule_7edc535ebdf6_28 (e : Evidence) (c : Claim) :
    review check_7edc535ebdf6_28 e c = .matchesText ↔ applies check_7edc535ebdf6_28 e c :=
  matches_iff check_7edc535ebdf6_28 e c
example : tests check_7edc535ebdf6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第九条（节选）　鼓励通过和解、调解等途径解决物业管理活动纠纷。
鼓励事项
-/
def check_88c5a80c8c16_9 : Rule := ⟨.encourage, "", none, "通过和解、调解等途径解决物业管理活动纠纷"⟩
theorem rule_88c5a80c8c16_9 (e : Evidence) (c : Claim) :
    review check_88c5a80c8c16_9 e c = .matchesText ↔ applies check_88c5a80c8c16_9 e c :=
  matches_iff check_88c5a80c8c16_9 e c
example : tests check_88c5a80c8c16_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第二十九条（节选）　鼓励业主大会通过公开招投标方式选聘品牌优质、信用良好的物业服务企业。
鼓励事项
-/
def check_88c5a80c8c16_29 : Rule := ⟨.encourage, "", none, "业主大会通过公开招投标方式选聘品牌优质、信用良好的物业服务企业"⟩
theorem rule_88c5a80c8c16_29 (e : Evidence) (c : Claim) :
    review check_88c5a80c8c16_29 e c = .matchesText ↔ applies check_88c5a80c8c16_29 e c :=
  matches_iff check_88c5a80c8c16_29 e c
example : tests check_88c5a80c8c16_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十五条（节选）　鼓励国有物业服务企业为老旧住宅区提供基本物业服务。
鼓励事项
-/
def check_88c5a80c8c16_45 : Rule := ⟨.encourage, "", none, "国有物业服务企业为老旧住宅区提供基本物业服务"⟩
theorem rule_88c5a80c8c16_45 (e : Evidence) (c : Claim) :
    review check_88c5a80c8c16_45 e c = .matchesText ↔ applies check_88c5a80c8c16_45 e c :=
  matches_iff check_88c5a80c8c16_45 e c
example : tests check_88c5a80c8c16_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十条（节选）　鼓励社会资本参与生活垃圾分类投放、收集、运输、处理、回收利用以及科技研发等活动。
鼓励事项
-/
def check_6b4fdfd03549_10 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾分类投放、收集、运输、处理、回收利用以及科技研发等活动"⟩
theorem rule_6b4fdfd03549_10 (e : Evidence) (c : Claim) :
    review check_6b4fdfd03549_10 e c = .matchesText ↔ applies check_6b4fdfd03549_10 e c :=
  matches_iff check_6b4fdfd03549_10 e c
example : tests check_6b4fdfd03549_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十六条（节选）　鼓励高等学校、科学技术研究开发机构和企业参与公共科技服务平台建设。
鼓励事项
-/
def check_fa3276c16b72_16 : Rule := ⟨.encourage, "", none, "高等学校、科学技术研究开发机构和企业参与公共科技服务平台建设"⟩
theorem rule_fa3276c16b72_16 (e : Evidence) (c : Claim) :
    review check_fa3276c16b72_16 e c = .matchesText ↔ applies check_fa3276c16b72_16 e c :=
  matches_iff check_fa3276c16b72_16 e c
example : tests check_fa3276c16b72_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十二条（节选）　鼓励和支持科学技术研究开发机构、高等学校的科研工作为发展农村经济服务。
鼓励与支持事项
-/
def check_fa3276c16b72_32 : Rule := ⟨.both, "", none, "科学技术研究开发机构、高等学校的科研工作为发展农村经济服务"⟩
theorem rule_fa3276c16b72_32 (e : Evidence) (c : Claim) :
    review check_fa3276c16b72_32 e c = .matchesText ↔ applies check_fa3276c16b72_32 e c :=
  matches_iff check_fa3276c16b72_32 e c
example : tests check_fa3276c16b72_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十条（节选）　鼓励风险投资机构重点投资处于初创阶段的有高科技含量和较大发展潜力的企业或者项目。
鼓励事项
-/
def check_6d29969ce931_20 : Rule := ⟨.encourage, "", none, "风险投资机构重点投资处于初创阶段的有高科技含量和较大发展潜力的企业或者项目"⟩
theorem rule_6d29969ce931_20 (e : Evidence) (c : Claim) :
    review check_6d29969ce931_20 e c = .matchesText ↔ applies check_6d29969ce931_20 e c :=
  matches_iff check_6d29969ce931_20 e c
example : tests check_6d29969ce931_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
