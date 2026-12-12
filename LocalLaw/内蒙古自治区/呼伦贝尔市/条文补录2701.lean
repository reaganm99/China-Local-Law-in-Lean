import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第九条（节选）　市、旗（市、区）人民政府应当按照国家和自治区有关规定，对在乡村人居环境建设管理中做出显著成绩的组织和个人给予表彰和奖励。
遵照依据核对
-/
def check_23f7c63f326b_9 : Rule := ⟨"市、旗（市、区）人民政府", .source, "按照", "国家和自治区有关规定", "对在乡村人居环境建设管理中做出显著成绩的组织和个人给予表彰和奖励"⟩
theorem rule_23f7c63f326b_9 (e : Evidence) :
    review check_23f7c63f326b_9 e = .met ↔ fulfilled check_23f7c63f326b_9 e :=
  met_iff check_23f7c63f326b_9 e
example : tests check_23f7c63f326b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十六条（节选）　市、旗（市、区）人民政府以及相关部门应当按照职责分工，对乡村人居环境基础设施运行、管护进行技术指导和监督检查。
遵照依据核对
-/
def check_23f7c63f326b_16 : Rule := ⟨"市、旗（市、区）人民政府以及相关部门", .source, "按照", "职责分工", "对乡村人居环境基础设施运行、管护进行技术指导和监督检查"⟩
theorem rule_23f7c63f326b_16 (e : Evidence) :
    review check_23f7c63f326b_16 e = .met ↔ fulfilled check_23f7c63f326b_16 e :=
  met_iff check_23f7c63f326b_16 e
example : tests check_23f7c63f326b_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十四条（节选）　市、旗（市、区）人民政府应当按照规划建设苏木乡镇、嘎查村中小学、幼儿园、养老服务机构，
遵照依据核对
-/
def check_23f7c63f326b_54 : Rule := ⟨"市、旗（市、区）人民政府", .source, "按照", "规划", "建设苏木乡镇、嘎查村中小学、幼儿园、养老服务机构"⟩
theorem rule_23f7c63f326b_54 (e : Evidence) :
    review check_23f7c63f326b_54 e = .met ↔ fulfilled check_23f7c63f326b_54 e :=
  met_iff check_23f7c63f326b_54 e
example : tests check_23f7c63f326b_54 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十二条（节选）　苏木乡镇人民政府、嘎查村（居）民委员会应当通过宣传栏、广播等渠道加强村（居）民普法、科普宣传教育。
明示途径核对
-/
def check_23f7c63f326b_62 : Rule := ⟨"苏木乡镇人民政府、嘎查村（居）民委员会", .means, "通过", "宣传栏、广播等渠道", "加强村（居）民普法、科普宣传教育"⟩
theorem rule_23f7c63f326b_62 (e : Evidence) :
    review check_23f7c63f326b_62 e = .met ↔ fulfilled check_23f7c63f326b_62 e :=
  met_iff check_23f7c63f326b_62 e
example : tests check_23f7c63f326b_62 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十条（节选）　历史建筑保护应当根据其价值以及存续年份、完好程度等不同情况，分类采取相应保护措施，
遵照依据核对
-/
def check_52afc730ab25_20 : Rule := ⟨"历史建筑保护", .source, "根据", "其价值以及存续年份、完好程度等不同情况", "分类采取相应保护措施"⟩
theorem rule_52afc730ab25_20 (e : Evidence) :
    review check_52afc730ab25_20 e = .met ↔ fulfilled check_52afc730ab25_20 e :=
  met_iff check_52afc730ab25_20 e
example : tests check_52afc730ab25_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十四条（节选）　导向标识牌应当按照国家和自治区的相关标准设置，
遵照依据核对
-/
def check_9b3e344dd748_14 : Rule := ⟨"导向标识牌", .source, "按照", "国家和自治区的相关标准", "设置"⟩
theorem rule_9b3e344dd748_14 (e : Evidence) :
    review check_9b3e344dd748_14 e = .met ↔ fulfilled check_9b3e344dd748_14 e :=
  met_iff check_9b3e344dd748_14 e
example : tests check_9b3e344dd748_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十六条（节选）　住宅小区内的水域保洁应当按照《城市水域保洁作业和质量标准》二级标准执行。
遵照依据核对
-/
def check_9b3e344dd748_36 : Rule := ⟨"住宅小区内的水域保洁", .source, "按照", "《城市水域保洁作业和质量标准》二级标准", "执行"⟩
theorem rule_9b3e344dd748_36 (e : Evidence) :
    review check_9b3e344dd748_36 e = .met ↔ fulfilled check_9b3e344dd748_36 e :=
  met_iff check_9b3e344dd748_36 e
example : tests check_9b3e344dd748_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十九条（节选）　储油储气库、加油加气站和使用油罐车、气罐车的单位，应当按照有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_41f11edd2e60_19 : Rule := ⟨"储油储气库、加油加气站和使用油罐车、气罐车的单位，", .source, "按照", "有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_41f11edd2e60_19 (e : Evidence) :
    review check_41f11edd2e60_19 e = .met ↔ fulfilled check_41f11edd2e60_19 e :=
  met_iff check_41f11edd2e60_19 e
example : tests check_41f11edd2e60_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十四条（节选）　排放油烟污染物的餐饮服务业经营者，应当按照要求安装并正常使用油烟净化设施，
遵照依据核对
-/
def check_41f11edd2e60_24 : Rule := ⟨"排放油烟污染物的餐饮服务业经营者，", .source, "按照", "要求", "安装并正常使用油烟净化设施"⟩
theorem rule_41f11edd2e60_24 (e : Evidence) :
    review check_41f11edd2e60_24 e = .met ↔ fulfilled check_41f11edd2e60_24 e :=
  met_iff check_41f11edd2e60_24 e
example : tests check_41f11edd2e60_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十一条（节选）　道路养护施工对因道路开挖造成的临时绕行道路，应当采取碾压、覆盖、洒水等措施，加强抑尘管控。
明示途径核对
-/
def check_41f11edd2e60_31 : Rule := ⟨"道路养护施工对因道路开挖造成的临时绕行道路，", .means, "采取", "碾压、覆盖、洒水等措施", "加强抑尘管控"⟩
theorem rule_41f11edd2e60_31 (e : Evidence) :
    review check_41f11edd2e60_31 e = .met ↔ fulfilled check_41f11edd2e60_31 e :=
  met_iff check_41f11edd2e60_31 e
example : tests check_41f11edd2e60_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
