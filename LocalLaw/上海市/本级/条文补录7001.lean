import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十六条（节选）　当事人对价格监督检查机构以及其他有关部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的有关规定，申请复议或者提起诉讼。
条件与规范方向核对
-/
def check_af5ba4684db7_36 : Rule :=
  ⟨"当事人对价格监督检查机构以及其他有关部门的具体行政行为不服", .condition, "", .option, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的有关规定，申请复议或者提起诉讼"⟩
theorem rule_af5ba4684db7_36 (e : Evidence) :
    (review check_af5ba4684db7_36 e = .missing ∨ review check_af5ba4684db7_36 e = .prohibited) ↔
    conflict check_af5ba4684db7_36 e := conflict_iff check_af5ba4684db7_36 e
example : tests check_af5ba4684db7_36 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十九条（节选）　本市企业法人出现《中华人民共和国企业破产法》规定的清理债务、重整情形的，企业董事、高级管理人员应当忠实、勤勉履行职责，及时采取合理措施，避免企业状况继续恶化和财产减损。
条件与规范方向核对
-/
def check_9f983cac7d49_89 : Rule :=
  ⟨"本市企业法人出现《中华人民共和国企业破产法》规定的清理债务、重整情形", .condition, "企业董事、高级管理人员", .duty, "忠实、勤勉履行职责，及时采取合理措施，避免企业状况继续恶化和财产减损"⟩
theorem rule_9f983cac7d49_89 (e : Evidence) :
    (review check_9f983cac7d49_89 e = .missing ∨ review check_9f983cac7d49_89 e = .prohibited) ↔
    conflict check_9f983cac7d49_89 e := conflict_iff check_9f983cac7d49_89 e
example : tests check_9f983cac7d49_89 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第三十二条（节选）　业主委员会委员人数不足但超过半数的，业主大会可以补选业主委员会委员。
条件与规范方向核对
-/
def check_8951bc663b8b_32 : Rule :=
  ⟨"业主委员会委员人数不足但超过半数", .condition, "业主大会", .option, "补选业主委员会委员"⟩
theorem rule_8951bc663b8b_32 (e : Evidence) :
    (review check_8951bc663b8b_32 e = .missing ∨ review check_8951bc663b8b_32 e = .prohibited) ↔
    conflict check_8951bc663b8b_32 e := conflict_iff check_8951bc663b8b_32 e
example : tests check_8951bc663b8b_32 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第五十四条（节选）　本条例施行前经营者已经从事线路营运的，应当向市交通行政管理部门办理取得线路经营权的手续。
条件与规范方向核对
-/
def check_af824487afce_54 : Rule :=
  ⟨"本条例施行前经营者已经从事线路营运", .condition, "", .duty, "向市交通行政管理部门办理取得线路经营权的手续"⟩
theorem rule_af824487afce_54 (e : Evidence) :
    (review check_af824487afce_54 e = .missing ∨ review check_af824487afce_54 e = .prohibited) ↔
    conflict check_af824487afce_54 e := conflict_iff check_af824487afce_54 e
example : tests check_af824487afce_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十九条（节选）　游乐设施项目竣工后，须经技术监督管理部门验收的，应当验收合格方可使用，并定期维修保养。
条件与规范方向核对
-/
def check_90f9289fdf52_19 : Rule :=
  ⟨"游乐设施项目竣工后，须经技术监督管理部门验收", .condition, "", .duty, "验收合格方可使用，并定期维修保养"⟩
theorem rule_90f9289fdf52_19 (e : Evidence) :
    (review check_90f9289fdf52_19 e = .missing ∨ review check_90f9289fdf52_19 e = .prohibited) ↔
    conflict check_90f9289fdf52_19 e := conflict_iff check_90f9289fdf52_19 e
example : tests check_90f9289fdf52_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第十八条（节选）　《养犬登记证》、犬牌损毁或者遗失的，养犬人可以到办证机构申请补发。
条件与规范方向核对
-/
def check_bd4abe27c286_18 : Rule :=
  ⟨"《养犬登记证》、犬牌损毁或者遗失", .condition, "养犬人", .option, "到办证机构申请补发"⟩
theorem rule_bd4abe27c286_18 (e : Evidence) :
    (review check_bd4abe27c286_18 e = .missing ∨ review check_bd4abe27c286_18 e = .prohibited) ↔
    conflict check_bd4abe27c286_18 e := conflict_iff check_bd4abe27c286_18 e
example : tests check_bd4abe27c286_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四十二条（节选）　投诉超过标准收费的，受理单位查实后可以对投诉者奖励。
条件与规范方向核对
-/
def check_b73823c17155_42 : Rule :=
  ⟨"投诉超过标准收费", .condition, "受理单位查实后", .option, "对投诉者奖励"⟩
theorem rule_b73823c17155_42 (e : Evidence) :
    (review check_b73823c17155_42 e = .missing ∨ review check_b73823c17155_42 e = .prohibited) ↔
    conflict check_b73823c17155_42 e := conflict_iff check_b73823c17155_42 e
example : tests check_b73823c17155_42 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第五十条（节选）　当事人对行政行为不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者向人民法院起诉。
条件与规范方向核对
-/
def check_b73823c17155_50 : Rule :=
  ⟨"当事人对行政行为不服", .condition, "", .option, "按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者向人民法院起诉"⟩
theorem rule_b73823c17155_50 (e : Evidence) :
    (review check_b73823c17155_50 e = .missing ∨ review check_b73823c17155_50 e = .prohibited) ↔
    conflict check_b73823c17155_50 e := conflict_iff check_b73823c17155_50 e
example : tests check_b73823c17155_50 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十三条（节选）　市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见、回答询问。
事项发生阶段核对
-/
def check_46784262d050_73 : Rule :=
  ⟨"市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见、回答询问"⟩
theorem rule_46784262d050_73 (e : Evidence) :
    (review check_46784262d050_73 e = .missing ∨ review check_46784262d050_73 e = .prohibited) ↔
    conflict check_46784262d050_73 e := conflict_iff check_46784262d050_73 e
example : tests check_46784262d050_73 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十八条（节选）　非全日制劳动合同当事人未约定用工期限的，任何一方均可以随时通知对方终止劳动关系。
条件与规范方向核对
-/
def check_0c5515efa38c_48 : Rule :=
  ⟨"非全日制劳动合同当事人未约定用工期限", .condition, "任何一方均", .option, "随时通知对方终止劳动关系"⟩
theorem rule_0c5515efa38c_48 (e : Evidence) :
    (review check_0c5515efa38c_48 e = .missing ∨ review check_0c5515efa38c_48 e = .prohibited) ↔
    conflict check_0c5515efa38c_48 e := conflict_iff check_0c5515efa38c_48 e
example : tests check_0c5515efa38c_48 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十一条（节选）　用人单位使用非全日制劳动者，在劳动过程中造成劳动者工伤或者患职业病的，应当承担相应责任。
条件与规范方向核对
-/
def check_0c5515efa38c_51 : Rule :=
  ⟨"用人单位使用非全日制劳动者，在劳动过程中造成劳动者工伤或者患职业病", .condition, "", .duty, "承担相应责任"⟩
theorem rule_0c5515efa38c_51 (e : Evidence) :
    (review check_0c5515efa38c_51 e = .missing ∨ review check_0c5515efa38c_51 e = .prohibited) ↔
    conflict check_0c5515efa38c_51 e := conflict_iff check_0c5515efa38c_51 e
example : tests check_0c5515efa38c_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第六十一条（节选）　本条例实施前已经履行的劳动合同，当时的地方性法规、市人民政府的规章对劳动合同当事人的义务有明确规定的，本条例实施后，劳动合同当事人应当继续执行；
事项发生阶段核对
-/
def check_0c5515efa38c_61 : Rule :=
  ⟨"本条例实施前已经履行的劳动合同，当时的地方性法规、市人民政府的规章对劳动合同当事人的义务有明确规定的，本条例实施", .after, "劳动合同当事人", .duty, "继续执行"⟩
theorem rule_0c5515efa38c_61 (e : Evidence) :
    (review check_0c5515efa38c_61 e = .missing ∨ review check_0c5515efa38c_61 e = .prohibited) ↔
    conflict check_0c5515efa38c_61 e := conflict_iff check_0c5515efa38c_61 e
example : tests check_0c5515efa38c_61 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十九条（节选）　当事人对具体行政行为不服的，可以按《行政复议条例》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起诉讼。
条件与规范方向核对
-/
def check_e8af45c92c0a_29 : Rule :=
  ⟨"当事人对具体行政行为不服", .condition, "", .option, "按《行政复议条例》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起诉讼"⟩
theorem rule_e8af45c92c0a_29 (e : Evidence) :
    (review check_e8af45c92c0a_29 e = .missing ∨ review check_e8af45c92c0a_29 e = .prohibited) ↔
    conflict check_e8af45c92c0a_29 e := conflict_iff check_e8af45c92c0a_29 e
example : tests check_e8af45c92c0a_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十二条（节选）　本条例第十一条规定的格式条款，提供方要求听证的，市场监督管理部门应当组织听证。
条件与规范方向核对
-/
def check_c6cf1b4271b6_12 : Rule :=
  ⟨"本条例第十一条规定的格式条款，提供方要求听证", .condition, "市场监督管理部门", .duty, "组织听证"⟩
theorem rule_c6cf1b4271b6_12 (e : Evidence) :
    (review check_c6cf1b4271b6_12 e = .missing ∨ review check_c6cf1b4271b6_12 e = .prohibited) ↔
    conflict check_c6cf1b4271b6_12 e := conflict_iff check_c6cf1b4271b6_12 e
example : tests check_c6cf1b4271b6_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十六条（节选）　提供方违反本条例第六条、第七条、第八条规定，侵害消费者合法权益的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_c6cf1b4271b6_16 : Rule :=
  ⟨"提供方违反本条例第六条、第七条、第八条规定，侵害消费者合法权益", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_c6cf1b4271b6_16 (e : Evidence) :
    (review check_c6cf1b4271b6_16 e = .missing ∨ review check_c6cf1b4271b6_16 e = .prohibited) ↔
    conflict check_c6cf1b4271b6_16 e := conflict_iff check_c6cf1b4271b6_16 e
example : tests check_c6cf1b4271b6_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二十二条（节选）　地方金融管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反国家和本市监管要求的行为或者存在其他风险隐患的，可以采取监管谈话、责令公开说明、责令定期报告、出示风险预警函、通报批评、责令改正等措施。
条件与规范方向核对
-/
def check_973b23b2ff80_22 : Rule :=
  ⟨"地方金融管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反国家和本市监管要求的行为或者存在其他风险隐患", .condition, "", .option, "采取监管谈话、责令公开说明、责令定期报告、出示风险预警函、通报批评、责令改正等措施"⟩
theorem rule_973b23b2ff80_22 (e : Evidence) :
    (review check_973b23b2ff80_22 e = .missing ∨ review check_973b23b2ff80_22 e = .prohibited) ↔
    conflict check_973b23b2ff80_22 e := conflict_iff check_973b23b2ff80_22 e
example : tests check_973b23b2ff80_22 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十条（节选）　已经纳入防治设施布设方案的采灌井停止开采地下水的，采灌井的使用者可以将采灌井移交市水务行政管理部门，作为回灌井使用；
条件与规范方向核对
-/
def check_655bb45f217c_20 : Rule :=
  ⟨"已经纳入防治设施布设方案的采灌井停止开采地下水", .condition, "采灌井的使用者", .option, "将采灌井移交市水务行政管理部门，作为回灌井使用"⟩
theorem rule_655bb45f217c_20 (e : Evidence) :
    (review check_655bb45f217c_20 e = .missing ∨ review check_655bb45f217c_20 e = .prohibited) ↔
    conflict check_655bb45f217c_20 e := conflict_iff check_655bb45f217c_20 e
example : tests check_655bb45f217c_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十四条（节选）　对扩大开放领域需要国家层面立法保障的，本市应当加强与国家有关部门的沟通，建议对有关法律、行政法规、国务院决定以及部门规章等进行调整适用。
条件与规范方向核对
-/
def check_c9d2e14e3855_14 : Rule :=
  ⟨"对扩大开放领域需要国家层面立法保障", .condition, "本市", .duty, "加强与国家有关部门的沟通，建议对有关法律、行政法规、国务院决定以及部门规章等进行调整适用"⟩
theorem rule_c9d2e14e3855_14 (e : Evidence) :
    (review check_c9d2e14e3855_14 e = .missing ∨ review check_c9d2e14e3855_14 e = .prohibited) ↔
    conflict check_c9d2e14e3855_14 e := conflict_iff check_c9d2e14e3855_14 e
example : tests check_c9d2e14e3855_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零三条（节选）　市或者区人民政府对排污单位作出责令停业、关闭决定的，以及市或者区生态环境部门对排污单位作出责令停产整治决定的，供电单位应当予以配合，停止对排污单位供电。
条件与规范方向核对
-/
def check_8cf39f0bccc5_103 : Rule :=
  ⟨"市或者区人民政府对排污单位作出责令停业、关闭决定的，以及市或者区生态环境部门对排污单位作出责令停产整治决定", .condition, "供电单位", .duty, "予以配合，停止对排污单位供电"⟩
theorem rule_8cf39f0bccc5_103 (e : Evidence) :
    (review check_8cf39f0bccc5_103 e = .missing ∨ review check_8cf39f0bccc5_103 e = .prohibited) ↔
    conflict check_8cf39f0bccc5_103 e := conflict_iff check_8cf39f0bccc5_103 e
example : tests check_8cf39f0bccc5_103 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十条（节选）　发生违反义务教育法律、法规的重大事件，妨碍本市义务教育实施，造成重大社会影响的，负有领导责任的人民政府或者教育行政部门负责人应当引咎辞职。
条件与规范方向核对
-/
def check_3cfef4b3db1f_10 : Rule :=
  ⟨"发生违反义务教育法律、法规的重大事件，妨碍本市义务教育实施，造成重大社会影响", .condition, "负有领导责任的人民政府或者教育行政部门负责人", .duty, "引咎辞职"⟩
theorem rule_3cfef4b3db1f_10 (e : Evidence) :
    (review check_3cfef4b3db1f_10 e = .missing ∨ review check_3cfef4b3db1f_10 e = .prohibited) ↔
    conflict check_3cfef4b3db1f_10 e := conflict_iff check_3cfef4b3db1f_10 e
example : tests check_3cfef4b3db1f_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第二十一条（节选）　违反本办法有关规定，不按照国家有关规范和标准使用国家通用语言文字的，公民可以提出批评和建议。
条件与规范方向核对
-/
def check_073535fbf1cb_21 : Rule :=
  ⟨"违反本办法有关规定，不按照国家有关规范和标准使用国家通用语言文字", .condition, "公民", .option, "提出批评和建议"⟩
theorem rule_073535fbf1cb_21 (e : Evidence) :
    (review check_073535fbf1cb_21 e = .missing ∨ review check_073535fbf1cb_21 e = .prohibited) ↔
    conflict check_073535fbf1cb_21 e := conflict_iff check_073535fbf1cb_21 e
example : tests check_073535fbf1cb_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十三条（节选）　侵害归侨、侨眷合法权益，造成归侨、侨眷财产损失或者其他损害的，应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_ddbce27c6e02_33 : Rule :=
  ⟨"侵害归侨、侨眷合法权益，造成归侨、侨眷财产损失或者其他损害", .condition, "", .duty, "依法承担相应的法律责任"⟩
theorem rule_ddbce27c6e02_33 (e : Evidence) :
    (review check_ddbce27c6e02_33 e = .missing ∨ review check_ddbce27c6e02_33 e = .prohibited) ↔
    conflict check_ddbce27c6e02_33 e := conflict_iff check_ddbce27c6e02_33 e
example : tests check_ddbce27c6e02_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第十条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_4984a0d410fb_10 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_4984a0d410fb_10 (e : Evidence) :
    (review check_4984a0d410fb_10 e = .missing ∨ review check_4984a0d410fb_10 e = .prohibited) ↔
    conflict check_4984a0d410fb_10 e := conflict_iff check_4984a0d410fb_10 e
example : tests check_4984a0d410fb_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第四十条（节选）　因施工单位的原因致使建设工程质量不符合约定的，发包人有权请求施工单位在合理期限内无偿修理或者返工、改建。
条件与规范方向核对
-/
def check_d7062fcb715b_40 : Rule :=
  ⟨"因施工单位的原因致使建设工程质量不符合约定", .condition, "发包人", .right, "请求施工单位在合理期限内无偿修理或者返工、改建"⟩
theorem rule_d7062fcb715b_40 (e : Evidence) :
    (review check_d7062fcb715b_40 e = .missing ∨ review check_d7062fcb715b_40 e = .prohibited) ↔
    conflict check_d7062fcb715b_40 e := conflict_iff check_d7062fcb715b_40 e
example : tests check_d7062fcb715b_40 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十四条（节选）　按照前两款规定变更受托人或者信托事项的，应当按照国家有关规定办理重新备案或者变更手续。
条件与规范方向核对
-/
def check_c72788648042_34 : Rule :=
  ⟨"按照前两款规定变更受托人或者信托事项", .condition, "", .duty, "按照国家有关规定办理重新备案或者变更手续"⟩
theorem rule_c72788648042_34 (e : Evidence) :
    (review check_c72788648042_34 e = .missing ∨ review check_c72788648042_34 e = .prohibited) ↔
    conflict check_c72788648042_34 e := conflict_iff check_c72788648042_34 e
example : tests check_c72788648042_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十七条（节选）　当事人对科学技术行政部门或者其他行政部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
条件与规范方向核对
-/
def check_2c0142faf49a_27 : Rule :=
  ⟨"当事人对科学技术行政部门或者其他行政部门的具体行政行为不服", .condition, "", .option, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼"⟩
theorem rule_2c0142faf49a_27 (e : Evidence) :
    (review check_2c0142faf49a_27 e = .missing ∨ review check_2c0142faf49a_27 e = .prohibited) ↔
    conflict check_2c0142faf49a_27 e := conflict_iff check_2c0142faf49a_27 e
example : tests check_2c0142faf49a_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第五十条（节选）　当事人对卫生行政部门的具体行政行为不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件与规范方向核对
-/
def check_014077948906_50 : Rule :=
  ⟨"当事人对卫生行政部门的具体行政行为不服", .condition, "", .option, "按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_014077948906_50 (e : Evidence) :
    (review check_014077948906_50 e = .missing ∨ review check_014077948906_50 e = .prohibited) ↔
    conflict check_014077948906_50 e := conflict_iff check_014077948906_50 e
example : tests check_014077948906_50 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十六条（节选）　人民法院裁定批准重整计划后，重整企业或者管理人可以根据人民法院的裁定书在金融信息基础数据库中添加信息主体声明，及时反映企业重整进展。
事项发生阶段核对
-/
def check_c452535b2b0c_66 : Rule :=
  ⟨"人民法院裁定批准重整计划", .after, "重整企业或者管理人", .option, "根据人民法院的裁定书在金融信息基础数据库中添加信息主体声明，及时反映企业重整进展"⟩
theorem rule_c452535b2b0c_66 (e : Evidence) :
    (review check_c452535b2b0c_66 e = .missing ∨ review check_c452535b2b0c_66 e = .prohibited) ↔
    conflict check_c452535b2b0c_66 e := conflict_iff check_c452535b2b0c_66 e
example : tests check_c452535b2b0c_66 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十二条（节选）　违反本条例规定给他人造成损害的，应当赔偿损失，承担相应的民事责任。
条件与规范方向核对
-/
def check_8e8be50d9280_42 : Rule :=
  ⟨"违反本条例规定给他人造成损害", .condition, "", .duty, "赔偿损失，承担相应的民事责任"⟩
theorem rule_8e8be50d9280_42 (e : Evidence) :
    (review check_8e8be50d9280_42 e = .missing ∨ review check_8e8be50d9280_42 e = .prohibited) ↔
    conflict check_8e8be50d9280_42 e := conflict_iff check_8e8be50d9280_42 e
example : tests check_8e8be50d9280_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四十二条（节选）　当事人对市测绘管理部门的具体行政行为不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件与规范方向核对
-/
def check_8babb139263a_42 : Rule :=
  ⟨"当事人对市测绘管理部门的具体行政行为不服", .condition, "", .option, "按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_8babb139263a_42 (e : Evidence) :
    (review check_8babb139263a_42 e = .missing ∨ review check_8babb139263a_42 e = .prohibited) ↔
    conflict check_8babb139263a_42 e := conflict_iff check_8babb139263a_42 e
example : tests check_8babb139263a_42 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十条（节选）　罢免区和乡镇人民代表大会代表时，原选区应当重新核对选民名单，对选民变动情况进行补正，在表决罢免要求之日的两日以前予以公布。
事项发生阶段核对
-/
def check_a0cea540447a_10 : Rule :=
  ⟨"罢免区和乡镇人民代表大会代表", .during, "原选区", .duty, "重新核对选民名单，对选民变动情况进行补正，在表决罢免要求之日的两日以前予以公布"⟩
theorem rule_a0cea540447a_10 (e : Evidence) :
    (review check_a0cea540447a_10 e = .missing ∨ review check_a0cea540447a_10 e = .prohibited) ↔
    conflict check_a0cea540447a_10 e := conflict_iff check_a0cea540447a_10 e
example : tests check_a0cea540447a_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十条（节选）　补选代表时，代表候选人的名额可以多于应补选代表的名额，进行差额选举；
事项发生阶段核对
-/
def check_a0cea540447a_20 : Rule :=
  ⟨"补选代表", .during, "代表候选人的名额", .option, "多于应补选代表的名额，进行差额选举"⟩
theorem rule_a0cea540447a_20 (e : Evidence) :
    (review check_a0cea540447a_20 e = .missing ∨ review check_a0cea540447a_20 e = .prohibited) ↔
    conflict check_a0cea540447a_20 e := conflict_iff check_a0cea540447a_20 e
example : tests check_a0cea540447a_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十九条（节选）　职业学校、职业培训机构或者其他从事职业教育的单位、个人在职业教育活动中，侵害受教育者合法权益的，应当依法承担法律责任。
条件与规范方向核对
-/
def check_e2b9ecad8a81_69 : Rule :=
  ⟨"职业学校、职业培训机构或者其他从事职业教育的单位、个人在职业教育活动中，侵害受教育者合法权益", .condition, "", .duty, "依法承担法律责任"⟩
theorem rule_e2b9ecad8a81_69 (e : Evidence) :
    (review check_e2b9ecad8a81_69 e = .missing ∨ review check_e2b9ecad8a81_69 e = .prohibited) ↔
    conflict check_e2b9ecad8a81_69 e := conflict_iff check_e2b9ecad8a81_69 e
example : tests check_e2b9ecad8a81_69 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第四十一条（节选）　当事人对卫生行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
条件与规范方向核对
-/
def check_7e65e32e17f3_41 : Rule :=
  ⟨"当事人对卫生行政管理部门的具体行政行为不服", .condition, "", .option, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼"⟩
theorem rule_7e65e32e17f3_41 (e : Evidence) :
    (review check_7e65e32e17f3_41 e = .missing ∨ review check_7e65e32e17f3_41 e = .prohibited) ↔
    conflict check_7e65e32e17f3_41 e := conflict_iff check_7e65e32e17f3_41 e
example : tests check_7e65e32e17f3_41 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十九条（节选）　违反本条例第十五条第二款规定，拒绝或者拖延集体协商的，人力资源社会保障部门应当责令其改正。
条件与规范方向核对
-/
def check_1a6e6038a7bd_39 : Rule :=
  ⟨"违反本条例第十五条第二款规定，拒绝或者拖延集体协商", .condition, "人力资源社会保障部门", .duty, "责令其改正"⟩
theorem rule_1a6e6038a7bd_39 (e : Evidence) :
    (review check_1a6e6038a7bd_39 e = .missing ∨ review check_1a6e6038a7bd_39 e = .prohibited) ↔
    conflict check_1a6e6038a7bd_39 e := conflict_iff check_1a6e6038a7bd_39 e
example : tests check_1a6e6038a7bd_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十七条（节选）　当事人对市出版主管部门或者区主管音像制品的部门的具体行政行为不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件与规范方向核对
-/
def check_1b77d9107148_37 : Rule :=
  ⟨"当事人对市出版主管部门或者区主管音像制品的部门的具体行政行为不服", .condition, "", .option, "按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_1b77d9107148_37 (e : Evidence) :
    (review check_1b77d9107148_37 e = .missing ∨ review check_1b77d9107148_37 e = .prohibited) ↔
    conflict check_1b77d9107148_37 e := conflict_iff check_1b77d9107148_37 e
example : tests check_1b77d9107148_37 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第三十条（节选）　因标签、标志、说明书不符合食品安全标准而收回的，食品生产者在采取补救措施且能保证食品安全的情况下可以继续销售或者赠送；
条件与规范方向核对
-/
def check_aabc3adf7d85_30 : Rule :=
  ⟨"因标签、标志、说明书不符合食品安全标准而收回", .condition, "食品生产者在采取补救措施且能保证食品安全的情况下", .option, "继续销售或者赠送"⟩
theorem rule_aabc3adf7d85_30 (e : Evidence) :
    (review check_aabc3adf7d85_30 e = .missing ∨ review check_aabc3adf7d85_30 e = .prohibited) ↔
    conflict check_aabc3adf7d85_30 e := conflict_iff check_aabc3adf7d85_30 e
example : tests check_aabc3adf7d85_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
