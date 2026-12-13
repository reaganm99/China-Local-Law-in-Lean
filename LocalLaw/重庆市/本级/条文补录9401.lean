import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十四条（节选）　依法进行监督抽查的产品质量不合格的，生产者应当按照规定改正并申请复查。
按明文援引核对办理
-/
def check_0dd2d8b7571c_24 : Rule :=
  ⟨"依法进行监督抽查的产品质量不合格的，生产者应当", "按照", "规定", "改正并申请复查", .direct⟩
theorem rule_0dd2d8b7571c_24 (e : Evidence) :
    review check_0dd2d8b7571c_24 e = success check_0dd2d8b7571c_24.mode ↔
    e.scope check_0dd2d8b7571c_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0dd2d8b7571c_24.authority = .yes ∧ e.version check_0dd2d8b7571c_24.authority = .yes ∧
    route check_0dd2d8b7571c_24 e = .yes ∧ e.performed check_0dd2d8b7571c_24.act = .yes ∧
    e.conformity check_0dd2d8b7571c_24.authority check_0dd2d8b7571c_24.act = .yes :=
  success_iff check_0dd2d8b7571c_24 e
example : tests check_0dd2d8b7571c_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十六条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_d51fe30272d4_46 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_d51fe30272d4_46 (e : Evidence) :
    review check_d51fe30272d4_46 e = success check_d51fe30272d4_46.mode ↔
    e.scope check_d51fe30272d4_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d51fe30272d4_46.authority = .yes ∧ e.version check_d51fe30272d4_46.authority = .yes ∧
    route check_d51fe30272d4_46 e = .yes ∧ e.performed check_d51fe30272d4_46.act = .yes ∧
    e.conformity check_d51fe30272d4_46.authority check_d51fe30272d4_46.act = .yes :=
  success_iff check_d51fe30272d4_46 e
example : tests check_d51fe30272d4_46 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第三十三条（节选）　其调解活动依照本条例有关规定执行。
按明文援引核对办理
-/
def check_d7c2c61d3d90_33 : Rule :=
  ⟨"其调解活动", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_d7c2c61d3d90_33 (e : Evidence) :
    review check_d7c2c61d3d90_33 e = success check_d7c2c61d3d90_33.mode ↔
    e.scope check_d7c2c61d3d90_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d7c2c61d3d90_33.authority = .yes ∧ e.version check_d7c2c61d3d90_33.authority = .yes ∧
    route check_d7c2c61d3d90_33 e = .yes ∧ e.performed check_d7c2c61d3d90_33.act = .yes ∧
    e.conformity check_d7c2c61d3d90_33.authority check_d7c2c61d3d90_33.act = .yes :=
  success_iff check_d7c2c61d3d90_33 e
example : tests check_d7c2c61d3d90_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第十一条（节选）　编制规划应依照国家和本市有关规定与城市建设相结合。
按明文援引核对办理
-/
def check_5bd3ef40f0e4_11 : Rule :=
  ⟨"编制规划应", "依照", "国家和本市有关规定", "与城市建设相结合", .direct⟩
theorem rule_5bd3ef40f0e4_11 (e : Evidence) :
    review check_5bd3ef40f0e4_11 e = success check_5bd3ef40f0e4_11.mode ↔
    e.scope check_5bd3ef40f0e4_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5bd3ef40f0e4_11.authority = .yes ∧ e.version check_5bd3ef40f0e4_11.authority = .yes ∧
    route check_5bd3ef40f0e4_11 e = .yes ∧ e.performed check_5bd3ef40f0e4_11.act = .yes ∧
    e.conformity check_5bd3ef40f0e4_11.authority check_5bd3ef40f0e4_11.act = .yes :=
  success_iff check_5bd3ef40f0e4_11 e
example : tests check_5bd3ef40f0e4_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十四条（节选）　对建议意见类信访事项，有权处理的国家机关应当研究、论证，按照相关规定答复信访人。
按明文援引核对办理
-/
def check_1c2cf33144fc_44 : Rule :=
  ⟨"对建议意见类信访事项，有权处理的国家机关应当研究、论证，", "按照", "相关规定", "答复信访人", .direct⟩
theorem rule_1c2cf33144fc_44 (e : Evidence) :
    review check_1c2cf33144fc_44 e = success check_1c2cf33144fc_44.mode ↔
    e.scope check_1c2cf33144fc_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c2cf33144fc_44.authority = .yes ∧ e.version check_1c2cf33144fc_44.authority = .yes ∧
    route check_1c2cf33144fc_44 e = .yes ∧ e.performed check_1c2cf33144fc_44.act = .yes ∧
    e.conformity check_1c2cf33144fc_44.authority check_1c2cf33144fc_44.act = .yes :=
  success_iff check_1c2cf33144fc_44 e
example : tests check_1c2cf33144fc_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十七条（节选）　被征收房屋的价值，由房地产价格评估机构按照房屋征收评估相关规定评估确定。
按明文援引核对办理
-/
def check_5ece454ddfa6_27 : Rule :=
  ⟨"被征收房屋的价值，由房地产价格评估机构", "按照", "房屋征收评估相关规定", "评估确定", .direct⟩
theorem rule_5ece454ddfa6_27 (e : Evidence) :
    review check_5ece454ddfa6_27 e = success check_5ece454ddfa6_27.mode ↔
    e.scope check_5ece454ddfa6_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5ece454ddfa6_27.authority = .yes ∧ e.version check_5ece454ddfa6_27.authority = .yes ∧
    route check_5ece454ddfa6_27 e = .yes ∧ e.performed check_5ece454ddfa6_27.act = .yes ∧
    e.conformity check_5ece454ddfa6_27.authority check_5ece454ddfa6_27.act = .yes :=
  success_iff check_5ece454ddfa6_27 e
example : tests check_5ece454ddfa6_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十七条（节选）　产权调换房屋转移登记实行并案办理，并按照相关规定减免契税。
按明文援引核对办理
-/
def check_5ece454ddfa6_37 : Rule :=
  ⟨"产权调换房屋转移登记实行并案办理，并", "按照", "相关规定", "减免契税", .direct⟩
theorem rule_5ece454ddfa6_37 (e : Evidence) :
    review check_5ece454ddfa6_37 e = success check_5ece454ddfa6_37.mode ↔
    e.scope check_5ece454ddfa6_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5ece454ddfa6_37.authority = .yes ∧ e.version check_5ece454ddfa6_37.authority = .yes ∧
    route check_5ece454ddfa6_37 e = .yes ∧ e.performed check_5ece454ddfa6_37.act = .yes ∧
    e.conformity check_5ece454ddfa6_37.authority check_5ece454ddfa6_37.act = .yes :=
  success_iff check_5ece454ddfa6_37 e
example : tests check_5ece454ddfa6_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十三条（节选）　当事人约定最高额抵押权随同部分债权的转让而转移的，应当在办理最高额抵押权确定登记之后，依据本条例第五十二条的规定办理一般抵押权转移登记。
按明文援引核对办理
-/
def check_093e81c0475a_53 : Rule :=
  ⟨"当事人约定最高额抵押权随同部分债权的转让而转移的，应当在办理最高额抵押权确定登记之后，", "依据", "本条例第五十二条的规定", "办理一般抵押权转移登记", .direct⟩
theorem rule_093e81c0475a_53 (e : Evidence) :
    review check_093e81c0475a_53 e = success check_093e81c0475a_53.mode ↔
    e.scope check_093e81c0475a_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_093e81c0475a_53.authority = .yes ∧ e.version check_093e81c0475a_53.authority = .yes ∧
    route check_093e81c0475a_53 e = .yes ∧ e.performed check_093e81c0475a_53.act = .yes ∧
    e.conformity check_093e81c0475a_53.authority check_093e81c0475a_53.act = .yes :=
  success_iff check_093e81c0475a_53 e
example : tests check_093e81c0475a_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第九条（节选）　市人民代表大会及其常务委员会依照宪法、法律的规定，行使地方立法权。
按明文援引核对办理
-/
def check_6e1533977beb_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "依照", "宪法、法律的规定", "行使地方立法权", .direct⟩
theorem rule_6e1533977beb_9 (e : Evidence) :
    review check_6e1533977beb_9 e = success check_6e1533977beb_9.mode ↔
    e.scope check_6e1533977beb_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e1533977beb_9.authority = .yes ∧ e.version check_6e1533977beb_9.authority = .yes ∧
    route check_6e1533977beb_9 e = .yes ∧ e.performed check_6e1533977beb_9.act = .yes ∧
    e.conformity check_6e1533977beb_9.authority check_6e1533977beb_9.act = .yes :=
  success_iff check_6e1533977beb_9 e
example : tests check_6e1533977beb_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十六条（节选）　市人民代表大会常务委员会会议在审议法规解释草案时，发现需要对被提请解释的法规进行修改的，经主任会议决定，终止法规解释案的审议，按照本条例相关规定进行修改。
按明文援引核对办理
-/
def check_6e1533977beb_66 : Rule :=
  ⟨"市人民代表大会常务委员会会议在审议法规解释草案时，发现需要对被提请解释的法规进行修改的，经主任会议决定，终止法规解释案的审议，", "按照", "本条例相关规定", "进行修改", .direct⟩
theorem rule_6e1533977beb_66 (e : Evidence) :
    review check_6e1533977beb_66 e = success check_6e1533977beb_66.mode ↔
    e.scope check_6e1533977beb_66.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e1533977beb_66.authority = .yes ∧ e.version check_6e1533977beb_66.authority = .yes ∧
    route check_6e1533977beb_66 e = .yes ∧ e.performed check_6e1533977beb_66.act = .yes ∧
    e.conformity check_6e1533977beb_66.authority check_6e1533977beb_66.act = .yes :=
  success_iff check_6e1533977beb_66 e
example : tests check_6e1533977beb_66 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十四条（节选）　除需要立即修改或者废止相关法规外，应当按照本条例规定列入下一年度立法计划。
按明文援引核对办理
-/
def check_6e1533977beb_74 : Rule :=
  ⟨"除需要立即修改或者废止相关法规外，应当", "按照", "本条例规定", "列入下一年度立法计划", .direct⟩
theorem rule_6e1533977beb_74 (e : Evidence) :
    review check_6e1533977beb_74 e = success check_6e1533977beb_74.mode ↔
    e.scope check_6e1533977beb_74.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e1533977beb_74.authority = .yes ∧ e.version check_6e1533977beb_74.authority = .yes ∧
    route check_6e1533977beb_74 e = .yes ∧ e.performed check_6e1533977beb_74.act = .yes ∧
    e.conformity check_6e1533977beb_74.authority check_6e1533977beb_74.act = .yes :=
  success_iff check_6e1533977beb_74 e
example : tests check_6e1533977beb_74 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十七条（节选）　公民、法人和其他组织单独捐赠或者主要由其出资兴建、配置的公共文化设施，可以由捐赠人个人冠名或者提出公共文化设施名称，按照有关规定报请批准。
按明文援引核对办理
-/
def check_e5e70d0fa486_47 : Rule :=
  ⟨"公民、法人和其他组织单独捐赠或者主要由其出资兴建、配置的公共文化设施，可以由捐赠人个人冠名或者提出公共文化设施名称，", "按照", "有关规定", "报请批准", .direct⟩
theorem rule_e5e70d0fa486_47 (e : Evidence) :
    review check_e5e70d0fa486_47 e = success check_e5e70d0fa486_47.mode ↔
    e.scope check_e5e70d0fa486_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e5e70d0fa486_47.authority = .yes ∧ e.version check_e5e70d0fa486_47.authority = .yes ∧
    route check_e5e70d0fa486_47 e = .yes ∧ e.performed check_e5e70d0fa486_47.act = .yes ∧
    e.conformity check_e5e70d0fa486_47.authority check_e5e70d0fa486_47.act = .yes :=
  success_iff check_e5e70d0fa486_47 e
example : tests check_e5e70d0fa486_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十条（节选）　农村集体经济组织依法建设村公共设施和公益事业等需要占用已发包土地的，用地单位应当给予合理补偿，发包方也可以参照本办法相关规定为原承包方调整土地。
按参照援引核对办理
-/
def check_209bd84f4ce5_20 : Rule :=
  ⟨"农村集体经济组织依法建设村公共设施和公益事业等需要占用已发包土地的，用地单位应当给予合理补偿，发包方也可以", "参照", "本办法相关规定", "为原承包方调整土地", .analogous⟩
theorem rule_209bd84f4ce5_20 (e : Evidence) :
    review check_209bd84f4ce5_20 e = success check_209bd84f4ce5_20.mode ↔
    e.scope check_209bd84f4ce5_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_209bd84f4ce5_20.authority = .yes ∧ e.version check_209bd84f4ce5_20.authority = .yes ∧
    route check_209bd84f4ce5_20 e = .yes ∧ e.performed check_209bd84f4ce5_20.act = .yes ∧
    e.conformity check_209bd84f4ce5_20.authority check_209bd84f4ce5_20.act = .yes :=
  success_iff check_209bd84f4ce5_20 e
example : tests check_209bd84f4ce5_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十六条（节选）　评议人民政府、监察委员会、人民法院或者人民检察院对审议意见的研究处理情况或者执行决议等情况，参照本办法第二十三条的规定执行。
按参照援引核对办理
-/
def check_5da8a2c44507_76 : Rule :=
  ⟨"评议人民政府、监察委员会、人民法院或者人民检察院对审议意见的研究处理情况或者执行决议等情况，", "参照", "本办法第二十三条的规定", "执行", .analogous⟩
theorem rule_5da8a2c44507_76 (e : Evidence) :
    review check_5da8a2c44507_76 e = success check_5da8a2c44507_76.mode ↔
    e.scope check_5da8a2c44507_76.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5da8a2c44507_76.authority = .yes ∧ e.version check_5da8a2c44507_76.authority = .yes ∧
    route check_5da8a2c44507_76 e = .yes ∧ e.performed check_5da8a2c44507_76.act = .yes ∧
    e.conformity check_5da8a2c44507_76.authority check_5da8a2c44507_76.act = .yes :=
  success_iff check_5da8a2c44507_76 e
example : tests check_5da8a2c44507_76 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十二条（节选）　归侨、侨眷获准出境定居，出境前依法参加前款规定以外的其他社会保险的，按照国家有关规定享受相应的社会保险待遇。
按明文援引核对办理
-/
def check_9c2f813d52fd_22 : Rule :=
  ⟨"归侨、侨眷获准出境定居，出境前依法参加前款规定以外的其他社会保险的，", "按照", "国家有关规定", "享受相应的社会保险待遇", .direct⟩
theorem rule_9c2f813d52fd_22 (e : Evidence) :
    review check_9c2f813d52fd_22 e = success check_9c2f813d52fd_22.mode ↔
    e.scope check_9c2f813d52fd_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9c2f813d52fd_22.authority = .yes ∧ e.version check_9c2f813d52fd_22.authority = .yes ∧
    route check_9c2f813d52fd_22 e = .yes ∧ e.performed check_9c2f813d52fd_22.act = .yes ∧
    e.conformity check_9c2f813d52fd_22.authority check_9c2f813d52fd_22.act = .yes :=
  success_iff check_9c2f813d52fd_22 e
example : tests check_9c2f813d52fd_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第五条（节选）　村民委员会、村务监督委员会成员，村民代表，村民小组组长，依照《中华人民共和国村民委员会组织法》和《重庆市村民委员会选举办法》的规定选举产生。
按明文援引核对办理
-/
def check_ec5f7c1f0bbc_5 : Rule :=
  ⟨"村民委员会、村务监督委员会成员，村民代表，村民小组组长，", "依照", "《中华人民共和国村民委员会组织法》和《重庆市村民委员会选举办法》的规定", "选举产生", .direct⟩
theorem rule_ec5f7c1f0bbc_5 (e : Evidence) :
    review check_ec5f7c1f0bbc_5 e = success check_ec5f7c1f0bbc_5.mode ↔
    e.scope check_ec5f7c1f0bbc_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ec5f7c1f0bbc_5.authority = .yes ∧ e.version check_ec5f7c1f0bbc_5.authority = .yes ∧
    route check_ec5f7c1f0bbc_5 e = .yes ∧ e.performed check_ec5f7c1f0bbc_5.act = .yes ∧
    e.conformity check_ec5f7c1f0bbc_5.authority check_ec5f7c1f0bbc_5.act = .yes :=
  success_iff check_ec5f7c1f0bbc_5 e
example : tests check_ec5f7c1f0bbc_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第五条（节选）　在本市举行集会、游行、示威，必须依照本办法的规定，向主管机关提出申请并获得许可。
按明文援引核对办理
-/
def check_bdcd4dad9c90_5 : Rule :=
  ⟨"在本市举行集会、游行、示威，必须", "依照", "本办法的规定", "向主管机关提出申请并获得许可", .direct⟩
theorem rule_bdcd4dad9c90_5 (e : Evidence) :
    review check_bdcd4dad9c90_5 e = success check_bdcd4dad9c90_5.mode ↔
    e.scope check_bdcd4dad9c90_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bdcd4dad9c90_5.authority = .yes ∧ e.version check_bdcd4dad9c90_5.authority = .yes ∧
    route check_bdcd4dad9c90_5 e = .yes ∧ e.performed check_bdcd4dad9c90_5.act = .yes ∧
    e.conformity check_bdcd4dad9c90_5.authority check_bdcd4dad9c90_5.act = .yes :=
  success_iff check_bdcd4dad9c90_5 e
example : tests check_bdcd4dad9c90_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第四十九条（节选）　居务监督委员会成员、居民小组组长和居民代表的罢免、职务自行终止、辞职和补选，参照本办法中居民委员会成员的相关规定执行。
按参照援引核对办理
-/
def check_5dc78122069b_49 : Rule :=
  ⟨"居务监督委员会成员、居民小组组长和居民代表的罢免、职务自行终止、辞职和补选，", "参照", "本办法中居民委员会成员的相关规定", "执行", .analogous⟩
theorem rule_5dc78122069b_49 (e : Evidence) :
    review check_5dc78122069b_49 e = success check_5dc78122069b_49.mode ↔
    e.scope check_5dc78122069b_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5dc78122069b_49.authority = .yes ∧ e.version check_5dc78122069b_49.authority = .yes ∧
    route check_5dc78122069b_49 e = .yes ∧ e.performed check_5dc78122069b_49.act = .yes ∧
    e.conformity check_5dc78122069b_49.authority check_5dc78122069b_49.act = .yes :=
  success_iff check_5dc78122069b_49 e
example : tests check_5dc78122069b_49 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五十四条（节选）　推选或者罢免居民选举委员会成员、居民小组组长、居民代表、居务监督委员会成员时，居民可以参照本办法第二十七条的规定进行委托投票。
按参照援引核对办理
-/
def check_5dc78122069b_54 : Rule :=
  ⟨"推选或者罢免居民选举委员会成员、居民小组组长、居民代表、居务监督委员会成员时，居民可以", "参照", "本办法第二十七条的规定", "进行委托投票", .analogous⟩
theorem rule_5dc78122069b_54 (e : Evidence) :
    review check_5dc78122069b_54 e = success check_5dc78122069b_54.mode ↔
    e.scope check_5dc78122069b_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5dc78122069b_54.authority = .yes ∧ e.version check_5dc78122069b_54.authority = .yes ∧
    route check_5dc78122069b_54 e = .yes ∧ e.performed check_5dc78122069b_54.act = .yes ∧
    e.conformity check_5dc78122069b_54.authority check_5dc78122069b_54.act = .yes :=
  success_iff check_5dc78122069b_54 e
example : tests check_5dc78122069b_54 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十一条（节选）　村务监督委员会成员、村民小组组长和村民代表的罢免、职务自行终止、辞职和补选，参照本办法中村民委员会成员的相关规定执行。
按参照援引核对办理
-/
def check_8932e57a0540_51 : Rule :=
  ⟨"村务监督委员会成员、村民小组组长和村民代表的罢免、职务自行终止、辞职和补选，", "参照", "本办法中村民委员会成员的相关规定", "执行", .analogous⟩
theorem rule_8932e57a0540_51 (e : Evidence) :
    review check_8932e57a0540_51 e = success check_8932e57a0540_51.mode ↔
    e.scope check_8932e57a0540_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8932e57a0540_51.authority = .yes ∧ e.version check_8932e57a0540_51.authority = .yes ∧
    route check_8932e57a0540_51 e = .yes ∧ e.performed check_8932e57a0540_51.act = .yes ∧
    e.conformity check_8932e57a0540_51.authority check_8932e57a0540_51.act = .yes :=
  success_iff check_8932e57a0540_51 e
example : tests check_8932e57a0540_51 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十六条（节选）　提名村民委员会成员候选人，推选或者罢免村民选举委员会成员、村民小组组长、村民代表、村务监督委员会成员时，村民可以参照本办法第二十九条的规定进行委托投票。
按参照援引核对办理
-/
def check_8932e57a0540_56 : Rule :=
  ⟨"提名村民委员会成员候选人，推选或者罢免村民选举委员会成员、村民小组组长、村民代表、村务监督委员会成员时，村民可以", "参照", "本办法第二十九条的规定", "进行委托投票", .analogous⟩
theorem rule_8932e57a0540_56 (e : Evidence) :
    review check_8932e57a0540_56 e = success check_8932e57a0540_56.mode ↔
    e.scope check_8932e57a0540_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8932e57a0540_56.authority = .yes ∧ e.version check_8932e57a0540_56.authority = .yes ∧
    route check_8932e57a0540_56 e = .yes ∧ e.performed check_8932e57a0540_56.act = .yes ∧
    e.conformity check_8932e57a0540_56.authority check_8932e57a0540_56.act = .yes :=
  success_iff check_8932e57a0540_56 e
example : tests check_8932e57a0540_56 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第六条（节选）　机场管理机构依照法律、行政法规和本条例的规定，负责民用机场的安全和运营管理，民用机场地区的场容环境和公共秩序管理。
按明文援引核对办理
-/
def check_aeaff8dfa986_6 : Rule :=
  ⟨"机场管理机构", "依照", "法律、行政法规和本条例的规定", "负责民用机场的安全和运营管理，民用机场地区的场容环境和公共秩序管理", .direct⟩
theorem rule_aeaff8dfa986_6 (e : Evidence) :
    review check_aeaff8dfa986_6 e = success check_aeaff8dfa986_6.mode ↔
    e.scope check_aeaff8dfa986_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aeaff8dfa986_6.authority = .yes ∧ e.version check_aeaff8dfa986_6.authority = .yes ∧
    route check_aeaff8dfa986_6 e = .yes ∧ e.performed check_aeaff8dfa986_6.act = .yes ∧
    e.conformity check_aeaff8dfa986_6.authority check_aeaff8dfa986_6.act = .yes :=
  success_iff check_aeaff8dfa986_6 e
example : tests check_aeaff8dfa986_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十三条（节选）　通用机场工程初步设计和施工图设计、质量监督参照本条例第十条、第十一条的规定执行。
按参照援引核对办理
-/
def check_aeaff8dfa986_33 : Rule :=
  ⟨"通用机场工程初步设计和施工图设计、质量监督", "参照", "本条例第十条、第十一条的规定", "执行", .analogous⟩
theorem rule_aeaff8dfa986_33 (e : Evidence) :
    review check_aeaff8dfa986_33 e = success check_aeaff8dfa986_33.mode ↔
    e.scope check_aeaff8dfa986_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aeaff8dfa986_33.authority = .yes ∧ e.version check_aeaff8dfa986_33.authority = .yes ∧
    route check_aeaff8dfa986_33 e = .yes ∧ e.performed check_aeaff8dfa986_33.act = .yes ∧
    e.conformity check_aeaff8dfa986_33.authority check_aeaff8dfa986_33.act = .yes :=
  success_iff check_aeaff8dfa986_33 e
example : tests check_aeaff8dfa986_33 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十三条（节选）　体育运动以及渔业船舶、乡镇自用船舶船员的管理由其登记机关按照国家有关规定执行。
按明文援引核对办理
-/
def check_9ab1719119f5_13 : Rule :=
  ⟨"体育运动以及渔业船舶、乡镇自用船舶船员的管理由其登记机关", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_9ab1719119f5_13 (e : Evidence) :
    review check_9ab1719119f5_13 e = success check_9ab1719119f5_13.mode ↔
    e.scope check_9ab1719119f5_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9ab1719119f5_13.authority = .yes ∧ e.version check_9ab1719119f5_13.authority = .yes ∧
    route check_9ab1719119f5_13 e = .yes ∧ e.performed check_9ab1719119f5_13.act = .yes ∧
    e.conformity check_9ab1719119f5_13.authority check_9ab1719119f5_13.act = .yes :=
  success_iff check_9ab1719119f5_13 e
example : tests check_9ab1719119f5_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十八条（节选）　河道治理工程的设计、施工、监理和审批按照水利工程建设程序的有关规定进行。
按明文援引核对办理
-/
def check_d67616795869_18 : Rule :=
  ⟨"河道治理工程的设计、施工、监理和审批", "按照", "水利工程建设程序的有关规定", "进行", .direct⟩
theorem rule_d67616795869_18 (e : Evidence) :
    review check_d67616795869_18 e = success check_d67616795869_18.mode ↔
    e.scope check_d67616795869_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d67616795869_18.authority = .yes ∧ e.version check_d67616795869_18.authority = .yes ∧
    route check_d67616795869_18 e = .yes ∧ e.performed check_d67616795869_18.act = .yes ∧
    e.conformity check_d67616795869_18.authority check_d67616795869_18.act = .yes :=
  success_iff check_d67616795869_18 e
example : tests check_d67616795869_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十九条（节选）　气瓶充装单位应当加强气瓶充装管理，建立和使用气瓶信息化系统，按照有关规定在气瓶上设置条码、二维码或者射频标签等信息标识。
按明文援引核对办理
-/
def check_27101f8a98b3_29 : Rule :=
  ⟨"气瓶充装单位应当加强气瓶充装管理，建立和使用气瓶信息化系统，", "按照", "有关规定", "在气瓶上设置条码、二维码或者射频标签等信息标识", .direct⟩
theorem rule_27101f8a98b3_29 (e : Evidence) :
    review check_27101f8a98b3_29 e = success check_27101f8a98b3_29.mode ↔
    e.scope check_27101f8a98b3_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_27101f8a98b3_29.authority = .yes ∧ e.version check_27101f8a98b3_29.authority = .yes ∧
    route check_27101f8a98b3_29 e = .yes ∧ e.performed check_27101f8a98b3_29.act = .yes ∧
    e.conformity check_27101f8a98b3_29.authority check_27101f8a98b3_29.act = .yes :=
  success_iff check_27101f8a98b3_29 e
example : tests check_27101f8a98b3_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第十九条（节选）　电信业务经营者应当按照有关规定将所提供的服务的种类、范围、质量标准、业务流程、办理时限及资费标准等向公众公开并送市电信主管部门备案。
按明文援引核对办理
-/
def check_e02e0e62e5fa_19 : Rule :=
  ⟨"电信业务经营者应当", "按照", "有关规定", "将所提供的服务的种类、范围、质量标准、业务流程、办理时限及资费标准等向公众公开并送市电信主管部门备案", .direct⟩
theorem rule_e02e0e62e5fa_19 (e : Evidence) :
    review check_e02e0e62e5fa_19 e = success check_e02e0e62e5fa_19.mode ↔
    e.scope check_e02e0e62e5fa_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e02e0e62e5fa_19.authority = .yes ∧ e.version check_e02e0e62e5fa_19.authority = .yes ∧
    route check_e02e0e62e5fa_19 e = .yes ∧ e.performed check_e02e0e62e5fa_19.act = .yes ∧
    e.conformity check_e02e0e62e5fa_19.authority check_e02e0e62e5fa_19.act = .yes :=
  success_iff check_e02e0e62e5fa_19 e
example : tests check_e02e0e62e5fa_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十二条（节选）　科学技术研究开发机构按照有关规定享有经费使用、内设机构设置、绩效考核、薪酬分配、科技成果转化与收益分配等方面的自主权。
按明文援引核对办理
-/
def check_5d8cb914bc4c_32 : Rule :=
  ⟨"科学技术研究开发机构", "按照", "有关规定", "享有经费使用、内设机构设置、绩效考核、薪酬分配、科技成果转化与收益分配等方面的自主权", .direct⟩
theorem rule_5d8cb914bc4c_32 (e : Evidence) :
    review check_5d8cb914bc4c_32 e = success check_5d8cb914bc4c_32.mode ↔
    e.scope check_5d8cb914bc4c_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d8cb914bc4c_32.authority = .yes ∧ e.version check_5d8cb914bc4c_32.authority = .yes ∧
    route check_5d8cb914bc4c_32 e = .yes ∧ e.performed check_5d8cb914bc4c_32.act = .yes ∧
    e.conformity check_5d8cb914bc4c_32.authority check_5d8cb914bc4c_32.act = .yes :=
  success_iff check_5d8cb914bc4c_32 e
example : tests check_5d8cb914bc4c_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十八条（节选）　高等学校、科学技术研究开发机构、企业或者自然人在申报本条例规定的科技项目时有虚假行为，或者科学技术研究弄虚作假，或者抄袭、剽窃他人科学技术成果、侵犯他人知识产权的，依照《中华人民共和国科学技术进步法》等法律、行政法规有关违背科研诚信的规定进行处理。
按明文援引核对办理
-/
def check_5d8cb914bc4c_68 : Rule :=
  ⟨"高等学校、科学技术研究开发机构、企业或者自然人在申报本条例规定的科技项目时有虚假行为，或者科学技术研究弄虚作假，或者抄袭、剽窃他人科学技术成果、侵犯他人知识产权的，", "依照", "《中华人民共和国科学技术进步法》等法律、行政法规有关违背科研诚信的规定", "进行处理", .direct⟩
theorem rule_5d8cb914bc4c_68 (e : Evidence) :
    review check_5d8cb914bc4c_68 e = success check_5d8cb914bc4c_68.mode ↔
    e.scope check_5d8cb914bc4c_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d8cb914bc4c_68.authority = .yes ∧ e.version check_5d8cb914bc4c_68.authority = .yes ∧
    route check_5d8cb914bc4c_68 e = .yes ∧ e.performed check_5d8cb914bc4c_68.act = .yes ∧
    e.conformity check_5d8cb914bc4c_68.authority check_5d8cb914bc4c_68.act = .yes :=
  success_iff check_5d8cb914bc4c_68 e
example : tests check_5d8cb914bc4c_68 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十八条（节选）　对流浪乞讨、遭受遗弃等生活无着的老年人，民政部门按照国家规定给予救助。
按明文援引核对办理
-/
def check_829fc067c267_28 : Rule :=
  ⟨"对流浪乞讨、遭受遗弃等生活无着的老年人，民政部门", "按照", "国家规定", "给予救助", .direct⟩
theorem rule_829fc067c267_28 (e : Evidence) :
    review check_829fc067c267_28 e = success check_829fc067c267_28.mode ↔
    e.scope check_829fc067c267_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_829fc067c267_28.authority = .yes ∧ e.version check_829fc067c267_28.authority = .yes ∧
    route check_829fc067c267_28 e = .yes ∧ e.performed check_829fc067c267_28.act = .yes ∧
    e.conformity check_829fc067c267_28.authority check_829fc067c267_28.act = .yes :=
  success_iff check_829fc067c267_28 e
example : tests check_829fc067c267_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四条（节选）　市蚕种管理机构，依照本条例的有关规定负责蚕种的具体管理工作。
按明文援引核对办理
-/
def check_bc4b0a915e8e_4 : Rule :=
  ⟨"市蚕种管理机构，", "依照", "本条例的有关规定", "负责蚕种的具体管理工作", .direct⟩
theorem rule_bc4b0a915e8e_4 (e : Evidence) :
    review check_bc4b0a915e8e_4 e = success check_bc4b0a915e8e_4.mode ↔
    e.scope check_bc4b0a915e8e_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc4b0a915e8e_4.authority = .yes ∧ e.version check_bc4b0a915e8e_4.authority = .yes ∧
    route check_bc4b0a915e8e_4 e = .yes ∧ e.performed check_bc4b0a915e8e_4.act = .yes ∧
    e.conformity check_bc4b0a915e8e_4.authority check_bc4b0a915e8e_4.act = .yes :=
  success_iff check_bc4b0a915e8e_4 e
example : tests check_bc4b0a915e8e_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第八条（节选）　国家工作人员依法履行职责、执行公务表现突出的，按照国家有关规定给予表彰和奖励，不认定为见义勇为人员。
按明文援引核对办理
-/
def check_96d0ed89e8f3_8 : Rule :=
  ⟨"国家工作人员依法履行职责、执行公务表现突出的，", "按照", "国家有关规定", "给予表彰和奖励，不认定为见义勇为人员", .direct⟩
theorem rule_96d0ed89e8f3_8 (e : Evidence) :
    review check_96d0ed89e8f3_8 e = success check_96d0ed89e8f3_8.mode ↔
    e.scope check_96d0ed89e8f3_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_96d0ed89e8f3_8.authority = .yes ∧ e.version check_96d0ed89e8f3_8.authority = .yes ∧
    route check_96d0ed89e8f3_8 e = .yes ∧ e.performed check_96d0ed89e8f3_8.act = .yes ∧
    e.conformity check_96d0ed89e8f3_8.authority check_96d0ed89e8f3_8.act = .yes :=
  success_iff check_96d0ed89e8f3_8 e
example : tests check_96d0ed89e8f3_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十一条（节选）　运输、携带、邮寄计算机信息媒体进出境，不如实向海关申报的，由海关依照《中华人民共和国海关法》等法律、法规的规定处理。
按明文援引核对办理
-/
def check_8424cf1e4166_21 : Rule :=
  ⟨"运输、携带、邮寄计算机信息媒体进出境，不如实向海关申报的，由海关", "依照", "《中华人民共和国海关法》等法律、法规的规定", "处理", .direct⟩
theorem rule_8424cf1e4166_21 (e : Evidence) :
    review check_8424cf1e4166_21 e = success check_8424cf1e4166_21.mode ↔
    e.scope check_8424cf1e4166_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8424cf1e4166_21.authority = .yes ∧ e.version check_8424cf1e4166_21.authority = .yes ∧
    route check_8424cf1e4166_21 e = .yes ∧ e.performed check_8424cf1e4166_21.act = .yes ∧
    e.conformity check_8424cf1e4166_21.authority check_8424cf1e4166_21.act = .yes :=
  success_iff check_8424cf1e4166_21 e
example : tests check_8424cf1e4166_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十九条（节选）　投保承运人责任险的最低限额按照国家和本市规定执行。
按明文援引核对办理
-/
def check_054a00526d21_59 : Rule :=
  ⟨"投保承运人责任险的最低限额", "按照", "国家和本市规定", "执行", .direct⟩
theorem rule_054a00526d21_59 (e : Evidence) :
    review check_054a00526d21_59 e = success check_054a00526d21_59.mode ↔
    e.scope check_054a00526d21_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_054a00526d21_59.authority = .yes ∧ e.version check_054a00526d21_59.authority = .yes ∧
    route check_054a00526d21_59 e = .yes ∧ e.performed check_054a00526d21_59.act = .yes ∧
    e.conformity check_054a00526d21_59.authority check_054a00526d21_59.act = .yes :=
  success_iff check_054a00526d21_59 e
example : tests check_054a00526d21_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十六条（节选）　区域性、行业性集体合同的提起、协商、报送和变更、解除、终止及监督检查等，参照本条例第二章至第四章有关规定执行。
按参照援引核对办理
-/
def check_eb6d09f35f2d_46 : Rule :=
  ⟨"区域性、行业性集体合同的提起、协商、报送和变更、解除、终止及监督检查等，", "参照", "本条例第二章至第四章有关规定", "执行", .analogous⟩
theorem rule_eb6d09f35f2d_46 (e : Evidence) :
    review check_eb6d09f35f2d_46 e = success check_eb6d09f35f2d_46.mode ↔
    e.scope check_eb6d09f35f2d_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eb6d09f35f2d_46.authority = .yes ∧ e.version check_eb6d09f35f2d_46.authority = .yes ∧
    route check_eb6d09f35f2d_46 e = .yes ∧ e.performed check_eb6d09f35f2d_46.act = .yes ∧
    e.conformity check_eb6d09f35f2d_46.authority check_eb6d09f35f2d_46.act = .yes :=
  success_iff check_eb6d09f35f2d_46 e
example : tests check_eb6d09f35f2d_46 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十三条（节选）　文化主管部门收到推荐或者申请非物质文化遗产项目的代表性传承人材料后，应当按照本条例第十四条、第十五条的规定进行评审和公示，并由本级文化主管部门批准、公布。
按明文援引核对办理
-/
def check_004e049e1fa0_23 : Rule :=
  ⟨"文化主管部门收到推荐或者申请非物质文化遗产项目的代表性传承人材料后，应当", "按照", "本条例第十四条、第十五条的规定", "进行评审和公示，并由本级文化主管部门批准、公布", .direct⟩
theorem rule_004e049e1fa0_23 (e : Evidence) :
    review check_004e049e1fa0_23 e = success check_004e049e1fa0_23.mode ↔
    e.scope check_004e049e1fa0_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_004e049e1fa0_23.authority = .yes ∧ e.version check_004e049e1fa0_23.authority = .yes ∧
    route check_004e049e1fa0_23 e = .yes ∧ e.performed check_004e049e1fa0_23.act = .yes ∧
    e.conformity check_004e049e1fa0_23.authority check_004e049e1fa0_23.act = .yes :=
  success_iff check_004e049e1fa0_23 e
example : tests check_004e049e1fa0_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
