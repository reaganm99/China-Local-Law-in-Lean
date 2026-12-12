import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十三条（节选）　支持举办科技工作者日、科技创业大赛、创新创业论坛等产业科创促进活动。
支持事项
-/
def check_a3dfeb309317_33 : Rule := ⟨.support, "", none, "举办科技工作者日、科技创业大赛、创新创业论坛等产业科创促进活动"⟩
theorem rule_a3dfeb309317_33 (e : Evidence) (c : Claim) :
    review check_a3dfeb309317_33 e c = .matchesText ↔ applies check_a3dfeb309317_33 e c :=
  matches_iff check_a3dfeb309317_33 e c
example : tests check_a3dfeb309317_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十一条（节选）　鼓励采取长期租赁、租让结合、弹性年期出让方式供应产教融合项目用地。
鼓励事项
-/
def check_ff80da77009e_21 : Rule := ⟨.encourage, "", none, "采取长期租赁、租让结合、弹性年期出让方式供应产教融合项目用地"⟩
theorem rule_ff80da77009e_21 (e : Evidence) (c : Claim) :
    review check_ff80da77009e_21 e c = .matchesText ↔ applies check_ff80da77009e_21 e c :=
  matches_iff check_ff80da77009e_21 e c
example : tests check_ff80da77009e_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十二条（节选）　支持产教融合型企业以信用贷款方式融资。
支持事项
-/
def check_ff80da77009e_22 : Rule := ⟨.support, "", none, "产教融合型企业以信用贷款方式融资"⟩
theorem rule_ff80da77009e_22 (e : Evidence) (c : Claim) :
    review check_ff80da77009e_22 e c = .matchesText ↔ applies check_ff80da77009e_22 e c :=
  matches_iff check_ff80da77009e_22 e c
example : tests check_ff80da77009e_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十四条（节选）　鼓励企业依法通过提高开发强度、建设高标准厂房、增加建筑容量、开发地下空间等方式增容提质。
鼓励事项
-/
def check_e58a39aaac9d_14 : Rule := ⟨.encourage, "", none, "企业依法通过提高开发强度、建设高标准厂房、增加建筑容量、开发地下空间等方式增容提质"⟩
theorem rule_e58a39aaac9d_14 (e : Evidence) (c : Claim) :
    review check_e58a39aaac9d_14 e c = .matchesText ↔ applies check_e58a39aaac9d_14 e c :=
  matches_iff check_e58a39aaac9d_14 e c
example : tests check_e58a39aaac9d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十六条（节选）　鼓励市场主体在生产经营活动中使用信用信息、信用评价结果。
鼓励事项
-/
def check_e58a39aaac9d_46 : Rule := ⟨.encourage, "", none, "市场主体在生产经营活动中使用信用信息、信用评价结果"⟩
theorem rule_e58a39aaac9d_46 (e : Evidence) (c : Claim) :
    review check_e58a39aaac9d_46 e c = .matchesText ↔ applies check_e58a39aaac9d_46 e c :=
  matches_iff check_e58a39aaac9d_46 e c
example : tests check_e58a39aaac9d_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十九条（节选）　鼓励在汽车停车位（库）不能满足业主停车需求的物业管理区域内依法增建停车场（库）。
鼓励事项
-/
def check_e2d6534afc19_39 : Rule := ⟨.encourage, "", none, "在汽车停车位（库）不能满足业主停车需求的物业管理区域内依法增建停车场（库）"⟩
theorem rule_e2d6534afc19_39 (e : Evidence) (c : Claim) :
    review check_e2d6534afc19_39 e c = .matchesText ↔ applies check_e2d6534afc19_39 e c :=
  matches_iff check_e2d6534afc19_39 e c
example : tests check_e2d6534afc19_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十六条（节选）　鼓励社会资本参与老旧住宅小区综合整治和物业管理。
鼓励事项
-/
def check_e2d6534afc19_46 : Rule := ⟨.encourage, "", none, "社会资本参与老旧住宅小区综合整治和物业管理"⟩
theorem rule_e2d6534afc19_46 (e : Evidence) (c : Claim) :
    review check_e2d6534afc19_46 e c = .matchesText ↔ applies check_e2d6534afc19_46 e c :=
  matches_iff check_e2d6534afc19_46 e c
example : tests check_e2d6534afc19_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第七条（节选）　鼓励保险机构提供电梯更新、改造、重大修理、维护保养等保险产品服务。
鼓励事项
-/
def check_a3a0b2eb69ac_7 : Rule := ⟨.encourage, "", none, "保险机构提供电梯更新、改造、重大修理、维护保养等保险产品服务"⟩
theorem rule_a3a0b2eb69ac_7 (e : Evidence) (c : Claim) :
    review check_a3a0b2eb69ac_7 e c = .matchesText ↔ applies check_a3a0b2eb69ac_7 e c :=
  matches_iff check_a3a0b2eb69ac_7 e c
example : tests check_a3a0b2eb69ac_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第六条（节选）　鼓励和支持企业事业单位、公益组织和个人参与儿童友好城市建设。
鼓励与支持事项
-/
def check_f52c6c48e12c_6 : Rule := ⟨.both, "", none, "企业事业单位、公益组织和个人参与儿童友好城市建设"⟩
theorem rule_f52c6c48e12c_6 (e : Evidence) (c : Claim) :
    review check_f52c6c48e12c_6 e c = .matchesText ↔ applies check_f52c6c48e12c_6 e c :=
  matches_iff check_f52c6c48e12c_6 e c
example : tests check_f52c6c48e12c_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十一条（节选）　鼓励和支持有利于儿童身心健康的产业发展。
鼓励与支持事项
-/
def check_f52c6c48e12c_11 : Rule := ⟨.both, "", none, "有利于儿童身心健康的产业发展"⟩
theorem rule_f52c6c48e12c_11 (e : Evidence) (c : Claim) :
    review check_f52c6c48e12c_11 e c = .matchesText ↔ applies check_f52c6c48e12c_11 e c :=
  matches_iff check_f52c6c48e12c_11 e c
example : tests check_f52c6c48e12c_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十四条（节选）　鼓励学校、幼儿园开展儿童食育教育。
鼓励事项
-/
def check_f52c6c48e12c_24 : Rule := ⟨.encourage, "", none, "学校、幼儿园开展儿童食育教育"⟩
theorem rule_f52c6c48e12c_24 (e : Evidence) (c : Claim) :
    review check_f52c6c48e12c_24 e c = .matchesText ↔ applies check_f52c6c48e12c_24 e c :=
  matches_iff check_f52c6c48e12c_24 e c
example : tests check_f52c6c48e12c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十一条（节选）　支持符合条件的水工遗存申报世界灌溉工程遗产。
支持事项
-/
def check_cf5176a3d232_31 : Rule := ⟨.support, "", some "符合条件的", "水工遗存申报世界灌溉工程遗产"⟩
theorem rule_cf5176a3d232_31 (e : Evidence) (c : Claim) :
    review check_cf5176a3d232_31 e c = .matchesText ↔ applies check_cf5176a3d232_31 e c :=
  matches_iff check_cf5176a3d232_31 e c
example : tests check_cf5176a3d232_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十五条（节选）　鼓励养老服务机构参与社区养老服务设施的建设和运营。
鼓励事项
-/
def check_4c8ef561e37f_15 : Rule := ⟨.encourage, "", none, "养老服务机构参与社区养老服务设施的建设和运营"⟩
theorem rule_4c8ef561e37f_15 (e : Evidence) (c : Claim) :
    review check_4c8ef561e37f_15 e c = .matchesText ↔ applies check_4c8ef561e37f_15 e c :=
  matches_iff check_4c8ef561e37f_15 e c
example : tests check_4c8ef561e37f_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十一条（节选）　鼓励参与文明城市创建、旅游咨询、扶贫助残、环境保护等志愿服务活动。
鼓励事项
-/
def check_8833c3937c2f_11 : Rule := ⟨.encourage, "", none, "参与文明城市创建、旅游咨询、扶贫助残、环境保护等志愿服务活动"⟩
theorem rule_8833c3937c2f_11 (e : Evidence) (c : Claim) :
    review check_8833c3937c2f_11 e c = .matchesText ↔ applies check_8833c3937c2f_11 e c :=
  matches_iff check_8833c3937c2f_11 e c
example : tests check_8833c3937c2f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十六条（节选）　鼓励沿街单位等场所的停车场、厕所免费向社会开放。
鼓励事项
-/
def check_8833c3937c2f_36 : Rule := ⟨.encourage, "", none, "沿街单位等场所的停车场、厕所免费向社会开放"⟩
theorem rule_8833c3937c2f_36 (e : Evidence) (c : Claim) :
    review check_8833c3937c2f_36 e c = .matchesText ↔ applies check_8833c3937c2f_36 e c :=
  matches_iff check_8833c3937c2f_36 e c
example : tests check_8833c3937c2f_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十六条（节选）　鼓励和支持利用汉文化、隋唐文化、明清文化等历史文化资源发展旅游业。
鼓励与支持事项
-/
def check_b96a6069c042_16 : Rule := ⟨.both, "", none, "利用汉文化、隋唐文化、明清文化等历史文化资源发展旅游业"⟩
theorem rule_b96a6069c042_16 (e : Evidence) (c : Claim) :
    review check_b96a6069c042_16 e c = .matchesText ↔ applies check_b96a6069c042_16 e c :=
  matches_iff check_b96a6069c042_16 e c
example : tests check_b96a6069c042_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十二条（节选）　鼓励利用大型会议、研修论坛、博览交易、文艺演出、体育赛事、科技交流、民间文化等活动塑造城市国际旅游品牌。
鼓励事项
-/
def check_b96a6069c042_22 : Rule := ⟨.encourage, "", none, "利用大型会议、研修论坛、博览交易、文艺演出、体育赛事、科技交流、民间文化等活动塑造城市国际旅游品牌"⟩
theorem rule_b96a6069c042_22 (e : Evidence) (c : Claim) :
    review check_b96a6069c042_22 e c = .matchesText ↔ applies check_b96a6069c042_22 e c :=
  matches_iff check_b96a6069c042_22 e c
example : tests check_b96a6069c042_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十五条（节选）　鼓励本地旅游特色商品在景区（点）、星级宾馆、游客集散地、高速公路服务区等场所的指定区域展示、销售。
鼓励事项
-/
def check_b96a6069c042_25 : Rule := ⟨.encourage, "", none, "本地旅游特色商品在景区（点）、星级宾馆、游客集散地、高速公路服务区等场所的指定区域展示、销售"⟩
theorem rule_b96a6069c042_25 (e : Evidence) (c : Claim) :
    review check_b96a6069c042_25 e c = .matchesText ↔ applies check_b96a6069c042_25 e c :=
  matches_iff check_b96a6069c042_25 e c
example : tests check_b96a6069c042_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十七条（节选）　鼓励有条件的单位向旅游者免费开放停车场、厕所。
鼓励事项
-/
def check_b96a6069c042_37 : Rule := ⟨.encourage, "", some "有条件的", "单位向旅游者免费开放停车场、厕所"⟩
theorem rule_b96a6069c042_37 (e : Evidence) (c : Claim) :
    review check_b96a6069c042_37 e c = .matchesText ↔ applies check_b96a6069c042_37 e c :=
  matches_iff check_b96a6069c042_37 e c
example : tests check_b96a6069c042_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十四条（节选）　鼓励配置具有降温、洗消、防护等功能的先进、高效灭火器材。
鼓励事项
-/
def check_7479e7864e22_14 : Rule := ⟨.encourage, "", none, "配置具有降温、洗消、防护等功能的先进、高效灭火器材"⟩
theorem rule_7479e7864e22_14 (e : Evidence) (c : Claim) :
    review check_7479e7864e22_14 e c = .matchesText ↔ applies check_7479e7864e22_14 e c :=
  matches_iff check_7479e7864e22_14 e c
example : tests check_7479e7864e22_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十二条（节选）　鼓励生活垃圾处置单位投保环境污染责任保险。
鼓励事项
-/
def check_de53272b50a8_32 : Rule := ⟨.encourage, "", none, "生活垃圾处置单位投保环境污染责任保险"⟩
theorem rule_de53272b50a8_32 (e : Evidence) (c : Claim) :
    review check_de53272b50a8_32 e c = .matchesText ↔ applies check_de53272b50a8_32 e c :=
  matches_iff check_de53272b50a8_32 e c
example : tests check_de53272b50a8_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第七条（节选）　鼓励全社会为高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人提供志愿服务。
鼓励事项
-/
def check_cf29c02bb1a5_7 : Rule := ⟨.encourage, "", none, "全社会为高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人提供志愿服务"⟩
theorem rule_cf29c02bb1a5_7 (e : Evidence) (c : Claim) :
    review check_cf29c02bb1a5_7 e c = .matchesText ↔ applies check_cf29c02bb1a5_7 e c :=
  matches_iff check_cf29c02bb1a5_7 e c
example : tests check_cf29c02bb1a5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十二条（节选）　支持运用互联网、大数据、人工智能等信息技术提供养老服务。
支持事项
-/
def check_cf29c02bb1a5_12 : Rule := ⟨.support, "", none, "运用互联网、大数据、人工智能等信息技术提供养老服务"⟩
theorem rule_cf29c02bb1a5_12 (e : Evidence) (c : Claim) :
    review check_cf29c02bb1a5_12 e c = .matchesText ↔ applies check_cf29c02bb1a5_12 e c :=
  matches_iff check_cf29c02bb1a5_12 e c
example : tests check_cf29c02bb1a5_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十六条（节选）　鼓励开发适合老年人的康养游、乡村游以及美食文化游、大运河观光游、民间技艺和地方文化遗产宣传游等展示地方文化和风貌的特色旅游产品。
鼓励事项
-/
def check_cf29c02bb1a5_26 : Rule := ⟨.encourage, "", none, "开发适合老年人的康养游、乡村游以及美食文化游、大运河观光游、民间技艺和地方文化遗产宣传游等展示地方文化和风貌的特色旅游产品"⟩
theorem rule_cf29c02bb1a5_26 (e : Evidence) (c : Claim) :
    review check_cf29c02bb1a5_26 e c = .matchesText ↔ applies check_cf29c02bb1a5_26 e c :=
  matches_iff check_cf29c02bb1a5_26 e c
example : tests check_cf29c02bb1a5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十九条（节选）　鼓励国家机关、企业事业单位、人民团体、村民委员会、居民委员会和社会组织等开展敬老、爱老、助老活动。
鼓励事项
-/
def check_cf29c02bb1a5_39 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、人民团体、村民委员会、居民委员会和社会组织等开展敬老、爱老、助老活动"⟩
theorem rule_cf29c02bb1a5_39 (e : Evidence) (c : Claim) :
    review check_cf29c02bb1a5_39 e c = .matchesText ↔ applies check_cf29c02bb1a5_39 e c :=
  matches_iff check_cf29c02bb1a5_39 e c
example : tests check_cf29c02bb1a5_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第二十条（节选）　鼓励在对外交流中加强非物质文化遗产代表性项目的宣传、推介。
鼓励事项
-/
def check_c75f1b44cabf_20 : Rule := ⟨.encourage, "", none, "在对外交流中加强非物质文化遗产代表性项目的宣传、推介"⟩
theorem rule_c75f1b44cabf_20 (e : Evidence) (c : Claim) :
    review check_c75f1b44cabf_20 e c = .matchesText ↔ applies check_c75f1b44cabf_20 e c :=
  matches_iff check_c75f1b44cabf_20 e c
example : tests check_c75f1b44cabf_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第七条（节选）　支持建设布局合理、资源共享、体现公益、技能含量高、具有示范导向性、面向社会公众提供技能培训和技能认定服务的公共实训基地。
支持事项
-/
def check_e68fea1272ce_7 : Rule := ⟨.support, "", none, "建设布局合理、资源共享、体现公益、技能含量高、具有示范导向性、面向社会公众提供技能培训和技能认定服务的公共实训基地"⟩
theorem rule_e68fea1272ce_7 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_7 e c = .matchesText ↔ applies check_e68fea1272ce_7 e c :=
  matches_iff check_e68fea1272ce_7 e c
example : tests check_e68fea1272ce_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第八条（节选）　支持职业学校、行业组织、企业、职业培训机构广泛开展特色工种技能培训。
支持事项
-/
def check_e68fea1272ce_8 : Rule := ⟨.support, "", none, "职业学校、行业组织、企业、职业培训机构广泛开展特色工种技能培训"⟩
theorem rule_e68fea1272ce_8 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_8 e c = .matchesText ↔ applies check_e68fea1272ce_8 e c :=
  matches_iff check_e68fea1272ce_8 e c
example : tests check_e68fea1272ce_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第九条（节选）　支持符合条件的中等职业学校、高等职业学校升格。
支持事项
-/
def check_e68fea1272ce_9 : Rule := ⟨.support, "", some "符合条件的", "中等职业学校、高等职业学校升格"⟩
theorem rule_e68fea1272ce_9 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_9 e c = .matchesText ↔ applies check_e68fea1272ce_9 e c :=
  matches_iff check_e68fea1272ce_9 e c
example : tests check_e68fea1272ce_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十一条（节选）　支持技工院校开展跨区域招生、合作办学。
支持事项
-/
def check_e68fea1272ce_11 : Rule := ⟨.support, "", none, "技工院校开展跨区域招生、合作办学"⟩
theorem rule_e68fea1272ce_11 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_11 e c = .matchesText ↔ applies check_e68fea1272ce_11 e c :=
  matches_iff check_e68fea1272ce_11 e c
example : tests check_e68fea1272ce_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十四条（节选）　鼓励和支持企业事业单位、职业学校、公共实训基地、行业组织、职业培训机构等按照规定备案成为职业技能等级认定机构。
鼓励与支持事项
-/
def check_e68fea1272ce_14 : Rule := ⟨.both, "", none, "企业事业单位、职业学校、公共实训基地、行业组织、职业培训机构等按照规定备案成为职业技能等级认定机构"⟩
theorem rule_e68fea1272ce_14 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_14 e c = .matchesText ↔ applies check_e68fea1272ce_14 e c :=
  matches_iff check_e68fea1272ce_14 e c
example : tests check_e68fea1272ce_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十五条（节选）　鼓励符合条件的专业技术人才按照规定申请参加相应职业（工种）的职业技能评价。
鼓励事项
-/
def check_e68fea1272ce_15 : Rule := ⟨.encourage, "", some "符合条件的", "专业技术人才按照规定申请参加相应职业（工种）的职业技能评价"⟩
theorem rule_e68fea1272ce_15 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_15 e c = .matchesText ↔ applies check_e68fea1272ce_15 e c :=
  matches_iff check_e68fea1272ce_15 e c
example : tests check_e68fea1272ce_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十七条（节选）　鼓励企业建立高技能领军人才参与重大生产决策、重大技术革新和技术攻关项目的制度。
鼓励事项
-/
def check_e68fea1272ce_17 : Rule := ⟨.encourage, "", none, "企业建立高技能领军人才参与重大生产决策、重大技术革新和技术攻关项目的制度"⟩
theorem rule_e68fea1272ce_17 (e : Evidence) (c : Claim) :
    review check_e68fea1272ce_17 e c = .matchesText ↔ applies check_e68fea1272ce_17 e c :=
  matches_iff check_e68fea1272ce_17 e c
example : tests check_e68fea1272ce_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
