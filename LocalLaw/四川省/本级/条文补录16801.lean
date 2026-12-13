import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二条（节选）　本实施办法适用于四川省行政区域内符合《教师法》及有关法律法规规定范围的教师。
独立分句的直接适用与事项核对
-/
def check_76e25cb8a3bc_2 : Rule :=
  ⟨none, "四川省行政区域内符合《教师法》及有关法律法规规定范围的教师", .direct, "本实施办法", false⟩
theorem rule_76e25cb8a3bc_2 (e : Evidence) :
    review check_76e25cb8a3bc_2 e = expected check_76e25cb8a3bc_2 ↔ applies check_76e25cb8a3bc_2 e :=
  conclusion_iff check_76e25cb8a3bc_2 e
example : tests check_76e25cb8a3bc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二条（节选）　在四川省行政区域内从事能源开发、利用、监督管理以及有关节约能源（以下简称节能）活动，适用本实施办法。
独立分句的直接适用与事项核对
-/
def check_085d916a94dc_2 : Rule :=
  ⟨none, "在四川省行政区域内从事能源开发、利用、监督管理以及有关节约能源（以下简称节能）活动", .direct, "本实施办法", false⟩
theorem rule_085d916a94dc_2 (e : Evidence) :
    review check_085d916a94dc_2 e = expected check_085d916a94dc_2 ↔ applies check_085d916a94dc_2 e :=
  conclusion_iff check_085d916a94dc_2 e
example : tests check_085d916a94dc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二条（节选）　在四川省行政区域内从事野生动物保护及相关活动，适用本实施办法。
独立分句的直接适用与事项核对
-/
def check_03e2e02345c9_2 : Rule :=
  ⟨none, "在四川省行政区域内从事野生动物保护及相关活动", .direct, "本实施办法", false⟩
theorem rule_03e2e02345c9_2 (e : Evidence) :
    review check_03e2e02345c9_2 e = expected check_03e2e02345c9_2 ↔ applies check_03e2e02345c9_2 e :=
  conclusion_iff check_03e2e02345c9_2 e
example : tests check_03e2e02345c9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止、解释和批准地方性法规，对地方政府规章的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1760ab9b4aa8_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止、解释和批准地方性法规，对地方政府规章的备案审查", .direct, "本条例", false⟩
theorem rule_1760ab9b4aa8_2 (e : Evidence) :
    review check_1760ab9b4aa8_2 e = expected check_1760ab9b4aa8_2 ↔ applies check_1760ab9b4aa8_2 e :=
  conclusion_iff check_1760ab9b4aa8_2 e
example : tests check_1760ab9b4aa8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第三条（节选）　本条例适用于在四川省行政区域内发生的见义勇为行为。
独立分句的直接适用与事项核对
-/
def check_4596a561c399_3 : Rule :=
  ⟨none, "在四川省行政区域内发生的见义勇为行为", .direct, "本条例", false⟩
theorem rule_4596a561c399_3 (e : Evidence) :
    review check_4596a561c399_3 e = expected check_4596a561c399_3 ↔ applies check_4596a561c399_3 e :=
  conclusion_iff check_4596a561c399_3 e
example : tests check_4596a561c399_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二条（节选）　四川省行政区域内公共消防设施的规划、建设、维护、使用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_bb0f49ef4a59_2 : Rule :=
  ⟨none, "四川省行政区域内公共消防设施的规划、建设、维护、使用和管理", .direct, "本条例", false⟩
theorem rule_bb0f49ef4a59_2 (e : Evidence) :
    review check_bb0f49ef4a59_2 e = expected check_bb0f49ef4a59_2 ↔ applies check_bb0f49ef4a59_2 e :=
  conclusion_iff check_bb0f49ef4a59_2 e
example : tests check_bb0f49ef4a59_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二条（节选）　四川省行政区域内从事农作物品种选育、种子生产经营和监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8eec834cef52_2 : Rule :=
  ⟨none, "四川省行政区域内从事农作物品种选育、种子生产经营和监督管理等活动", .direct, "本条例", false⟩
theorem rule_8eec834cef52_2 (e : Evidence) :
    review check_8eec834cef52_2 e = expected check_8eec834cef52_2 ↔ applies check_8eec834cef52_2 e :=
  conclusion_iff check_8eec834cef52_2 e
example : tests check_8eec834cef52_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二条（节选）　本条例适用于四川省行政区域内的农药登记、生产、经营、使用及监督管理。
独立分句的直接适用与事项核对
-/
def check_feb8921bf9fd_2 : Rule :=
  ⟨none, "四川省行政区域内的农药登记、生产、经营、使用及监督管理", .direct, "本条例", false⟩
theorem rule_feb8921bf9fd_2 (e : Evidence) :
    review check_feb8921bf9fd_2 e = expected check_feb8921bf9fd_2 ↔ applies check_feb8921bf9fd_2 e :=
  conclusion_iff check_feb8921bf9fd_2 e
example : tests check_feb8921bf9fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二条（节选）　四川省行政区域内医疗机构的规划、审批、执业、秩序维护及监督管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_c250768a7f1e_2 : Rule :=
  ⟨none, "四川省行政区域内医疗机构的规划、审批、执业、秩序维护及监督管理", .direct, "本条例", false⟩
theorem rule_c250768a7f1e_2 (e : Evidence) :
    review check_c250768a7f1e_2 e = expected check_c250768a7f1e_2 ↔ applies check_c250768a7f1e_2 e :=
  conclusion_iff check_c250768a7f1e_2 e
example : tests check_c250768a7f1e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二条（节选）　华侨、华侨社会团体、华侨投资企业（以下称捐赠人）自愿无偿地向四川依法成立的公益性社会团体和公益性非营利的事业单位（以下称受赠人）捐赠财产，用于公益事业，适用本条例。
独立分句的直接适用与事项核对
-/
def check_98f9dab39c31_2 : Rule :=
  ⟨none, "华侨、华侨社会团体、华侨投资企业（以下称捐赠人）自愿无偿地向四川依法成立的公益性社会团体和公益性非营利的事业单位（以下称受赠人）捐赠财产，用于公益事业", .direct, "本条例", false⟩
theorem rule_98f9dab39c31_2 (e : Evidence) :
    review check_98f9dab39c31_2 e = expected check_98f9dab39c31_2 ↔ applies check_98f9dab39c31_2 e :=
  conclusion_iff check_98f9dab39c31_2 e
example : tests check_98f9dab39c31_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二条（节选）　本条例适用于四川省行政区域内，分布在原始林外，经依法认定和公布的古树名木的保护和管理活动。
独立分句的直接适用与事项核对
-/
def check_b4d576b45b1a_2 : Rule :=
  ⟨none, "四川省行政区域内，分布在原始林外，经依法认定和公布的古树名木的保护和管理活动", .direct, "本条例", false⟩
theorem rule_b4d576b45b1a_2 (e : Evidence) :
    review check_b4d576b45b1a_2 e = expected check_b4d576b45b1a_2 ↔ applies check_b4d576b45b1a_2 e :=
  conclusion_iff check_b4d576b45b1a_2 e
example : tests check_b4d576b45b1a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二条（节选）　本条例适用于四川省行政区域内固体废物污染的防治及其监督管理。
独立分句的直接适用与事项核对
-/
def check_4c3f3d7c25e8_2 : Rule :=
  ⟨none, "四川省行政区域内固体废物污染的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_4c3f3d7c25e8_2 (e : Evidence) :
    review check_4c3f3d7c25e8_2 e = expected check_4c3f3d7c25e8_2 ↔ applies check_4c3f3d7c25e8_2 e :=
  conclusion_iff check_4c3f3d7c25e8_2 e
example : tests check_4c3f3d7c25e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二条（节选）　在四川省行政区域内，因公共利益需要征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）给予补偿，适用本条例。
独立分句的直接适用与事项核对
-/
def check_22082081f069_2 : Rule :=
  ⟨none, "在四川省行政区域内，因公共利益需要征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）给予补偿", .direct, "本条例", false⟩
theorem rule_22082081f069_2 (e : Evidence) :
    review check_22082081f069_2 e = expected check_22082081f069_2 ↔ applies check_22082081f069_2 e :=
  conclusion_iff check_22082081f069_2 e
example : tests check_22082081f069_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二条（节选）　四川省行政区域内的建设工程勘察、设计活动及其监督管理，适用本条例；
独立分句的直接适用与事项核对
-/
def check_0173abf23bc5_2 : Rule :=
  ⟨none, "四川省行政区域内的建设工程勘察、设计活动及其监督管理", .direct, "本条例", false⟩
theorem rule_0173abf23bc5_2 (e : Evidence) :
    review check_0173abf23bc5_2 e = expected check_0173abf23bc5_2 ↔ applies check_0173abf23bc5_2 e :=
  conclusion_iff check_0173abf23bc5_2 e
example : tests check_0173abf23bc5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二条（节选）　四川省行政区域内平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_426e0aff018a_2 : Rule :=
  ⟨none, "四川省行政区域内平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_426e0aff018a_2 (e : Evidence) :
    review check_426e0aff018a_2 e = expected check_426e0aff018a_2 ↔ applies check_426e0aff018a_2 e :=
  conclusion_iff check_426e0aff018a_2 e
example : tests check_426e0aff018a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第二条（节选）　四川省行政区域内推进成渝地区区域科技创新中心（以下简称科技创新中心）建设的有关工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9d06f69eb09e_2 : Rule :=
  ⟨none, "四川省行政区域内推进成渝地区区域科技创新中心（以下简称科技创新中心）建设的有关工作", .direct, "本条例", false⟩
theorem rule_9d06f69eb09e_2 (e : Evidence) :
    review check_9d06f69eb09e_2 e = expected check_9d06f69eb09e_2 ↔ applies check_9d06f69eb09e_2 e :=
  conclusion_iff check_9d06f69eb09e_2 e
example : tests check_9d06f69eb09e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二条（节选）　本条例适用于四川省行政区域内的森林火灾预防和扑救。
独立分句的直接适用与事项核对
-/
def check_b96fa3783d71_2 : Rule :=
  ⟨none, "四川省行政区域内的森林火灾预防和扑救", .direct, "本条例", false⟩
theorem rule_b96fa3783d71_2 (e : Evidence) :
    review check_b96fa3783d71_2 e = expected check_b96fa3783d71_2 ↔ applies check_b96fa3783d71_2 e :=
  conclusion_iff check_b96fa3783d71_2 e
example : tests check_b96fa3783d71_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二条（节选）　本条例适用于四川省行政区域内各民用机场净空及电磁环境保护。
独立分句的直接适用与事项核对
-/
def check_1547c0c6a78f_2 : Rule :=
  ⟨none, "四川省行政区域内各民用机场净空及电磁环境保护", .direct, "本条例", false⟩
theorem rule_1547c0c6a78f_2 (e : Evidence) :
    review check_1547c0c6a78f_2 e = expected check_1547c0c6a78f_2 ↔ applies check_1547c0c6a78f_2 e :=
  conclusion_iff check_1547c0c6a78f_2 e
example : tests check_1547c0c6a78f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二条（节选）　四川省行政区域内涉及国家安全事项的建设项目的国家安全审查以及监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_728a3ac85c09_2 : Rule :=
  ⟨none, "四川省行政区域内涉及国家安全事项的建设项目的国家安全审查以及监督管理活动", .direct, "本条例", false⟩
theorem rule_728a3ac85c09_2 (e : Evidence) :
    review check_728a3ac85c09_2 e = expected check_728a3ac85c09_2 ↔ applies check_728a3ac85c09_2 e :=
  conclusion_iff check_728a3ac85c09_2 e
example : tests check_728a3ac85c09_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二条（节选）　本条例适用于四川省行政区域内燃气的规划建设、经营服务、用气管理、设施保护、事故预防与处置以及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_ce5c5d4d2554_2 : Rule :=
  ⟨none, "四川省行政区域内燃气的规划建设、经营服务、用气管理、设施保护、事故预防与处置以及相关管理活动", .direct, "本条例", false⟩
theorem rule_ce5c5d4d2554_2 (e : Evidence) :
    review check_ce5c5d4d2554_2 e = expected check_ce5c5d4d2554_2 ↔ applies check_ce5c5d4d2554_2 e :=
  conclusion_iff check_ce5c5d4d2554_2 e
example : tests check_ce5c5d4d2554_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二条（节选）　在四川省行政区域内开展公民心理健康促进和精神障碍预防、诊断、治疗、康复等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_04f118b6afa8_2 : Rule :=
  ⟨none, "在四川省行政区域内开展公民心理健康促进和精神障碍预防、诊断、治疗、康复等活动", .direct, "本条例", false⟩
theorem rule_04f118b6afa8_2 (e : Evidence) :
    review check_04f118b6afa8_2 e = expected check_04f118b6afa8_2 ↔ applies check_04f118b6afa8_2 e :=
  conclusion_iff check_04f118b6afa8_2 e
example : tests check_04f118b6afa8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二条（节选）　本条例适用于四川省行政区域内的电离辐射和电磁辐射污染防治及监督管理活动。
独立分句的直接适用与事项核对
-/
def check_a693e8884dc3_2 : Rule :=
  ⟨none, "四川省行政区域内的电离辐射和电磁辐射污染防治及监督管理活动", .direct, "本条例", false⟩
theorem rule_a693e8884dc3_2 (e : Evidence) :
    review check_a693e8884dc3_2 e = expected check_a693e8884dc3_2 ↔ applies check_a693e8884dc3_2 e :=
  conclusion_iff check_a693e8884dc3_2 e
example : tests check_a693e8884dc3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三条（节选）　在都江堰灌区（以下简称灌区）范围内从事涉及水利工程的建设、管理与保护、调度与供水、用水与节水等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_5cd03b01ac95_3 : Rule :=
  ⟨none, "在都江堰灌区（以下简称灌区）范围内从事涉及水利工程的建设、管理与保护、调度与供水、用水与节水等活动", .direct, "本条例", false⟩
theorem rule_5cd03b01ac95_3 (e : Evidence) :
    review check_5cd03b01ac95_3 e = expected check_5cd03b01ac95_3 ↔ applies check_5cd03b01ac95_3 e :=
  conclusion_iff check_5cd03b01ac95_3 e
example : tests check_5cd03b01ac95_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二条（节选）　在四川省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急准备与救援、地震灾后过渡性安置和恢复重建等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e6dde9287e30_2 : Rule :=
  ⟨none, "在四川省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急准备与救援、地震灾后过渡性安置和恢复重建等活动", .direct, "本条例", false⟩
theorem rule_e6dde9287e30_2 (e : Evidence) :
    review check_e6dde9287e30_2 e = expected check_e6dde9287e30_2 ↔ applies check_e6dde9287e30_2 e :=
  conclusion_iff check_e6dde9287e30_2 e
example : tests check_e6dde9287e30_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第二条（节选）　四川省行政区域内食品生产和加工（以下称食品生产），食品销售和餐饮服务（以下称食品经营），食品添加剂、食品相关产品的生产经营，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，以及对食品、食品添加剂、食品相关产品的安全管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d040942681ff_2 : Rule :=
  ⟨none, "四川省行政区域内食品生产和加工（以下称食品生产），食品销售和餐饮服务（以下称食品经营），食品添加剂、食品相关产品的生产经营，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，以及对食品、食品添加剂、食品相关产品的安全管理", .direct, "本条例", false⟩
theorem rule_d040942681ff_2 (e : Evidence) :
    review check_d040942681ff_2 e = expected check_d040942681ff_2 ↔ applies check_d040942681ff_2 e :=
  conclusion_iff check_d040942681ff_2 e
example : tests check_d040942681ff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
