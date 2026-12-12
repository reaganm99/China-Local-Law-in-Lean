import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十五条（节选）　行业协会商会应当依照法律、法规和章程，加强行业自律，
遵照依据核对
-/
def check_51c0390a6eaf_25 : Rule := ⟨"行业协会商会", .source, "依照", "法律、法规和章程", "加强行业自律"⟩
theorem rule_51c0390a6eaf_25 (e : Evidence) :
    review check_51c0390a6eaf_25 e = .met ↔ fulfilled check_51c0390a6eaf_25 e :=
  met_iff check_51c0390a6eaf_25 e
example : tests check_51c0390a6eaf_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当按照国家规定，加大中小投资者权益保护力度，
遵照依据核对
-/
def check_51c0390a6eaf_26 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "国家规定", "加大中小投资者权益保护力度"⟩
theorem rule_51c0390a6eaf_26 (e : Evidence) :
    review check_51c0390a6eaf_26 e = .met ↔ fulfilled check_51c0390a6eaf_26 e :=
  met_iff check_51c0390a6eaf_26 e
example : tests check_51c0390a6eaf_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第十条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护大气污染物排放自动监测设备，
遵照依据核对
-/
def check_66b0fbec1776_10 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护大气污染物排放自动监测设备"⟩
theorem rule_66b0fbec1776_10 (e : Evidence) :
    review check_66b0fbec1776_10 e = .met ↔ fulfilled check_66b0fbec1776_10 e :=
  met_iff check_66b0fbec1776_10 e
example : tests check_66b0fbec1776_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十九条（节选）　市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会应当采取必要措施，为外来务工人员提供劳动就业、子女入学、法律援助等服务，
明示途径核对
-/
def check_cc49fe915bac_29 : Rule := ⟨"市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会", .means, "采取", "必要措施", "为外来务工人员提供劳动就业、子女入学、法律援助等服务"⟩
theorem rule_cc49fe915bac_29 (e : Evidence) :
    review check_cc49fe915bac_29 e = .met ↔ fulfilled check_cc49fe915bac_29 e :=
  met_iff check_cc49fe915bac_29 e
example : tests check_cc49fe915bac_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十一条（节选）　依法从事河道砂石资源开采、河（航）道疏浚、河（航）道及码头清淤、水上经营等活动，应当采取有效措施，维护水域生态环境功能，
明示途径核对
-/
def check_037a28b8c8f0_31 : Rule := ⟨"依法从事河道砂石资源开采、河（航）道疏浚、河（航）道及码头清淤、水上经营等活动，", .means, "采取", "有效措施", "维护水域生态环境功能"⟩
theorem rule_037a28b8c8f0_31 (e : Evidence) :
    review check_037a28b8c8f0_31 e = .met ↔ fulfilled check_037a28b8c8f0_31 e :=
  met_iff check_037a28b8c8f0_31 e
example : tests check_037a28b8c8f0_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十六条（节选）　水权转让应当通过市水权交易平台进行。
明示途径核对
-/
def check_e4bb4907277a_36 : Rule := ⟨"水权转让", .means, "通过", "市水权交易平台", "进行"⟩
theorem rule_e4bb4907277a_36 (e : Evidence) :
    review check_e4bb4907277a_36 e = .met ↔ fulfilled check_e4bb4907277a_36 e :=
  met_iff check_e4bb4907277a_36 e
example : tests check_e4bb4907277a_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十五条（节选）　业主应当按照垃圾分类收集的有关规定倾倒垃圾。
遵照依据核对
-/
def check_c8b7975faa86_55 : Rule := ⟨"业主", .source, "按照", "垃圾分类", "收集的有关规定倾倒垃圾"⟩
theorem rule_c8b7975faa86_55 (e : Evidence) :
    review check_c8b7975faa86_55 e = .met ↔ fulfilled check_c8b7975faa86_55 e :=
  met_iff check_c8b7975faa86_55 e
example : tests check_c8b7975faa86_55 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十二条（节选）　市、县（市、区）人民政府应当采取措施，支持山丘地区建设水窖、水池、水塘等蓄水工程，
明示途径核对
-/
def check_3cd031aac6db_12 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "支持山丘地区建设水窖、水池、水塘等蓄水工程"⟩
theorem rule_3cd031aac6db_12 (e : Evidence) :
    review check_3cd031aac6db_12 e = .met ↔ fulfilled check_3cd031aac6db_12 e :=
  met_iff check_3cd031aac6db_12 e
example : tests check_3cd031aac6db_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
