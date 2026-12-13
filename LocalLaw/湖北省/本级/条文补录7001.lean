import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十四条（节选）　高等院校、科研机构的职务发明创造获得专利授权之后，未自行实施也未许可他人实施的，发明人或者设计人可以与单位以协议的方式予以实施，并按照协议享有相应权益。
条件与规范方向核对
-/
def check_5516b293877e_14 : Rule :=
  ⟨"高等院校、科研机构的职务发明创造获得专利授权之后，未自行实施也未许可他人实施", .condition, "发明人或者设计人", .option, "与单位以协议的方式予以实施，并按照协议享有相应权益"⟩
theorem rule_5516b293877e_14 (e : Evidence) :
    (review check_5516b293877e_14 e = .missing ∨ review check_5516b293877e_14 e = .prohibited) ↔
    conflict check_5516b293877e_14 e := conflict_iff check_5516b293877e_14 e
example : tests check_5516b293877e_14 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十七条（节选）　未按时提请审议的，提案人应当向主任会议报告并说明情况。
条件与规范方向核对
-/
def check_52bf21deac90_17 : Rule :=
  ⟨"未按时提请审议", .condition, "提案人", .duty, "向主任会议报告并说明情况"⟩
theorem rule_52bf21deac90_17 (e : Evidence) :
    (review check_52bf21deac90_17 e = .missing ∨ review check_52bf21deac90_17 e = .prohibited) ↔
    conflict check_52bf21deac90_17 e := conflict_iff check_52bf21deac90_17 e
example : tests check_52bf21deac90_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十五条（节选）　常委会分组会议和联组会议对议案或者有关的报告进行审议时，省人民政府、省监察委员会、省高级人民法院、省人民检察院及其有关部门负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_38997af1f283_15 : Rule :=
  ⟨"常委会分组会议和联组会议对议案或者有关的报告进行审议", .during, "省人民政府、省监察委员会、省高级人民法院、省人民检察院及其有关部门负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_38997af1f283_15 (e : Evidence) :
    (review check_38997af1f283_15 e = .missing ∨ review check_38997af1f283_15 e = .prohibited) ↔
    conflict check_38997af1f283_15 e := conflict_iff check_38997af1f283_15 e
example : tests check_38997af1f283_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十条（节选）　实施收费的机关不能提供合法依据，或者企业负担监督主管部门及财政、物价部门对收费依据的合法性予以否定的，企业有权拒绝。
条件与规范方向核对
-/
def check_26ab622a738a_10 : Rule :=
  ⟨"实施收费的机关不能提供合法依据，或者企业负担监督主管部门及财政、物价部门对收费依据的合法性予以否定", .condition, "企业", .right, "拒绝"⟩
theorem rule_26ab622a738a_10 (e : Evidence) :
    (review check_26ab622a738a_10 e = .missing ∨ review check_26ab622a738a_10 e = .prohibited) ↔
    conflict check_26ab622a738a_10 e := conflict_iff check_26ab622a738a_10 e
example : tests check_26ab622a738a_10 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十三条（节选）　拒不接受调查、处理，故意堵塞固定超限检测站点通行车道、强行通过固定超限检测站点或者以其他方式扰乱超限检测秩序的，公路管理机构可以强制拖离或者扣留车辆。
条件与规范方向核对
-/
def check_90ef4a6a5fc5_33 : Rule :=
  ⟨"拒不接受调查、处理，故意堵塞固定超限检测站点通行车道、强行通过固定超限检测站点或者以其他方式扰乱超限检测秩序", .condition, "公路管理机构", .option, "强制拖离或者扣留车辆"⟩
theorem rule_90ef4a6a5fc5_33 (e : Evidence) :
    (review check_90ef4a6a5fc5_33 e = .missing ∨ review check_90ef4a6a5fc5_33 e = .prohibited) ↔
    conflict check_90ef4a6a5fc5_33 e := conflict_iff check_90ef4a6a5fc5_33 e
example : tests check_90ef4a6a5fc5_33 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十条（节选）　对违法征收、征用、占用土地或者擅自扩大征地范围以及未按时足额支付补偿费的，承包户有权拒绝交地。
条件与规范方向核对
-/
def check_5f82e110aae9_30 : Rule :=
  ⟨"对违法征收、征用、占用土地或者擅自扩大征地范围以及未按时足额支付补偿费", .condition, "承包户", .right, "拒绝交地"⟩
theorem rule_5f82e110aae9_30 (e : Evidence) :
    (review check_5f82e110aae9_30 e = .missing ∨ review check_5f82e110aae9_30 e = .prohibited) ↔
    conflict check_5f82e110aae9_30 e := conflict_iff check_5f82e110aae9_30 e
example : tests check_5f82e110aae9_30 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十九条（节选）　国家所有的避水楼、转移安置房、车、船等安全设施，非分洪期间依法出租的，其收入应当用于维护保养国家所有的分洪安全设施；
条件与规范方向核对
-/
def check_65e679f0a48d_19 : Rule :=
  ⟨"国家所有的避水楼、转移安置房、车、船等安全设施，非分洪期间依法出租", .condition, "其收入", .duty, "用于维护保养国家所有的分洪安全设施"⟩
theorem rule_65e679f0a48d_19 (e : Evidence) :
    (review check_65e679f0a48d_19 e = .missing ∨ review check_65e679f0a48d_19 e = .prohibited) ↔
    conflict check_65e679f0a48d_19 e := conflict_iff check_65e679f0a48d_19 e
example : tests check_65e679f0a48d_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十三条（节选）　对辨认不清的选票，由选区选举主持人、监票人和计票人共同决定，如果决定不了的，应当报本级选举委员会决定。
条件与规范方向核对
-/
def check_1baae04b3e56_43 : Rule :=
  ⟨"对辨认不清的选票，由选区选举主持人、监票人和计票人共同决定，如果决定不了", .condition, "", .duty, "报本级选举委员会决定"⟩
theorem rule_1baae04b3e56_43 (e : Evidence) :
    (review check_1baae04b3e56_43 e = .missing ∨ review check_1baae04b3e56_43 e = .prohibited) ↔
    conflict check_1baae04b3e56_43 e := conflict_iff check_1baae04b3e56_43 e
example : tests check_1baae04b3e56_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十四条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_1baae04b3e56_44 : Rule :=
  ⟨"如遇票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_1baae04b3e56_44 (e : Evidence) :
    (review check_1baae04b3e56_44 e = .missing ∨ review check_1baae04b3e56_44 e = .prohibited) ↔
    conflict check_1baae04b3e56_44 e := conflict_iff check_1baae04b3e56_44 e
example : tests check_1baae04b3e56_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第十八条（节选）　有效期届满需要继续从事司法鉴定业务的，司法鉴定人应当通过所在司法鉴定机构在届满三十日前提出延续申请。
条件与规范方向核对
-/
def check_8d9affa2c75a_18 : Rule :=
  ⟨"有效期届满需要继续从事司法鉴定业务", .condition, "司法鉴定人", .duty, "通过所在司法鉴定机构在届满三十日前提出延续申请"⟩
theorem rule_8d9affa2c75a_18 (e : Evidence) :
    (review check_8d9affa2c75a_18 e = .missing ∨ review check_8d9affa2c75a_18 e = .prohibited) ↔
    conflict check_8d9affa2c75a_18 e := conflict_iff check_8d9affa2c75a_18 e
example : tests check_8d9affa2c75a_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第五条（节选）　实行差额选举时，代表候选人的名额至多不超过应当补选代表名额的一倍。
事项发生阶段核对
-/
def check_c3099b1ff433_5 : Rule :=
  ⟨"实行差额选举", .during, "代表候选人的名额至多不超过", .duty, "补选代表名额的一倍"⟩
theorem rule_c3099b1ff433_5 (e : Evidence) :
    (review check_c3099b1ff433_5 e = .missing ∨ review check_c3099b1ff433_5 e = .prohibited) ↔
    conflict check_c3099b1ff433_5 e := conflict_iff check_c3099b1ff433_5 e
example : tests check_c3099b1ff433_5 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十二条（节选）　城市主要道路两侧的建筑物需要与街道分界的，应当因地制宜，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界。
条件与规范方向核对
-/
def check_9cd7a1ce2d4c_12 : Rule :=
  ⟨"城市主要道路两侧的建筑物需要与街道分界", .condition, "", .duty, "因地制宜，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界"⟩
theorem rule_9cd7a1ce2d4c_12 (e : Evidence) :
    (review check_9cd7a1ce2d4c_12 e = .missing ∨ review check_9cd7a1ce2d4c_12 e = .prohibited) ↔
    conflict check_9cd7a1ce2d4c_12 e := conflict_iff check_9cd7a1ce2d4c_12 e
example : tests check_9cd7a1ce2d4c_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十七条（节选）　对多人共同完成的职务成果，仅由部分成果完成人实施转化的，单位在同其签订成果转化协议时，应当通过奖励或适当的利益补偿方式保障其他完成人的利益。
事项发生阶段核对
-/
def check_3c92c55ac398_17 : Rule :=
  ⟨"对多人共同完成的职务成果，仅由部分成果完成人实施转化的，单位在同其签订成果转化协议", .during, "", .duty, "通过奖励或适当的利益补偿方式保障其他完成人的利益"⟩
theorem rule_3c92c55ac398_17 (e : Evidence) :
    (review check_3c92c55ac398_17 e = .missing ∨ review check_3c92c55ac398_17 e = .prohibited) ↔
    conflict check_3c92c55ac398_17 e := conflict_iff check_3c92c55ac398_17 e
example : tests check_3c92c55ac398_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第九条（节选）　实行差额选举的，正式候选人名额应当比应选人数多一至三人。
条件与规范方向核对
-/
def check_8fce6ce59e44_9 : Rule :=
  ⟨"实行差额选举", .condition, "正式候选人名额", .duty, "比应选人数多一至三人"⟩
theorem rule_8fce6ce59e44_9 (e : Evidence) :
    (review check_8fce6ce59e44_9 e = .missing ∨ review check_8fce6ce59e44_9 e = .prohibited) ↔
    conflict check_8fce6ce59e44_9 e := conflict_iff check_8fce6ce59e44_9 e
example : tests check_8fce6ce59e44_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十七条（节选）　妇女因结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。
条件与规范方向核对
-/
def check_404c86af48be_47 : Rule :=
  ⟨"妇女因结婚，未取得其他农村集体经济组织成员身份", .condition, "原农村集体经济组织", .ban, "取消其成员身份"⟩
theorem rule_404c86af48be_47 (e : Evidence) :
    (review check_404c86af48be_47 e = .missing ∨ review check_404c86af48be_47 e = .prohibited) ↔
    conflict check_404c86af48be_47 e := conflict_iff check_404c86af48be_47 e
example : tests check_404c86af48be_47 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十条（节选）　以营利为目的储存烟草制品无合法有效证明的，以及取得烟草专卖零售许可证的单位或者个人不在规定的供货单位进货的，其涉案的烟草制品可以由烟草专卖行政主管部门依法按照市场批发价格的百分之七十予以收购。
条件与规范方向核对
-/
def check_2ebef7767791_30 : Rule :=
  ⟨"以营利为目的储存烟草制品无合法有效证明的，以及取得烟草专卖零售许可证的单位或者个人不在规定的供货单位进货", .condition, "其涉案的烟草制品", .option, "由烟草专卖行政主管部门依法按照市场批发价格的百分之七十予以收购"⟩
theorem rule_2ebef7767791_30 (e : Evidence) :
    (review check_2ebef7767791_30 e = .missing ∨ review check_2ebef7767791_30 e = .prohibited) ↔
    conflict check_2ebef7767791_30 e := conflict_iff check_2ebef7767791_30 e
example : tests check_2ebef7767791_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十四条（节选）　未成年人的父母离异或者分居的，双方均应当继续履行家庭教育义务。
条件与规范方向核对
-/
def check_ab603a8d45d2_34 : Rule :=
  ⟨"未成年人的父母离异或者分居", .condition, "双方均", .duty, "继续履行家庭教育义务"⟩
theorem rule_ab603a8d45d2_34 (e : Evidence) :
    (review check_ab603a8d45d2_34 e = .missing ∨ review check_ab603a8d45d2_34 e = .prohibited) ↔
    conflict check_ab603a8d45d2_34 e := conflict_iff check_ab603a8d45d2_34 e
example : tests check_ab603a8d45d2_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十条（节选）　不能尽职尽责，使辖区内水环境质量恶化，造成严重后果或者恶劣影响的，主要负责人应当引咎辞职。
条件与规范方向核对
-/
def check_11584eabb1f8_50 : Rule :=
  ⟨"不能尽职尽责，使辖区内水环境质量恶化，造成严重后果或者恶劣影响", .condition, "主要负责人", .duty, "引咎辞职"⟩
theorem rule_11584eabb1f8_50 (e : Evidence) :
    (review check_11584eabb1f8_50 e = .missing ∨ review check_11584eabb1f8_50 e = .prohibited) ↔
    conflict check_11584eabb1f8_50 e := conflict_iff check_11584eabb1f8_50 e
example : tests check_11584eabb1f8_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十八条（节选）　违反本条例造成石家河遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，检察机关可以依法提出检察建议或者提起公益诉讼。
条件与规范方向核对
-/
def check_a11a0060db5d_38 : Rule :=
  ⟨"违反本条例造成石家河遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害", .condition, "检察机关", .option, "依法提出检察建议或者提起公益诉讼"⟩
theorem rule_a11a0060db5d_38 (e : Evidence) :
    (review check_a11a0060db5d_38 e = .missing ∨ review check_a11a0060db5d_38 e = .prohibited) ↔
    conflict check_a11a0060db5d_38 e := conflict_iff check_a11a0060db5d_38 e
example : tests check_a11a0060db5d_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第七条（节选）　开展日常业务活动经费有困难的，同级财政应当予以补贴。
条件与规范方向核对
-/
def check_bdaaecb9f166_7 : Rule :=
  ⟨"开展日常业务活动经费有困难", .condition, "同级财政", .duty, "予以补贴"⟩
theorem rule_bdaaecb9f166_7 (e : Evidence) :
    (review check_bdaaecb9f166_7 e = .missing ∨ review check_bdaaecb9f166_7 e = .prohibited) ↔
    conflict check_bdaaecb9f166_7 e := conflict_iff check_bdaaecb9f166_7 e
example : tests check_bdaaecb9f166_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十一条（节选）　红十字会违反募捐方案、捐赠人意愿或者捐赠协议确定的用途，滥用捐赠财产的，捐赠人有权要求其改正；
条件与规范方向核对
-/
def check_0bf31ff8f023_21 : Rule :=
  ⟨"红十字会违反募捐方案、捐赠人意愿或者捐赠协议确定的用途，滥用捐赠财产", .condition, "捐赠人", .right, "要求其改正"⟩
theorem rule_0bf31ff8f023_21 (e : Evidence) :
    (review check_0bf31ff8f023_21 e = .missing ∨ review check_0bf31ff8f023_21 e = .prohibited) ↔
    conflict check_0bf31ff8f023_21 e := conflict_iff check_0bf31ff8f023_21 e
example : tests check_0bf31ff8f023_21 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第二十八条（节选）　确需移动的，应当征得设立该监测点的耕地质量管理工作机构同意，所需费用由提出移动的单位或者个人承担。
条件与规范方向核对
-/
def check_bfd734c6c040_28 : Rule :=
  ⟨"确需移动", .condition, "", .duty, "征得设立该监测点的耕地质量管理工作机构同意，所需费用由提出移动的单位或者个人承担"⟩
theorem rule_bfd734c6c040_28 (e : Evidence) :
    (review check_bfd734c6c040_28 e = .missing ∨ review check_bfd734c6c040_28 e = .prohibited) ↔
    conflict check_bfd734c6c040_28 e := conflict_iff check_bfd734c6c040_28 e
example : tests check_bfd734c6c040_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十八条（节选）　行政执法机关的领导成员在行政执法中因工作严重失误、失职，造成重大损失或者恶劣社会影响的，或者对重大事故负有领导责任的，应当引咎辞去领导职务。
条件与规范方向核对
-/
def check_5c25e84629db_48 : Rule :=
  ⟨"行政执法机关的领导成员在行政执法中因工作严重失误、失职，造成重大损失或者恶劣社会影响的，或者对重大事故负有领导责任", .condition, "", .duty, "引咎辞去领导职务"⟩
theorem rule_5c25e84629db_48 (e : Evidence) :
    (review check_5c25e84629db_48 e = .missing ∨ review check_5c25e84629db_48 e = .prohibited) ↔
    conflict check_5c25e84629db_48 e := conflict_iff check_5c25e84629db_48 e
example : tests check_5c25e84629db_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十条（节选）　根据国家规定需要寄件人出具身份证明或者提供有关书面凭证的，邮政企业、快递企业应当要求其出示有效身份证件或者提供有关书面凭证，核对无误后方可收寄。
条件与规范方向核对
-/
def check_2c9507505cfe_40 : Rule :=
  ⟨"根据国家规定需要寄件人出具身份证明或者提供有关书面凭证", .condition, "邮政企业、快递企业", .duty, "要求其出示有效身份证件或者提供有关书面凭证，核对无误后方可收寄"⟩
theorem rule_2c9507505cfe_40 (e : Evidence) :
    (review check_2c9507505cfe_40 e = .missing ∨ review check_2c9507505cfe_40 e = .prohibited) ↔
    conflict check_2c9507505cfe_40 e := conflict_iff check_2c9507505cfe_40 e
example : tests check_2c9507505cfe_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十七条（节选）　对经专门教育指导委员会评估适合转回普通学校就读的未成年学生，原决定机关决定将其转回普通学校的，其原所在学校不得拒绝接收。
条件与规范方向核对
-/
def check_cfc90dae5a2f_47 : Rule :=
  ⟨"对经专门教育指导委员会评估适合转回普通学校就读的未成年学生，原决定机关决定将其转回普通学校", .condition, "其原所在学校", .ban, "拒绝接收"⟩
theorem rule_cfc90dae5a2f_47 (e : Evidence) :
    (review check_cfc90dae5a2f_47 e = .missing ∨ review check_cfc90dae5a2f_47 e = .prohibited) ↔
    conflict check_cfc90dae5a2f_47 e := conflict_iff check_cfc90dae5a2f_47 e
example : tests check_cfc90dae5a2f_47 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十四条（节选）　人民检察院依法对未成年人重新犯罪预防工作进行监督，发现违法行为或者不当履职情形的，可以提出检察建议或者启动相关监督程序。
条件与规范方向核对
-/
def check_cfc90dae5a2f_54 : Rule :=
  ⟨"人民检察院依法对未成年人重新犯罪预防工作进行监督，发现违法行为或者不当履职情形", .condition, "", .option, "提出检察建议或者启动相关监督程序"⟩
theorem rule_cfc90dae5a2f_54 (e : Evidence) :
    (review check_cfc90dae5a2f_54 e = .missing ∨ review check_cfc90dae5a2f_54 e = .prohibited) ↔
    conflict check_cfc90dae5a2f_54 e := conflict_iff check_cfc90dae5a2f_54 e
example : tests check_cfc90dae5a2f_54 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十三条（节选）　高速公路企业项目法人违反特许经营协议以及其他双方约定，造成高速公路项目不能满足开工条件、资金不能及时足额到位、工程不能按期进展、高速公路不能如期投入使用等严重后果又不请求解除特许经营协议的，省人民政府有权撤回特许经营权。
条件与规范方向核对
-/
def check_b3ba3e7c2f82_43 : Rule :=
  ⟨"高速公路企业项目法人违反特许经营协议以及其他双方约定，造成高速公路项目不能满足开工条件、资金不能及时足额到位、工程不能按期进展、高速公路不能如期投入使用等严重后果又不请求解除特许经营协议", .condition, "省人民政府", .right, "撤回特许经营权"⟩
theorem rule_b3ba3e7c2f82_43 (e : Evidence) :
    (review check_b3ba3e7c2f82_43 e = .missing ∨ review check_b3ba3e7c2f82_43 e = .prohibited) ↔
    conflict check_b3ba3e7c2f82_43 e := conflict_iff check_b3ba3e7c2f82_43 e
example : tests check_b3ba3e7c2f82_43 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
