import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十五条（节选）　使用电梯运送装修材料等物品，应当采取有效的安全防护措施，符合电梯核定载重规定，
明示途径核对
-/
def check_09efb66b2d87_45 : Rule := ⟨"使用电梯运送装修材料等物品，", .means, "采取", "有效的安全防护措施", "符合电梯核定载重规定"⟩
theorem rule_09efb66b2d87_45 (e : Evidence) :
    review check_09efb66b2d87_45 e = .met ↔ fulfilled check_09efb66b2d87_45 e :=
  met_iff check_09efb66b2d87_45 e
example : tests check_09efb66b2d87_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十一条（节选）　经批准在公路上施工的单位和个人，必须采取安全措施，设立明显的警告标志，
明示途径核对
-/
def check_36fb88c595ba_21 : Rule := ⟨"经批准在公路上施工的单位和个人，", .means, "采取", "安全措施", "设立明显的警告标志"⟩
theorem rule_36fb88c595ba_21 (e : Evidence) :
    review check_36fb88c595ba_21 e = .met ↔ fulfilled check_36fb88c595ba_21 e :=
  met_iff check_36fb88c595ba_21 e
example : tests check_36fb88c595ba_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第四条（节选）　市、区两级人民政府应当按照职责分工，把中小学、幼儿园的规划和建设纳入国民经济和社会发展规划以及城市建设发展规划，
遵照依据核对
-/
def check_c2c3829f3f39_4 : Rule := ⟨"市、区两级人民政府", .source, "按照", "职责分工", "把中小学、幼儿园的规划和建设纳入国民经济和社会发展规划以及城市建设发展规划"⟩
theorem rule_c2c3829f3f39_4 (e : Evidence) :
    review check_c2c3829f3f39_4 e = .met ↔ fulfilled check_c2c3829f3f39_4 e :=
  met_iff check_c2c3829f3f39_4 e
example : tests check_c2c3829f3f39_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第五条（节选）　城市中小学、幼儿园规划建设应当与城市发展和人口增长相适应，
适应关系核对
-/
def check_c2c3829f3f39_5 : Rule := ⟨"城市中小学、幼儿园规划建设", .relation, "与", "城市发展和人口增长", "相适应"⟩
theorem rule_c2c3829f3f39_5 (e : Evidence) :
    review check_c2c3829f3f39_5 e = .met ↔ fulfilled check_c2c3829f3f39_5 e :=
  met_iff check_c2c3829f3f39_5 e
example : tests check_c2c3829f3f39_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十二条（节选）　新建、扩建中小学、幼儿园，市、区人民政府应当按照国家公益事业用地的有关规定执行。
遵照依据核对
-/
def check_c2c3829f3f39_12 : Rule := ⟨"新建、扩建中小学、幼儿园，市、区人民政府", .source, "按照", "国家公益事业用地的有关规定", "执行"⟩
theorem rule_c2c3829f3f39_12 (e : Evidence) :
    review check_c2c3829f3f39_12 e = .met ↔ fulfilled check_c2c3829f3f39_12 e :=
  met_iff check_c2c3829f3f39_12 e
example : tests check_c2c3829f3f39_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十一条（节选）　城市公共汽车客运专项规划确定的线网分布和场站布局，应当与城市发展、人口增长和产业分布相协调，
协调关系核对
-/
def check_207b63113ee8_11 : Rule := ⟨"城市公共汽车客运专项规划确定的线网分布和场站布局，", .relation, "与", "城市发展、人口增长和产业分布", "相协调"⟩
theorem rule_207b63113ee8_11 (e : Evidence) :
    review check_207b63113ee8_11 e = .met ↔ fulfilled check_207b63113ee8_11 e :=
  met_iff check_207b63113ee8_11 e
example : tests check_207b63113ee8_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第九条（节选）　基本菜田保护区规划应当根据人口发展和基本菜田征用、占用情况，保持基本菜田总面积的动态平衡。
遵照依据核对
-/
def check_e87c20c9ba9e_9 : Rule := ⟨"基本菜田保护区规划", .source, "根据", "人口发展和基本菜田征用、占用情况", "保持基本菜田总面积的动态平衡"⟩
theorem rule_e87c20c9ba9e_9 (e : Evidence) :
    review check_e87c20c9ba9e_9 e = .met ↔ fulfilled check_e87c20c9ba9e_9 e :=
  met_iff check_e87c20c9ba9e_9 e
example : tests check_e87c20c9ba9e_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十四条（节选）　建设单位在基本菜田保护区域内临时施工的，在开工前应当采取有效措施，保护基本菜田的基础设施。
明示途径核对
-/
def check_e87c20c9ba9e_24 : Rule := ⟨"建设单位在基本菜田保护区域内临时施工的，在开工前", .means, "采取", "有效措施", "保护基本菜田的基础设施"⟩
theorem rule_e87c20c9ba9e_24 (e : Evidence) :
    review check_e87c20c9ba9e_24 e = .met ↔ fulfilled check_e87c20c9ba9e_24 e :=
  met_iff check_e87c20c9ba9e_24 e
example : tests check_e87c20c9ba9e_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二十五条（节选）　大青山前坡生态保护区域内依法从事餐饮、娱乐、宾馆等服务性活动的经营者应当采取有效的污染防治措施，确保垃圾处置、污水和油烟排放符合国家和地方规定的标准。
明示途径核对
-/
def check_ccca55c5d98f_25 : Rule := ⟨"大青山前坡生态保护区域内依法从事餐饮、娱乐、宾馆等服务性活动的经营者", .means, "采取", "有效的污染防治措施", "确保垃圾处置、污水和油烟排放符合国家和地方规定的标准"⟩
theorem rule_ccca55c5d98f_25 (e : Evidence) :
    review check_ccca55c5d98f_25 e = .met ↔ fulfilled check_ccca55c5d98f_25 e :=
  met_iff check_ccca55c5d98f_25 e
example : tests check_ccca55c5d98f_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十四条（节选）　招标人应当按照招标文件确定的时间，
遵照依据核对
-/
def check_ec59706402f5_24 : Rule := ⟨"招标人", .source, "按照", "招标文件", "确定的时间"⟩
theorem rule_ec59706402f5_24 (e : Evidence) :
    review check_ec59706402f5_24 e = .met ↔ fulfilled check_ec59706402f5_24 e :=
  met_iff check_ec59706402f5_24 e
example : tests check_ec59706402f5_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十二条（节选）　中标人应当按照合同约定履行义务，
遵照依据核对
-/
def check_ec59706402f5_42 : Rule := ⟨"中标人", .source, "按照", "合同约定", "履行义务"⟩
theorem rule_ec59706402f5_42 (e : Evidence) :
    review check_ec59706402f5_42 e = .met ↔ fulfilled check_ec59706402f5_42 e :=
  met_iff check_ec59706402f5_42 e
example : tests check_ec59706402f5_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第七条（节选）　市、旗县区人民政府和有关部门应当采取措施，畅通接诉即办渠道，
明示途径核对
-/
def check_31938b23826a_7 : Rule := ⟨"市、旗县区人民政府和有关部门", .means, "采取", "措施", "畅通接诉即办渠道"⟩
theorem rule_31938b23826a_7 (e : Evidence) :
    review check_31938b23826a_7 e = .met ↔ fulfilled check_31938b23826a_7 e :=
  met_iff check_31938b23826a_7 e
example : tests check_31938b23826a_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第七条（节选）　旅游发展规划应当与土地利用总体规划、生态保护规划、城市建设总体规划和文化产业等相关产业发展规划相协调。
协调关系核对
-/
def check_664afed4335e_7 : Rule := ⟨"旅游发展规划", .relation, "与", "土地利用总体规划、生态保护规划、城市建设总体规划和文化产业等相关产业发展规划", "相协调"⟩
theorem rule_664afed4335e_7 (e : Evidence) :
    review check_664afed4335e_7 e = .met ↔ fulfilled check_664afed4335e_7 e :=
  met_iff check_664afed4335e_7 e
example : tests check_664afed4335e_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十八条（节选）　旅行社应当按照《旅行社业务经营许可证》核定的经营范围开展经营活动，
遵照依据核对
-/
def check_664afed4335e_18 : Rule := ⟨"旅行社", .source, "按照", "《旅行社业务经营许可证》", "核定的经营范围开展经营活动"⟩
theorem rule_664afed4335e_18 (e : Evidence) :
    review check_664afed4335e_18 e = .met ↔ fulfilled check_664afed4335e_18 e :=
  met_iff check_664afed4335e_18 e
example : tests check_664afed4335e_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十二条（节选）　气象设施因不可抗力遭受破坏时，当地人民政府应当采取紧急措施，确保气象设施正常运行。
明示途径核对
-/
def check_0b71e1d3bd4a_12 : Rule := ⟨"气象设施因不可抗力遭受破坏时，当地人民政府", .means, "采取", "紧急措施", "确保气象设施正常运行"⟩
theorem rule_0b71e1d3bd4a_12 (e : Evidence) :
    review check_0b71e1d3bd4a_12 e = .met ↔ fulfilled check_0b71e1d3bd4a_12 e :=
  met_iff check_0b71e1d3bd4a_12 e
example : tests check_0b71e1d3bd4a_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十六条（节选）　市、旗县区人民政府应当采取有效措施，加强水资源保护和水源涵养，
明示途径核对
-/
def check_254c8a2a0995_16 : Rule := ⟨"市、旗县区人民政府", .means, "采取", "有效措施", "加强水资源保护和水源涵养"⟩
theorem rule_254c8a2a0995_16 (e : Evidence) :
    review check_254c8a2a0995_16 e = .met ↔ fulfilled check_254c8a2a0995_16 e :=
  met_iff check_254c8a2a0995_16 e
example : tests check_254c8a2a0995_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十五条（节选）　新建、改建、扩建城镇基础设施、住宅小区等建设项目，应当结合海绵城市建设要求，同步规划建设雨（雪）水收集利用设施，
结合情形核对
-/
def check_254c8a2a0995_45 : Rule := ⟨"新建、改建、扩建城镇基础设施、住宅小区等建设项目，", .circumstance, "结合", "海绵城市建设要求", "同步规划建设雨（雪）水收集利用设施"⟩
theorem rule_254c8a2a0995_45 (e : Evidence) :
    review check_254c8a2a0995_45 e = .met ↔ fulfilled check_254c8a2a0995_45 e :=
  met_iff check_254c8a2a0995_45 e
example : tests check_254c8a2a0995_45 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十条（节选）　调整燃气发展专项规划应当按照原审批程序执行。
遵照依据核对
-/
def check_88d370355f8e_10 : Rule := ⟨"调整燃气发展专项规划", .source, "按照", "原审批程序", "执行"⟩
theorem rule_88d370355f8e_10 (e : Evidence) :
    review check_88d370355f8e_10 e = .met ↔ fulfilled check_88d370355f8e_10 e :=
  met_iff check_88d370355f8e_10 e
example : tests check_88d370355f8e_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第二十一条（节选）　燃气经营者应当按照平等互利、安全环保和协商一致的原则，确保燃气供需平衡及安全供应，
遵照依据核对
-/
def check_88d370355f8e_21 : Rule := ⟨"燃气经营者", .source, "按照", "平等互利、安全环保和协商一致的原则", "确保燃气供需平衡及安全供应"⟩
theorem rule_88d370355f8e_21 (e : Evidence) :
    review check_88d370355f8e_21 e = .met ↔ fulfilled check_88d370355f8e_21 e :=
  met_iff check_88d370355f8e_21 e
example : tests check_88d370355f8e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十七条（节选）　市、旗县区财政、审计等行政部门应当按照规定，对财政性科学技术资金使用情况进行监督检查。
遵照依据核对
-/
def check_adc4bb2b4d44_27 : Rule := ⟨"市、旗县区财政、审计等行政部门", .source, "按照", "规定", "对财政性科学技术资金使用情况进行监督检查"⟩
theorem rule_adc4bb2b4d44_27 (e : Evidence) :
    review check_adc4bb2b4d44_27 e = .met ↔ fulfilled check_adc4bb2b4d44_27 e :=
  met_iff check_adc4bb2b4d44_27 e
example : tests check_adc4bb2b4d44_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十三条（节选）　街道办事处应当按照城市管理的精细化、标准化、规范化建设要求，完善管理方式，
遵照依据核对
-/
def check_f0d140b1bfe4_23 : Rule := ⟨"街道办事处", .source, "按照", "城市管理的精细化、标准化、规范化建设要求", "完善管理方式"⟩
theorem rule_f0d140b1bfe4_23 (e : Evidence) :
    review check_f0d140b1bfe4_23 e = .met ↔ fulfilled check_f0d140b1bfe4_23 e :=
  met_iff check_f0d140b1bfe4_23 e
example : tests check_f0d140b1bfe4_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十七条（节选）　街道办事处应当按照党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系要求，转变治理理念，
遵照依据核对
-/
def check_f0d140b1bfe4_27 : Rule := ⟨"街道办事处", .source, "按照", "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系要求", "转变治理理念"⟩
theorem rule_f0d140b1bfe4_27 (e : Evidence) :
    review check_f0d140b1bfe4_27 e = .met ↔ fulfilled check_f0d140b1bfe4_27 e :=
  met_iff check_f0d140b1bfe4_27 e
example : tests check_f0d140b1bfe4_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第九条（节选）　市、长城所在地旗县区人民政府及相关部门，各级各类新闻媒体应当采取多种形式开展长城知识和长城保护宣传，
明示途径核对
-/
def check_c3a324e72b22_9 : Rule := ⟨"市、长城所在地旗县区人民政府及相关部门，各级各类新闻媒体", .means, "采取", "多种形式", "开展长城知识和长城保护宣传"⟩
theorem rule_c3a324e72b22_9 (e : Evidence) :
    review check_c3a324e72b22_9 e = .met ↔ fulfilled check_c3a324e72b22_9 e :=
  met_iff check_c3a324e72b22_9 e
example : tests check_c3a324e72b22_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第十八条（节选）　长城保护范围和建设控制地带内的新建建筑物、构筑物，其形式、高度、体量、色调应当与长城环境风貌相协调，
协调关系核对
-/
def check_c3a324e72b22_18 : Rule := ⟨"长城保护范围和建设控制地带内的新建建筑物、构筑物，其形式、高度、体量、色调", .relation, "与", "长城环境风貌", "相协调"⟩
theorem rule_c3a324e72b22_18 (e : Evidence) :
    review check_c3a324e72b22_18 e = .met ↔ fulfilled check_c3a324e72b22_18 e :=
  met_iff check_c3a324e72b22_18 e
example : tests check_c3a324e72b22_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第十条（节选）　市、旗县区人民政府卫生健康主管部门以及红十字会、社区卫生服务中心等单位，应当采取多种形式开展常态化、系列化医疗急救知识和技能的宣传、培训，
明示途径核对
-/
def check_46212efc5109_10 : Rule := ⟨"市、旗县区人民政府卫生健康主管部门以及红十字会、社区卫生服务中心等单位，", .means, "采取", "多种形式", "开展常态化、系列化医疗急救知识和技能的宣传、培训"⟩
theorem rule_46212efc5109_10 (e : Evidence) :
    review check_46212efc5109_10 e = .met ↔ fulfilled check_46212efc5109_10 e :=
  met_iff check_46212efc5109_10 e
example : tests check_46212efc5109_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
