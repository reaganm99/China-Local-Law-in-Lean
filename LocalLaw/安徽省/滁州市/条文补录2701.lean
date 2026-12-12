import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十五条（节选）　市、县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，动态调整居家养老服务项目、优化提升服务标准。
遵照依据核对
-/
def check_0b0baaf00115_15 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "人口老龄化程度、经济社会发展水平和养老服务供给状况", "动态调整居家养老服务项目、优化提升服务标准"⟩
theorem rule_0b0baaf00115_15 (e : Evidence) :
    review check_0b0baaf00115_15 e = .met ↔ fulfilled check_0b0baaf00115_15 e :=
  met_iff check_0b0baaf00115_15 e
example : tests check_0b0baaf00115_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十条（节选）　市、县人民政府规划和国土等部门应当根据城乡规划、土地利用总体规划，严格控制饮用水水源保护区内的规划用地和项目建设。
遵照依据核对
-/
def check_ce9b5e1b2b82_20 : Rule := ⟨"市、县人民政府规划和国土等部门", .source, "根据", "城乡规划、土地利用总体规划", "严格控制饮用水水源保护区内的规划用地和项目建设"⟩
theorem rule_ce9b5e1b2b82_20 (e : Evidence) :
    review check_ce9b5e1b2b82_20 e = .met ↔ fulfilled check_ce9b5e1b2b82_20 e :=
  met_iff check_ce9b5e1b2b82_20 e
example : tests check_ce9b5e1b2b82_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十九条（节选）　被列为重点扬尘污染源的单位，应当按照规定安装扬尘在线监测和视频监控设备，
遵照依据核对
-/
def check_ad7f44e6dc70_29 : Rule := ⟨"被列为重点扬尘污染源的单位，", .source, "按照", "规定", "安装扬尘在线监测和视频监控设备"⟩
theorem rule_ad7f44e6dc70_29 (e : Evidence) :
    review check_ad7f44e6dc70_29 e = .met ↔ fulfilled check_ad7f44e6dc70_29 e :=
  met_iff check_ad7f44e6dc70_29 e
example : tests check_ad7f44e6dc70_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十六条（节选）　建（构）筑物的选址、布局、造型、风格、色调、高度、体量等，应当与风景名胜区景观和环境相协调。
协调关系核对
-/
def check_a247c38206bb_16 : Rule := ⟨"建（构）筑物的选址、布局、造型、风格、色调、高度、体量等，", .relation, "与", "风景名胜区景观和环境", "相协调"⟩
theorem rule_a247c38206bb_16 (e : Evidence) :
    review check_a247c38206bb_16 e = .met ↔ fulfilled check_a247c38206bb_16 e :=
  met_iff check_a247c38206bb_16 e
example : tests check_a247c38206bb_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十二条（节选）　市、县（市、区）人民政府城市管理部门应当通过招标等方式确定餐厨垃圾的收运、处置单位，
明示途径核对
-/
def check_c34574dd3030_12 : Rule := ⟨"市、县（市、区）人民政府城市管理部门", .means, "通过", "招标等方式", "确定餐厨垃圾的收运、处置单位"⟩
theorem rule_c34574dd3030_12 (e : Evidence) :
    review check_c34574dd3030_12 e = .met ↔ fulfilled check_c34574dd3030_12 e :=
  met_iff check_c34574dd3030_12 e
example : tests check_c34574dd3030_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
