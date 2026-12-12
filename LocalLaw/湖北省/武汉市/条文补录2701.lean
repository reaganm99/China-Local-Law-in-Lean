import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十二条（节选）　风景区详细规划应当依据风景区总体规划编制，
遵照依据核对
-/
def check_423e666bec29_12 : Rule := ⟨"风景区详细规划", .source, "依据", "风景区总体规划", "编制"⟩
theorem rule_423e666bec29_12 (e : Evidence) :
    review check_423e666bec29_12 e = .met ↔ fulfilled check_423e666bec29_12 e :=
  met_iff check_423e666bec29_12 e
example : tests check_423e666bec29_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十六条（节选）　风景区管委会应当按照风景区总体规划、详细规划编制景点和基础设施建设年度计划。
遵照依据核对
-/
def check_423e666bec29_16 : Rule := ⟨"风景区管委会", .source, "按照", "风景区总体规划、详细规划", "编制景点和基础设施建设年度计划"⟩
theorem rule_423e666bec29_16 (e : Evidence) :
    review check_423e666bec29_16 e = .met ↔ fulfilled check_423e666bec29_16 e :=
  met_iff check_423e666bec29_16 e
example : tests check_423e666bec29_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十二条（节选）　风景区管委会应当按照经批准的风景区总体规划核心景区范围和分区分级保护范围，对风景区实施分区、分级保护，
遵照依据核对
-/
def check_423e666bec29_22 : Rule := ⟨"风景区管委会", .source, "按照", "经批准的风景区总体规划核心景区范围和分区分级保护范围", "对风景区实施分区、分级保护"⟩
theorem rule_423e666bec29_22 (e : Evidence) :
    review check_423e666bec29_22 e = .met ↔ fulfilled check_423e666bec29_22 e :=
  met_iff check_423e666bec29_22 e
example : tests check_423e666bec29_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十二条（节选）　经人民调解委员会调解达成的调解协议，对当事人具有约束力，当事人应当按照调解协议履行自己的义务。
遵照依据核对
-/
def check_48547aa4c076_32 : Rule := ⟨"经人民调解委员会调解达成的调解协议，对当事人具有约束力，当事人", .source, "按照", "调解协议", "履行自己的义务"⟩
theorem rule_48547aa4c076_32 (e : Evidence) :
    review check_48547aa4c076_32 e = .met ↔ fulfilled check_48547aa4c076_32 e :=
  met_iff check_48547aa4c076_32 e
example : tests check_48547aa4c076_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第七条（节选）　市、区农业机械化主管部门应当依据市农业机械化发展规划，每年制定农业机械化技术示范推广计划；
遵照依据核对
-/
def check_e964c7842c5b_7 : Rule := ⟨"市、区农业机械化主管部门", .source, "依据", "市农业机械化发展规划", "每年制定农业机械化技术示范推广计划"⟩
theorem rule_e964c7842c5b_7 (e : Evidence) :
    review check_e964c7842c5b_7 e = .met ↔ fulfilled check_e964c7842c5b_7 e :=
  met_iff check_e964c7842c5b_7 e
example : tests check_e964c7842c5b_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第四条（节选）　城市公共客运交通的发展，应当与城市经济发展、城市建设、环境保护和人民生活水平相适应，
适应关系核对
-/
def check_1af9c50b099a_4 : Rule := ⟨"城市公共客运交通的发展，", .relation, "与", "城市经济发展、城市建设、环境保护和人民生活水平", "相适应"⟩
theorem rule_1af9c50b099a_4 (e : Evidence) :
    review check_1af9c50b099a_4 e = .met ↔ fulfilled check_1af9c50b099a_4 e :=
  met_iff check_1af9c50b099a_4 e
example : tests check_1af9c50b099a_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十七条（节选）　实施城中村更新改造，应当采取拆除新建、整治提升、拆整结合等方式进行，
明示途径核对
-/
def check_88e8154fb0b1_27 : Rule := ⟨"实施城中村更新改造，", .means, "采取", "拆除新建、整治提升、拆整结合等方式", "进行"⟩
theorem rule_88e8154fb0b1_27 (e : Evidence) :
    review check_88e8154fb0b1_27 e = .met ↔ fulfilled check_88e8154fb0b1_27 e :=
  met_iff check_88e8154fb0b1_27 e
example : tests check_88e8154fb0b1_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十二条（节选）　使用财政性资金实施养护的绿地，养护管理责任人应当通过招标方式确定养护作业单位。
明示途径核对
-/
def check_141d63126827_32 : Rule := ⟨"使用财政性资金实施养护的绿地，养护管理责任人", .means, "通过", "招标方式", "确定养护作业单位"⟩
theorem rule_141d63126827_32 (e : Evidence) :
    review check_141d63126827_32 e = .met ↔ fulfilled check_141d63126827_32 e :=
  met_iff check_141d63126827_32 e
example : tests check_141d63126827_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十条（节选）　区人民政府应当按照市人民政府制定的统一标准，对基本生态控制线范围内既有项目进行清理，
遵照依据核对
-/
def check_2d0221cc7fc0_30 : Rule := ⟨"区人民政府", .source, "按照", "市人民政府制定的统一标准", "对基本生态控制线范围内既有项目进行清理"⟩
theorem rule_2d0221cc7fc0_30 (e : Evidence) :
    review check_2d0221cc7fc0_30 e = .met ↔ fulfilled check_2d0221cc7fc0_30 e :=
  met_iff check_2d0221cc7fc0_30 e
example : tests check_2d0221cc7fc0_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十条（节选）　人民政府及其有关部门、平安建设主管机关、人民法院、人民检察院、仲裁机构、公证机构和调解组织等，应当通过委派、委托、邀请、移送等方式，加强协调配合，
明示途径核对
-/
def check_a15f76180be2_30 : Rule := ⟨"人民政府及其有关部门、平安建设主管机关、人民法院、人民检察院、仲裁机构、公证机构和调解组织等，", .means, "通过", "委派、委托、邀请、移送等方式", "加强协调配合"⟩
theorem rule_a15f76180be2_30 (e : Evidence) :
    review check_a15f76180be2_30 e = .met ↔ fulfilled check_a15f76180be2_30 e :=
  met_iff check_a15f76180be2_30 e
example : tests check_a15f76180be2_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第八条（节选）　各区人民政府应当根据实际情况为中小企业发展提供财政支持。
遵照依据核对
-/
def check_c73a0e131120_8 : Rule := ⟨"各区人民政府", .source, "根据", "实际情况为中小企业发展", "提供财政支持"⟩
theorem rule_c73a0e131120_8 (e : Evidence) :
    review check_c73a0e131120_8 e = .met ↔ fulfilled check_c73a0e131120_8 e :=
  met_iff check_c73a0e131120_8 e
example : tests check_c73a0e131120_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十三条（节选）　市、区人民政府应当依据上级人民政府下达的能源消耗、用水、建设用地、主要污染物排放总量控制指标，规划和调整产业结构和布局，
遵照依据核对
-/
def check_f13be06f7fe1_13 : Rule := ⟨"市、区人民政府", .source, "依据", "上级人民政府下达的能源消耗、用水、建设用地、主要污染物排放总量控制指标", "规划和调整产业结构和布局"⟩
theorem rule_f13be06f7fe1_13 (e : Evidence) :
    review check_f13be06f7fe1_13 e = .met ↔ fulfilled check_f13be06f7fe1_13 e :=
  met_iff check_f13be06f7fe1_13 e
example : tests check_f13be06f7fe1_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十七条（节选）　市、区人民政府应当按照再生资源回收管理的有关规定，合理规划布局再生资源回收网点和交易市场，
遵照依据核对
-/
def check_f13be06f7fe1_37 : Rule := ⟨"市、区人民政府", .source, "按照", "再生资源回收管理的有关规定", "合理规划布局再生资源回收网点和交易市场"⟩
theorem rule_f13be06f7fe1_37 (e : Evidence) :
    review check_f13be06f7fe1_37 e = .met ↔ fulfilled check_f13be06f7fe1_37 e :=
  met_iff check_f13be06f7fe1_37 e
example : tests check_f13be06f7fe1_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十八条（节选）　发展改革、生态环境、自然资源等部门应当按照宏观调控的产业政策，将淘汰落后产能置换出的能耗、环境容量、建设用地等指标，
遵照依据核对
-/
def check_f13be06f7fe1_48 : Rule := ⟨"发展改革、生态环境、自然资源等部门", .source, "按照", "宏观调控的产业政策", "将淘汰落后产能置换出的能耗、环境容量、建设用地等指标"⟩
theorem rule_f13be06f7fe1_48 (e : Evidence) :
    review check_f13be06f7fe1_48 e = .met ↔ fulfilled check_f13be06f7fe1_48 e :=
  met_iff check_f13be06f7fe1_48 e
example : tests check_f13be06f7fe1_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十五条（节选）　市、区人民政府应当采取措施，建立以公共服务机构为主体、其他社会服务机构为补充，
明示途径核对
-/
def check_088f7da97324_15 : Rule := ⟨"市、区人民政府", .means, "采取", "措施", "建立以公共服务机构为主体、其他社会服务机构为补充"⟩
theorem rule_088f7da97324_15 (e : Evidence) :
    review check_088f7da97324_15 e = .met ↔ fulfilled check_088f7da97324_15 e :=
  met_iff check_088f7da97324_15 e
example : tests check_088f7da97324_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十九条（节选）　市、区人民政府和有关部门应当采取措施，推进信息交流无障碍，
明示途径核对
-/
def check_088f7da97324_19 : Rule := ⟨"市、区人民政府和有关部门", .means, "采取", "措施", "推进信息交流无障碍"⟩
theorem rule_088f7da97324_19 (e : Evidence) :
    review check_088f7da97324_19 e = .met ↔ fulfilled check_088f7da97324_19 e :=
  met_iff check_088f7da97324_19 e
example : tests check_088f7da97324_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第六条（节选）　本市行政区域内的机关、团体、企事业单位以及其他组织应当通过各种途径宣传道路交通安全知识，
明示途径核对
-/
def check_d0d85bf6baa2_6 : Rule := ⟨"本市行政区域内的机关、团体、企事业单位以及其他组织", .means, "通过", "各种途径", "宣传道路交通安全知识"⟩
theorem rule_d0d85bf6baa2_6 (e : Evidence) :
    review check_d0d85bf6baa2_6 e = .met ↔ fulfilled check_d0d85bf6baa2_6 e :=
  met_iff check_d0d85bf6baa2_6 e
example : tests check_d0d85bf6baa2_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第三条（节选）　客运出租汽车发展应当与本市经济社会发展相适应，
适应关系核对
-/
def check_4def67cc9945_3 : Rule := ⟨"客运出租汽车发展", .relation, "与", "本市经济社会发展", "相适应"⟩
theorem rule_4def67cc9945_3 (e : Evidence) :
    review check_4def67cc9945_3 e = .met ↔ fulfilled check_4def67cc9945_3 e :=
  met_iff check_4def67cc9945_3 e
example : tests check_4def67cc9945_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十二条（节选）　违法建设存在安全隐患且危及公共安全的，区人民政府应当采取措施，消除隐患，
明示途径核对
-/
def check_382b34c31b66_22 : Rule := ⟨"违法建设存在安全隐患且危及公共安全的，区人民政府", .means, "采取", "措施", "消除隐患"⟩
theorem rule_382b34c31b66_22 (e : Evidence) :
    review check_382b34c31b66_22 e = .met ↔ fulfilled check_382b34c31b66_22 e :=
  met_iff check_382b34c31b66_22 e
example : tests check_382b34c31b66_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十二条（节选）　从事文化经营活动的单位和个人，必须采取措施，把文化经营场所的噪声控制在国家规定的标准内，
明示途径核对
-/
def check_1ec5836c191b_22 : Rule := ⟨"从事文化经营活动的单位和个人，", .means, "采取", "措施", "把文化经营场所的噪声控制在国家规定的标准内"⟩
theorem rule_1ec5836c191b_22 (e : Evidence) :
    review check_1ec5836c191b_22 e = .met ↔ fulfilled check_1ec5836c191b_22 e :=
  met_iff check_1ec5836c191b_22 e
example : tests check_1ec5836c191b_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十三条（节选）　市、区人民政府应当采取措施改善社区环境、发展社区服务、维护社区秩序、创建积极向上的社区文化。
明示途径核对
-/
def check_5d0326d43d71_23 : Rule := ⟨"市、区人民政府", .means, "采取", "措施", "改善社区环境、发展社区服务、维护社区秩序、创建积极向上的社区文化"⟩
theorem rule_5d0326d43d71_23 (e : Evidence) :
    review check_5d0326d43d71_23 e = .met ↔ fulfilled check_5d0326d43d71_23 e :=
  met_iff check_5d0326d43d71_23 e
example : tests check_5d0326d43d71_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十条（节选）　市、区人民政府及有关部门应当采取有效措施，建设和完善相关设施，
明示途径核对
-/
def check_5d0326d43d71_30 : Rule := ⟨"市、区人民政府及有关部门", .means, "采取", "有效措施", "建设和完善相关设施"⟩
theorem rule_5d0326d43d71_30 (e : Evidence) :
    review check_5d0326d43d71_30 e = .met ↔ fulfilled check_5d0326d43d71_30 e :=
  met_iff check_5d0326d43d71_30 e
example : tests check_5d0326d43d71_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第八条（节选）　市、区人民政府应当采取有效措施，组织植树造林，
明示途径核对
-/
def check_e86d94a9dbed_8 : Rule := ⟨"市、区人民政府", .means, "采取", "有效措施", "组织植树造林"⟩
theorem rule_e86d94a9dbed_8 (e : Evidence) :
    review check_e86d94a9dbed_8 e = .met ↔ fulfilled check_e86d94a9dbed_8 e :=
  met_iff check_e86d94a9dbed_8 e
example : tests check_e86d94a9dbed_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十五条（节选）　对暂不开发使用的土地，土地使用权人应当采取水土保持措施，防止水土流失。
明示途径核对
-/
def check_e86d94a9dbed_15 : Rule := ⟨"对暂不开发使用的土地，土地使用权人", .means, "采取", "水土保持措施", "防止水土流失"⟩
theorem rule_e86d94a9dbed_15 (e : Evidence) :
    review check_e86d94a9dbed_15 e = .met ↔ fulfilled check_e86d94a9dbed_15 e :=
  met_iff check_e86d94a9dbed_15 e
example : tests check_e86d94a9dbed_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十条（节选）　市、区人民政府在制定农业产业发展规划时，应当根据当地水资源条件，合理布局种植结构，
遵照依据核对
-/
def check_41e768e84e07_10 : Rule := ⟨"市、区人民政府在制定农业产业发展规划时，", .source, "根据", "当地水资源条件", "合理布局种植结构"⟩
theorem rule_41e768e84e07_10 (e : Evidence) :
    review check_41e768e84e07_10 e = .met ↔ fulfilled check_41e768e84e07_10 e :=
  met_iff check_41e768e84e07_10 e
example : tests check_41e768e84e07_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十八条（节选）　市、区人民政府应当根据实际情况安排汉剧保护传承必要经费，
遵照依据核对
-/
def check_2113465f2545_28 : Rule := ⟨"市、区人民政府", .source, "根据", "实际情况", "安排汉剧保护传承必要经费"⟩
theorem rule_2113465f2545_28 (e : Evidence) :
    review check_2113465f2545_28 e = .met ↔ fulfilled check_2113465f2545_28 e :=
  met_iff check_2113465f2545_28 e
example : tests check_2113465f2545_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十条（节选）　规划主管部门应当按照国土空间规划和湖泊保护规划的要求，严格控制湖泊规划控制范围内建筑物、构筑物的高度、体量、密度和间距等要素，
遵照依据核对
-/
def check_5f86a9b1f830_10 : Rule := ⟨"规划主管部门", .source, "按照", "国土空间规划和湖泊保护规划的要求", "严格控制湖泊规划控制范围内建筑物、构筑物的高度、体量、密度和间距等要素"⟩
theorem rule_5f86a9b1f830_10 (e : Evidence) :
    review check_5f86a9b1f830_10 e = .met ↔ fulfilled check_5f86a9b1f830_10 e :=
  met_iff check_5f86a9b1f830_10 e
example : tests check_5f86a9b1f830_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十五条（节选）　爱卫会各成员单位应当结合工作目标和任务，做好本系统的爱国卫生考核评估工作。
结合情形核对
-/
def check_bdb807bda002_35 : Rule := ⟨"爱卫会各成员单位", .circumstance, "结合", "工作目标和任务", "做好本系统的爱国卫生考核评估工作"⟩
theorem rule_bdb807bda002_35 (e : Evidence) :
    review check_bdb807bda002_35 e = .met ↔ fulfilled check_bdb807bda002_35 e :=
  met_iff check_bdb807bda002_35 e
example : tests check_bdb807bda002_35 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第六条（节选）　市、区人民政府相关部门应当按照各自职责，对生产、销售和在生产经营中使用洗涤用品进行监督检查，
遵照依据核对
-/
def check_4ed78de65167_6 : Rule := ⟨"市、区人民政府相关部门", .source, "按照", "各自职责", "对生产、销售和在生产经营中使用洗涤用品进行监督检查"⟩
theorem rule_4ed78de65167_6 (e : Evidence) :
    review check_4ed78de65167_6 e = .met ↔ fulfilled check_4ed78de65167_6 e :=
  met_iff check_4ed78de65167_6 e
example : tests check_4ed78de65167_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十八条（节选）　轨道交通出入口、通风亭和冷却塔等设施应当与周边环境相协调；
协调关系核对
-/
def check_172e9ad8f38b_18 : Rule := ⟨"轨道交通出入口、通风亭和冷却塔等设施", .relation, "与", "周边环境", "相协调"⟩
theorem rule_172e9ad8f38b_18 (e : Evidence) :
    review check_172e9ad8f38b_18 e = .met ↔ fulfilled check_172e9ad8f38b_18 e :=
  met_iff check_172e9ad8f38b_18 e
example : tests check_172e9ad8f38b_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十五条（节选）　轨道交通票价应当与本市其他公共交通的票价相协调。
协调关系核对
-/
def check_172e9ad8f38b_35 : Rule := ⟨"轨道交通票价", .relation, "与", "本市其他公共交通的票价", "相协调"⟩
theorem rule_172e9ad8f38b_35 (e : Evidence) :
    review check_172e9ad8f38b_35 e = .met ↔ fulfilled check_172e9ad8f38b_35 e :=
  met_iff check_172e9ad8f38b_35 e
example : tests check_172e9ad8f38b_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十七条（节选）　文化主管部门应当根据需要，为非物质文化遗产代表性项目的代表性传承人提供必要的展示场所，
遵照依据核对
-/
def check_4d444733aee1_17 : Rule := ⟨"文化主管部门", .source, "根据", "需要", "为非物质文化遗产代表性项目的代表性传承人提供必要的展示场所"⟩
theorem rule_4d444733aee1_17 (e : Evidence) :
    review check_4d444733aee1_17 e = .met ↔ fulfilled check_4d444733aee1_17 e :=
  met_iff check_4d444733aee1_17 e
example : tests check_4d444733aee1_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十五条（节选）　市人大常委会应当结合审计工作报告，对市本级决算草案进行审查。
结合情形核对
-/
def check_335eeeeaddca_35 : Rule := ⟨"市人大常委会", .circumstance, "结合", "审计工作报告", "对市本级决算草案进行审查"⟩
theorem rule_335eeeeaddca_35 (e : Evidence) :
    review check_335eeeeaddca_35 e = .met ↔ fulfilled check_335eeeeaddca_35 e :=
  met_iff check_335eeeeaddca_35 e
example : tests check_335eeeeaddca_35 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十六条（节选）　市、区人民政府应当采取扶持措施，鼓励台湾同胞投资企业举办其产品展览、展销等活动，
明示途径核对
-/
def check_22888001b60e_16 : Rule := ⟨"市、区人民政府", .means, "采取", "扶持措施", "鼓励台湾同胞投资企业举办其产品展览、展销等活动"⟩
theorem rule_22888001b60e_16 (e : Evidence) :
    review check_22888001b60e_16 e = .met ↔ fulfilled check_22888001b60e_16 e :=
  met_iff check_22888001b60e_16 e
example : tests check_22888001b60e_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
