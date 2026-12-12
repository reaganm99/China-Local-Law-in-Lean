import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当根据工程建设领域的项目性质、投资规模等因素，精简投资审批程序，
遵照依据核对
-/
def check_d487ee24f5d7_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", .source, "根据", "工程建设领域的项目性质、投资规模等因素", "精简投资审批程序"⟩
theorem rule_d487ee24f5d7_23 (e : Evidence) :
    review check_d487ee24f5d7_23 e = .met ↔ fulfilled check_d487ee24f5d7_23 e :=
  met_iff check_d487ee24f5d7_23 e
example : tests check_d487ee24f5d7_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十三条（节选）　市人民政府编制政府年度立法计划，应当与市人民代表大会常务委员会年度立法计划相衔接，
衔接关系核对
-/
def check_44fe35306cd6_13 : Rule := ⟨"市人民政府编制政府年度立法计划，", .relation, "与", "市人民代表大会常务委员会年度立法计划", "相衔接"⟩
theorem rule_44fe35306cd6_13 (e : Evidence) :
    review check_44fe35306cd6_13 e = .met ↔ fulfilled check_44fe35306cd6_13 e :=
  met_iff check_44fe35306cd6_13 e
example : tests check_44fe35306cd6_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十四条（节选）　建筑垃圾临时堆放点，应当采取必要的防尘、防渗、防溢等措施，减少对周边环境的影响。
明示途径核对
-/
def check_d62f32ccbf35_14 : Rule := ⟨"建筑垃圾临时堆放点，", .means, "采取", "必要的防尘、防渗、防溢等措施", "减少对周边环境的影响"⟩
theorem rule_d62f32ccbf35_14 (e : Evidence) :
    review check_d62f32ccbf35_14 e = .met ↔ fulfilled check_d62f32ccbf35_14 e :=
  met_iff check_d62f32ccbf35_14 e
example : tests check_d62f32ccbf35_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十五条（节选）　农牧民新建住房应当按照村庄规划进行，
遵照依据核对
-/
def check_b75d8a82e50c_15 : Rule := ⟨"农牧民新建住房", .source, "按照", "村庄规划", "进行"⟩
theorem rule_b75d8a82e50c_15 (e : Evidence) :
    review check_b75d8a82e50c_15 e = .met ↔ fulfilled check_b75d8a82e50c_15 e :=
  met_iff check_b75d8a82e50c_15 e
example : tests check_b75d8a82e50c_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门和单位应当采取有效措施保护自然植被、涵养水源，
明示途径核对
-/
def check_d3f1b09438f5_15 : Rule := ⟨"市、县（区）人民政府及其有关部门和单位", .means, "采取", "有效措施", "保护自然植被、涵养水源"⟩
theorem rule_d3f1b09438f5_15 (e : Evidence) :
    review check_d3f1b09438f5_15 e = .met ↔ fulfilled check_d3f1b09438f5_15 e :=
  met_iff check_d3f1b09438f5_15 e
example : tests check_d3f1b09438f5_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十六条（节选）　凿井取水应当采取适当的分层止水措施，防止污染水资源。
明示途径核对
-/
def check_d3f1b09438f5_16 : Rule := ⟨"凿井取水", .means, "采取", "适当的分层止水措施", "防止污染水资源"⟩
theorem rule_d3f1b09438f5_16 (e : Evidence) :
    review check_d3f1b09438f5_16 e = .met ↔ fulfilled check_d3f1b09438f5_16 e :=
  met_iff check_d3f1b09438f5_16 e
example : tests check_d3f1b09438f5_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第八条（节选）　市、县（区）自然资源主管部门编制国土空间详细规划，应当与海绵城市专项规划相衔接，
衔接关系核对
-/
def check_f4b7430b8971_8 : Rule := ⟨"市、县（区）自然资源主管部门编制国土空间详细规划，", .relation, "与", "海绵城市专项规划", "相衔接"⟩
theorem rule_f4b7430b8971_8 (e : Evidence) :
    review check_f4b7430b8971_8 e = .met ↔ fulfilled check_f4b7430b8971_8 e :=
  met_iff check_f4b7430b8971_8 e
example : tests check_f4b7430b8971_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当通过多种形式组织开展爱国卫生宣传教育，
明示途径核对
-/
def check_89b5bd1e1f8d_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .means, "通过", "多种形式", "组织开展爱国卫生宣传教育"⟩
theorem rule_89b5bd1e1f8d_7 (e : Evidence) :
    review check_89b5bd1e1f8d_7 e = .met ↔ fulfilled check_89b5bd1e1f8d_7 e :=
  met_iff check_89b5bd1e1f8d_7 e
example : tests check_89b5bd1e1f8d_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十条（节选）　住宅物业的建设单位，应当通过招投标的方式公开选聘物业服务人；
明示途径核对
-/
def check_6ce3c5d2fad8_40 : Rule := ⟨"住宅物业的建设单位，", .means, "通过", "招投标的方式", "公开选聘物业服务人"⟩
theorem rule_6ce3c5d2fad8_40 (e : Evidence) :
    review check_6ce3c5d2fad8_40 e = .met ↔ fulfilled check_6ce3c5d2fad8_40 e :=
  met_iff check_6ce3c5d2fad8_40 e
example : tests check_6ce3c5d2fad8_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第六条（节选）　市、县（区）人民政府应当按照事权和支出责任相适应的要求，将网格化服务管理经费纳入同级财政预算。
遵照依据核对
-/
def check_03d3aea62d63_6 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "事权和支出责任相适应的要求", "将网格化服务管理经费纳入同级财政预算"⟩
theorem rule_03d3aea62d63_6 (e : Evidence) :
    review check_03d3aea62d63_6 e = .met ↔ fulfilled check_03d3aea62d63_6 e :=
  met_iff check_03d3aea62d63_6 e
example : tests check_03d3aea62d63_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十七条（节选）　老城区内的店铺招牌、门面装修、照明灯具等应当与老城区风貌、氛围相协调。
协调关系核对
-/
def check_f03be32c6508_27 : Rule := ⟨"老城区内的店铺招牌、门面装修、照明灯具等", .relation, "与", "老城区风貌、氛围", "相协调"⟩
theorem rule_f03be32c6508_27 (e : Evidence) :
    review check_f03be32c6508_27 e = .met ↔ fulfilled check_f03be32c6508_27 e :=
  met_iff check_f03be32c6508_27 e
example : tests check_f03be32c6508_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
