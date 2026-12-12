import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十八条（节选）　行业协会商会应当依照法律、法规和章程，加强行业自律，
遵照依据核对
-/
def check_8c5dca763ec2_18 : Rule := ⟨"行业协会商会", .source, "依照", "法律、法规和章程", "加强行业自律"⟩
theorem rule_8c5dca763ec2_18 (e : Evidence) :
    review check_8c5dca763ec2_18 e = .met ↔ fulfilled check_8c5dca763ec2_18 e :=
  met_iff check_8c5dca763ec2_18 e
example : tests check_8c5dca763ec2_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三条（节选）　养老服务应当与本地区经济社会发展水平相适应，
适应关系核对
-/
def check_ea2533851d58_3 : Rule := ⟨"养老服务", .relation, "与", "本地区经济社会发展水平", "相适应"⟩
theorem rule_ea2533851d58_3 (e : Evidence) :
    review check_ea2533851d58_3 e = .met ↔ fulfilled check_ea2533851d58_3 e :=
  met_iff check_ea2533851d58_3 e
example : tests check_ea2533851d58_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十二条（节选）　编制地方立法规划和年度立法计划，应当与省人大常委会立法规划、年度立法计划相协调，
协调关系核对
-/
def check_36473c9b213a_12 : Rule := ⟨"编制地方立法规划和年度立法计划，", .relation, "与", "省人大常委会立法规划、年度立法计划", "相协调"⟩
theorem rule_36473c9b213a_12 (e : Evidence) :
    review check_36473c9b213a_12 e = .met ↔ fulfilled check_36473c9b213a_12 e :=
  met_iff check_36473c9b213a_12 e
example : tests check_36473c9b213a_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十二条（节选）　修缮、保养不可移动文物，应当按照法律、法规履行审批程序，
遵照依据核对
-/
def check_493a620375db_22 : Rule := ⟨"修缮、保养不可移动文物，", .source, "按照", "法律、法规", "履行审批程序"⟩
theorem rule_493a620375db_22 (e : Evidence) :
    review check_493a620375db_22 e = .met ↔ fulfilled check_493a620375db_22 e :=
  met_iff check_493a620375db_22 e
example : tests check_493a620375db_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十六条（节选）　县（市、区）人民政府应当按照规模适度、服务半径适宜、方便农民和农业生产的原则，规划布局综合为农服务中心站点建设，
遵照依据核对
-/
def check_26e356267ebd_36 : Rule := ⟨"县（市、区）人民政府", .source, "按照", "规模适度、服务半径适宜、方便农民和农业生产的原则", "规划布局综合为农服务中心站点建设"⟩
theorem rule_26e356267ebd_36 (e : Evidence) :
    review check_26e356267ebd_36 e = .met ↔ fulfilled check_26e356267ebd_36 e :=
  met_iff check_26e356267ebd_36 e
example : tests check_26e356267ebd_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
