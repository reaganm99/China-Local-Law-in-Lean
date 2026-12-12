import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十九条（节选）　禁止在盲道、消防通道、医疗救护通道、公共建筑附近的疏散通道等区域停放车辆。
直接禁止行为
-/
def check_c0ab153d938a_29 : Rule := ⟨.direct, "", "", "在盲道、消防通道、医疗救护通道、公共建筑附近的疏散通道等区域停放车辆"⟩
theorem rule_c0ab153d938a_29 (e : Evidence) :
    review check_c0ab153d938a_29 e = .conflict ↔ conflictFacts check_c0ab153d938a_29 e :=
  conflict_iff check_c0ab153d938a_29 e
example : tests check_c0ab153d938a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十九条（节选）　任何单位和个人，不得侵占、损坏水资源监测设施。
直接禁止行为
-/
def check_df5ebb7a5476_19 : Rule := ⟨.direct, "任何单位和个人，", "", "侵占、损坏水资源监测设施"⟩
theorem rule_df5ebb7a5476_19 (e : Evidence) :
    review check_df5ebb7a5476_19 e = .conflict ↔ conflictFacts check_df5ebb7a5476_19 e :=
  conflict_iff check_df5ebb7a5476_19 e
example : tests check_df5ebb7a5476_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十一条（节选）　任何单位或者个人不得私自转让取水权；
直接禁止行为
-/
def check_df5ebb7a5476_21 : Rule := ⟨.direct, "任何单位或者个人", "", "私自转让取水权"⟩
theorem rule_df5ebb7a5476_21 (e : Evidence) :
    review check_df5ebb7a5476_21 e = .conflict ↔ conflictFacts check_df5ebb7a5476_21 e :=
  conflict_iff check_df5ebb7a5476_21 e
example : tests check_df5ebb7a5476_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十四条（节选）　任何单位或者个人，不得擅自将勘探孔变更为水源井。
擅自行为限制
-/
def check_df5ebb7a5476_24 : Rule := ⟨.unilateral, "任何单位或者个人，", "擅自", "将勘探孔变更为水源井"⟩
theorem rule_df5ebb7a5476_24 (e : Evidence) :
    review check_df5ebb7a5476_24 e = .conflict ↔ conflictFacts check_df5ebb7a5476_24 e :=
  conflict_iff check_df5ebb7a5476_24 e
example : tests check_df5ebb7a5476_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十一条（节选）　禁止任何单位和个人毁林、毁草开垦。
直接禁止行为
-/
def check_c433522ff25f_11 : Rule := ⟨.direct, "", "", "任何单位和个人毁林、毁草开垦"⟩
theorem rule_c433522ff25f_11 (e : Evidence) :
    review check_c433522ff25f_11 e = .conflict ↔ conflictFacts check_c433522ff25f_11 e :=
  conflict_iff check_c433522ff25f_11 e
example : tests check_c433522ff25f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十二条（节选）　禁止在水土流失重点预防区和重点治理区从事铲草皮、挖树兜或者滥挖甘草、麻黄等破坏植被的活动。
直接禁止行为
-/
def check_c433522ff25f_12 : Rule := ⟨.direct, "", "", "在水土流失重点预防区和重点治理区从事铲草皮、挖树兜或者滥挖甘草、麻黄等破坏植被的活动"⟩
theorem rule_c433522ff25f_12 (e : Evidence) :
    review check_c433522ff25f_12 e = .conflict ↔ conflictFacts check_c433522ff25f_12 e :=
  conflict_iff check_c433522ff25f_12 e
example : tests check_c433522ff25f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十三条（节选）　禁止在水土流失严重、生态脆弱区域从事可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_c433522ff25f_13 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱区域从事可能造成水土流失的生产建设活动"⟩
theorem rule_c433522ff25f_13 (e : Evidence) :
    review check_c433522ff25f_13 e = .conflict ↔ conflictFacts check_c433522ff25f_13 e :=
  conflict_iff check_c433522ff25f_13 e
example : tests check_c433522ff25f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十九条（节选）　水土保持补偿费专项用于水土流失预防和治理，任何单位和个人不得截留、挤占和挪用。
直接禁止行为
-/
def check_c433522ff25f_29 : Rule := ⟨.direct, "水土保持补偿费专项用于水土流失预防和治理，任何单位和个人", "", "截留、挤占和挪用"⟩
theorem rule_c433522ff25f_29 (e : Evidence) :
    review check_c433522ff25f_29 e = .conflict ↔ conflictFacts check_c433522ff25f_29 e :=
  conflict_iff check_c433522ff25f_29 e
example : tests check_c433522ff25f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十八条（节选）　禁止利用有毒有害的废弃物做肥料；
直接禁止行为
-/
def check_f9920f949fbf_18 : Rule := ⟨.direct, "", "", "利用有毒有害的废弃物做肥料"⟩
theorem rule_f9920f949fbf_18 (e : Evidence) :
    review check_f9920f949fbf_18 e = .conflict ↔ conflictFacts check_f9920f949fbf_18 e :=
  conflict_iff check_f9920f949fbf_18 e
example : tests check_f9920f949fbf_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第二十一条（节选）　在城市建成区内，任何单位和个人不得向雨水收集口和雨水管道排放或者倾倒污水、污物、垃圾、危险废物。
直接禁止行为
-/
def check_f9920f949fbf_21 : Rule := ⟨.direct, "在城市建成区内，任何单位和个人", "", "向雨水收集口和雨水管道排放或者倾倒污水、污物、垃圾、危险废物"⟩
theorem rule_f9920f949fbf_21 (e : Evidence) :
    review check_f9920f949fbf_21 e = .conflict ↔ conflictFacts check_f9920f949fbf_21 e :=
  conflict_iff check_f9920f949fbf_21 e
example : tests check_f9920f949fbf_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十二条（节选）　不得擅自围垦围占河道、围库（湖）造地、围占水库（湖）水域和人工水道。
擅自行为限制
-/
def check_18b4a453138b_22 : Rule := ⟨.unilateral, "", "擅自", "围垦围占河道、围库（湖）造地、围占水库（湖）水域和人工水道"⟩
theorem rule_18b4a453138b_22 (e : Evidence) :
    review check_18b4a453138b_22 e = .conflict ↔ conflictFacts check_18b4a453138b_22 e :=
  conflict_iff check_18b4a453138b_22 e
example : tests check_18b4a453138b_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十九条（节选）　在上述河段，禁止从事开山采石、采矿、开荒等危及山体稳定的活动。
直接禁止行为
-/
def check_18b4a453138b_29 : Rule := ⟨.direct, "在上述河段，", "", "从事开山采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_18b4a453138b_29 (e : Evidence) :
    review check_18b4a453138b_29 e = .conflict ↔ conflictFacts check_18b4a453138b_29 e :=
  conflict_iff check_18b4a453138b_29 e
example : tests check_18b4a453138b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十条（节选）　禁止损毁、侵占堤防、护岸、闸坝等水工程建筑物和防汛、水文、水工观测、通信照明等设施。
直接禁止行为
-/
def check_18b4a453138b_30 : Rule := ⟨.direct, "", "", "损毁、侵占堤防、护岸、闸坝等水工程建筑物和防汛、水文、水工观测、通信照明等设施"⟩
theorem rule_18b4a453138b_30 (e : Evidence) :
    review check_18b4a453138b_30 e = .conflict ↔ conflictFacts check_18b4a453138b_30 e :=
  conflict_iff check_18b4a453138b_30 e
example : tests check_18b4a453138b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第十三条（节选）　其他单位和个人不得擅自制作、使用或者摘除保护标志、标识。
擅自行为限制
-/
def check_f835dac31e6c_13 : Rule := ⟨.unilateral, "其他单位和个人", "擅自", "制作、使用或者摘除保护标志、标识"⟩
theorem rule_f835dac31e6c_13 (e : Evidence) :
    review check_f835dac31e6c_13 e = .conflict ↔ conflictFacts check_f835dac31e6c_13 e :=
  conflict_iff check_f835dac31e6c_13 e
example : tests check_f835dac31e6c_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十一条（节选）　禁止擅自移动或者损毁界桩、标牌等禁牧休牧标志。
擅自行为限制
-/
def check_8d38ffc76a67_11 : Rule := ⟨.unilateral, "", "擅自", "移动或者损毁界桩、标牌等禁牧休牧标志"⟩
theorem rule_8d38ffc76a67_11 (e : Evidence) :
    review check_8d38ffc76a67_11 e = .conflict ↔ conflictFacts check_8d38ffc76a67_11 e :=
  conflict_iff check_8d38ffc76a67_11 e
example : tests check_8d38ffc76a67_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第九条（节选）　预留的供热设施建设用地或者空间，任何单位和个人不得擅自占用、变更位置或者改变用途。
擅自行为限制
-/
def check_a3c4bd92e616_9 : Rule := ⟨.unilateral, "预留的供热设施建设用地或者空间，任何单位和个人", "擅自", "占用、变更位置或者改变用途"⟩
theorem rule_a3c4bd92e616_9 (e : Evidence) :
    review check_a3c4bd92e616_9 e = .conflict ↔ conflictFacts check_a3c4bd92e616_9 e :=
  conflict_iff check_a3c4bd92e616_9 e
example : tests check_a3c4bd92e616_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
