import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十三条（节选）　建设项目的附属绿化工程应当按照审定的绿地指标进行建设，
遵照依据核对
-/
def check_ef31bf28e3d3_13 : Rule := ⟨"建设项目的附属绿化工程", .source, "按照", "审定的绿地指标", "进行建设"⟩
theorem rule_ef31bf28e3d3_13 (e : Evidence) :
    review check_ef31bf28e3d3_13 e = .met ↔ fulfilled check_ef31bf28e3d3_13 e :=
  met_iff check_ef31bf28e3d3_13 e
example : tests check_ef31bf28e3d3_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十八条（节选）　从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，应当按照国家有关规定，取得生活垃圾经营服务许可证。
遵照依据核对
-/
def check_82ed56df4de1_38 : Rule := ⟨"从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，", .source, "按照", "国家有关规定", "取得生活垃圾经营服务许可证"⟩
theorem rule_82ed56df4de1_38 (e : Evidence) :
    review check_82ed56df4de1_38 e = .met ↔ fulfilled check_82ed56df4de1_38 e :=
  met_iff check_82ed56df4de1_38 e
example : tests check_82ed56df4de1_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据抗旱蓄水、森林防火、生态修复、防灾减灾等需要，领导、协调气象主管机构等部门适时开展人工影响天气作业，
遵照依据核对
-/
def check_a4f1dc7cdb2e_21 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "抗旱蓄水、森林防火、生态修复、防灾减灾等需要", "领导、协调气象主管机构等部门适时开展人工影响天气作业"⟩
theorem rule_a4f1dc7cdb2e_21 (e : Evidence) :
    review check_a4f1dc7cdb2e_21 e = .met ↔ fulfilled check_a4f1dc7cdb2e_21 e :=
  met_iff check_a4f1dc7cdb2e_21 e
example : tests check_a4f1dc7cdb2e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十一条（节选）　泰顺廊桥建设控制地带和环境协调区内建设工程的选址、布局，建（构）筑物的高度、体量、造型、风格和色调等，应当与泰顺廊桥相协调，
协调关系核对
-/
def check_b8aa228f2dde_11 : Rule := ⟨"泰顺廊桥建设控制地带和环境协调区内建设工程的选址、布局，建（构）筑物的高度、体量、造型、风格和色调等，", .relation, "与", "泰顺廊桥", "相协调"⟩
theorem rule_b8aa228f2dde_11 (e : Evidence) :
    review check_b8aa228f2dde_11 e = .met ↔ fulfilled check_b8aa228f2dde_11 e :=
  met_iff check_b8aa228f2dde_11 e
example : tests check_b8aa228f2dde_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十五条（节选）　新建、改建、扩建轨道交通线路经过噪声敏感建筑物集中区域，轨道交通建设单位应当按照有关环保标准，减少对周边环境的影响。
遵照依据核对
-/
def check_c206b574bfef_15 : Rule := ⟨"新建、改建、扩建轨道交通线路经过噪声敏感建筑物集中区域，轨道交通建设单位", .source, "按照", "有关环保标准", "减少对周边环境的影响"⟩
theorem rule_c206b574bfef_15 (e : Evidence) :
    review check_c206b574bfef_15 e = .met ↔ fulfilled check_c206b574bfef_15 e :=
  met_iff check_c206b574bfef_15 e
example : tests check_c206b574bfef_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
