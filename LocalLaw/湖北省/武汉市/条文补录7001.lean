import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十三条（节选）　本市城镇居民最低生活保障家庭、低收入家庭职工首次使用住房公积金贷款的，其父母、子女可以提取本人住房公积金账户内的存储余额帮助其偿还住房公积金贷款。
条件与规范方向核对
-/
def check_e181b4e11718_13 : Rule :=
  ⟨"本市城镇居民最低生活保障家庭、低收入家庭职工首次使用住房公积金贷款", .condition, "其父母、子女", .option, "提取本人住房公积金账户内的存储余额帮助其偿还住房公积金贷款"⟩
theorem rule_e181b4e11718_13 (e : Evidence) :
    (review check_e181b4e11718_13 e = .missing ∨ review check_e181b4e11718_13 e = .prohibited) ↔
    conflict check_e181b4e11718_13 e := conflict_iff check_e181b4e11718_13 e
example : tests check_e181b4e11718_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十三条（节选）　以专利权入股的，专利权人应当从其股份所得中提取不低于３０％的收益给付职务发明人或者设计人。
条件与规范方向核对
-/
def check_fdfd0380d46d_13 : Rule :=
  ⟨"以专利权入股", .condition, "专利权人", .duty, "从其股份所得中提取不低于３０％的收益给付职务发明人或者设计人"⟩
theorem rule_fdfd0380d46d_13 (e : Evidence) :
    (review check_fdfd0380d46d_13 e = .missing ∨ review check_fdfd0380d46d_13 e = .prohibited) ↔
    conflict check_fdfd0380d46d_13 e := conflict_iff check_fdfd0380d46d_13 e
example : tests check_fdfd0380d46d_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十条（节选）　无法满足现行规范、标准的，实施主体应当在保障建筑结构安全、有利于保护利用和改造后不低于现状条件的标准前提下，在施工图报审前组织开展专家论证。
条件与规范方向核对
-/
def check_88e8154fb0b1_40 : Rule :=
  ⟨"无法满足现行规范、标准", .condition, "实施主体", .duty, "在保障建筑结构安全、有利于保护利用和改造后不低于现状条件的标准前提下，在施工图报审前组织开展专家论证"⟩
theorem rule_88e8154fb0b1_40 (e : Evidence) :
    (review check_88e8154fb0b1_40 e = .missing ∨ review check_88e8154fb0b1_40 e = .prohibited) ↔
    conflict check_88e8154fb0b1_40 e := conflict_iff check_88e8154fb0b1_40 e
example : tests check_88e8154fb0b1_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十条（节选）　经各方协商同意拆迁的，拆迁人应当对被拆迁的建筑物、构筑物予以重建或者依法给予补偿。
条件与规范方向核对
-/
def check_95f689ff31a6_30 : Rule :=
  ⟨"经各方协商同意拆迁", .condition, "拆迁人", .duty, "对被拆迁的建筑物、构筑物予以重建或者依法给予补偿"⟩
theorem rule_95f689ff31a6_30 (e : Evidence) :
    (review check_95f689ff31a6_30 e = .missing ∨ review check_95f689ff31a6_30 e = .prohibited) ↔
    conflict check_95f689ff31a6_30 e := conflict_iff check_95f689ff31a6_30 e
example : tests check_95f689ff31a6_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十五条（节选）　特殊情况下的审计项目，报本级工会经审会主任批准后，可以直接持审计通知书实施审计。
事项发生阶段核对
-/
def check_c6bac84f89d1_35 : Rule :=
  ⟨"特殊情况下的审计项目，报本级工会经审会主任批准", .after, "", .option, "直接持审计通知书实施审计"⟩
theorem rule_c6bac84f89d1_35 (e : Evidence) :
    (review check_c6bac84f89d1_35 e = .missing ∨ review check_c6bac84f89d1_35 e = .prohibited) ↔
    conflict check_c6bac84f89d1_35 e := conflict_iff check_c6bac84f89d1_35 e
example : tests check_c6bac84f89d1_35 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第二十一条（节选）　在主要道路两侧和景观区域临街新建、改建建筑物的，应当按照城市容貌标准，选用绿篱、花坛（池）、草坪或者透景、半透景的围墙、栅栏等作为分界，并保持整洁、美观。
条件与规范方向核对
-/
def check_9ac0f760eb03_21 : Rule :=
  ⟨"在主要道路两侧和景观区域临街新建、改建建筑物", .condition, "", .duty, "按照城市容貌标准，选用绿篱、花坛（池）、草坪或者透景、半透景的围墙、栅栏等作为分界，并保持整洁、美观"⟩
theorem rule_9ac0f760eb03_21 (e : Evidence) :
    (review check_9ac0f760eb03_21 e = .missing ∨ review check_9ac0f760eb03_21 e = .prohibited) ↔
    conflict check_9ac0f760eb03_21 e := conflict_iff check_9ac0f760eb03_21 e
example : tests check_9ac0f760eb03_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十九条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_382b34c31b66_19 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_382b34c31b66_19 (e : Evidence) :
    (review check_382b34c31b66_19 e = .missing ∨ review check_382b34c31b66_19 e = .prohibited) ↔
    conflict check_382b34c31b66_19 e := conflict_iff check_382b34c31b66_19 e
example : tests check_382b34c31b66_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十二条（节选）　不履行或者不当履行本条例规定职责的，单位和个人有权进行批评和投诉。
条件与规范方向核对
-/
def check_5d0326d43d71_42 : Rule :=
  ⟨"不履行或者不当履行本条例规定职责", .condition, "单位和个人", .right, "进行批评和投诉"⟩
theorem rule_5d0326d43d71_42 (e : Evidence) :
    (review check_5d0326d43d71_42 e = .missing ∨ review check_5d0326d43d71_42 e = .prohibited) ↔
    conflict check_5d0326d43d71_42 e := conflict_iff check_5d0326d43d71_42 e
example : tests check_5d0326d43d71_42 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十四条（节选）　未成年人合法权益受到侵犯时，本人有权直接或者通过监护人向侵权人所在单位、侵权发生地的有关部门和未成年人保护综合服务平台投诉或者请求保护。
事项发生阶段核对
-/
def check_486b456528a5_54 : Rule :=
  ⟨"未成年人合法权益受到侵犯", .during, "本人", .right, "直接或者通过监护人向侵权人所在单位、侵权发生地的有关部门和未成年人保护综合服务平台投诉或者请求保护"⟩
theorem rule_486b456528a5_54 (e : Evidence) :
    (review check_486b456528a5_54 e = .missing ∨ review check_486b456528a5_54 e = .prohibited) ↔
    conflict check_486b456528a5_54 e := conflict_iff check_486b456528a5_54 e
example : tests check_486b456528a5_54 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .exercised, .wrongPhase] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十六条（节选）　精神障碍者在家康复的，其监护人和家庭成员应当创造有利于康复的家庭环境，在生活等方面给予必要的照顾，增强其生活自理和社会适应能力。
条件与规范方向核对
-/
def check_61745e5b11f8_36 : Rule :=
  ⟨"精神障碍者在家康复", .condition, "其监护人和家庭成员", .duty, "创造有利于康复的家庭环境，在生活等方面给予必要的照顾，增强其生活自理和社会适应能力"⟩
theorem rule_61745e5b11f8_36 (e : Evidence) :
    (review check_61745e5b11f8_36 e = .missing ∨ review check_61745e5b11f8_36 e = .prohibited) ↔
    conflict check_61745e5b11f8_36 e := conflict_iff check_61745e5b11f8_36 e
example : tests check_61745e5b11f8_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十五条（节选）　捐献人死亡后，遗体捐献执行人应当按照遗体捐献登记表中约定的时限通知原登记机构，并持捐献人死亡证明和遗体捐献登记表、遗体捐献卡等资料与原登记机构签订捐献遗体交接协议书，原登记机构向遗体捐献执行人颁发遗体捐献纪念证书。
事项发生阶段核对
-/
def check_40e4c52f193b_15 : Rule :=
  ⟨"捐献人死亡", .after, "遗体捐献执行人", .duty, "按照遗体捐献登记表中约定的时限通知原登记机构，并持捐献人死亡证明和遗体捐献登记表、遗体捐献卡等资料与原登记机构签订捐献遗体交接协议书，原登记机构向遗体捐献执行人颁发遗体捐献纪念证书"⟩
theorem rule_40e4c52f193b_15 (e : Evidence) :
    (review check_40e4c52f193b_15 e = .missing ∨ review check_40e4c52f193b_15 e = .prohibited) ↔
    conflict check_40e4c52f193b_15 e := conflict_iff check_40e4c52f193b_15 e
example : tests check_40e4c52f193b_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
