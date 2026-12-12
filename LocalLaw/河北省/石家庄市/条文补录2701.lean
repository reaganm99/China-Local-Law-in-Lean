import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十条（节选）　市、县级行业主管部门和用人单位应当根据全市中长期人才发展规划制定人才培养计划，突出重点，
遵照依据核对
-/
def check_39923fbda589_20 : Rule := ⟨"市、县级行业主管部门和用人单位", .source, "根据", "全市中长期人才发展规划制定人才培养计划", "突出重点"⟩
theorem rule_39923fbda589_20 (e : Evidence) :
    review check_39923fbda589_20 e = .met ↔ fulfilled check_39923fbda589_20 e :=
  met_iff check_39923fbda589_20 e
example : tests check_39923fbda589_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十九条（节选）　市、县（市、区）人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，
遵照依据核对
-/
def check_cc0a9c3d7703_49 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .source, "按照", "鼓励创新的原则", "对新技术、新产业、新业态、新模式等实行包容审慎监管"⟩
theorem rule_cc0a9c3d7703_49 (e : Evidence) :
    review check_cc0a9c3d7703_49 e = .met ↔ fulfilled check_cc0a9c3d7703_49 e :=
  met_iff check_cc0a9c3d7703_49 e
example : tests check_cc0a9c3d7703_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十八条（节选）　市、县（市、区）人民政府应当通过专项督查、日常检查、执法监督等方式，加强对本级人民政府有关部门以及下级人民政府优化营商环境工作的监督检查，
明示途径核对
-/
def check_cc0a9c3d7703_58 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "专项督查、日常检查、执法监督等方式", "加强对本级人民政府有关部门以及下级人民政府优化营商环境工作的监督检查"⟩
theorem rule_cc0a9c3d7703_58 (e : Evidence) :
    review check_cc0a9c3d7703_58 e = .met ↔ fulfilled check_cc0a9c3d7703_58 e :=
  met_iff check_cc0a9c3d7703_58 e
example : tests check_cc0a9c3d7703_58 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十八条（节选）　供热主管部门应当通过招标、竞争性谈判等竞争方式确定供热单位，
明示途径核对
-/
def check_9320edbd03ef_18 : Rule := ⟨"供热主管部门", .means, "通过", "招标、竞争性谈判等竞争方式", "确定供热单位"⟩
theorem rule_9320edbd03ef_18 (e : Evidence) :
    review check_9320edbd03ef_18 e = .met ↔ fulfilled check_9320edbd03ef_18 e :=
  met_iff check_9320edbd03ef_18 e
example : tests check_9320edbd03ef_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第五十九条（节选）　承接行政处罚权的乡镇（街道）应当按照规定范围、依照法定程序实施行政处罚。
遵照依据核对
-/
def check_9320edbd03ef_59 : Rule := ⟨"承接行政处罚权的乡镇（街道）", .source, "按照", "规定范围、依照法定程序", "实施行政处罚"⟩
theorem rule_9320edbd03ef_59 (e : Evidence) :
    review check_9320edbd03ef_59 e = .met ↔ fulfilled check_9320edbd03ef_59 e :=
  met_iff check_9320edbd03ef_59 e
example : tests check_9320edbd03ef_59 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十七条（节选）　闲置场所属于国有资产的应当依据有关法律、法规办理相关手续。
遵照依据核对
-/
def check_b966712276a8_17 : Rule := ⟨"闲置场所属于国有资产的", .source, "依据", "有关法律、法规", "办理相关手续"⟩
theorem rule_b966712276a8_17 (e : Evidence) :
    review check_b966712276a8_17 e = .met ↔ fulfilled check_b966712276a8_17 e :=
  met_iff check_b966712276a8_17 e
example : tests check_b966712276a8_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十二条（节选）　公园建设应当按照依法批准的土地用途和规划进行。
遵照依据核对
-/
def check_89b2e074d9b3_12 : Rule := ⟨"公园建设", .source, "按照", "依法批准的土地用途和规划", "进行"⟩
theorem rule_89b2e074d9b3_12 (e : Evidence) :
    review check_89b2e074d9b3_12 e = .met ↔ fulfilled check_89b2e074d9b3_12 e :=
  met_iff check_89b2e074d9b3_12 e
example : tests check_89b2e074d9b3_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十六条（节选）　人大法制委员会和有关的专门委员会进行立法调研论证，应当通过多种形式，充分发挥人大代表、政协委员和基层单位的作用。
明示途径核对
-/
def check_9c707c404940_46 : Rule := ⟨"人大法制委员会和有关的专门委员会进行立法调研论证，", .means, "通过", "多种形式", "充分发挥人大代表、政协委员和基层单位的作用"⟩
theorem rule_9c707c404940_46 (e : Evidence) :
    review check_9c707c404940_46 e = .met ↔ fulfilled check_9c707c404940_46 e :=
  met_iff check_9c707c404940_46 e
example : tests check_9c707c404940_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十八条（节选）　沿城市道路铺设、架设的市政管线、杆线设施，建设时序应当与城市道路发展规划和年度建设计划相协调。
协调关系核对
-/
def check_c9f8eb2faa87_28 : Rule := ⟨"沿城市道路铺设、架设的市政管线、杆线设施，建设时序", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_c9f8eb2faa87_28 (e : Evidence) :
    review check_c9f8eb2faa87_28 e = .met ↔ fulfilled check_c9f8eb2faa87_28 e :=
  met_iff check_c9f8eb2faa87_28 e
example : tests check_c9f8eb2faa87_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第六条（节选）　自然资源和规划部门、市政工程设施主管部门应当按照职责依法对市政工程设施施工图设计文件进行审查。
遵照依据核对
-/
def check_58a254635a00_6 : Rule := ⟨"自然资源和规划部门、市政工程设施主管部门", .source, "按照", "职责依法对市政工程设施施工图设计文件", "进行审查"⟩
theorem rule_58a254635a00_6 (e : Evidence) :
    review check_58a254635a00_6 e = .met ↔ fulfilled check_58a254635a00_6 e :=
  met_iff check_58a254635a00_6 e
example : tests check_58a254635a00_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第七条（节选）　下级人民政府及其有关部门应当根据工作任务目标和责任分工，细化分解落实责任。
遵照依据核对
-/
def check_685506ab50f3_7 : Rule := ⟨"下级人民政府及其有关部门", .source, "根据", "工作任务目标和责任分工", "细化分解落实责任"⟩
theorem rule_685506ab50f3_7 (e : Evidence) :
    review check_685506ab50f3_7 e = .met ↔ fulfilled check_685506ab50f3_7 e :=
  met_iff check_685506ab50f3_7 e
example : tests check_685506ab50f3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十九条（节选）　市、县级人民政府应当采取严格的抑尘措施，防治扬尘污染。
明示途径核对
-/
def check_685506ab50f3_39 : Rule := ⟨"市、县级人民政府", .means, "采取", "严格的抑尘措施", "防治扬尘污染"⟩
theorem rule_685506ab50f3_39 (e : Evidence) :
    review check_685506ab50f3_39 e = .met ↔ fulfilled check_685506ab50f3_39 e :=
  met_iff check_685506ab50f3_39 e
example : tests check_685506ab50f3_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十一条（节选）　市、县（市、区）人民政府发展改革、工业和信息化、科学技术等部门应当结合本地实际，培育虚拟现实与增强现实、人工智能、云计算、区块链等新兴数字产业，
结合情形核对
-/
def check_fc1a52ed38b8_21 : Rule := ⟨"市、县（市、区）人民政府发展改革、工业和信息化、科学技术等部门", .circumstance, "结合", "本地实际", "培育虚拟现实与增强现实、人工智能、云计算、区块链等新兴数字产业"⟩
theorem rule_fc1a52ed38b8_21 (e : Evidence) :
    review check_fc1a52ed38b8_21 e = .met ↔ fulfilled check_fc1a52ed38b8_21 e :=
  met_iff check_fc1a52ed38b8_21 e
example : tests check_fc1a52ed38b8_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第十八条（节选）　在历史建筑周边进行建设活动，其建设的高度、样式和色彩应当与历史建筑相协调。
协调关系核对
-/
def check_705e708effef_18 : Rule := ⟨"在历史建筑周边进行建设活动，其建设的高度、样式和色彩", .relation, "与", "历史建筑", "相协调"⟩
theorem rule_705e708effef_18 (e : Evidence) :
    review check_705e708effef_18 e = .met ↔ fulfilled check_705e708effef_18 e :=
  met_iff check_705e708effef_18 e
example : tests check_705e708effef_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第二十八条（节选）　正定古城建（构）筑物安装遮阳篷、空调外机等户外设施，店铺招牌、门面装修、灯具款式、照明光色等，应当与正定古城风貌相协调。
协调关系核对
-/
def check_705e708effef_28 : Rule := ⟨"正定古城建（构）筑物安装遮阳篷、空调外机等户外设施，店铺招牌、门面装修、灯具款式、照明光色等，", .relation, "与", "正定古城风貌", "相协调"⟩
theorem rule_705e708effef_28 (e : Evidence) :
    review check_705e708effef_28 e = .met ↔ fulfilled check_705e708effef_28 e :=
  met_iff check_705e708effef_28 e
example : tests check_705e708effef_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第八条（节选）　新闻媒体应当通过多种形式开展知识产权保护与促进公益宣传和舆论监督。
明示途径核对
-/
def check_5e48f562cb68_8 : Rule := ⟨"新闻媒体", .means, "通过", "多种形式", "开展知识产权保护与促进公益宣传和舆论监督"⟩
theorem rule_5e48f562cb68_8 (e : Evidence) :
    review check_5e48f562cb68_8 e = .met ↔ fulfilled check_5e48f562cb68_8 e :=
  met_iff check_5e48f562cb68_8 e
example : tests check_5e48f562cb68_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十三条（节选）　市、县级人民政府及其市场监督管理等部门应当通过支持、引导申请注册地理标志集体商标、地理标志证明商标和申请地理标志产品保护等方式，发挥经营主体、行业组织的作用，
明示途径核对
-/
def check_5e48f562cb68_13 : Rule := ⟨"市、县级人民政府及其市场监督管理等部门", .means, "通过", "支持、引导申请注册地理标志集体商标、地理标志证明商标和申请地理标志产品保护等方式", "发挥经营主体、行业组织的作用"⟩
theorem rule_5e48f562cb68_13 (e : Evidence) :
    review check_5e48f562cb68_13 e = .met ↔ fulfilled check_5e48f562cb68_13 e :=
  met_iff check_5e48f562cb68_13 e
example : tests check_5e48f562cb68_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第二十八条（节选）　石家庄市人民政府、平山县人民政府、西柏坡纪念馆应当通过编纂、出版、制作反映西柏坡精神的知识读本、理论书籍、影视作品等形式，推进西柏坡红色历史文化资源的保护利用。
明示途径核对
-/
def check_529e4f948d9e_28 : Rule := ⟨"石家庄市人民政府、平山县人民政府、西柏坡纪念馆", .means, "通过", "编纂、出版、制作反映西柏坡精神的知识读本、理论书籍、影视作品等形式", "推进西柏坡红色历史文化资源的保护利用"⟩
theorem rule_529e4f948d9e_28 (e : Evidence) :
    review check_529e4f948d9e_28 e = .met ↔ fulfilled check_529e4f948d9e_28 e :=
  met_iff check_529e4f948d9e_28 e
example : tests check_529e4f948d9e_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十条（节选）　轨道交通规划应当与城市综合交通规划相衔接，
衔接关系核对
-/
def check_a4c2352d23d0_10 : Rule := ⟨"轨道交通规划", .relation, "与", "城市综合交通规划", "相衔接"⟩
theorem rule_a4c2352d23d0_10 (e : Evidence) :
    review check_a4c2352d23d0_10 e = .met ↔ fulfilled check_a4c2352d23d0_10 e :=
  met_iff check_a4c2352d23d0_10 e
example : tests check_a4c2352d23d0_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
