import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第七条（节选）　禁止任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_1db3dfbe6d54_7 : Rule := ⟨.direct, "", "", "任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆"⟩
theorem rule_1db3dfbe6d54_7 (e : Evidence) :
    review check_1db3dfbe6d54_7 e = .conflict ↔ conflictFacts check_1db3dfbe6d54_7 e :=
  conflict_iff check_1db3dfbe6d54_7 e
example : tests check_1db3dfbe6d54_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十九条（节选）　超过公路、公路桥梁、公路隧道或者汽车渡船的限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁上和公路隧道内行驶。
直接禁止行为
-/
def check_1db3dfbe6d54_19 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道或者汽车渡船的限载、限高、限宽、限长标准的车辆，", "", "在公路、公路桥梁上和公路隧道内行驶"⟩
theorem rule_1db3dfbe6d54_19 (e : Evidence) :
    review check_1db3dfbe6d54_19 e = .conflict ↔ conflictFacts check_1db3dfbe6d54_19 e :=
  conflict_iff check_1db3dfbe6d54_19 e
example : tests check_1db3dfbe6d54_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十六条（节选）　禁止乱砍滥伐和损坏公路行道树、绿化花草；
直接禁止行为
-/
def check_1db3dfbe6d54_26 : Rule := ⟨.direct, "", "", "乱砍滥伐和损坏公路行道树、绿化花草"⟩
theorem rule_1db3dfbe6d54_26 (e : Evidence) :
    review check_1db3dfbe6d54_26 e = .conflict ↔ conflictFacts check_1db3dfbe6d54_26 e :=
  conflict_iff check_1db3dfbe6d54_26 e
example : tests check_1db3dfbe6d54_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十三条（节选）　禁止在自然保护区内新建墓地；
直接禁止行为
-/
def check_e8e069265bd5_13 : Rule := ⟨.direct, "", "", "在自然保护区内新建墓地"⟩
theorem rule_e8e069265bd5_13 (e : Evidence) :
    review check_e8e069265bd5_13 e = .conflict ↔ conflictFacts check_e8e069265bd5_13 e :=
  conflict_iff check_e8e069265bd5_13 e
example : tests check_e8e069265bd5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十九条（节选）　实行国土空间用途管制，不得违反国土空间规划确定的强制性内容和约束性指标。
直接禁止行为
-/
def check_2621b1950e60_29 : Rule := ⟨.direct, "实行国土空间用途管制，", "", "违反国土空间规划确定的强制性内容和约束性指标"⟩
theorem rule_2621b1950e60_29 (e : Evidence) :
    review check_2621b1950e60_29 e = .conflict ↔ conflictFacts check_2621b1950e60_29 e :=
  conflict_iff check_2621b1950e60_29 e
example : tests check_2621b1950e60_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十一条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_693667c12bda_11 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_693667c12bda_11 (e : Evidence) :
    review check_693667c12bda_11 e = .conflict ↔ conflictFacts check_693667c12bda_11 e :=
  conflict_iff check_693667c12bda_11 e
example : tests check_693667c12bda_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十五条（节选）　生鲜乳运输车辆只能用于运送生鲜乳和饮用水，不得运输其他物品。
直接禁止行为
-/
def check_ebafe9aca48f_25 : Rule := ⟨.direct, "生鲜乳运输车辆只能用于运送生鲜乳和饮用水，", "", "运输其他物品"⟩
theorem rule_ebafe9aca48f_25 (e : Evidence) :
    review check_ebafe9aca48f_25 e = .conflict ↔ conflictFacts check_ebafe9aca48f_25 e :=
  conflict_iff check_ebafe9aca48f_25 e
example : tests check_ebafe9aca48f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十四条（节选）　禁止建筑业企业超越本企业资质等级许可的业务范围或以任何形式利用其他建筑业企业的名义承揽工程。
直接禁止行为
-/
def check_270a545e5fe5_24 : Rule := ⟨.direct, "", "", "建筑业企业超越本企业资质等级许可的业务范围或以任何形式利用其他建筑业企业的名义承揽工程"⟩
theorem rule_270a545e5fe5_24 (e : Evidence) :
    review check_270a545e5fe5_24 e = .conflict ↔ conflictFacts check_270a545e5fe5_24 e :=
  conflict_iff check_270a545e5fe5_24 e
example : tests check_270a545e5fe5_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十七条（节选）　不得用于其他用途或者场景。
直接禁止行为
-/
def check_a517d136b85e_27 : Rule := ⟨.direct, "", "", "用于其他用途或者场景"⟩
theorem rule_a517d136b85e_27 (e : Evidence) :
    review check_a517d136b85e_27 e = .conflict ↔ conflictFacts check_a517d136b85e_27 e :=
  conflict_iff check_a517d136b85e_27 e
example : tests check_a517d136b85e_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十一条（节选）　新建110千伏及以上电力线路，不得穿越城市中心地区或者重要风景旅游区。
直接禁止行为
-/
def check_cde6c0e0527e_11 : Rule := ⟨.direct, "新建110千伏及以上电力线路，", "", "穿越城市中心地区或者重要风景旅游区"⟩
theorem rule_cde6c0e0527e_11 (e : Evidence) :
    review check_cde6c0e0527e_11 e = .conflict ↔ conflictFacts check_cde6c0e0527e_11 e :=
  conflict_iff check_cde6c0e0527e_11 e
example : tests check_cde6c0e0527e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四条（节选）　禁止歧视、侮辱、虐待、遗弃老年人。
直接禁止行为
-/
def check_3a8c87355fcf_4 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待、遗弃老年人"⟩
theorem rule_3a8c87355fcf_4 (e : Evidence) :
    review check_3a8c87355fcf_4 e = .conflict ↔ conflictFacts check_3a8c87355fcf_4 e :=
  conflict_iff check_3a8c87355fcf_4 e
example : tests check_3a8c87355fcf_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七条（节选）　交通安全协管员不得实施行政处罚和行政强制措施。
直接禁止行为
-/
def check_50e39f718b2e_7 : Rule := ⟨.direct, "交通安全协管员", "", "实施行政处罚和行政强制措施"⟩
theorem rule_50e39f718b2e_7 (e : Evidence) :
    review check_50e39f718b2e_7 e = .conflict ↔ conflictFacts check_50e39f718b2e_7 e :=
  conflict_iff check_50e39f718b2e_7 e
example : tests check_50e39f718b2e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
