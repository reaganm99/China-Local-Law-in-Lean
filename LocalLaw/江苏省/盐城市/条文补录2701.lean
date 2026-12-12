import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二十五条（节选）　养犬人应当采取有效措施防止犬只自行出户。
明示途径核对
-/
def check_4fa7f10b09c5_25 : Rule := ⟨"养犬人", .means, "采取", "有效措施", "防止犬只自行出户"⟩
theorem rule_4fa7f10b09c5_25 (e : Evidence) :
    review check_4fa7f10b09c5_25 e = .met ↔ fulfilled check_4fa7f10b09c5_25 e :=
  met_iff check_4fa7f10b09c5_25 e
example : tests check_4fa7f10b09c5_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第七条（节选）　城乡规划应当依据国民经济和社会发展规划编制，
遵照依据核对
-/
def check_28c886dec12c_7 : Rule := ⟨"城乡规划", .source, "依据", "国民经济和社会发展规划", "编制"⟩
theorem rule_28c886dec12c_7 (e : Evidence) :
    review check_28c886dec12c_7 e = .met ↔ fulfilled check_28c886dec12c_7 e :=
  met_iff check_28c886dec12c_7 e
example : tests check_28c886dec12c_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十二条（节选）　市、县（市、区）自然资源和规划部门、镇人民政府组织编制国土空间详细规划时，应当与排水规划相衔接，
衔接关系核对
-/
def check_3f62efd9da1e_12 : Rule := ⟨"市、县（市、区）自然资源和规划部门、镇人民政府组织编制国土空间详细规划时，", .relation, "与", "排水规划", "相衔接"⟩
theorem rule_3f62efd9da1e_12 (e : Evidence) :
    review check_3f62efd9da1e_12 e = .met ↔ fulfilled check_3f62efd9da1e_12 e :=
  met_iff check_3f62efd9da1e_12 e
example : tests check_3f62efd9da1e_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十条（节选）　广播、电视、互联网、报刊等公共媒体应当通过开设专题专栏、运用新媒体等形式，推广普及淮剧艺术。
明示途径核对
-/
def check_d3e36e1a80fc_30 : Rule := ⟨"广播、电视、互联网、报刊等公共媒体", .means, "通过", "开设专题专栏、运用新媒体等形式", "推广普及淮剧艺术"⟩
theorem rule_d3e36e1a80fc_30 (e : Evidence) :
    review check_d3e36e1a80fc_30 e = .met ↔ fulfilled check_d3e36e1a80fc_30 e :=
  met_iff check_d3e36e1a80fc_30 e
example : tests check_d3e36e1a80fc_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第九条（节选）　电梯选型配置应当与建筑结构、使用需求相适应，
适应关系核对
-/
def check_47ce0af61449_9 : Rule := ⟨"电梯选型配置", .relation, "与", "建筑结构、使用需求", "相适应"⟩
theorem rule_47ce0af61449_9 (e : Evidence) :
    review check_47ce0af61449_9 e = .met ↔ fulfilled check_47ce0af61449_9 e :=
  met_iff check_47ce0af61449_9 e
example : tests check_47ce0af61449_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十五条（节选）　畜禽养殖污染防治规划应当与畜禽养殖业发展规划相衔接，
衔接关系核对
-/
def check_7429da386683_15 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜禽养殖业发展规划", "相衔接"⟩
theorem rule_7429da386683_15 (e : Evidence) :
    review check_7429da386683_15 e = .met ↔ fulfilled check_7429da386683_15 e :=
  met_iff check_7429da386683_15 e
example : tests check_7429da386683_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十条（节选）　供水单位应当按照供水主管部门划定的保护范围，设置识别标志。
遵照依据核对
-/
def check_10e8fa9cbdc0_30 : Rule := ⟨"供水单位", .source, "按照", "供水主管部门划定的保护范围", "设置识别标志"⟩
theorem rule_10e8fa9cbdc0_30 (e : Evidence) :
    review check_10e8fa9cbdc0_30 e = .met ↔ fulfilled check_10e8fa9cbdc0_30 e :=
  met_iff check_10e8fa9cbdc0_30 e
example : tests check_10e8fa9cbdc0_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
