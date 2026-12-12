import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十七条（节选）　垦区、国有重点林区等单位的国有土地位于城乡规划区内的，毗邻区的规划建设应当与城乡规划相衔接。
衔接关系核对
-/
def check_50564963874a_27 : Rule := ⟨"垦区、国有重点林区等单位的国有土地位于城乡规划区内的，毗邻区的规划建设", .relation, "与", "城乡规划", "相衔接"⟩
theorem rule_50564963874a_27 (e : Evidence) :
    review check_50564963874a_27 e = .met ↔ fulfilled check_50564963874a_27 e :=
  met_iff check_50564963874a_27 e
example : tests check_50564963874a_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第二十条（节选）　热电联产供热单位应当按照合同约定履行相关义务。
遵照依据核对
-/
def check_8f69590cdc44_20 : Rule := ⟨"热电联产供热单位", .source, "按照", "合同约定", "履行相关义务"⟩
theorem rule_8f69590cdc44_20 (e : Evidence) :
    review check_8f69590cdc44_20 e = .met ↔ fulfilled check_8f69590cdc44_20 e :=
  met_iff check_8f69590cdc44_20 e
example : tests check_8f69590cdc44_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十一条（节选）　依附于城市道路以及住宅小区、开发区内道路的各种管线、杆线等设施的建设计划，应当与城市道路发展规划和年度建设计划相协调，
协调关系核对
-/
def check_a8236ae3b22d_11 : Rule := ⟨"依附于城市道路以及住宅小区、开发区内道路的各种管线、杆线等设施的建设计划，", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_a8236ae3b22d_11 (e : Evidence) :
    review check_a8236ae3b22d_11 e = .met ↔ fulfilled check_a8236ae3b22d_11 e :=
  met_iff check_a8236ae3b22d_11 e
example : tests check_a8236ae3b22d_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第七条（节选）　城镇内涝防治专项规划的编制，应当根据城镇人口与规模、降雨规律、暴雨内涝风险等因素，合理确定内涝防治目标和要求，
遵照依据核对
-/
def check_e7ff7a4e0033_7 : Rule := ⟨"城镇内涝防治专项规划的编制，", .source, "根据", "城镇人口与规模、降雨规律、暴雨内涝风险等因素", "合理确定内涝防治目标和要求"⟩
theorem rule_e7ff7a4e0033_7 (e : Evidence) :
    review check_e7ff7a4e0033_7 e = .met ↔ fulfilled check_e7ff7a4e0033_7 e :=
  met_iff check_e7ff7a4e0033_7 e
example : tests check_e7ff7a4e0033_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十七条（节选）　实行餐厨垃圾特许经营的，相关企业和公共机构还应当按照有关规定，将餐厨垃圾单独投放于专用收集容器内，
遵照依据核对
-/
def check_6677b34f8a8a_27 : Rule := ⟨"实行餐厨垃圾特许经营的，相关企业和公共机构还", .source, "按照", "有关规定", "将餐厨垃圾单独投放于专用收集容器内"⟩
theorem rule_6677b34f8a8a_27 (e : Evidence) :
    review check_6677b34f8a8a_27 e = .met ↔ fulfilled check_6677b34f8a8a_27 e :=
  met_iff check_6677b34f8a8a_27 e
example : tests check_6677b34f8a8a_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
