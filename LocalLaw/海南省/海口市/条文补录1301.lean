import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十九条（节选）　公园管理机构（单位）不得将政府投资建设公园的亭、台、楼、阁等园林建筑以租赁、承包、买断等形式转交营利性组织或者个人经营；
直接禁止行为
-/
def check_91a3e2e534f7_29 : Rule := ⟨.direct, "公园管理机构（单位）", "", "将政府投资建设公园的亭、台、楼、阁等园林建筑以租赁、承包、买断等形式转交营利性组织或者个人经营"⟩
theorem rule_91a3e2e534f7_29 (e : Evidence) :
    review check_91a3e2e534f7_29 e = .conflict ↔ conflictFacts check_91a3e2e534f7_29 e :=
  conflict_iff check_91a3e2e534f7_29 e
example : tests check_91a3e2e534f7_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十八条（节选）　禁止携带禁养犬只等动物进入公园。
直接禁止行为
-/
def check_91a3e2e534f7_38 : Rule := ⟨.direct, "", "", "携带禁养犬只等动物进入公园"⟩
theorem rule_91a3e2e534f7_38 (e : Evidence) :
    review check_91a3e2e534f7_38 e = .conflict ↔ conflictFacts check_91a3e2e534f7_38 e :=
  conflict_iff check_91a3e2e534f7_38 e
example : tests check_91a3e2e534f7_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第十四条（节选）　本市行政区域内禁止单位饲养犬只。
直接禁止行为
-/
def check_46551f9efa12_14 : Rule := ⟨.direct, "本市行政区域内", "", "单位饲养犬只"⟩
theorem rule_46551f9efa12_14 (e : Evidence) :
    review check_46551f9efa12_14 e = .conflict ↔ conflictFacts check_46551f9efa12_14 e :=
  conflict_iff check_46551f9efa12_14 e
example : tests check_46551f9efa12_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第九条（节选）　禁止无出租汽车经营资格证、车辆运营证和驾驶员客运资格证从事出租汽车客运活动。
直接禁止行为
-/
def check_eb2336caf7cb_9 : Rule := ⟨.direct, "", "", "无出租汽车经营资格证、车辆运营证和驾驶员客运资格证从事出租汽车客运活动"⟩
theorem rule_eb2336caf7cb_9 (e : Evidence) :
    review check_eb2336caf7cb_9 e = .conflict ↔ conflictFacts check_eb2336caf7cb_9 e :=
  conflict_iff check_eb2336caf7cb_9 e
example : tests check_eb2336caf7cb_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十四条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_c6b1965e2153_14 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_c6b1965e2153_14 (e : Evidence) :
    review check_c6b1965e2153_14 e = .conflict ↔ conflictFacts check_c6b1965e2153_14 e :=
  conflict_iff check_c6b1965e2153_14 e
example : tests check_c6b1965e2153_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十七条（节选）　未依法编制和批准控制性详细规划地段的建设用地，不得核定或者提出规划条件。
直接禁止行为
-/
def check_bfbbf9ab7d58_37 : Rule := ⟨.direct, "未依法编制和批准控制性详细规划地段的建设用地，", "", "核定或者提出规划条件"⟩
theorem rule_bfbbf9ab7d58_37 (e : Evidence) :
    review check_bfbbf9ab7d58_37 e = .conflict ↔ conflictFacts check_bfbbf9ab7d58_37 e :=
  conflict_iff check_bfbbf9ab7d58_37 e
example : tests check_bfbbf9ab7d58_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十八条（节选）　任何单位和个人非经法定程序不得擅自变更国有土地使用权出让合同或者建设用地规划许可证已经确定的规划条件。
擅自行为限制
-/
def check_bfbbf9ab7d58_38 : Rule := ⟨.unilateral, "任何单位和个人非经法定程序", "擅自", "变更国有土地使用权出让合同或者建设用地规划许可证已经确定的规划条件"⟩
theorem rule_bfbbf9ab7d58_38 (e : Evidence) :
    review check_bfbbf9ab7d58_38 e = .conflict ↔ conflictFacts check_bfbbf9ab7d58_38 e :=
  conflict_iff check_bfbbf9ab7d58_38 e
example : tests check_bfbbf9ab7d58_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第十五条（节选）　纳入统一管理和监督的公交客运场站，不得擅自改变使用性质。
擅自行为限制
-/
def check_11d0d8697cc2_15 : Rule := ⟨.unilateral, "纳入统一管理和监督的公交客运场站，", "擅自", "改变使用性质"⟩
theorem rule_11d0d8697cc2_15 (e : Evidence) :
    review check_11d0d8697cc2_15 e = .conflict ↔ conflictFacts check_11d0d8697cc2_15 e :=
  conflict_iff check_11d0d8697cc2_15 e
example : tests check_11d0d8697cc2_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十条（节选）　靠近城市水体或者容易造成城市水体污染的地段、交通要道口及转弯处不得开设专业洗车场。
直接禁止行为
-/
def check_383742da7f32_30 : Rule := ⟨.direct, "靠近城市水体或者容易造成城市水体污染的地段、交通要道口及转弯处", "", "开设专业洗车场"⟩
theorem rule_383742da7f32_30 (e : Evidence) :
    review check_383742da7f32_30 e = .conflict ↔ conflictFacts check_383742da7f32_30 e :=
  conflict_iff check_383742da7f32_30 e
example : tests check_383742da7f32_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第九条（节选）　禁止从楼房和各种车辆上向外吐痰、倒水、抛丢废弃物等。
直接禁止行为
-/
def check_e38fa7fd1a7f_9 : Rule := ⟨.direct, "", "", "从楼房和各种车辆上向外吐痰、倒水、抛丢废弃物等"⟩
theorem rule_e38fa7fd1a7f_9 (e : Evidence) :
    review check_e38fa7fd1a7f_9 e = .conflict ↔ conflictFacts check_e38fa7fd1a7f_9 e :=
  conflict_iff check_e38fa7fd1a7f_9 e
example : tests check_e38fa7fd1a7f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第十条（节选）　禁止任何单位和个人向海、河、湖、沟等水域岸坡、水面倾倒垃圾。
直接禁止行为
-/
def check_e38fa7fd1a7f_10 : Rule := ⟨.direct, "", "", "任何单位和个人向海、河、湖、沟等水域岸坡、水面倾倒垃圾"⟩
theorem rule_e38fa7fd1a7f_10 (e : Evidence) :
    review check_e38fa7fd1a7f_10 e = .conflict ↔ conflictFacts check_e38fa7fd1a7f_10 e :=
  conflict_iff check_e38fa7fd1a7f_10 e
example : tests check_e38fa7fd1a7f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十六条（节选）　禁止占用城市主干路作为集贸市场或者其他经营场所。
直接禁止行为
-/
def check_49e1a0e23cd7_36 : Rule := ⟨.direct, "", "", "占用城市主干路作为集贸市场或者其他经营场所"⟩
theorem rule_49e1a0e23cd7_36 (e : Evidence) :
    review check_49e1a0e23cd7_36 e = .conflict ↔ conflictFacts check_49e1a0e23cd7_36 e :=
  conflict_iff check_49e1a0e23cd7_36 e
example : tests check_49e1a0e23cd7_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第九条（节选）　厨房、卫生间、阳台和地下储藏室不得出租供人员居住。
直接禁止行为
-/
def check_817aa7a2d896_9 : Rule := ⟨.direct, "厨房、卫生间、阳台和地下储藏室", "", "出租供人员居住"⟩
theorem rule_817aa7a2d896_9 (e : Evidence) :
    review check_817aa7a2d896_9 e = .conflict ↔ conflictFacts check_817aa7a2d896_9 e :=
  conflict_iff check_817aa7a2d896_9 e
example : tests check_817aa7a2d896_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十二条（节选）　区房屋行政管理部门办理房屋租赁备案手续、为当事人提供服务，不得收取费用。
直接禁止行为
-/
def check_817aa7a2d896_22 : Rule := ⟨.direct, "区房屋行政管理部门办理房屋租赁备案手续、为当事人提供服务，", "", "收取费用"⟩
theorem rule_817aa7a2d896_22 (e : Evidence) :
    review check_817aa7a2d896_22 e = .conflict ↔ conflictFacts check_817aa7a2d896_22 e :=
  conflict_iff check_817aa7a2d896_22 e
example : tests check_817aa7a2d896_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十四条（节选）　路基土方填筑不得使用无防尘遮罩的粉碎设备。
直接禁止行为
-/
def check_11e05a88ce23_14 : Rule := ⟨.direct, "路基土方填筑", "", "使用无防尘遮罩的粉碎设备"⟩
theorem rule_11e05a88ce23_14 (e : Evidence) :
    review check_11e05a88ce23_14 e = .conflict ↔ conflictFacts check_11e05a88ce23_14 e :=
  conflict_iff check_11e05a88ce23_14 e
example : tests check_11e05a88ce23_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十八条（节选）　饮用水源地保护区内湿地的利用，不得影响饮用水源地功能的发挥。
直接禁止行为
-/
def check_0ce9a4b9a5e4_18 : Rule := ⟨.direct, "饮用水源地保护区内湿地的利用，", "", "影响饮用水源地功能的发挥"⟩
theorem rule_0ce9a4b9a5e4_18 (e : Evidence) :
    review check_0ce9a4b9a5e4_18 e = .conflict ↔ conflictFacts check_0ce9a4b9a5e4_18 e :=
  conflict_iff check_0ce9a4b9a5e4_18 e
example : tests check_0ce9a4b9a5e4_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十九条（节选）　禁止在湿地内从事炸鱼、毒鱼、电鱼、电蚯蚓等破坏湿地及其生态功能的行为。
直接禁止行为
-/
def check_0ce9a4b9a5e4_19 : Rule := ⟨.direct, "", "", "在湿地内从事炸鱼、毒鱼、电鱼、电蚯蚓等破坏湿地及其生态功能的行为"⟩
theorem rule_0ce9a4b9a5e4_19 (e : Evidence) :
    review check_0ce9a4b9a5e4_19 e = .conflict ↔ conflictFacts check_0ce9a4b9a5e4_19 e :=
  conflict_iff check_0ce9a4b9a5e4_19 e
example : tests check_0ce9a4b9a5e4_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第七条（节选）　严禁无证或者超越资质等级承担勘察设计、施工和监理任务。
直接禁止行为
-/
def check_a85441047056_7 : Rule := ⟨.direct, "", "", "无证或者超越资质等级承担勘察设计、施工和监理任务"⟩
theorem rule_a85441047056_7 (e : Evidence) :
    review check_a85441047056_7 e = .conflict ↔ conflictFacts check_a85441047056_7 e :=
  conflict_iff check_a85441047056_7 e
example : tests check_a85441047056_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十五条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾分类处置设施、场所；
擅自行为限制
-/
def check_3275fa3ccb9d_15 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除生活垃圾分类处置设施、场所"⟩
theorem rule_3275fa3ccb9d_15 (e : Evidence) :
    review check_3275fa3ccb9d_15 e = .conflict ↔ conflictFacts check_3275fa3ccb9d_15 e :=
  conflict_iff check_3275fa3ccb9d_15 e
example : tests check_3275fa3ccb9d_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十四条（节选）　禁止驾驶电动自行车、超标电动自行车在道路上逆向行驶。
直接禁止行为
-/
def check_c6156c519629_34 : Rule := ⟨.direct, "", "", "驾驶电动自行车、超标电动自行车在道路上逆向行驶"⟩
theorem rule_c6156c519629_34 (e : Evidence) :
    review check_c6156c519629_34 e = .conflict ↔ conflictFacts check_c6156c519629_34 e :=
  conflict_iff check_c6156c519629_34 e
example : tests check_c6156c519629_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十八条（节选）　禁止使用电动自行车、超标电动自行车进行营业性旅客运输。
直接禁止行为
-/
def check_c6156c519629_38 : Rule := ⟨.direct, "", "", "使用电动自行车、超标电动自行车进行营业性旅客运输"⟩
theorem rule_c6156c519629_38 (e : Evidence) :
    review check_c6156c519629_38 e = .conflict ↔ conflictFacts check_c6156c519629_38 e :=
  conflict_iff check_c6156c519629_38 e
example : tests check_c6156c519629_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
