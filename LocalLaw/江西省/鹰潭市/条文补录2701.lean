import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第十一条（节选）　江西阳际峰保护区规划应当与贵溪市国民经济和社会发展规划、国土空间总体规划等相衔接，
衔接关系核对
-/
def check_af16bb8c4a13_11 : Rule := ⟨"江西阳际峰保护区规划", .relation, "与", "贵溪市国民经济和社会发展规划、国土空间总体规划等", "相衔接"⟩
theorem rule_af16bb8c4a13_11 (e : Evidence) :
    review check_af16bb8c4a13_11 e = .met ↔ fulfilled check_af16bb8c4a13_11 e :=
  met_iff check_af16bb8c4a13_11 e
example : tests check_af16bb8c4a13_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第三十条（节选）　对巡查中发现的问题，应当按照国家和省有关规定处理。
遵照依据核对
-/
def check_b61346a612a5_30 : Rule := ⟨"对巡查中发现的问题，", .source, "按照", "国家和省有关规定", "处理"⟩
theorem rule_b61346a612a5_30 (e : Evidence) :
    review check_b61346a612a5_30 e = .met ↔ fulfilled check_b61346a612a5_30 e :=
  met_iff check_b61346a612a5_30 e
example : tests check_b61346a612a5_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第十七条（节选）　市、区（市）人民政府应当根据重点治理清单，制定重点治理年度工作方案，
遵照依据核对
-/
def check_5847a1d72e0f_17 : Rule := ⟨"市、区（市）人民政府", .source, "根据", "重点治理清单", "制定重点治理年度工作方案"⟩
theorem rule_5847a1d72e0f_17 (e : Evidence) :
    review check_5847a1d72e0f_17 e = .met ↔ fulfilled check_5847a1d72e0f_17 e :=
  met_iff check_5847a1d72e0f_17 e
example : tests check_5847a1d72e0f_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十条（节选）　编制智慧城市发展规划，应当与国土空间规划相衔接，
衔接关系核对
-/
def check_bc6261e59dc5_10 : Rule := ⟨"编制智慧城市发展规划，", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_bc6261e59dc5_10 (e : Evidence) :
    review check_bc6261e59dc5_10 e = .met ↔ fulfilled check_bc6261e59dc5_10 e :=
  met_iff check_bc6261e59dc5_10 e
example : tests check_bc6261e59dc5_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十七条（节选）　智慧城市发展规划确定设置公众移动通信基站的建（构）筑物，建设单位应当按照公众移动通信基站建设设计标准，预留基站和室内无线分布系统所需的机房、电源、管道和天面空间。
遵照依据核对
-/
def check_bc6261e59dc5_17 : Rule := ⟨"智慧城市发展规划确定设置公众移动通信基站的建（构）筑物，建设单位", .source, "按照", "公众移动通信基站建设设计标准", "预留基站和室内无线分布系统所需的机房、电源、管道和天面空间"⟩
theorem rule_bc6261e59dc5_17 (e : Evidence) :
    review check_bc6261e59dc5_17 e = .met ↔ fulfilled check_bc6261e59dc5_17 e :=
  met_iff check_bc6261e59dc5_17 e
example : tests check_bc6261e59dc5_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十条（节选）　建设单位应当按照海绵城市规划和设计要求以及相关技术标准组织建设。
遵照依据核对
-/
def check_d0f5bd8db979_10 : Rule := ⟨"建设单位", .source, "按照", "海绵城市规划和设计要求以及相关技术标准", "组织建设"⟩
theorem rule_d0f5bd8db979_10 (e : Evidence) :
    review check_d0f5bd8db979_10 e = .met ↔ fulfilled check_d0f5bd8db979_10 e :=
  met_iff check_d0f5bd8db979_10 e
example : tests check_d0f5bd8db979_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
