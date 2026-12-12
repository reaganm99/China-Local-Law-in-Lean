import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十八条（节选）　规划自然资源部门对未开展风险评估或者未完成治理修复的污染地块，不得组织土地出让或者划拨。
直接禁止行为
-/
def check_35b3ceb95a12_58 : Rule := ⟨.direct, "规划自然资源部门对未开展风险评估或者未完成治理修复的污染地块，", "", "组织土地出让或者划拨"⟩
theorem rule_35b3ceb95a12_58 (e : Evidence) :
    review check_35b3ceb95a12_58 e = .conflict ↔ conflictFacts check_35b3ceb95a12_58 e :=
  conflict_iff check_35b3ceb95a12_58 e
example : tests check_35b3ceb95a12_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十七条（节选）　禁止擅自圈围、侵占、填堵城区范围内自然形成的水面、滩涂。
擅自行为限制
-/
def check_35b3ceb95a12_77 : Rule := ⟨.unilateral, "", "擅自", "圈围、侵占、填堵城区范围内自然形成的水面、滩涂"⟩
theorem rule_35b3ceb95a12_77 (e : Evidence) :
    review check_35b3ceb95a12_77 e = .conflict ↔ conflictFacts check_35b3ceb95a12_77 e :=
  conflict_iff check_35b3ceb95a12_77 e
example : tests check_35b3ceb95a12_77 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十五条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_087a2ec4ec71_25 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_087a2ec4ec71_25 (e : Evidence) :
    review check_087a2ec4ec71_25 e = .conflict ↔ conflictFacts check_087a2ec4ec71_25 e :=
  conflict_iff check_087a2ec4ec71_25 e
example : tests check_087a2ec4ec71_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十三条（节选）　禁止将已分类投放的生活垃圾混合收集、运输和处理。
直接禁止行为
-/
def check_087a2ec4ec71_33 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输和处理"⟩
theorem rule_087a2ec4ec71_33 (e : Evidence) :
    review check_087a2ec4ec71_33 e = .conflict ↔ conflictFacts check_087a2ec4ec71_33 e :=
  conflict_iff check_087a2ec4ec71_33 e
example : tests check_087a2ec4ec71_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第十三条（节选）　任何单位和个人不得擅自改动、迁移他人的电信线路和设施；
擅自行为限制
-/
def check_e02e0e62e5fa_13 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "改动、迁移他人的电信线路和设施"⟩
theorem rule_e02e0e62e5fa_13 (e : Evidence) :
    review check_e02e0e62e5fa_13 e = .conflict ↔ conflictFacts check_e02e0e62e5fa_13 e :=
  conflict_iff check_e02e0e62e5fa_13 e
example : tests check_e02e0e62e5fa_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第八条（节选）　勘查、开采矿产资源不得侵犯他人合法权益。
直接禁止行为
-/
def check_6a8481b08d26_8 : Rule := ⟨.direct, "勘查、开采矿产资源", "", "侵犯他人合法权益"⟩
theorem rule_6a8481b08d26_8 (e : Evidence) :
    review check_6a8481b08d26_8 e = .conflict ↔ conflictFacts check_6a8481b08d26_8 e :=
  conflict_iff check_6a8481b08d26_8 e
example : tests check_6a8481b08d26_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十七条（节选）　禁止乱挖、滥采、破坏矿产资源。
直接禁止行为
-/
def check_6a8481b08d26_47 : Rule := ⟨.direct, "", "", "乱挖、滥采、破坏矿产资源"⟩
theorem rule_6a8481b08d26_47 (e : Evidence) :
    review check_6a8481b08d26_47 e = .conflict ↔ conflictFacts check_6a8481b08d26_47 e :=
  conflict_iff check_6a8481b08d26_47 e
example : tests check_6a8481b08d26_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十八条（节选）　禁止买卖、出租或者以其他形式转让矿产资源。
直接禁止行为
-/
def check_6a8481b08d26_48 : Rule := ⟨.direct, "", "", "买卖、出租或者以其他形式转让矿产资源"⟩
theorem rule_6a8481b08d26_48 (e : Evidence) :
    review check_6a8481b08d26_48 e = .conflict ↔ conflictFacts check_6a8481b08d26_48 e :=
  conflict_iff check_6a8481b08d26_48 e
example : tests check_6a8481b08d26_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十九条（节选）　禁止收购和销售国家指定单位统一收购的矿产品；
直接禁止行为
-/
def check_6a8481b08d26_49 : Rule := ⟨.direct, "", "", "收购和销售国家指定单位统一收购的矿产品"⟩
theorem rule_6a8481b08d26_49 (e : Evidence) :
    review check_6a8481b08d26_49 e = .conflict ↔ conflictFacts check_6a8481b08d26_49 e :=
  conflict_iff check_6a8481b08d26_49 e
example : tests check_6a8481b08d26_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第四条（节选）　科协的章程不得与宪法、法律和法规相抵触。
直接禁止行为
-/
def check_0f5af2aa51fa_4 : Rule := ⟨.direct, "科协的章程", "", "与宪法、法律和法规相抵触"⟩
theorem rule_0f5af2aa51fa_4 (e : Evidence) :
    review check_0f5af2aa51fa_4 e = .conflict ↔ conflictFacts check_0f5af2aa51fa_4 e :=
  conflict_iff check_0f5af2aa51fa_4 e
example : tests check_0f5af2aa51fa_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十二条（节选）　下级地方统计调查项目不得与上级地方统计调查项目重复。
直接禁止行为
-/
def check_842985b7e795_12 : Rule := ⟨.direct, "下级地方统计调查项目", "", "与上级地方统计调查项目重复"⟩
theorem rule_842985b7e795_12 (e : Evidence) :
    review check_842985b7e795_12 e = .conflict ↔ conflictFacts check_842985b7e795_12 e :=
  conflict_iff check_842985b7e795_12 e
example : tests check_842985b7e795_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十八条（节选）　赡养协议和书面承诺的内容不得违反法律、法规的规定和老年人的意愿。
直接禁止行为
-/
def check_829fc067c267_18 : Rule := ⟨.direct, "赡养协议和书面承诺的内容", "", "违反法律、法规的规定和老年人的意愿"⟩
theorem rule_829fc067c267_18 (e : Evidence) :
    review check_829fc067c267_18 e = .conflict ↔ conflictFacts check_829fc067c267_18 e :=
  conflict_iff check_829fc067c267_18 e
example : tests check_829fc067c267_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第二十四条（节选）　禁止用人单位招用童工和非法使用未成年工。
直接禁止行为
-/
def check_a8a6f7291199_24 : Rule := ⟨.direct, "", "", "用人单位招用童工和非法使用未成年工"⟩
theorem rule_a8a6f7291199_24 (e : Evidence) :
    review check_a8a6f7291199_24 e = .conflict ↔ conflictFacts check_a8a6f7291199_24 e :=
  conflict_iff check_a8a6f7291199_24 e
example : tests check_a8a6f7291199_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第六条（节选）　积极配合人民政府及有关单位依法组织的避险转移活动，不得拒绝、拖延、阻碍或者干扰。
直接禁止行为
-/
def check_7204e72cd1df_6 : Rule := ⟨.direct, "积极配合人民政府及有关单位依法组织的避险转移活动，", "", "拒绝、拖延、阻碍或者干扰"⟩
theorem rule_7204e72cd1df_6 (e : Evidence) :
    review check_7204e72cd1df_6 e = .conflict ↔ conflictFacts check_7204e72cd1df_6 e :=
  conflict_iff check_7204e72cd1df_6 e
example : tests check_7204e72cd1df_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十条（节选）　禁止采取冲滩方式进行船舶拆解作业。
直接禁止行为
-/
def check_f2ca92bce3e8_20 : Rule := ⟨.direct, "", "", "采取冲滩方式进行船舶拆解作业"⟩
theorem rule_f2ca92bce3e8_20 (e : Evidence) :
    review check_f2ca92bce3e8_20 e = .conflict ↔ conflictFacts check_f2ca92bce3e8_20 e :=
  conflict_iff check_f2ca92bce3e8_20 e
example : tests check_f2ca92bce3e8_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十六条（节选）　距离蚕种场五公里内，禁止新建污染蚕种生产环境的砖瓦厂、农药厂、化工厂和油库等；
直接禁止行为
-/
def check_bc4b0a915e8e_16 : Rule := ⟨.direct, "距离蚕种场五公里内，", "", "新建污染蚕种生产环境的砖瓦厂、农药厂、化工厂和油库等"⟩
theorem rule_bc4b0a915e8e_16 (e : Evidence) :
    review check_bc4b0a915e8e_16 e = .conflict ↔ conflictFacts check_bc4b0a915e8e_16 e :=
  conflict_iff check_bc4b0a915e8e_16 e
example : tests check_bc4b0a915e8e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十条（节选）　市和区县（自治县）人民政府所属部门、乡（镇）人民政府制定的执法工作程序不得设定要求公民、法人和其他组织普遍遵守的实体权利义务。
直接禁止行为
-/
def check_a1cf67ed8b99_10 : Rule := ⟨.direct, "市和区县（自治县）人民政府所属部门、乡（镇）人民政府制定的执法工作程序", "", "设定要求公民、法人和其他组织普遍遵守的实体权利义务"⟩
theorem rule_a1cf67ed8b99_10 (e : Evidence) :
    review check_a1cf67ed8b99_10 e = .conflict ↔ conflictFacts check_a1cf67ed8b99_10 e :=
  conflict_iff check_a1cf67ed8b99_10 e
example : tests check_a1cf67ed8b99_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十九条（节选）　对因见义勇为负伤的人员，用人单位不得降低其医疗期间的工资福利待遇。
直接禁止行为
-/
def check_96d0ed89e8f3_29 : Rule := ⟨.direct, "对因见义勇为负伤的人员，用人单位", "", "降低其医疗期间的工资福利待遇"⟩
theorem rule_96d0ed89e8f3_29 (e : Evidence) :
    review check_96d0ed89e8f3_29 e = .conflict ↔ conflictFacts check_96d0ed89e8f3_29 e :=
  conflict_iff check_96d0ed89e8f3_29 e
example : tests check_96d0ed89e8f3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十条（节选）　在计算机机房附近施工或者进行其他活动，不得危害计算机信息系统的安全。
直接禁止行为
-/
def check_8424cf1e4166_10 : Rule := ⟨.direct, "在计算机机房附近施工或者进行其他活动，", "", "危害计算机信息系统的安全"⟩
theorem rule_8424cf1e4166_10 (e : Evidence) :
    review check_8424cf1e4166_10 e = .conflict ↔ conflictFacts check_8424cf1e4166_10 e :=
  conflict_iff check_8424cf1e4166_10 e
example : tests check_8424cf1e4166_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十四条（节选）　禁止计量欺诈行为。
直接禁止行为
-/
def check_450c84cac489_24 : Rule := ⟨.direct, "", "", "计量欺诈行为"⟩
theorem rule_450c84cac489_24 (e : Evidence) :
    review check_450c84cac489_24 e = .conflict ↔ conflictFacts check_450c84cac489_24 e :=
  conflict_iff check_450c84cac489_24 e
example : tests check_450c84cac489_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十条（节选）　车站站台、站厅层不得设置妨碍安全疏散的非运营设施。
直接禁止行为
-/
def check_ffbbccced29c_50 : Rule := ⟨.direct, "车站站台、站厅层", "", "设置妨碍安全疏散的非运营设施"⟩
theorem rule_ffbbccced29c_50 (e : Evidence) :
    review check_ffbbccced29c_50 e = .conflict ↔ conflictFacts check_ffbbccced29c_50 e :=
  conflict_iff check_ffbbccced29c_50 e
example : tests check_ffbbccced29c_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十七条（节选）　安全保护区范围内不得擅自新建、改建、扩建建（构）筑物。
擅自行为限制
-/
def check_ffbbccced29c_57 : Rule := ⟨.unilateral, "安全保护区范围内", "擅自", "新建、改建、扩建建（构）筑物"⟩
theorem rule_ffbbccced29c_57 (e : Evidence) :
    review check_ffbbccced29c_57 e = .conflict ↔ conflictFacts check_ffbbccced29c_57 e :=
  conflict_iff check_ffbbccced29c_57 e
example : tests check_ffbbccced29c_57 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十一条（节选）　建筑物配建的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_01e10a361e8c_31 : Rule := ⟨.unilateral, "建筑物配建的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_01e10a361e8c_31 (e : Evidence) :
    review check_01e10a361e8c_31 e = .conflict ↔ conflictFacts check_01e10a361e8c_31 e :=
  conflict_iff check_01e10a361e8c_31 e
example : tests check_01e10a361e8c_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十六条（节选）　临时停车不得影响其他车辆或者行人的通行。
直接禁止行为
-/
def check_01e10a361e8c_46 : Rule := ⟨.direct, "临时停车", "", "影响其他车辆或者行人的通行"⟩
theorem rule_01e10a361e8c_46 (e : Evidence) :
    review check_01e10a361e8c_46 e = .conflict ↔ conflictFacts check_01e10a361e8c_46 e :=
  conflict_iff check_01e10a361e8c_46 e
example : tests check_01e10a361e8c_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十一条（节选）　拖拉机不得在高速公路、大中城市中心城区内的道路上行驶。
直接禁止行为
-/
def check_01e10a361e8c_51 : Rule := ⟨.direct, "拖拉机", "", "在高速公路、大中城市中心城区内的道路上行驶"⟩
theorem rule_01e10a361e8c_51 (e : Evidence) :
    review check_01e10a361e8c_51 e = .conflict ↔ conflictFacts check_01e10a361e8c_51 e :=
  conflict_iff check_01e10a361e8c_51 e
example : tests check_01e10a361e8c_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十二条（节选）　叉车、履带式专用机械等不得上道路行驶。
直接禁止行为
-/
def check_01e10a361e8c_52 : Rule := ⟨.direct, "叉车、履带式专用机械等", "", "上道路行驶"⟩
theorem rule_01e10a361e8c_52 (e : Evidence) :
    review check_01e10a361e8c_52 e = .conflict ↔ conflictFacts check_01e10a361e8c_52 e :=
  conflict_iff check_01e10a361e8c_52 e
example : tests check_01e10a361e8c_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十三条（节选）　禁止人力车、畜力车、三轮车在上午七点至晚上八点在主城区主干道上通行。
直接禁止行为
-/
def check_01e10a361e8c_53 : Rule := ⟨.direct, "", "", "人力车、畜力车、三轮车在上午七点至晚上八点在主城区主干道上通行"⟩
theorem rule_01e10a361e8c_53 (e : Evidence) :
    review check_01e10a361e8c_53 e = .conflict ↔ conflictFacts check_01e10a361e8c_53 e :=
  conflict_iff check_01e10a361e8c_53 e
example : tests check_01e10a361e8c_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十六条（节选）　车辆未停稳前，乘车人不得上下车。
直接禁止行为
-/
def check_01e10a361e8c_56 : Rule := ⟨.direct, "车辆未停稳前，乘车人", "", "上下车"⟩
theorem rule_01e10a361e8c_56 (e : Evidence) :
    review check_01e10a361e8c_56 e = .conflict ↔ conflictFacts check_01e10a361e8c_56 e :=
  conflict_iff check_01e10a361e8c_56 e
example : tests check_01e10a361e8c_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十二条（节选）　禁止货运汽车、拖拉机、摩托车、残疾人机动轮椅车、电动自行车等车辆从事客运经营。
直接禁止行为
-/
def check_054a00526d21_52 : Rule := ⟨.direct, "", "", "货运汽车、拖拉机、摩托车、残疾人机动轮椅车、电动自行车等车辆从事客运经营"⟩
theorem rule_054a00526d21_52 (e : Evidence) :
    review check_054a00526d21_52 e = .conflict ↔ conflictFacts check_054a00526d21_52 e :=
  conflict_iff check_054a00526d21_52 e
example : tests check_054a00526d21_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十八条（节选）　禁止任何单位和个人伪造、涂改、倒卖、出借道路运输经营和道路运输相关业务经营许可证、道路运输证、客运标志牌、机动车维修竣工出厂合格证、从业资格证等道路运输证牌。
直接禁止行为
-/
def check_054a00526d21_58 : Rule := ⟨.direct, "", "", "任何单位和个人伪造、涂改、倒卖、出借道路运输经营和道路运输相关业务经营许可证、道路运输证、客运标志牌、机动车维修竣工出厂合格证、从业资格证等道路运输证牌"⟩
theorem rule_054a00526d21_58 (e : Evidence) :
    review check_054a00526d21_58 e = .conflict ↔ conflictFacts check_054a00526d21_58 e :=
  conflict_iff check_054a00526d21_58 e
example : tests check_054a00526d21_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第八十九条（节选）　道路运输从业人员被吊销从业资格证的，自被吊销之日起五年内不得重新取得从业资格证。
直接禁止行为
-/
def check_054a00526d21_89 : Rule := ⟨.direct, "道路运输从业人员被吊销从业资格证的，自被吊销之日起五年内", "", "重新取得从业资格证"⟩
theorem rule_054a00526d21_89 (e : Evidence) :
    review check_054a00526d21_89 e = .conflict ↔ conflictFacts check_054a00526d21_89 e :=
  conflict_iff check_054a00526d21_89 e
example : tests check_054a00526d21_89 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三条（节选）　任何组织和个人不得强迫、欺骗、利诱他人捐献遗体或者人体器官；
直接禁止行为
-/
def check_68808a260b78_3 : Rule := ⟨.direct, "任何组织和个人", "", "强迫、欺骗、利诱他人捐献遗体或者人体器官"⟩
theorem rule_68808a260b78_3 (e : Evidence) :
    review check_68808a260b78_3 e = .conflict ↔ conflictFacts check_68808a260b78_3 e :=
  conflict_iff check_68808a260b78_3 e
example : tests check_68808a260b78_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十五条（节选）　未经批准不得改变土地用途。
须事先取得批准
-/
def check_579a902cfc87_15 : Rule := ⟨.prior .approval, "未经批准", "未经批准", "改变土地用途"⟩
theorem rule_579a902cfc87_15 (e : Evidence) :
    review check_579a902cfc87_15 e = .conflict ↔ conflictFacts check_579a902cfc87_15 e :=
  conflict_iff check_579a902cfc87_15 e
example : tests check_579a902cfc87_15 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十四条（节选）　经营快递业务的企业不得违反国家有关服务规定以增加资费为条件投递快件。
直接禁止行为
-/
def check_579a902cfc87_44 : Rule := ⟨.direct, "经营快递业务的企业", "", "违反国家有关服务规定以增加资费为条件投递快件"⟩
theorem rule_579a902cfc87_44 (e : Evidence) :
    review check_579a902cfc87_44 e = .conflict ↔ conflictFacts check_579a902cfc87_44 e :=
  conflict_iff check_579a902cfc87_44 e
example : tests check_579a902cfc87_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十一条（节选）　禁止在防护林内进行毁林开荒和毁林采石、采砂、取土以及其他毁林行为。
直接禁止行为
-/
def check_57f5748c07d4_31 : Rule := ⟨.direct, "", "", "在防护林内进行毁林开荒和毁林采石、采砂、取土以及其他毁林行为"⟩
theorem rule_57f5748c07d4_31 (e : Evidence) :
    review check_57f5748c07d4_31 e = .conflict ↔ conflictFacts check_57f5748c07d4_31 e :=
  conflict_iff check_57f5748c07d4_31 e
example : tests check_57f5748c07d4_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十三条（节选）　新造的水源涵养林、水土保持林，在五年内禁止砍柴、放牧。
直接禁止行为
-/
def check_57f5748c07d4_33 : Rule := ⟨.direct, "新造的水源涵养林、水土保持林，在五年内", "", "砍柴、放牧"⟩
theorem rule_57f5748c07d4_33 (e : Evidence) :
    review check_57f5748c07d4_33 e = .conflict ↔ conflictFacts check_57f5748c07d4_33 e :=
  conflict_iff check_57f5748c07d4_33 e
example : tests check_57f5748c07d4_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第九条（节选）　专职或者兼职工会工作人员不得担任用人单位协商代表。
直接禁止行为
-/
def check_eb6d09f35f2d_9 : Rule := ⟨.direct, "专职或者兼职工会工作人员", "", "担任用人单位协商代表"⟩
theorem rule_eb6d09f35f2d_9 (e : Evidence) :
    review check_eb6d09f35f2d_9 e = .conflict ↔ conflictFacts check_eb6d09f35f2d_9 e :=
  conflict_iff check_eb6d09f35f2d_9 e
example : tests check_eb6d09f35f2d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十条（节选）　新设立的风景名胜区与自然保护区不得重合或者交叉；
直接禁止行为
-/
def check_582f013a7e63_10 : Rule := ⟨.direct, "新设立的风景名胜区与自然保护区", "", "重合或者交叉"⟩
theorem rule_582f013a7e63_10 (e : Evidence) :
    review check_582f013a7e63_10 e = .conflict ↔ conflictFacts check_582f013a7e63_10 e :=
  conflict_iff check_582f013a7e63_10 e
example : tests check_582f013a7e63_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十五条（节选）　风景名胜区详细规划未经批准不得进行工程建设。
须事先取得批准
-/
def check_582f013a7e63_15 : Rule := ⟨.prior .approval, "风景名胜区详细规划未经批准", "未经批准", "进行工程建设"⟩
theorem rule_582f013a7e63_15 (e : Evidence) :
    review check_582f013a7e63_15 e = .conflict ↔ conflictFacts check_582f013a7e63_15 e :=
  conflict_iff check_582f013a7e63_15 e
example : tests check_582f013a7e63_15 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十一条（节选）　进行生态工程建设的，禁止引进或使用外来有害物种。
直接禁止行为
-/
def check_582f013a7e63_31 : Rule := ⟨.direct, "进行生态工程建设的，", "", "引进或使用外来有害物种"⟩
theorem rule_582f013a7e63_31 (e : Evidence) :
    review check_582f013a7e63_31 e = .conflict ↔ conflictFacts check_582f013a7e63_31 e :=
  conflict_iff check_582f013a7e63_31 e
example : tests check_582f013a7e63_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十三条（节选）　在高等级公路两侧建筑控制区范围内禁止架设与公路平行的各类架空管线。
直接禁止行为
-/
def check_6a3a61f06dc8_13 : Rule := ⟨.direct, "在高等级公路两侧建筑控制区范围内", "", "架设与公路平行的各类架空管线"⟩
theorem rule_6a3a61f06dc8_13 (e : Evidence) :
    review check_6a3a61f06dc8_13 e = .conflict ↔ conflictFacts check_6a3a61f06dc8_13 e :=
  conflict_iff check_6a3a61f06dc8_13 e
example : tests check_6a3a61f06dc8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
