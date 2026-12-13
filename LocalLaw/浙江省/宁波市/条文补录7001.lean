import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十六条（节选）　不按照规定出具发票或者使用其他票据的，停车人有权拒付。
条件与规范方向核对
-/
def check_26dac7a75827_26 : Rule :=
  ⟨"不按照规定出具发票或者使用其他票据", .condition, "停车人", .right, "拒付"⟩
theorem rule_26dac7a75827_26 (e : Evidence) :
    (review check_26dac7a75827_26 e = .missing ∨ review check_26dac7a75827_26 e = .prohibited) ↔
    conflict check_26dac7a75827_26 e := conflict_iff check_26dac7a75827_26 e
example : tests check_26dac7a75827_26 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十九条（节选）　宁波市国家机关及其工作人员违法行使职权侵犯台湾同胞投资者的合法权益造成损害的，台湾同胞投资者可以依照《中华人民共和国国家赔偿法》的规定请求取得国家赔偿。
条件与规范方向核对
-/
def check_3009c9eba3c9_29 : Rule :=
  ⟨"宁波市国家机关及其工作人员违法行使职权侵犯台湾同胞投资者的合法权益造成损害", .condition, "台湾同胞投资者", .option, "依照《中华人民共和国国家赔偿法》的规定请求取得国家赔偿"⟩
theorem rule_3009c9eba3c9_29 (e : Evidence) :
    (review check_3009c9eba3c9_29 e = .missing ∨ review check_3009c9eba3c9_29 e = .prohibited) ↔
    conflict check_3009c9eba3c9_29 e := conflict_iff check_3009c9eba3c9_29 e
example : tests check_3009c9eba3c9_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十九条（节选）　居（村）民委员会、业主委员会和物业服务企业发现本区域内有违法建设行为的，应当予以劝阻，并及时报告有关部门或者镇（乡）人民政府、街道办事处。
条件与规范方向核对
-/
def check_b3a1bd18e58b_59 : Rule :=
  ⟨"居（村）民委员会、业主委员会和物业服务企业发现本区域内有违法建设行为", .condition, "", .duty, "予以劝阻，并及时报告有关部门或者镇（乡）人民政府、街道办事处"⟩
theorem rule_b3a1bd18e58b_59 (e : Evidence) :
    (review check_b3a1bd18e58b_59 e = .missing ∨ review check_b3a1bd18e58b_59 e = .prohibited) ↔
    conflict check_b3a1bd18e58b_59 e := conflict_iff check_b3a1bd18e58b_59 e
example : tests check_b3a1bd18e58b_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第十六条（节选）　地名命名后，在项目建设施工前、施工过程中因开发建设主体发生变更需要变更住宅区、楼宇名称，或者存在法律、法规规定的其他情形的，可以依法申请更名。
条件与规范方向核对
-/
def check_f0863ea7d5ca_16 : Rule :=
  ⟨"地名命名后，在项目建设施工前、施工过程中因开发建设主体发生变更需要变更住宅区、楼宇名称，或者存在法律、法规规定的其他情形", .condition, "", .option, "依法申请更名"⟩
theorem rule_f0863ea7d5ca_16 (e : Evidence) :
    (review check_f0863ea7d5ca_16 e = .missing ∨ review check_f0863ea7d5ca_16 e = .prohibited) ↔
    conflict check_f0863ea7d5ca_16 e := conflict_iff check_f0863ea7d5ca_16 e
example : tests check_f0863ea7d5ca_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十三条（节选）　征地补偿安置公告发布后，被补偿人应当在公告载明的期限内，持不动产权属证明和户口簿、居民身份证等材料，向市、区（县、市）人民政府指定的部门、机构或者拟征收土地所在的镇（乡）人民政府、街道办事处办理补偿登记。
事项发生阶段核对
-/
def check_1c9aab94460e_13 : Rule :=
  ⟨"征地补偿安置公告发布", .after, "被补偿人", .duty, "在公告载明的期限内，持不动产权属证明和户口簿、居民身份证等材料，向市、区（县、市）人民政府指定的部门、机构或者拟征收土地所在的镇（乡）人民政府、街道办事处办理补偿登记"⟩
theorem rule_1c9aab94460e_13 (e : Evidence) :
    (review check_1c9aab94460e_13 e = .missing ∨ review check_1c9aab94460e_13 e = .prohibited) ↔
    conflict check_1c9aab94460e_13 e := conflict_iff check_1c9aab94460e_13 e
example : tests check_1c9aab94460e_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十一条（节选）　职业院校、企业违反有关规定，侵害实习学生、教师合法权益的，应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_e16403980e23_21 : Rule :=
  ⟨"职业院校、企业违反有关规定，侵害实习学生、教师合法权益", .condition, "", .duty, "依法承担相应的法律责任"⟩
theorem rule_e16403980e23_21 (e : Evidence) :
    (review check_e16403980e23_21 e = .missing ∨ review check_e16403980e23_21 e = .prohibited) ↔
    conflict check_e16403980e23_21 e := conflict_iff check_e16403980e23_21 e
example : tests check_e16403980e23_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十三条（节选）　自产自销承诺失实的，举办者有权拒绝其进入自产自销专用摊位进行交易。
条件与规范方向核对
-/
def check_e4bc445c2a98_13 : Rule :=
  ⟨"自产自销承诺失实", .condition, "举办者", .right, "拒绝其进入自产自销专用摊位进行交易"⟩
theorem rule_e4bc445c2a98_13 (e : Evidence) :
    (review check_e4bc445c2a98_13 e = .missing ∨ review check_e4bc445c2a98_13 e = .prohibited) ↔
    conflict check_e4bc445c2a98_13 e := conflict_iff check_e4bc445c2a98_13 e
example : tests check_e4bc445c2a98_13 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
