import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十一条（节选）　体育专业技术人员资格证书不得伪造、涂改、出租、出借、买卖。
直接禁止行为
-/
def check_cb23beb2c0ac_11 : Rule := ⟨.direct, "体育专业技术人员资格证书", "", "伪造、涂改、出租、出借、买卖"⟩
theorem rule_cb23beb2c0ac_11 (e : Evidence) :
    review check_cb23beb2c0ac_11 e = .conflict ↔ conflictFacts check_cb23beb2c0ac_11 e :=
  conflict_iff check_cb23beb2c0ac_11 e
example : tests check_cb23beb2c0ac_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十六条（节选）　在经营活动中禁止使用高音喇叭、大功率音响器材或者采用其他持续反复发出高噪声的方法进行广告宣传、招揽顾客。
直接禁止行为
-/
def check_eddb072bf372_16 : Rule := ⟨.direct, "在经营活动中", "", "使用高音喇叭、大功率音响器材或者采用其他持续反复发出高噪声的方法进行广告宣传、招揽顾客"⟩
theorem rule_eddb072bf372_16 (e : Evidence) :
    review check_eddb072bf372_16 e = .conflict ↔ conflictFacts check_eddb072bf372_16 e :=
  conflict_iff check_eddb072bf372_16 e
example : tests check_eddb072bf372_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十八条（节选）　十八时至次日八时，禁止在已竣工交付使用的居民住宅楼内进行产生噪声、振动的装饰装修作业和家具加工。
直接禁止行为
-/
def check_eddb072bf372_18 : Rule := ⟨.direct, "十八时至次日八时，", "", "在已竣工交付使用的居民住宅楼内进行产生噪声、振动的装饰装修作业和家具加工"⟩
theorem rule_eddb072bf372_18 (e : Evidence) :
    review check_eddb072bf372_18 e = .conflict ↔ conflictFacts check_eddb072bf372_18 e :=
  conflict_iff check_eddb072bf372_18 e
example : tests check_eddb072bf372_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十二条（节选）　禁止噪声污染严重的工业企业向乡村居住区转移。
直接禁止行为
-/
def check_eddb072bf372_32 : Rule := ⟨.direct, "", "", "噪声污染严重的工业企业向乡村居住区转移"⟩
theorem rule_eddb072bf372_32 (e : Evidence) :
    review check_eddb072bf372_32 e = .conflict ↔ conflictFacts check_eddb072bf372_32 e :=
  conflict_iff check_eddb072bf372_32 e
example : tests check_eddb072bf372_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第十六条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_65f26fa73389_16 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_65f26fa73389_16 (e : Evidence) :
    review check_65f26fa73389_16 e = .conflict ↔ conflictFacts check_65f26fa73389_16 e :=
  conflict_iff check_65f26fa73389_16 e
example : tests check_65f26fa73389_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三十七条（节选）　消防用水设施实行专用，不得用于与消防和抢险救援工作无关的事项。
直接禁止行为
-/
def check_80292d0d0b18_37 : Rule := ⟨.direct, "消防用水设施实行专用，", "", "用于与消防和抢险救援工作无关的事项"⟩
theorem rule_80292d0d0b18_37 (e : Evidence) :
    review check_80292d0d0b18_37 e = .conflict ↔ conflictFacts check_80292d0d0b18_37 e :=
  conflict_iff check_80292d0d0b18_37 e
example : tests check_80292d0d0b18_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第八条（节选）　在已建成和规划建设的热电联产集中供热管网范围内，不得批准新建、扩建永久性锅炉。
直接禁止行为
-/
def check_8169b94bbb00_8 : Rule := ⟨.direct, "在已建成和规划建设的热电联产集中供热管网范围内，", "", "批准新建、扩建永久性锅炉"⟩
theorem rule_8169b94bbb00_8 (e : Evidence) :
    review check_8169b94bbb00_8 e = .conflict ↔ conflictFacts check_8169b94bbb00_8 e :=
  conflict_iff check_8169b94bbb00_8 e
example : tests check_8169b94bbb00_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第十三条（节选）　城市公共汽车线路运营权实行无偿授予，运营企业不得转让、出租或者变相转让、出租。
直接禁止行为
-/
def check_3b5b6e0a5ba0_13 : Rule := ⟨.direct, "城市公共汽车线路运营权实行无偿授予，运营企业", "", "转让、出租或者变相转让、出租"⟩
theorem rule_3b5b6e0a5ba0_13 (e : Evidence) :
    review check_3b5b6e0a5ba0_13 e = .conflict ↔ conflictFacts check_3b5b6e0a5ba0_13 e :=
  conflict_iff check_3b5b6e0a5ba0_13 e
example : tests check_3b5b6e0a5ba0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十一条（节选）　禁止在城市道路两侧利用建筑物、构筑物的挑檐、阳台、房屋外墙以及设施搭建建筑物、构筑物。
直接禁止行为
-/
def check_f03b27fc5762_11 : Rule := ⟨.direct, "", "", "在城市道路两侧利用建筑物、构筑物的挑檐、阳台、房屋外墙以及设施搭建建筑物、构筑物"⟩
theorem rule_f03b27fc5762_11 (e : Evidence) :
    review check_f03b27fc5762_11 e = .conflict ↔ conflictFacts check_f03b27fc5762_11 e :=
  conflict_iff check_f03b27fc5762_11 e
example : tests check_f03b27fc5762_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十九条（节选）　不得在露天公共停车场所和其他公共空地内停放、展示预售车辆。
直接禁止行为
-/
def check_f03b27fc5762_19 : Rule := ⟨.direct, "", "", "在露天公共停车场所和其他公共空地内停放、展示预售车辆"⟩
theorem rule_f03b27fc5762_19 (e : Evidence) :
    review check_f03b27fc5762_19 e = .conflict ↔ conflictFacts check_f03b27fc5762_19 e :=
  conflict_iff check_f03b27fc5762_19 e
example : tests check_f03b27fc5762_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十八条（节选）　任何单位和个人不得在城市建筑物、构筑物的立面、门窗或者路面、桥梁、护栏、电（灯）杆、树木以及其他设施和户外公共场所张贴、涂写或者刻画；
直接禁止行为
-/
def check_f03b27fc5762_28 : Rule := ⟨.direct, "任何单位和个人", "", "在城市建筑物、构筑物的立面、门窗或者路面、桥梁、护栏、电（灯）杆、树木以及其他设施和户外公共场所张贴、涂写或者刻画"⟩
theorem rule_f03b27fc5762_28 (e : Evidence) :
    review check_f03b27fc5762_28 e = .conflict ↔ conflictFacts check_f03b27fc5762_28 e :=
  conflict_iff check_f03b27fc5762_28 e
example : tests check_f03b27fc5762_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第二十四条（节选）　禁止占用快速路、主干路作为集贸市场。
直接禁止行为
-/
def check_2a502540e6cd_24 : Rule := ⟨.direct, "", "", "占用快速路、主干路作为集贸市场"⟩
theorem rule_2a502540e6cd_24 (e : Evidence) :
    review check_2a502540e6cd_24 e = .conflict ↔ conflictFacts check_2a502540e6cd_24 e :=
  conflict_iff check_2a502540e6cd_24 e
example : tests check_2a502540e6cd_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十四条（节选）　新建、改建、扩建的排水设施及管线，在建成后验收前排水户不得私自连接使用。
直接禁止行为
-/
def check_dab99ad0a425_14 : Rule := ⟨.direct, "新建、改建、扩建的排水设施及管线，在建成后验收前排水户", "", "私自连接使用"⟩
theorem rule_dab99ad0a425_14 (e : Evidence) :
    review check_dab99ad0a425_14 e = .conflict ↔ conflictFacts check_dab99ad0a425_14 e :=
  conflict_iff check_dab99ad0a425_14 e
example : tests check_dab99ad0a425_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十九条（节选）　污水排入排水管网许可证不得伪造、涂改、出借和转让。
直接禁止行为
-/
def check_dab99ad0a425_19 : Rule := ⟨.direct, "污水排入排水管网许可证", "", "伪造、涂改、出借和转让"⟩
theorem rule_dab99ad0a425_19 (e : Evidence) :
    review check_dab99ad0a425_19 e = .conflict ↔ conflictFacts check_dab99ad0a425_19 e :=
  conflict_iff check_dab99ad0a425_19 e
example : tests check_dab99ad0a425_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十五条（节选）　禁止在排水设施管理范围内挖掘、取土或者在排水暗渠上方堆放沙石泥土等重物质材料。
直接禁止行为
-/
def check_dab99ad0a425_25 : Rule := ⟨.direct, "", "", "在排水设施管理范围内挖掘、取土或者在排水暗渠上方堆放沙石泥土等重物质材料"⟩
theorem rule_dab99ad0a425_25 (e : Evidence) :
    review check_dab99ad0a425_25 e = .conflict ↔ conflictFacts check_dab99ad0a425_25 e :=
  conflict_iff check_dab99ad0a425_25 e
example : tests check_dab99ad0a425_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第七条（节选）　父母及其他监护人不得迫使、放任义务教育阶段的未成年人失学、辍学；
直接禁止行为
-/
def check_010531181eae_7 : Rule := ⟨.direct, "父母及其他监护人", "", "迫使、放任义务教育阶段的未成年人失学、辍学"⟩
theorem rule_010531181eae_7 (e : Evidence) :
    review check_010531181eae_7 e = .conflict ↔ conflictFacts check_010531181eae_7 e :=
  conflict_iff check_010531181eae_7 e
example : tests check_010531181eae_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十九条（节选）　中小学校园周边200米范围内不得设置营业性歌舞娱乐场所、互联网上网服务营业场所、营业性电子游戏场所、酒吧以及法律法规规定的其他不适宜未成年人活动的场所。
直接禁止行为
-/
def check_010531181eae_19 : Rule := ⟨.direct, "中小学校园周边200米范围内", "", "设置营业性歌舞娱乐场所、互联网上网服务营业场所、营业性电子游戏场所、酒吧以及法律法规规定的其他不适宜未成年人活动的场所"⟩
theorem rule_010531181eae_19 (e : Evidence) :
    review check_010531181eae_19 e = .conflict ↔ conflictFacts check_010531181eae_19 e :=
  conflict_iff check_010531181eae_19 e
example : tests check_010531181eae_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十条（节选）　任何单位或者个人，不得擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物。
擅自行为限制
-/
def check_6de4a3562e15_10 : Rule := ⟨.unilateral, "任何单位或者个人，", "擅自", "捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物"⟩
theorem rule_6de4a3562e15_10 (e : Evidence) :
    review check_6de4a3562e15_10 e = .conflict ↔ conflictFacts check_6de4a3562e15_10 e :=
  conflict_iff check_6de4a3562e15_10 e
example : tests check_6de4a3562e15_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十四条（节选）　禁止擅自改变林地用途；
擅自行为限制
-/
def check_6de4a3562e15_14 : Rule := ⟨.unilateral, "", "擅自", "改变林地用途"⟩
theorem rule_6de4a3562e15_14 (e : Evidence) :
    review check_6de4a3562e15_14 e = .conflict ↔ conflictFacts check_6de4a3562e15_14 e :=
  conflict_iff check_6de4a3562e15_14 e
example : tests check_6de4a3562e15_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十四条（节选）　禁止携带封建迷信丧葬用品进入医院、殡仪馆、公墓。
直接禁止行为
-/
def check_7540a8dd8169_14 : Rule := ⟨.direct, "", "", "携带封建迷信丧葬用品进入医院、殡仪馆、公墓"⟩
theorem rule_7540a8dd8169_14 (e : Evidence) :
    review check_7540a8dd8169_14 e = .conflict ↔ conflictFacts check_7540a8dd8169_14 e :=
  conflict_iff check_7540a8dd8169_14 e
example : tests check_7540a8dd8169_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十六条（节选）　禁止骨灰装棺埋葬。
直接禁止行为
-/
def check_7540a8dd8169_16 : Rule := ⟨.direct, "", "", "骨灰装棺埋葬"⟩
theorem rule_7540a8dd8169_16 (e : Evidence) :
    review check_7540a8dd8169_16 e = .conflict ↔ conflictFacts check_7540a8dd8169_16 e :=
  conflict_iff check_7540a8dd8169_16 e
example : tests check_7540a8dd8169_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十七条（节选）　殡仪服务人员不得刁难丧户、向丧户索取钱物。
直接禁止行为
-/
def check_7540a8dd8169_17 : Rule := ⟨.direct, "殡仪服务人员", "", "刁难丧户、向丧户索取钱物"⟩
theorem rule_7540a8dd8169_17 (e : Evidence) :
    review check_7540a8dd8169_17 e = .conflict ↔ conflictFacts check_7540a8dd8169_17 e :=
  conflict_iff check_7540a8dd8169_17 e
example : tests check_7540a8dd8169_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十二条（节选）　禁止制造、销售封建迷信的丧葬用品。
直接禁止行为
-/
def check_7540a8dd8169_22 : Rule := ⟨.direct, "", "", "制造、销售封建迷信的丧葬用品"⟩
theorem rule_7540a8dd8169_22 (e : Evidence) :
    review check_7540a8dd8169_22 e = .conflict ↔ conflictFacts check_7540a8dd8169_22 e :=
  conflict_iff check_7540a8dd8169_22 e
example : tests check_7540a8dd8169_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十一条（节选）　业主信息受法律保护，物业服务人不得有非法买卖、提供或者公开业主信息等侵害业主信息权益的行为。
直接禁止行为
-/
def check_59f22f234ef8_41 : Rule := ⟨.direct, "业主信息受法律保护，物业服务人", "", "有非法买卖、提供或者公开业主信息等侵害业主信息权益的行为"⟩
theorem rule_59f22f234ef8_41 (e : Evidence) :
    review check_59f22f234ef8_41 e = .conflict ↔ conflictFacts check_59f22f234ef8_41 e :=
  conflict_iff check_59f22f234ef8_41 e
example : tests check_59f22f234ef8_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十七条（节选）　建设单位、物业服务人及其他任何人，不得向业主收取或者变相收取各种名目的抵押金。
直接禁止行为
-/
def check_59f22f234ef8_47 : Rule := ⟨.direct, "建设单位、物业服务人及其他任何人，", "", "向业主收取或者变相收取各种名目的抵押金"⟩
theorem rule_59f22f234ef8_47 (e : Evidence) :
    review check_59f22f234ef8_47 e = .conflict ↔ conflictFacts check_59f22f234ef8_47 e :=
  conflict_iff check_59f22f234ef8_47 e
example : tests check_59f22f234ef8_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十二条（节选）　物业服务人不得以部分业主拖欠物业费为由减少物业服务内容或者降低物业服务质量和标准。
直接禁止行为
-/
def check_59f22f234ef8_52 : Rule := ⟨.direct, "物业服务人", "", "以部分业主拖欠物业费为由减少物业服务内容或者降低物业服务质量和标准"⟩
theorem rule_59f22f234ef8_52 (e : Evidence) :
    review check_59f22f234ef8_52 e = .conflict ↔ conflictFacts check_59f22f234ef8_52 e :=
  conflict_iff check_59f22f234ef8_52 e
example : tests check_59f22f234ef8_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十二条（节选）　不得主动提供一次性餐具。
直接禁止行为
-/
def check_5bd3e7a2b4f3_12 : Rule := ⟨.direct, "", "", "主动提供一次性餐具"⟩
theorem rule_5bd3e7a2b4f3_12 (e : Evidence) :
    review check_5bd3e7a2b4f3_12 e = .conflict ↔ conflictFacts check_5bd3e7a2b4f3_12 e :=
  conflict_iff check_5bd3e7a2b4f3_12 e
example : tests check_5bd3e7a2b4f3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第十七条（节选）　禁止侵占、破坏、污损红色资源及保护利用设施。
直接禁止行为
-/
def check_b828ce1a951d_17 : Rule := ⟨.direct, "", "", "侵占、破坏、污损红色资源及保护利用设施"⟩
theorem rule_b828ce1a951d_17 (e : Evidence) :
    review check_b828ce1a951d_17 e = .conflict ↔ conflictFacts check_b828ce1a951d_17 e :=
  conflict_iff check_b828ce1a951d_17 e
example : tests check_b828ce1a951d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第六条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_1d737ae02982_6 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_1d737ae02982_6 (e : Evidence) :
    review check_1d737ae02982_6 e = .conflict ↔ conflictFacts check_1d737ae02982_6 e :=
  conflict_iff check_1d737ae02982_6 e
example : tests check_1d737ae02982_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十条（节选）　不得干涉老年人离婚、再婚和婚后的生活。
直接禁止行为
-/
def check_1d737ae02982_10 : Rule := ⟨.direct, "", "", "干涉老年人离婚、再婚和婚后的生活"⟩
theorem rule_1d737ae02982_10 (e : Evidence) :
    review check_1d737ae02982_10 e = .conflict ↔ conflictFacts check_1d737ae02982_10 e :=
  conflict_iff check_1d737ae02982_10 e
example : tests check_1d737ae02982_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十七条（节选）　不得擅自改变老年人生活、活动的配套设施用途。
擅自行为限制
-/
def check_1d737ae02982_27 : Rule := ⟨.unilateral, "", "擅自", "改变老年人生活、活动的配套设施用途"⟩
theorem rule_1d737ae02982_27 (e : Evidence) :
    review check_1d737ae02982_27 e = .conflict ↔ conflictFacts check_1d737ae02982_27 e :=
  conflict_iff check_1d737ae02982_27 e
example : tests check_1d737ae02982_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第十四条（节选）　禁止生产、销售、转让和使用国家明令淘汰的用能产品和设备。
直接禁止行为
-/
def check_8cf206011961_14 : Rule := ⟨.direct, "", "", "生产、销售、转让和使用国家明令淘汰的用能产品和设备"⟩
theorem rule_8cf206011961_14 (e : Evidence) :
    review check_8cf206011961_14 e = .conflict ↔ conflictFacts check_8cf206011961_14 e :=
  conflict_iff check_8cf206011961_14 e
example : tests check_8cf206011961_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十七条（节选）　禁止无偿使用或者实行包费制。
直接禁止行为
-/
def check_8cf206011961_27 : Rule := ⟨.direct, "", "", "无偿使用或者实行包费制"⟩
theorem rule_8cf206011961_27 (e : Evidence) :
    review check_8cf206011961_27 e = .conflict ↔ conflictFacts check_8cf206011961_27 e :=
  conflict_iff check_8cf206011961_27 e
example : tests check_8cf206011961_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第九条（节选）　任何部门、单位不得违法设定非税收入的项目、范围和标准；
直接禁止行为
-/
def check_4b58b5f2d0f0_9 : Rule := ⟨.direct, "任何部门、单位", "", "违法设定非税收入的项目、范围和标准"⟩
theorem rule_4b58b5f2d0f0_9 (e : Evidence) :
    review check_4b58b5f2d0f0_9 e = .conflict ↔ conflictFacts check_4b58b5f2d0f0_9 e :=
  conflict_iff check_4b58b5f2d0f0_9 e
example : tests check_4b58b5f2d0f0_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第十九条（节选）　执收单位不得以任何形式将非税收入资金直接上解上级执收单位或拨付下级执收单位。
直接禁止行为
-/
def check_4b58b5f2d0f0_19 : Rule := ⟨.direct, "执收单位", "", "以任何形式将非税收入资金直接上解上级执收单位或拨付下级执收单位"⟩
theorem rule_4b58b5f2d0f0_19 (e : Evidence) :
    review check_4b58b5f2d0f0_19 e = .conflict ↔ conflictFacts check_4b58b5f2d0f0_19 e :=
  conflict_iff check_4b58b5f2d0f0_19 e
example : tests check_4b58b5f2d0f0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
