import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第七条（节选）　市人民代表大会常务委员会全体会议、联组会议审议重大事项议案或报告时，提案人可以就议案的有关问题作补充说明。
事项发生阶段核对
-/
def check_946038493011_7 : Rule :=
  ⟨"市人民代表大会常务委员会全体会议、联组会议审议重大事项议案或报告", .during, "提案人", .option, "就议案的有关问题作补充说明"⟩
theorem rule_946038493011_7 (e : Evidence) :
    (review check_946038493011_7 e = .missing ∨ review check_946038493011_7 e = .prohibited) ↔
    conflict check_946038493011_7 e := conflict_iff check_946038493011_7 e
example : tests check_946038493011_7 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十七条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_76cfd516c917_57 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_76cfd516c917_57 (e : Evidence) :
    (review check_76cfd516c917_57 e = .missing ∨ review check_76cfd516c917_57 e = .prohibited) ↔
    conflict check_76cfd516c917_57 e := conflict_iff check_76cfd516c917_57 e
example : tests check_76cfd516c917_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第二十九条（节选）　市、县（市、区）人民政府农业农村主管部门依法对动物、动物产品进行隔离、留验、补检、处理时，货主或者承运人应当予以配合。
事项发生阶段核对
-/
def check_6db6170ec30e_29 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门依法对动物、动物产品进行隔离、留验、补检、处理", .during, "货主或者承运人", .duty, "予以配合"⟩
theorem rule_6db6170ec30e_29 (e : Evidence) :
    (review check_6db6170ec30e_29 e = .missing ∨ review check_6db6170ec30e_29 e = .prohibited) ↔
    conflict check_6db6170ec30e_29 e := conflict_iff check_6db6170ec30e_29 e
example : tests check_6db6170ec30e_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十三条（节选）　各专业地下管线入廊后，原单独或者联合设置的地下管线应当予以拆除或者报废。
事项发生阶段核对
-/
def check_95e8e9156565_43 : Rule :=
  ⟨"各专业地下管线入廊", .after, "原单独或者联合设置的地下管线", .duty, "予以拆除或者报废"⟩
theorem rule_95e8e9156565_43 (e : Evidence) :
    (review check_95e8e9156565_43 e = .missing ∨ review check_95e8e9156565_43 e = .prohibited) ↔
    conflict check_95e8e9156565_43 e := conflict_iff check_95e8e9156565_43 e
example : tests check_95e8e9156565_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十九条（节选）　在汛期或者发生其他特殊情况时，排水户应当服从市城市排水主管部门的统一调度，按照要求排放污水。
事项发生阶段核对
-/
def check_67c417e9b154_39 : Rule :=
  ⟨"在汛期或者发生其他特殊情况", .during, "排水户", .duty, "服从市城市排水主管部门的统一调度，按照要求排放污水"⟩
theorem rule_67c417e9b154_39 (e : Evidence) :
    (review check_67c417e9b154_39 e = .missing ∨ review check_67c417e9b154_39 e = .prohibited) ↔
    conflict check_67c417e9b154_39 e := conflict_iff check_67c417e9b154_39 e
example : tests check_67c417e9b154_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十六条（节选）　受让人需要转让国有土地使用权的，转让国有土地使用权时不得改变规定的规划设计条件。
条件与规范方向核对
-/
def check_177735afc76c_26 : Rule :=
  ⟨"受让人需要转让国有土地使用权", .condition, "转让国有土地使用权时", .ban, "改变规定的规划设计条件"⟩
theorem rule_177735afc76c_26 (e : Evidence) :
    (review check_177735afc76c_26 e = .missing ∨ review check_177735afc76c_26 e = .prohibited) ↔
    conflict check_177735afc76c_26 e := conflict_iff check_177735afc76c_26 e
example : tests check_177735afc76c_26 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十七条（节选）　如因特殊原因确需改变规划设计条件的，应当报规划主管部门批准，并重新签订土地使用权出让合同后方可实施。
条件与规范方向核对
-/
def check_177735afc76c_27 : Rule :=
  ⟨"如因特殊原因确需改变规划设计条件", .condition, "", .duty, "报规划主管部门批准，并重新签订土地使用权出让合同后方可实施"⟩
theorem rule_177735afc76c_27 (e : Evidence) :
    (review check_177735afc76c_27 e = .missing ∨ review check_177735afc76c_27 e = .prohibited) ↔
    conflict check_177735afc76c_27 e := conflict_iff check_177735afc76c_27 e
example : tests check_177735afc76c_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第四十七条（节选）　客运出租汽车经营权使用期限届满并依据本条例规定申请继续从事客运出租汽车经营的，可以优先取得客运出租汽车经营权。
条件与规范方向核对
-/
def check_3d90e3285a65_47 : Rule :=
  ⟨"客运出租汽车经营权使用期限届满并依据本条例规定申请继续从事客运出租汽车经营", .condition, "", .option, "优先取得客运出租汽车经营权"⟩
theorem rule_3d90e3285a65_47 (e : Evidence) :
    (review check_3d90e3285a65_47 e = .missing ∨ review check_3d90e3285a65_47 e = .prohibited) ↔
    conflict check_3d90e3285a65_47 e := conflict_iff check_3d90e3285a65_47 e
example : tests check_3d90e3285a65_47 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十九条（节选）　户外广告设施阵地使用期间，因公共利益需要，需临时发布公益性广告的，设置人应当按照与规划行政部门的约定发布。
条件与规范方向核对
-/
def check_ade98f2ce3fb_19 : Rule :=
  ⟨"户外广告设施阵地使用期间，因公共利益需要，需临时发布公益性广告", .condition, "设置人", .duty, "按照与规划行政部门的约定发布"⟩
theorem rule_ade98f2ce3fb_19 (e : Evidence) :
    (review check_ade98f2ce3fb_19 e = .missing ∨ review check_ade98f2ce3fb_19 e = .prohibited) ↔
    conflict check_ade98f2ce3fb_19 e := conflict_iff check_ade98f2ce3fb_19 e
example : tests check_ade98f2ce3fb_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
