import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第七条（节选）　本市各级人民政府和有关部门、新闻媒体应当通过多种方式，加强对优化营商环境法律法规、政策措施、典型成效的宣传，
明示途径核对
-/
def check_e58a39aaac9d_7 : Rule := ⟨"本市各级人民政府和有关部门、新闻媒体", .means, "通过", "多种方式", "加强对优化营商环境法律法规、政策措施、典型成效的宣传"⟩
theorem rule_e58a39aaac9d_7 (e : Evidence) :
    review check_e58a39aaac9d_7 e = .met ↔ fulfilled check_e58a39aaac9d_7 e :=
  met_iff check_e58a39aaac9d_7 e
example : tests check_e58a39aaac9d_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十五条（节选）　电梯使用单位、维护保养单位应当根据各自在电梯应急救援中承担的任务，制定应急救援预案，
遵照依据核对
-/
def check_a3a0b2eb69ac_35 : Rule := ⟨"电梯使用单位、维护保养单位", .source, "根据", "各自在电梯应急救援中承担的任务", "制定应急救援预案"⟩
theorem rule_a3a0b2eb69ac_35 (e : Evidence) :
    review check_a3a0b2eb69ac_35 e = .met ↔ fulfilled check_a3a0b2eb69ac_35 e :=
  met_iff check_a3a0b2eb69ac_35 e
example : tests check_a3a0b2eb69ac_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十四条（节选）　立法规划、立法计划应当与省人民代表大会常务委员会立法规划、立法计划相协调，
协调关系核对
-/
def check_3416fc61315e_14 : Rule := ⟨"立法规划、立法计划", .relation, "与", "省人民代表大会常务委员会立法规划、立法计划", "相协调"⟩
theorem rule_3416fc61315e_14 (e : Evidence) :
    review check_3416fc61315e_14 e = .met ↔ fulfilled check_3416fc61315e_14 e :=
  met_iff check_3416fc61315e_14 e
example : tests check_3416fc61315e_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处以及村（居）民委员会应当根据老年人的需求和生活习惯，充分利用社区养老服务设施为居家老年人提供日托、助餐、助浴、文体活动、康复护理等服务。
遵照依据核对
-/
def check_4c8ef561e37f_26 : Rule := ⟨"乡镇人民政府、街道办事处以及村（居）民委员会", .source, "根据", "老年人的需求和生活习惯", "充分利用社区养老服务设施为居家老年人提供日托、助餐、助浴、文体活动、康复护理等服务"⟩
theorem rule_4c8ef561e37f_26 (e : Evidence) :
    review check_4c8ef561e37f_26 e = .met ↔ fulfilled check_4c8ef561e37f_26 e :=
  met_iff check_4c8ef561e37f_26 e
example : tests check_4c8ef561e37f_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十条（节选）　停车场专项规划应当与停车需求相适应，
适应关系核对
-/
def check_0512061ac914_10 : Rule := ⟨"停车场专项规划", .relation, "与", "停车需求", "相适应"⟩
theorem rule_0512061ac914_10 (e : Evidence) :
    review check_0512061ac914_10 e = .met ↔ fulfilled check_0512061ac914_10 e :=
  met_iff check_0512061ac914_10 e
example : tests check_0512061ac914_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第九条（节选）　旅游发展规划、旅游专项规划应当与国土空间规划、生态环境保护规划、水利规划、交通规划以及其他自然资源和人文资源的保护利用规划相衔接。
衔接关系核对
-/
def check_b96a6069c042_9 : Rule := ⟨"旅游发展规划、旅游专项规划", .relation, "与", "国土空间规划、生态环境保护规划、水利规划、交通规划以及其他自然资源和人文资源的保护利用规划", "相衔接"⟩
theorem rule_b96a6069c042_9 (e : Evidence) :
    review check_b96a6069c042_9 e = .met ↔ fulfilled check_b96a6069c042_9 e :=
  met_iff check_b96a6069c042_9 e
example : tests check_b96a6069c042_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十六条（节选）　市、县（市、区）水行政主管部门应当按照水功能区划要求，定期对水功能区水量、水质进行监测，
遵照依据核对
-/
def check_dbd6dfd775c8_16 : Rule := ⟨"市、县（市、区）水行政主管部门", .source, "按照", "水功能区划要求", "定期对水功能区水量、水质进行监测"⟩
theorem rule_dbd6dfd775c8_16 (e : Evidence) :
    review check_dbd6dfd775c8_16 e = .met ↔ fulfilled check_dbd6dfd775c8_16 e :=
  met_iff check_dbd6dfd775c8_16 e
example : tests check_dbd6dfd775c8_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十五条（节选）　住房和城乡建设、水利、交通运输、市场监督管理等部门应当按照各自职责，对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查，
遵照依据核对
-/
def check_1085ac98ba93_15 : Rule := ⟨"住房和城乡建设、水利、交通运输、市场监督管理等部门", .source, "按照", "各自职责", "对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查"⟩
theorem rule_1085ac98ba93_15 (e : Evidence) :
    review check_1085ac98ba93_15 e = .met ↔ fulfilled check_1085ac98ba93_15 e :=
  met_iff check_1085ac98ba93_15 e
example : tests check_1085ac98ba93_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十四条（节选）　扬州古城内应当按照消防技术规范要求，因地制宜设置消防车通道，
遵照依据核对
-/
def check_7479e7864e22_24 : Rule := ⟨"扬州古城内", .source, "按照", "消防技术规范要求", "因地制宜设置消防车通道"⟩
theorem rule_7479e7864e22_24 (e : Evidence) :
    review check_7479e7864e22_24 e = .met ↔ fulfilled check_7479e7864e22_24 e :=
  met_iff check_7479e7864e22_24 e
example : tests check_7479e7864e22_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当采取措施，推动兼顾老年人需要的智慧社会建设，
明示途径核对
-/
def check_cf29c02bb1a5_28 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "推动兼顾老年人需要的智慧社会建设"⟩
theorem rule_cf29c02bb1a5_28 (e : Evidence) :
    review check_cf29c02bb1a5_28 e = .met ↔ fulfilled check_cf29c02bb1a5_28 e :=
  met_iff check_cf29c02bb1a5_28 e
example : tests check_cf29c02bb1a5_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十一条（节选）　核心保护区是指风景名胜区总体规划确定的风景名胜区范围，应当按照风景名胜区总体规划的分级保护要求，分为一级保护区、二级保护区、三级保护区；
遵照依据核对
-/
def check_d20a6d265fb1_11 : Rule := ⟨"核心保护区是指风景名胜区总体规划确定的风景名胜区范围，", .source, "按照", "风景名胜区总体规划的分级保护要求", "分为一级保护区、二级保护区、三级保护区"⟩
theorem rule_d20a6d265fb1_11 (e : Evidence) :
    review check_d20a6d265fb1_11 e = .met ↔ fulfilled check_d20a6d265fb1_11 e :=
  met_iff check_d20a6d265fb1_11 e
example : tests check_d20a6d265fb1_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十六条（节选）　风景名胜区管委会应当根据景物、景观保护以及安全、环境卫生方面的需要，调控商业经营业态和业户总量，
遵照依据核对
-/
def check_d20a6d265fb1_36 : Rule := ⟨"风景名胜区管委会", .source, "根据", "景物、景观保护以及安全、环境卫生方面的需要", "调控商业经营业态和业户总量"⟩
theorem rule_d20a6d265fb1_36 (e : Evidence) :
    review check_d20a6d265fb1_36 e = .met ↔ fulfilled check_d20a6d265fb1_36 e :=
  met_iff check_d20a6d265fb1_36 e
example : tests check_d20a6d265fb1_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第二十一条（节选）　报刊、广播、电视、网络等媒体应当通过专题展示、专栏介绍、公益广告等方式，宣传高技能人才工作，
明示途径核对
-/
def check_e68fea1272ce_21 : Rule := ⟨"报刊、广播、电视、网络等媒体", .means, "通过", "专题展示、专栏介绍、公益广告等方式", "宣传高技能人才工作"⟩
theorem rule_e68fea1272ce_21 (e : Evidence) :
    review check_e68fea1272ce_21 e = .met ↔ fulfilled check_e68fea1272ce_21 e :=
  met_iff check_e68fea1272ce_21 e
example : tests check_e68fea1272ce_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
