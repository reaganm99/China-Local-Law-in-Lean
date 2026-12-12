import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第十六条（节选）　不得强迫市场主体接受不合理的服务条件。
直接禁止行为
-/
def check_cc0a9c3d7703_16 : Rule := ⟨.direct, "", "", "强迫市场主体接受不合理的服务条件"⟩
theorem rule_cc0a9c3d7703_16 (e : Evidence) :
    review check_cc0a9c3d7703_16 e = .conflict ↔ conflictFacts check_cc0a9c3d7703_16 e :=
  conflict_iff check_cc0a9c3d7703_16 e
example : tests check_cc0a9c3d7703_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十六条（节选）　没有法律、法规、规章依据，不得增设政务服务事项的办理条件和环节。
直接禁止行为
-/
def check_cc0a9c3d7703_26 : Rule := ⟨.direct, "没有法律、法规、规章依据，", "", "增设政务服务事项的办理条件和环节"⟩
theorem rule_cc0a9c3d7703_26 (e : Evidence) :
    review check_cc0a9c3d7703_26 e = .conflict ↔ conflictFacts check_cc0a9c3d7703_26 e :=
  conflict_iff check_cc0a9c3d7703_26 e
example : tests check_cc0a9c3d7703_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十四条（节选）　不得以不合理的条件限制、排斥潜在投标人或者供应商。
直接禁止行为
-/
def check_cc0a9c3d7703_34 : Rule := ⟨.direct, "", "", "以不合理的条件限制、排斥潜在投标人或者供应商"⟩
theorem rule_cc0a9c3d7703_34 (e : Evidence) :
    review check_cc0a9c3d7703_34 e = .conflict ↔ conflictFacts check_cc0a9c3d7703_34 e :=
  conflict_iff check_cc0a9c3d7703_34 e
example : tests check_cc0a9c3d7703_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十八条（节选）　新建住宅小区首次整体供热的采暖费由建设单位按照小区整体用热面积统一向供热单位交纳，建设单位、供热单位、物业服务人均不得向热用户另行收取。
直接禁止行为
-/
def check_9320edbd03ef_38 : Rule := ⟨.direct, "新建住宅小区首次整体供热的采暖费由建设单位按照小区整体用热面积统一向供热单位交纳，建设单位、供热单位、物业服务人均", "", "向热用户另行收取"⟩
theorem rule_9320edbd03ef_38 (e : Evidence) :
    review check_9320edbd03ef_38 e = .conflict ↔ conflictFacts check_9320edbd03ef_38 e :=
  conflict_iff check_9320edbd03ef_38 e
example : tests check_9320edbd03ef_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十五条（节选）　禁止携带犬只或者其他具有攻击性的宠物进入公园。
直接禁止行为
-/
def check_89b2e074d9b3_35 : Rule := ⟨.direct, "", "", "携带犬只或者其他具有攻击性的宠物进入公园"⟩
theorem rule_89b2e074d9b3_35 (e : Evidence) :
    review check_89b2e074d9b3_35 e = .conflict ↔ conflictFacts check_89b2e074d9b3_35 e :=
  conflict_iff check_89b2e074d9b3_35 e
example : tests check_89b2e074d9b3_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十八条（节选）　公园内不得擅自设置商业性广告。
擅自行为限制
-/
def check_89b2e074d9b3_38 : Rule := ⟨.unilateral, "公园内", "擅自", "设置商业性广告"⟩
theorem rule_89b2e074d9b3_38 (e : Evidence) :
    review check_89b2e074d9b3_38 e = .conflict ↔ conflictFacts check_89b2e074d9b3_38 e :=
  conflict_iff check_89b2e074d9b3_38 e
example : tests check_89b2e074d9b3_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十八条（节选）　支持和鼓励合法登记的行业协会、动物保护组织等社会团体以及志愿者依法参与犬只收容、领养等救助活动，但不得利用被救助的犬只从事经营活动。
直接禁止行为
-/
def check_f99258281e6d_38 : Rule := ⟨.direct, "支持和鼓励合法登记的行业协会、动物保护组织等社会团体以及志愿者依法参与犬只收容、领养等救助活动，但", "", "利用被救助的犬只从事经营活动"⟩
theorem rule_f99258281e6d_38 (e : Evidence) :
    review check_f99258281e6d_38 e = .conflict ↔ conflictFacts check_f99258281e6d_38 e :=
  conflict_iff check_f99258281e6d_38 e
example : tests check_f99258281e6d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十三条（节选）　禁止倒卖出租汽车经营许可证件和相关手续。
直接禁止行为
-/
def check_4f130a964b2d_23 : Rule := ⟨.direct, "", "", "倒卖出租汽车经营许可证件和相关手续"⟩
theorem rule_4f130a964b2d_23 (e : Evidence) :
    review check_4f130a964b2d_23 e = .conflict ↔ conflictFacts check_4f130a964b2d_23 e :=
  conflict_iff check_4f130a964b2d_23 e
example : tests check_4f130a964b2d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十九条（节选）　禁止使用报废、改装、拼装、安全技术检验不合格和其他不符合国家规定的车辆从事出租汽车经营。
直接禁止行为
-/
def check_4f130a964b2d_29 : Rule := ⟨.direct, "", "", "使用报废、改装、拼装、安全技术检验不合格和其他不符合国家规定的车辆从事出租汽车经营"⟩
theorem rule_4f130a964b2d_29 (e : Evidence) :
    review check_4f130a964b2d_29 e = .conflict ↔ conflictFacts check_4f130a964b2d_29 e :=
  conflict_iff check_4f130a964b2d_29 e
example : tests check_4f130a964b2d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十八条（节选）　承租人租赁出租汽车应有合格的驾驶员，承租车辆后不得转租或从事出租汽车客运经营。
直接禁止行为
-/
def check_4f130a964b2d_38 : Rule := ⟨.direct, "承租人租赁出租汽车应有合格的驾驶员，承租车辆后", "", "转租或从事出租汽车客运经营"⟩
theorem rule_4f130a964b2d_38 (e : Evidence) :
    review check_4f130a964b2d_38 e = .conflict ↔ conflictFacts check_4f130a964b2d_38 e :=
  conflict_iff check_4f130a964b2d_38 e
example : tests check_4f130a964b2d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十二条（节选）　任何单位和个人不得擅自改变医疗卫生设施建设用地的性质和用途；
擅自行为限制
-/
def check_8dcbb980fafe_12 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "改变医疗卫生设施建设用地的性质和用途"⟩
theorem rule_8dcbb980fafe_12 (e : Evidence) :
    review check_8dcbb980fafe_12 e = .conflict ↔ conflictFacts check_8dcbb980fafe_12 e :=
  conflict_iff check_8dcbb980fafe_12 e
example : tests check_8dcbb980fafe_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十七条（节选）　医疗卫生设施建设用地内不得建设与医疗卫生无关的建筑物、构筑物或者其他设施。
直接禁止行为
-/
def check_8dcbb980fafe_17 : Rule := ⟨.direct, "医疗卫生设施建设用地内", "", "建设与医疗卫生无关的建筑物、构筑物或者其他设施"⟩
theorem rule_8dcbb980fafe_17 (e : Evidence) :
    review check_8dcbb980fafe_17 e = .conflict ↔ conflictFacts check_8dcbb980fafe_17 e :=
  conflict_iff check_8dcbb980fafe_17 e
example : tests check_8dcbb980fafe_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十七条（节选）　公共配套设施不得改变为非公共配套设施。
直接禁止行为
-/
def check_c9f8eb2faa87_27 : Rule := ⟨.direct, "公共配套设施", "", "改变为非公共配套设施"⟩
theorem rule_c9f8eb2faa87_27 (e : Evidence) :
    review check_c9f8eb2faa87_27 e = .conflict ↔ conflictFacts check_c9f8eb2faa87_27 e :=
  conflict_iff check_c9f8eb2faa87_27 e
example : tests check_c9f8eb2faa87_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第四十八条（节选）　生产、使用和生产过程中产生有毒、有害物质的单位，禁止将内部生产管道与城市供水管道直接连接。
直接禁止行为
-/
def check_6b8c23510926_48 : Rule := ⟨.direct, "生产、使用和生产过程中产生有毒、有害物质的单位，", "", "将内部生产管道与城市供水管道直接连接"⟩
theorem rule_6b8c23510926_48 (e : Evidence) :
    review check_6b8c23510926_48 e = .conflict ↔ conflictFacts check_6b8c23510926_48 e :=
  conflict_iff check_6b8c23510926_48 e
example : tests check_6b8c23510926_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十四条（节选）　永久性绿地一经确定，任何单位和个人不得擅自改变永久性绿地的性质。
擅自行为限制
-/
def check_0e413a032353_14 : Rule := ⟨.unilateral, "永久性绿地一经确定，任何单位和个人", "擅自", "改变永久性绿地的性质"⟩
theorem rule_0e413a032353_14 (e : Evidence) :
    review check_0e413a032353_14 e = .conflict ↔ conflictFacts check_0e413a032353_14 e :=
  conflict_iff check_0e413a032353_14 e
example : tests check_0e413a032353_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十四条（节选）　已种植的行道树和原有绿化景观不得随意变更。
直接禁止行为
-/
def check_0e413a032353_24 : Rule := ⟨.direct, "已种植的行道树和原有绿化景观", "", "随意变更"⟩
theorem rule_0e413a032353_24 (e : Evidence) :
    review check_0e413a032353_24 e = .conflict ↔ conflictFacts check_0e413a032353_24 e :=
  conflict_iff check_0e413a032353_24 e
example : tests check_0e413a032353_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十二条（节选）　新建、改建、扩建的建设项目，不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_8af34adee6d2_12 : Rule := ⟨.direct, "新建、改建、扩建的建设项目，", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_8af34adee6d2_12 (e : Evidence) :
    review check_8af34adee6d2_12 e = .conflict ↔ conflictFacts check_8af34adee6d2_12 e :=
  conflict_iff check_8af34adee6d2_12 e
example : tests check_8af34adee6d2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十二条（节选）　已由城市管理综合行政执法部门依法集中行使的行政处罚权及采取的相关行政强制措施，其他部门不得再行使。
直接禁止行为
-/
def check_9a37abb5fb9a_12 : Rule := ⟨.direct, "已由城市管理综合行政执法部门依法集中行使的行政处罚权及采取的相关行政强制措施，其他部门", "", "再行使"⟩
theorem rule_9a37abb5fb9a_12 (e : Evidence) :
    review check_9a37abb5fb9a_12 e = .conflict ↔ conflictFacts check_9a37abb5fb9a_12 e :=
  conflict_iff check_9a37abb5fb9a_12 e
example : tests check_9a37abb5fb9a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第十三条（节选）　未依法进行环境影响评价的建设项目，不得开工建设。
直接禁止行为
-/
def check_685506ab50f3_13 : Rule := ⟨.direct, "未依法进行环境影响评价的建设项目，", "", "开工建设"⟩
theorem rule_685506ab50f3_13 (e : Evidence) :
    review check_685506ab50f3_13 e = .conflict ↔ conflictFacts check_685506ab50f3_13 e :=
  conflict_iff check_685506ab50f3_13 e
example : tests check_685506ab50f3_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十四条（节选）　禁止燃煤锅炉、燃煤工业窑炉、单位使用或者经营性的炉灶等设施违规排放。
直接禁止行为
-/
def check_685506ab50f3_24 : Rule := ⟨.direct, "", "", "燃煤锅炉、燃煤工业窑炉、单位使用或者经营性的炉灶等设施违规排放"⟩
theorem rule_685506ab50f3_24 (e : Evidence) :
    review check_685506ab50f3_24 e = .conflict ↔ conflictFacts check_685506ab50f3_24 e :=
  conflict_iff check_685506ab50f3_24 e
example : tests check_685506ab50f3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十五条（节选）　禁止烘干、晾晒畜禽粪便。
直接禁止行为
-/
def check_685506ab50f3_55 : Rule := ⟨.direct, "", "", "烘干、晾晒畜禽粪便"⟩
theorem rule_685506ab50f3_55 (e : Evidence) :
    review check_685506ab50f3_55 e = .conflict ↔ conflictFacts check_685506ab50f3_55 e :=
  conflict_iff check_685506ab50f3_55 e
example : tests check_685506ab50f3_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十七条（节选）　禁止在居民住宅楼等非商用建筑、未设立配套规划专用烟道的商住综合楼、商住综合楼内与居住层相邻的楼层内新建、改建、扩建排放油烟的餐饮服务项目。
直接禁止行为
-/
def check_685506ab50f3_57 : Rule := ⟨.direct, "", "", "在居民住宅楼等非商用建筑、未设立配套规划专用烟道的商住综合楼、商住综合楼内与居住层相邻的楼层内新建、改建、扩建排放油烟的餐饮服务项目"⟩
theorem rule_685506ab50f3_57 (e : Evidence) :
    review check_685506ab50f3_57 e = .conflict ↔ conflictFacts check_685506ab50f3_57 e :=
  conflict_iff check_685506ab50f3_57 e
example : tests check_685506ab50f3_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十七条（节选）　工会所有的财产、经费和各级人民政府及企业、事业单位等拨给工会的不动产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_43637c5b48e4_37 : Rule := ⟨.direct, "工会所有的财产、经费和各级人民政府及企业、事业单位等拨给工会的不动产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_43637c5b48e4_37 (e : Evidence) :
    review check_43637c5b48e4_37 e = .conflict ↔ conflictFacts check_43637c5b48e4_37 e :=
  conflict_iff check_43637c5b48e4_37 e
example : tests check_43637c5b48e4_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十三条（节选）　二级保护区内不得新建、改建、扩建排放污染物的建设项目；
直接禁止行为
-/
def check_4af2a121340d_13 : Rule := ⟨.direct, "二级保护区内", "", "新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_4af2a121340d_13 (e : Evidence) :
    review check_4af2a121340d_13 e = .conflict ↔ conflictFacts check_4af2a121340d_13 e :=
  conflict_iff check_4af2a121340d_13 e
example : tests check_4af2a121340d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十七条（节选）　农林生产中禁止施用剧毒、高残毒农药。
直接禁止行为
-/
def check_4af2a121340d_17 : Rule := ⟨.direct, "农林生产中", "", "施用剧毒、高残毒农药"⟩
theorem rule_4af2a121340d_17 (e : Evidence) :
    review check_4af2a121340d_17 e = .conflict ↔ conflictFacts check_4af2a121340d_17 e :=
  conflict_iff check_4af2a121340d_17 e
example : tests check_4af2a121340d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十三条（节选）　禁止私自使用热气球、无人机及其他飞行物。
直接禁止行为
-/
def check_705e708effef_33 : Rule := ⟨.direct, "", "", "私自使用热气球、无人机及其他飞行物"⟩
theorem rule_705e708effef_33 (e : Evidence) :
    review check_705e708effef_33 e = .conflict ↔ conflictFacts check_705e708effef_33 e :=
  conflict_iff check_705e708effef_33 e
example : tests check_705e708effef_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十一条（节选）　禁止殡葬服务机构以外的单位和个人经营运尸业务。
直接禁止行为
-/
def check_dca72305f2b7_11 : Rule := ⟨.direct, "", "", "殡葬服务机构以外的单位和个人经营运尸业务"⟩
theorem rule_dca72305f2b7_11 (e : Evidence) :
    review check_dca72305f2b7_11 e = .conflict ↔ conflictFacts check_dca72305f2b7_11 e :=
  conflict_iff check_dca72305f2b7_11 e
example : tests check_dca72305f2b7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十三条（节选）　禁止在公墓外堆坟、树碑。
直接禁止行为
-/
def check_dca72305f2b7_13 : Rule := ⟨.direct, "", "", "在公墓外堆坟、树碑"⟩
theorem rule_dca72305f2b7_13 (e : Evidence) :
    review check_dca72305f2b7_13 e = .conflict ↔ conflictFacts check_dca72305f2b7_13 e :=
  conflict_iff check_dca72305f2b7_13 e
example : tests check_dca72305f2b7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十七条（节选）　暂时实行土葬的区域，禁止在公墓和农村的公益性墓地以外的其他任何地方埋葬遗体、建造坟墓。
直接禁止行为
-/
def check_dca72305f2b7_17 : Rule := ⟨.direct, "暂时实行土葬的区域，", "", "在公墓和农村的公益性墓地以外的其他任何地方埋葬遗体、建造坟墓"⟩
theorem rule_dca72305f2b7_17 (e : Evidence) :
    review check_dca72305f2b7_17 e = .conflict ↔ conflictFacts check_dca72305f2b7_17 e :=
  conflict_iff check_dca72305f2b7_17 e
example : tests check_dca72305f2b7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十一条（节选）　城市市区内的村庄，不得新建骨灰堂和公墓。
直接禁止行为
-/
def check_dca72305f2b7_21 : Rule := ⟨.direct, "城市市区内的村庄，", "", "新建骨灰堂和公墓"⟩
theorem rule_dca72305f2b7_21 (e : Evidence) :
    review check_dca72305f2b7_21 e = .conflict ↔ conflictFacts check_dca72305f2b7_21 e :=
  conflict_iff check_dca72305f2b7_21 e
example : tests check_dca72305f2b7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十四条（节选）　禁止生产、销售锡箔、冥钞、纸钱、纸扎等封建迷信丧葬用品。
直接禁止行为
-/
def check_dca72305f2b7_24 : Rule := ⟨.direct, "", "", "生产、销售锡箔、冥钞、纸钱、纸扎等封建迷信丧葬用品"⟩
theorem rule_dca72305f2b7_24 (e : Evidence) :
    review check_dca72305f2b7_24 e = .conflict ↔ conflictFacts check_dca72305f2b7_24 e :=
  conflict_iff check_dca72305f2b7_24 e
example : tests check_dca72305f2b7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十七条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_c434f227a4e4_27 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_c434f227a4e4_27 (e : Evidence) :
    review check_c434f227a4e4_27 e = .conflict ↔ conflictFacts check_c434f227a4e4_27 e :=
  conflict_iff check_c434f227a4e4_27 e
example : tests check_c434f227a4e4_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十三条（节选）　禁止向未成年人出售烟草制品。
直接禁止行为
-/
def check_b79d3df4ead1_33 : Rule := ⟨.direct, "", "", "向未成年人出售烟草制品"⟩
theorem rule_b79d3df4ead1_33 (e : Evidence) :
    review check_b79d3df4ead1_33 e = .conflict ↔ conflictFacts check_b79d3df4ead1_33 e :=
  conflict_iff check_b79d3df4ead1_33 e
example : tests check_b79d3df4ead1_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十七条（节选）　城区范围内禁止流动商贩销售肉品。
直接禁止行为
-/
def check_05399d7e0318_27 : Rule := ⟨.direct, "城区范围内", "", "流动商贩销售肉品"⟩
theorem rule_05399d7e0318_27 (e : Evidence) :
    review check_05399d7e0318_27 e = .conflict ↔ conflictFacts check_05399d7e0318_27 e :=
  conflict_iff check_05399d7e0318_27 e
example : tests check_05399d7e0318_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第二十七条（节选）　禁止以歪曲、贬损、丑化等不当方式利用西柏坡红色历史文化资源。
直接禁止行为
-/
def check_529e4f948d9e_27 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等不当方式利用西柏坡红色历史文化资源"⟩
theorem rule_529e4f948d9e_27 (e : Evidence) :
    review check_529e4f948d9e_27 e = .conflict ↔ conflictFacts check_529e4f948d9e_27 e :=
  conflict_iff check_529e4f948d9e_27 e
example : tests check_529e4f948d9e_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
