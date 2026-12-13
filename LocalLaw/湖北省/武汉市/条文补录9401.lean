import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十九条（节选）　公积金管委会根据本条例规定，制定实施细则。
按明文援引核对办理
-/
def check_e181b4e11718_49 : Rule :=
  ⟨"公积金管委会", "根据", "本条例规定", "制定实施细则", .direct⟩
theorem rule_e181b4e11718_49 (e : Evidence) :
    review check_e181b4e11718_49 e = success check_e181b4e11718_49.mode ↔
    e.scope check_e181b4e11718_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e181b4e11718_49.authority = .yes ∧ e.version check_e181b4e11718_49.authority = .yes ∧
    route check_e181b4e11718_49 e = .yes ∧ e.performed check_e181b4e11718_49.act = .yes ∧
    e.conformity check_e181b4e11718_49.authority check_e181b4e11718_49.act = .yes :=
  success_iff check_e181b4e11718_49 e
example : tests check_e181b4e11718_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二条（节选）　有关地方性法规议案的提出和审议，按照《武汉市人民代表大会及其常务委员会制定地方性法规办法》的有关规定执行。
按明文援引核对办理
-/
def check_17f5b6d06518_2 : Rule :=
  ⟨"有关地方性法规议案的提出和审议，", "按照", "《武汉市人民代表大会及其常务委员会制定地方性法规办法》的有关规定", "执行", .direct⟩
theorem rule_17f5b6d06518_2 (e : Evidence) :
    review check_17f5b6d06518_2 e = success check_17f5b6d06518_2.mode ↔
    e.scope check_17f5b6d06518_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17f5b6d06518_2.authority = .yes ∧ e.version check_17f5b6d06518_2.authority = .yes ∧
    route check_17f5b6d06518_2 e = .yes ∧ e.performed check_17f5b6d06518_2.act = .yes ∧
    e.conformity check_17f5b6d06518_2.authority check_17f5b6d06518_2.act = .yes :=
  success_iff check_17f5b6d06518_2 e
example : tests check_17f5b6d06518_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第六条（节选）　武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会按照本条例关于区人民政府及区司法行政部门管理职责的规定，负责其管理区域内人民调解工作的指导和管理。
按明文援引核对办理
-/
def check_48547aa4c076_6 : Rule :=
  ⟨"武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会", "按照", "本条例关于区人民政府及区司法行政部门管理职责的规定", "负责其管理区域内人民调解工作的指导和管理", .direct⟩
theorem rule_48547aa4c076_6 (e : Evidence) :
    review check_48547aa4c076_6 e = success check_48547aa4c076_6.mode ↔
    e.scope check_48547aa4c076_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_48547aa4c076_6.authority = .yes ∧ e.version check_48547aa4c076_6.authority = .yes ∧
    route check_48547aa4c076_6 e = .yes ∧ e.performed check_48547aa4c076_6.act = .yes ∧
    e.conformity check_48547aa4c076_6.authority check_48547aa4c076_6.act = .yes :=
  success_iff check_48547aa4c076_6 e
example : tests check_48547aa4c076_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十条（节选）　本市按照国家规定实施市场准入负面清单管理制度。
按明文援引核对办理
-/
def check_eea03cf3f952_10 : Rule :=
  ⟨"本市", "按照", "国家规定", "实施市场准入负面清单管理制度", .direct⟩
theorem rule_eea03cf3f952_10 (e : Evidence) :
    review check_eea03cf3f952_10 e = success check_eea03cf3f952_10.mode ↔
    e.scope check_eea03cf3f952_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eea03cf3f952_10.authority = .yes ∧ e.version check_eea03cf3f952_10.authority = .yes ∧
    route check_eea03cf3f952_10 e = .yes ∧ e.performed check_eea03cf3f952_10.act = .yes ∧
    e.conformity check_eea03cf3f952_10.authority check_eea03cf3f952_10.act = .yes :=
  success_iff check_eea03cf3f952_10 e
example : tests check_eea03cf3f952_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第四十一条（节选）　承租人按照有关规定享受基本公共服务。
按明文援引核对办理
-/
def check_6d3113ccfabc_41 : Rule :=
  ⟨"承租人", "按照", "有关规定", "享受基本公共服务", .direct⟩
theorem rule_6d3113ccfabc_41 (e : Evidence) :
    review check_6d3113ccfabc_41 e = success check_6d3113ccfabc_41.mode ↔
    e.scope check_6d3113ccfabc_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d3113ccfabc_41.authority = .yes ∧ e.version check_6d3113ccfabc_41.authority = .yes ∧
    route check_6d3113ccfabc_41 e = .yes ∧ e.performed check_6d3113ccfabc_41.act = .yes ∧
    e.conformity check_6d3113ccfabc_41.authority check_6d3113ccfabc_41.act = .yes :=
  success_iff check_6d3113ccfabc_41 e
example : tests check_6d3113ccfabc_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十一条（节选）　未纳入更新片区的城市更新项目，由物业权利人或者其委托的实施主体编制城市更新项目实施方案，报区城市更新主管部门审查，经区人民政府同意并申报纳入城市更新年度计划后，按照本条例第二十条的规定实施。
按明文援引核对办理
-/
def check_88e8154fb0b1_21 : Rule :=
  ⟨"未纳入更新片区的城市更新项目，由物业权利人或者其委托的实施主体编制城市更新项目实施方案，报区城市更新主管部门审查，经区人民政府同意并申报纳入城市更新年度计划后，", "按照", "本条例第二十条的规定", "实施", .direct⟩
theorem rule_88e8154fb0b1_21 (e : Evidence) :
    review check_88e8154fb0b1_21 e = success check_88e8154fb0b1_21.mode ↔
    e.scope check_88e8154fb0b1_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_88e8154fb0b1_21.authority = .yes ∧ e.version check_88e8154fb0b1_21.authority = .yes ∧
    route check_88e8154fb0b1_21 e = .yes ∧ e.performed check_88e8154fb0b1_21.act = .yes ∧
    e.conformity check_88e8154fb0b1_21.authority check_88e8154fb0b1_21.act = .yes :=
  success_iff check_88e8154fb0b1_21 e
example : tests check_88e8154fb0b1_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十条（节选）　在城市公共排水管网上私接排水管道的，擅自堵塞、占压、拆卸、移动城市公共排水设施的，向公共排水管道内倾倒垃圾、渣土、污泥等废弃物的，由水务部门按照国务院《城镇排水与污水处理条例》的规定予以查处。
按明文援引核对办理
-/
def check_3af3303b7a9b_60 : Rule :=
  ⟨"在城市公共排水管网上私接排水管道的，擅自堵塞、占压、拆卸、移动城市公共排水设施的，向公共排水管道内倾倒垃圾、渣土、污泥等废弃物的，由水务部门", "按照", "国务院《城镇排水与污水处理条例》的规定", "予以查处", .direct⟩
theorem rule_3af3303b7a9b_60 (e : Evidence) :
    review check_3af3303b7a9b_60 e = success check_3af3303b7a9b_60.mode ↔
    e.scope check_3af3303b7a9b_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3af3303b7a9b_60.authority = .yes ∧ e.version check_3af3303b7a9b_60.authority = .yes ∧
    route check_3af3303b7a9b_60 e = .yes ∧ e.performed check_3af3303b7a9b_60.act = .yes ∧
    e.conformity check_3af3303b7a9b_60.authority check_3af3303b7a9b_60.act = .yes :=
  success_iff check_3af3303b7a9b_60 e
example : tests check_3af3303b7a9b_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第八条（节选）　对非居民用水户用水按照《中华人民共和国水法》的规定，实行计划管理与定额管理相结合的管理制度。
按明文援引核对办理
-/
def check_6282b8a740fe_8 : Rule :=
  ⟨"对非居民用水户用水", "按照", "《中华人民共和国水法》的规定", "实行计划管理与定额管理相结合的管理制度", .direct⟩
theorem rule_6282b8a740fe_8 (e : Evidence) :
    review check_6282b8a740fe_8 e = success check_6282b8a740fe_8.mode ↔
    e.scope check_6282b8a740fe_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6282b8a740fe_8.authority = .yes ∧ e.version check_6282b8a740fe_8.authority = .yes ∧
    route check_6282b8a740fe_8 e = .yes ∧ e.performed check_6282b8a740fe_8.act = .yes ∧
    e.conformity check_6282b8a740fe_8.authority check_6282b8a740fe_8.act = .yes :=
  success_iff check_6282b8a740fe_8 e
example : tests check_6282b8a740fe_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十三条（节选）　本市宗教教职人员应邀到外地，或者外地宗教教职人员应邀到本市主持宗教活动或者在宗教活动场所任职的，应当经本市有关宗教团体同意后，报市人民政府宗教事务部门和所在地的区人民政府宗教事务部门或者管委会备案，宗教教职人员跨省从事宗教活动或者任职的，按照省有关规定办理。
按明文援引核对办理
-/
def check_95f689ff31a6_23 : Rule :=
  ⟨"本市宗教教职人员应邀到外地，或者外地宗教教职人员应邀到本市主持宗教活动或者在宗教活动场所任职的，应当经本市有关宗教团体同意后，报市人民政府宗教事务部门和所在地的区人民政府宗教事务部门或者管委会备案，宗教教职人员跨省从事宗教活动或者任职的，", "按照", "省有关规定", "办理", .direct⟩
theorem rule_95f689ff31a6_23 (e : Evidence) :
    review check_95f689ff31a6_23 e = success check_95f689ff31a6_23.mode ↔
    e.scope check_95f689ff31a6_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_95f689ff31a6_23.authority = .yes ∧ e.version check_95f689ff31a6_23.authority = .yes ∧
    route check_95f689ff31a6_23 e = .yes ∧ e.performed check_95f689ff31a6_23.act = .yes ∧
    e.conformity check_95f689ff31a6_23.authority check_95f689ff31a6_23.act = .yes :=
  success_iff check_95f689ff31a6_23 e
example : tests check_95f689ff31a6_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二条（节选）　工会隶属关系在本市的各级工会及所属单位，工会经费拨缴关系在本市的机关、企业、事业单位和其他单位，依照本条例规定接受工会审计监督。
按明文援引核对办理
-/
def check_c6bac84f89d1_2 : Rule :=
  ⟨"工会隶属关系在本市的各级工会及所属单位，工会经费拨缴关系在本市的机关、企业、事业单位和其他单位，", "依照", "本条例规定", "接受工会审计监督", .direct⟩
theorem rule_c6bac84f89d1_2 (e : Evidence) :
    review check_c6bac84f89d1_2 e = success check_c6bac84f89d1_2.mode ↔
    e.scope check_c6bac84f89d1_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c6bac84f89d1_2.authority = .yes ∧ e.version check_c6bac84f89d1_2.authority = .yes ∧
    route check_c6bac84f89d1_2 e = .yes ∧ e.performed check_c6bac84f89d1_2.act = .yes ∧
    e.conformity check_c6bac84f89d1_2.authority check_c6bac84f89d1_2.act = .yes :=
  success_iff check_c6bac84f89d1_2 e
example : tests check_c6bac84f89d1_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十条（节选）　工会经审会按照有关规定对下一级工会的主要领导干部或者本级工会所属单位的主要负责人进行经济责任审计。
按明文援引核对办理
-/
def check_c6bac84f89d1_20 : Rule :=
  ⟨"工会经审会", "按照", "有关规定", "对下一级工会的主要领导干部或者本级工会所属单位的主要负责人进行经济责任审计", .direct⟩
theorem rule_c6bac84f89d1_20 (e : Evidence) :
    review check_c6bac84f89d1_20 e = success check_c6bac84f89d1_20.mode ↔
    e.scope check_c6bac84f89d1_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c6bac84f89d1_20.authority = .yes ∧ e.version check_c6bac84f89d1_20.authority = .yes ∧
    route check_c6bac84f89d1_20 e = .yes ∧ e.performed check_c6bac84f89d1_20.act = .yes ∧
    e.conformity check_c6bac84f89d1_20.authority check_c6bac84f89d1_20.act = .yes :=
  success_iff check_c6bac84f89d1_20 e
example : tests check_c6bac84f89d1_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十八条（节选）　农民自建低层住宅参照本章有关规定执行。
按参照援引核对办理
-/
def check_72b048b017f6_28 : Rule :=
  ⟨"农民自建低层住宅", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_72b048b017f6_28 (e : Evidence) :
    review check_72b048b017f6_28 e = success check_72b048b017f6_28.mode ↔
    e.scope check_72b048b017f6_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_72b048b017f6_28.authority = .yes ∧ e.version check_72b048b017f6_28.authority = .yes ∧
    route check_72b048b017f6_28 e = .yes ∧ e.performed check_72b048b017f6_28.act = .yes ∧
    e.conformity check_72b048b017f6_28.authority check_72b048b017f6_28.act = .yes :=
  success_iff check_72b048b017f6_28 e
example : tests check_72b048b017f6_28 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十二条（节选）　报刊、广播、电视、通讯、网站等有关媒体单位应当发挥舆论引导和监督作用，按照规定开展控制吸烟公益宣传活动，发布控制吸烟公益广告。
按明文援引核对办理
-/
def check_a55396d5dbd2_22 : Rule :=
  ⟨"报刊、广播、电视、通讯、网站等有关媒体单位应当发挥舆论引导和监督作用，", "按照", "规定", "开展控制吸烟公益宣传活动，发布控制吸烟公益广告", .direct⟩
theorem rule_a55396d5dbd2_22 (e : Evidence) :
    review check_a55396d5dbd2_22 e = success check_a55396d5dbd2_22.mode ↔
    e.scope check_a55396d5dbd2_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a55396d5dbd2_22.authority = .yes ∧ e.version check_a55396d5dbd2_22.authority = .yes ∧
    route check_a55396d5dbd2_22 e = .yes ∧ e.performed check_a55396d5dbd2_22.act = .yes ∧
    e.conformity check_a55396d5dbd2_22.authority check_a55396d5dbd2_22.act = .yes :=
  success_iff check_a55396d5dbd2_22 e
example : tests check_a55396d5dbd2_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第二十六条（节选）　旅行社在本市设立分社或者服务网点的，应当按照前款规定办理相关手续，并向本市所在地的旅游主管部门备案。
按明文援引核对办理
-/
def check_8ae7d6606ffe_26 : Rule :=
  ⟨"旅行社在本市设立分社或者服务网点的，应当", "按照", "前款规定", "办理相关手续，并向本市所在地的旅游主管部门备案", .direct⟩
theorem rule_8ae7d6606ffe_26 (e : Evidence) :
    review check_8ae7d6606ffe_26 e = success check_8ae7d6606ffe_26.mode ↔
    e.scope check_8ae7d6606ffe_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8ae7d6606ffe_26.authority = .yes ∧ e.version check_8ae7d6606ffe_26.authority = .yes ∧
    route check_8ae7d6606ffe_26 e = .yes ∧ e.performed check_8ae7d6606ffe_26.act = .yes ∧
    e.conformity check_8ae7d6606ffe_26.authority check_8ae7d6606ffe_26.act = .yes :=
  success_iff check_8ae7d6606ffe_26 e
example : tests check_8ae7d6606ffe_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第五条（节选）　武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会按照本条例关于区人民政府及区水行政部门管理职责的规定，负责其管理区域内水土保持工作的管理。
按明文援引核对办理
-/
def check_e86d94a9dbed_5 : Rule :=
  ⟨"武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会", "按照", "本条例关于区人民政府及区水行政部门管理职责的规定", "负责其管理区域内水土保持工作的管理", .direct⟩
theorem rule_e86d94a9dbed_5 (e : Evidence) :
    review check_e86d94a9dbed_5 e = success check_e86d94a9dbed_5.mode ↔
    e.scope check_e86d94a9dbed_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e86d94a9dbed_5.authority = .yes ∧ e.version check_e86d94a9dbed_5.authority = .yes ∧
    route check_e86d94a9dbed_5 e = .yes ∧ e.performed check_e86d94a9dbed_5.act = .yes ∧
    e.conformity check_e86d94a9dbed_5.authority check_e86d94a9dbed_5.act = .yes :=
  success_iff check_e86d94a9dbed_5 e
example : tests check_e86d94a9dbed_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十六条（节选）　直接从江河、湖泊、水库或者地下取用水资源的单位和个人，应当向水行政主管部门申请领取取水许可证，按照有关规定缴纳水资源税，取得取水权。
按明文援引核对办理
-/
def check_41e768e84e07_16 : Rule :=
  ⟨"直接从江河、湖泊、水库或者地下取用水资源的单位和个人，应当向水行政主管部门申请领取取水许可证，", "按照", "有关规定", "缴纳水资源税，取得取水权", .direct⟩
theorem rule_41e768e84e07_16 (e : Evidence) :
    review check_41e768e84e07_16 e = success check_41e768e84e07_16.mode ↔
    e.scope check_41e768e84e07_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_41e768e84e07_16.authority = .yes ∧ e.version check_41e768e84e07_16.authority = .yes ∧
    route check_41e768e84e07_16 e = .yes ∧ e.performed check_41e768e84e07_16.act = .yes ∧
    e.conformity check_41e768e84e07_16.authority check_41e768e84e07_16.act = .yes :=
  success_iff check_41e768e84e07_16 e
example : tests check_41e768e84e07_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四条（节选）　武汉东湖新技术开发区、武汉经济技术开发区、武汉市东湖生态旅游风景区按照本条例关于区人民政府及其有关部门管理职责的规定，负责各自管理范围内的科技创新促进工作。
按明文援引核对办理
-/
def check_7255433f243b_4 : Rule :=
  ⟨"武汉东湖新技术开发区、武汉经济技术开发区、武汉市东湖生态旅游风景区", "按照", "本条例关于区人民政府及其有关部门管理职责的规定", "负责各自管理范围内的科技创新促进工作", .direct⟩
theorem rule_7255433f243b_4 (e : Evidence) :
    review check_7255433f243b_4 e = success check_7255433f243b_4.mode ↔
    e.scope check_7255433f243b_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7255433f243b_4.authority = .yes ∧ e.version check_7255433f243b_4.authority = .yes ∧
    route check_7255433f243b_4 e = .yes ∧ e.performed check_7255433f243b_4.act = .yes ∧
    e.conformity check_7255433f243b_4.authority check_7255433f243b_4.act = .yes :=
  success_iff check_7255433f243b_4 e
example : tests check_7255433f243b_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第五条（节选）　武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会按照本条例关于区人民政府及区卫生行政部门管理职责的规定，负责其管理区域内精神卫生工作的管理。
按明文援引核对办理
-/
def check_61745e5b11f8_5 : Rule :=
  ⟨"武汉经济技术开发区管理委员会、武汉东湖新技术开发区管理委员会和武汉市东湖生态旅游风景区管理委员会", "按照", "本条例关于区人民政府及区卫生行政部门管理职责的规定", "负责其管理区域内精神卫生工作的管理", .direct⟩
theorem rule_61745e5b11f8_5 (e : Evidence) :
    review check_61745e5b11f8_5 e = success check_61745e5b11f8_5.mode ↔
    e.scope check_61745e5b11f8_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61745e5b11f8_5.authority = .yes ∧ e.version check_61745e5b11f8_5.authority = .yes ∧
    route check_61745e5b11f8_5 e = .yes ∧ e.performed check_61745e5b11f8_5.act = .yes ∧
    e.conformity check_61745e5b11f8_5.authority check_61745e5b11f8_5.act = .yes :=
  success_iff check_61745e5b11f8_5 e
example : tests check_61745e5b11f8_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三条（节选）　市民可以自主选择终身学习的方向和内容，有权按照规定享受终身学习公共服务。
按明文援引核对办理
-/
def check_f4d256f462ea_3 : Rule :=
  ⟨"市民可以自主选择终身学习的方向和内容，有权", "按照", "规定", "享受终身学习公共服务", .direct⟩
theorem rule_f4d256f462ea_3 (e : Evidence) :
    review check_f4d256f462ea_3 e = success check_f4d256f462ea_3.mode ↔
    e.scope check_f4d256f462ea_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f4d256f462ea_3.authority = .yes ∧ e.version check_f4d256f462ea_3.authority = .yes ∧
    route check_f4d256f462ea_3 e = .yes ∧ e.performed check_f4d256f462ea_3.act = .yes ∧
    e.conformity check_f4d256f462ea_3.authority check_f4d256f462ea_3.act = .yes :=
  success_iff check_f4d256f462ea_3 e
example : tests check_f4d256f462ea_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十七条（节选）　文化、旅游部门应当结合世界文化遗产、非物质文化遗产及文物保护宣传和公共文化服务体系建设，按照有关规定提供参观、研习传统文化的公益服务。
按明文援引核对办理
-/
def check_f4d256f462ea_17 : Rule :=
  ⟨"文化、旅游部门应当结合世界文化遗产、非物质文化遗产及文物保护宣传和公共文化服务体系建设，", "按照", "有关规定", "提供参观、研习传统文化的公益服务", .direct⟩
theorem rule_f4d256f462ea_17 (e : Evidence) :
    review check_f4d256f462ea_17 e = success check_f4d256f462ea_17.mode ↔
    e.scope check_f4d256f462ea_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f4d256f462ea_17.authority = .yes ∧ e.version check_f4d256f462ea_17.authority = .yes ∧
    route check_f4d256f462ea_17 e = .yes ∧ e.performed check_f4d256f462ea_17.act = .yes ∧
    e.conformity check_f4d256f462ea_17.authority check_f4d256f462ea_17.act = .yes :=
  success_iff check_f4d256f462ea_17 e
example : tests check_f4d256f462ea_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十四条（节选）　本市建立财政专项资金，对在武汉吴家山台商工业园、湖北武汉黄陂台湾农民创业园内的台湾同胞投资企业，按照市人民政府的有关规定给予扶持。
按明文援引核对办理
-/
def check_22888001b60e_14 : Rule :=
  ⟨"本市建立财政专项资金，对在武汉吴家山台商工业园、湖北武汉黄陂台湾农民创业园内的台湾同胞投资企业，", "按照", "市人民政府的有关规定", "给予扶持", .direct⟩
theorem rule_22888001b60e_14 (e : Evidence) :
    review check_22888001b60e_14 e = success check_22888001b60e_14.mode ↔
    e.scope check_22888001b60e_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_22888001b60e_14.authority = .yes ∧ e.version check_22888001b60e_14.authority = .yes ∧
    route check_22888001b60e_14 e = .yes ∧ e.performed check_22888001b60e_14.act = .yes ∧
    e.conformity check_22888001b60e_14.authority check_22888001b60e_14.act = .yes :=
  success_iff check_22888001b60e_14 e
example : tests check_22888001b60e_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
