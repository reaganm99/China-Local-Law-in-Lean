import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十二条（节选）　违反本条例，侵害消费者人身、财产权利的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_cb23beb2c0ac_22 : Rule :=
  ⟨"违反本条例，侵害消费者人身、财产权利", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_cb23beb2c0ac_22 (e : Evidence) :
    (review check_cb23beb2c0ac_22 e = .missing ∨ review check_cb23beb2c0ac_22 e = .prohibited) ↔
    conflict check_cb23beb2c0ac_22 e := conflict_iff check_cb23beb2c0ac_22 e
example : tests check_cb23beb2c0ac_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十八条（节选）　申请不动产登记的民营经济组织不符合登记条件的，有关部门应当按照各自职责主动帮助民营经济组织补齐登记材料或者依法作出处理，不动产登记机构根据不动产权属来源证明材料、不动产权属证书以及有关部门处理的证明等材料为民营经济组织依法办理不动产登记。
条件与规范方向核对
-/
def check_80aaaaa7d9dc_18 : Rule :=
  ⟨"申请不动产登记的民营经济组织不符合登记条件", .condition, "有关部门", .duty, "按照各自职责主动帮助民营经济组织补齐登记材料或者依法作出处理，不动产登记机构根据不动产权属来源证明材料、不动产权属证书以及有关部门处理的证明等材料为民营经济组织依法办理不动产登记"⟩
theorem rule_80aaaaa7d9dc_18 (e : Evidence) :
    (review check_80aaaaa7d9dc_18 e = .missing ∨ review check_80aaaaa7d9dc_18 e = .prohibited) ↔
    conflict check_80aaaaa7d9dc_18 e := conflict_iff check_80aaaaa7d9dc_18 e
example : tests check_80aaaaa7d9dc_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十一条（节选）　噪声污染防治设施未经验收或者验收不合格的，建设项目不得投入生产或者使用。
条件与规范方向核对
-/
def check_eddb072bf372_11 : Rule :=
  ⟨"噪声污染防治设施未经验收或者验收不合格", .condition, "建设项目", .ban, "投入生产或者使用"⟩
theorem rule_eddb072bf372_11 (e : Evidence) :
    (review check_eddb072bf372_11 e = .missing ∨ review check_eddb072bf372_11 e = .prohibited) ↔
    conflict check_eddb072bf372_11 e := conflict_iff check_eddb072bf372_11 e
example : tests check_eddb072bf372_11 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第十七条（节选）　国有土地使用权划拨或者出让后，任何单位和个人都不得擅自更改容积率。
事项发生阶段核对
-/
def check_65f26fa73389_17 : Rule :=
  ⟨"国有土地使用权划拨或者出让", .after, "任何单位和个人都", .ban, "擅自更改容积率"⟩
theorem rule_65f26fa73389_17 (e : Evidence) :
    (review check_65f26fa73389_17 e = .missing ∨ review check_65f26fa73389_17 e = .prohibited) ↔
    conflict check_65f26fa73389_17 e := conflict_iff check_65f26fa73389_17 e
example : tests check_65f26fa73389_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .prohibited] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十八条（节选）　因客观条件限制无法补建或者改变建（构）筑物使用性质，导致原有配建的停车设施达不到规定标准的，应当就近择地另建或者采取其他措施予以补救。
条件与规范方向核对
-/
def check_6ed75a1ca7b4_18 : Rule :=
  ⟨"因客观条件限制无法补建或者改变建（构）筑物使用性质，导致原有配建的停车设施达不到规定标准", .condition, "", .duty, "就近择地另建或者采取其他措施予以补救"⟩
theorem rule_6ed75a1ca7b4_18 (e : Evidence) :
    (review check_6ed75a1ca7b4_18 e = .missing ∨ review check_6ed75a1ca7b4_18 e = .prohibited) ↔
    conflict check_6ed75a1ca7b4_18 e := conflict_iff check_6ed75a1ca7b4_18 e
example : tests check_6ed75a1ca7b4_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十二条（节选）　从事矿产资源开发需要配套建设地质环境保护工程的，配套工程的设计、施工和验收应当与主体工程的设计、施工和验收同时进行。
条件与规范方向核对
-/
def check_c77d50ab62f6_12 : Rule :=
  ⟨"从事矿产资源开发需要配套建设地质环境保护工程", .condition, "配套工程的设计、施工和验收", .duty, "与主体工程的设计、施工和验收同时进行"⟩
theorem rule_c77d50ab62f6_12 (e : Evidence) :
    (review check_c77d50ab62f6_12 e = .missing ∨ review check_c77d50ab62f6_12 e = .prohibited) ↔
    conflict check_c77d50ab62f6_12 e := conflict_iff check_c77d50ab62f6_12 e
example : tests check_c77d50ab62f6_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第九条（节选）　有独立生活能力的成年子女要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_1d737ae02982_9 : Rule :=
  ⟨"有独立生活能力的成年子女要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_1d737ae02982_9 (e : Evidence) :
    (review check_1d737ae02982_9 e = .missing ∨ review check_1d737ae02982_9 e = .prohibited) ↔
    conflict check_1d737ae02982_9 e := conflict_iff check_1d737ae02982_9 e
example : tests check_1d737ae02982_9 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第十四条（节选）　用人单位实行产权制度改革的，职工安置方案应当经职工（代表）大会讨论通过后实施。
条件与规范方向核对
-/
def check_429bfc4bafa0_14 : Rule :=
  ⟨"用人单位实行产权制度改革", .condition, "职工安置方案", .duty, "经职工（代表）大会讨论通过后实施"⟩
theorem rule_429bfc4bafa0_14 (e : Evidence) :
    (review check_429bfc4bafa0_14 e = .missing ∨ review check_429bfc4bafa0_14 e = .prohibited) ↔
    conflict check_429bfc4bafa0_14 e := conflict_iff check_429bfc4bafa0_14 e
example : tests check_429bfc4bafa0_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十六条（节选）　情节严重的，可以由工商行政管理部门吊销营业执照。
条件与规范方向核对
-/
def check_8cf206011961_36 : Rule :=
  ⟨"情节严重", .condition, "", .option, "由工商行政管理部门吊销营业执照"⟩
theorem rule_8cf206011961_36 (e : Evidence) :
    (review check_8cf206011961_36 e = .missing ∨ review check_8cf206011961_36 e = .prohibited) ↔
    conflict check_8cf206011961_36 e := conflict_iff check_8cf206011961_36 e
example : tests check_8cf206011961_36 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
