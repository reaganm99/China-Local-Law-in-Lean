import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第八条（节选）　编制中小学校、幼儿园布局规划应当根据教育事业发展规划、国土空间规划，综合考虑居住人口容量、行政区划及交通环境、教育资源现状和需求、城镇化进程等因素，
遵照依据核对
-/
def check_27540e950a77_8 : Rule := ⟨"编制中小学校、幼儿园布局规划", .source, "根据", "教育事业发展规划、国土空间规划", "综合考虑居住人口容量、行政区划及交通环境、教育资源现状和需求、城镇化进程等因素"⟩
theorem rule_27540e950a77_8 (e : Evidence) :
    review check_27540e950a77_8 e = .met ↔ fulfilled check_27540e950a77_8 e :=
  met_iff check_27540e950a77_8 e
example : tests check_27540e950a77_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十七条（节选）　市、卫河流域县人民政府应当按照流域城镇发展实际，建设城镇污水收集和处理设施，
遵照依据核对
-/
def check_ade3587b5d82_17 : Rule := ⟨"市、卫河流域县人民政府", .source, "按照", "流域城镇发展实际", "建设城镇污水收集和处理设施"⟩
theorem rule_ade3587b5d82_17 (e : Evidence) :
    review check_ade3587b5d82_17 e = .met ↔ fulfilled check_ade3587b5d82_17 e :=
  met_iff check_ade3587b5d82_17 e
example : tests check_ade3587b5d82_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十六条（节选）　起草涉及人民群众切身利益的重要地方性法规，应当通过举行座谈会、听证会、论证会等方式公开听取意见。
明示途径核对
-/
def check_8197d3d17f94_16 : Rule := ⟨"起草涉及人民群众切身利益的重要地方性法规，", .means, "通过", "举行座谈会、听证会、论证会等方式", "公开听取意见"⟩
theorem rule_8197d3d17f94_16 (e : Evidence) :
    review check_8197d3d17f94_16 e = .met ↔ fulfilled check_8197d3d17f94_16 e :=
  met_iff check_8197d3d17f94_16 e
example : tests check_8197d3d17f94_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十一条（节选）　县、区人民政府应当根据经济社会发展情况和财政负担能力建立网格员待遇动态调整机制，
遵照依据核对
-/
def check_049aef27d1f1_21 : Rule := ⟨"县、区人民政府", .source, "根据", "经济社会发展情况和财政负担能力", "建立网格员待遇动态调整机制"⟩
theorem rule_049aef27d1f1_21 (e : Evidence) :
    review check_049aef27d1f1_21 e = .met ↔ fulfilled check_049aef27d1f1_21 e :=
  met_iff check_049aef27d1f1_21 e
example : tests check_049aef27d1f1_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第八条（节选）　市、县（区）人民政府应当按照科学合理、公正公开原则，将省人民政府分配的重点大气污染物排放总量控制指标落实到排污单位。
遵照依据核对
-/
def check_2a5cc839d0b2_8 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "科学合理、公正公开原则", "将省人民政府分配的重点大气污染物排放总量控制指标落实到排污单位"⟩
theorem rule_2a5cc839d0b2_8 (e : Evidence) :
    review check_2a5cc839d0b2_8 e = .met ↔ fulfilled check_2a5cc839d0b2_8 e :=
  met_iff check_2a5cc839d0b2_8 e
example : tests check_2a5cc839d0b2_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十三条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等处理措施，严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_2a5cc839d0b2_23 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等处理措施", "严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_2a5cc839d0b2_23 (e : Evidence) :
    review check_2a5cc839d0b2_23 e = .met ↔ fulfilled check_2a5cc839d0b2_23 e :=
  met_iff check_2a5cc839d0b2_23 e
example : tests check_2a5cc839d0b2_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十九条（节选）　排放油烟污染物的餐饮服务业经营者，应当按照规定安装油烟净化等污染防治设施并保证正常使用；
遵照依据核对
-/
def check_2a5cc839d0b2_39 : Rule := ⟨"排放油烟污染物的餐饮服务业经营者，", .source, "按照", "规定", "安装油烟净化等污染防治设施并保证正常使用"⟩
theorem rule_2a5cc839d0b2_39 (e : Evidence) :
    review check_2a5cc839d0b2_39 e = .met ↔ fulfilled check_2a5cc839d0b2_39 e :=
  met_iff check_2a5cc839d0b2_39 e
example : tests check_2a5cc839d0b2_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
