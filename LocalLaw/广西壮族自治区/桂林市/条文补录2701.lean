import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第六条（节选）　湿地公园管理机构应当根据会仙湿地公园环境承载能力，合理控制游客数量，
遵照依据核对
-/
def check_1cfadcd1bf7d_6 : Rule := ⟨"湿地公园管理机构", .source, "根据", "会仙湿地公园环境承载能力", "合理控制游客数量"⟩
theorem rule_1cfadcd1bf7d_6 (e : Evidence) :
    review check_1cfadcd1bf7d_6 e = .met ↔ fulfilled check_1cfadcd1bf7d_6 e :=
  met_iff check_1cfadcd1bf7d_6 e
example : tests check_1cfadcd1bf7d_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第四条（节选）　县级人民政府、乡级人民政府、街道办事处应当结合本地实际，做好本辖区养犬管理工作。
结合情形核对
-/
def check_01e2342ef382_4 : Rule := ⟨"县级人民政府、乡级人民政府、街道办事处", .circumstance, "结合", "本地实际", "做好本辖区养犬管理工作"⟩
theorem rule_01e2342ef382_4 (e : Evidence) :
    review check_01e2342ef382_4 e = .met ↔ fulfilled check_01e2342ef382_4 e :=
  met_iff check_01e2342ef382_4 e
example : tests check_01e2342ef382_4 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十五条（节选）　市、县级人民政府应当采取有效措施，保护喀斯特水资源，
明示途径核对
-/
def check_1b515a7a18f3_15 : Rule := ⟨"市、县级人民政府", .means, "采取", "有效措施", "保护喀斯特水资源"⟩
theorem rule_1b515a7a18f3_15 (e : Evidence) :
    review check_1b515a7a18f3_15 e = .met ↔ fulfilled check_1b515a7a18f3_15 e :=
  met_iff check_1b515a7a18f3_15 e
example : tests check_1b515a7a18f3_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十一条（节选）　岩溶洞穴旅游经营者应当采取分区封闭轮休、控制游客数量、限制开放时间、使用冷光灯具照明等保护措施，减少人为活动对岩溶洞穴发育过程的影响。
明示途径核对
-/
def check_1b515a7a18f3_21 : Rule := ⟨"岩溶洞穴旅游经营者", .means, "采取", "分区封闭轮休、控制游客数量、限制开放时间、使用冷光灯具照明等保护措施", "减少人为活动对岩溶洞穴发育过程的影响"⟩
theorem rule_1b515a7a18f3_21 (e : Evidence) :
    review check_1b515a7a18f3_21 e = .met ↔ fulfilled check_1b515a7a18f3_21 e :=
  met_iff check_1b515a7a18f3_21 e
example : tests check_1b515a7a18f3_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第五条（节选）　城市、镇规划应当与周围乡、村庄规划相衔接，
衔接关系核对
-/
def check_086cb1fe16be_5 : Rule := ⟨"城市、镇规划", .relation, "与", "周围乡、村庄规划", "相衔接"⟩
theorem rule_086cb1fe16be_5 (e : Evidence) :
    review check_086cb1fe16be_5 e = .met ↔ fulfilled check_086cb1fe16be_5 e :=
  met_iff check_086cb1fe16be_5 e
example : tests check_086cb1fe16be_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第十三条（节选）　建筑物立面改造应当按照经审定设计方案的要求实施，
遵照依据核对
-/
def check_086cb1fe16be_13 : Rule := ⟨"建筑物立面改造", .source, "按照", "经审定设计方案的要求", "实施"⟩
theorem rule_086cb1fe16be_13 (e : Evidence) :
    review check_086cb1fe16be_13 e = .met ↔ fulfilled check_086cb1fe16be_13 e :=
  met_iff check_086cb1fe16be_13 e
example : tests check_086cb1fe16be_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十三条（节选）　市、兴安县人民政府应当根据灵渠保护规划要求，控制灵渠保护范围、建设控制地带与环境协调区内的土地利用强度和建设规模。
遵照依据核对
-/
def check_7d08e748f54f_13 : Rule := ⟨"市、兴安县人民政府", .source, "根据", "灵渠保护规划要求", "控制灵渠保护范围、建设控制地带与环境协调区内的土地利用强度和建设规模"⟩
theorem rule_7d08e748f54f_13 (e : Evidence) :
    review check_7d08e748f54f_13 e = .met ↔ fulfilled check_7d08e748f54f_13 e :=
  met_iff check_7d08e748f54f_13 e
example : tests check_7d08e748f54f_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十二条（节选）　灵渠游览区内的游览设施、船只、竹筏以及其他水上载人工具，实行总量控制，游览设施、船只、竹筏外观应当与灵渠历史风貌及景观环境相协调。
协调关系核对
-/
def check_7d08e748f54f_32 : Rule := ⟨"灵渠游览区内的游览设施、船只、竹筏以及其他水上载人工具，实行总量控制，游览设施、船只、竹筏外观", .relation, "与", "灵渠历史风貌及景观环境", "相协调"⟩
theorem rule_7d08e748f54f_32 (e : Evidence) :
    review check_7d08e748f54f_32 e = .met ↔ fulfilled check_7d08e748f54f_32 e :=
  met_iff check_7d08e748f54f_32 e
example : tests check_7d08e748f54f_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十五条（节选）　市、县级人民政府应当按照保护要求，合理利用红军长征湘江战役红色资源，
遵照依据核对
-/
def check_dc4a1faa0598_15 : Rule := ⟨"市、县级人民政府", .source, "按照", "保护要求", "合理利用红军长征湘江战役红色资源"⟩
theorem rule_dc4a1faa0598_15 (e : Evidence) :
    review check_dc4a1faa0598_15 e = .met ↔ fulfilled check_dc4a1faa0598_15 e :=
  met_iff check_dc4a1faa0598_15 e
example : tests check_dc4a1faa0598_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第十四条（节选）　库区管理机构应当根据青狮潭水库饮用水水源保护区的环境承载能力，合理控制进入二级保护区的游客数量，
遵照依据核对
-/
def check_d6a1c16629ae_14 : Rule := ⟨"库区管理机构", .source, "根据", "青狮潭水库饮用水水源保护区的环境承载能力", "合理控制进入二级保护区的游客数量"⟩
theorem rule_d6a1c16629ae_14 (e : Evidence) :
    review check_d6a1c16629ae_14 e = .met ↔ fulfilled check_d6a1c16629ae_14 e :=
  met_iff check_d6a1c16629ae_14 e
example : tests check_d6a1c16629ae_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
