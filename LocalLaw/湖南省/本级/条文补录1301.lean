import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十三条（节选）　禁止水泥船、排筏、渔业船舶、农用船舶或者报废船舶从事渡运。
直接禁止行为
-/
def check_2916068213cd_13 : Rule := ⟨.direct, "", "", "水泥船、排筏、渔业船舶、农用船舶或者报废船舶从事渡运"⟩
theorem rule_2916068213cd_13 (e : Evidence) :
    review check_2916068213cd_13 e = .conflict ↔ conflictFacts check_2916068213cd_13 e :=
  conflict_iff check_2916068213cd_13 e
example : tests check_2916068213cd_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十七条（节选）　禁止在航道内从事水上餐饮、漂流、游乐等经营活动。
直接禁止行为
-/
def check_2916068213cd_27 : Rule := ⟨.direct, "", "", "在航道内从事水上餐饮、漂流、游乐等经营活动"⟩
theorem rule_2916068213cd_27 (e : Evidence) :
    review check_2916068213cd_27 e = .conflict ↔ conflictFacts check_2916068213cd_27 e :=
  conflict_iff check_2916068213cd_27 e
example : tests check_2916068213cd_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十四条（节选）　在饮用水水源准保护区内，禁止新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_1194d1dd4b28_14 : Rule := ⟨.direct, "在饮用水水源准保护区内，", "", "新建、扩建对水体污染严重的建设项目"⟩
theorem rule_1194d1dd4b28_14 (e : Evidence) :
    review check_1194d1dd4b28_14 e = .conflict ↔ conflictFacts check_1194d1dd4b28_14 e :=
  conflict_iff check_1194d1dd4b28_14 e
example : tests check_1194d1dd4b28_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十七条（节选）　在一级保护区内禁止网箱养鱼；
直接禁止行为
-/
def check_1194d1dd4b28_17 : Rule := ⟨.direct, "在一级保护区内", "", "网箱养鱼"⟩
theorem rule_1194d1dd4b28_17 (e : Evidence) :
    review check_1194d1dd4b28_17 e = .conflict ↔ conflictFacts check_1194d1dd4b28_17 e :=
  conflict_iff check_1194d1dd4b28_17 e
example : tests check_1194d1dd4b28_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十八条（节选）　禁止采伐一级保护区内的林木；
直接禁止行为
-/
def check_1194d1dd4b28_18 : Rule := ⟨.direct, "", "", "采伐一级保护区内的林木"⟩
theorem rule_1194d1dd4b28_18 (e : Evidence) :
    review check_1194d1dd4b28_18 e = .conflict ↔ conflictFacts check_1194d1dd4b28_18 e :=
  conflict_iff check_1194d1dd4b28_18 e
example : tests check_1194d1dd4b28_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十九条（节选）　乡镇人民代表大会主席团成员不得担任本级人民政府的职务；
直接禁止行为
-/
def check_42ec4a660a56_29 : Rule := ⟨.direct, "乡镇人民代表大会主席团成员", "", "担任本级人民政府的职务"⟩
theorem rule_42ec4a660a56_29 (e : Evidence) :
    review check_42ec4a660a56_29 e = .conflict ↔ conflictFacts check_42ec4a660a56_29 e :=
  conflict_iff check_42ec4a660a56_29 e
example : tests check_42ec4a660a56_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十七条（节选）　乡镇人民政府不得违反国家规定举借债务或者为任何单位和个人的债务提供担保。
直接禁止行为
-/
def check_a3165bd450e6_27 : Rule := ⟨.direct, "乡镇人民政府", "", "违反国家规定举借债务或者为任何单位和个人的债务提供担保"⟩
theorem rule_a3165bd450e6_27 (e : Evidence) :
    review check_a3165bd450e6_27 e = .conflict ↔ conflictFacts check_a3165bd450e6_27 e :=
  conflict_iff check_a3165bd450e6_27 e
example : tests check_a3165bd450e6_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十一条（节选）　培育和开发人力资源，不得危害国家安全和社会秩序。
直接禁止行为
-/
def check_06004adb6b71_21 : Rule := ⟨.direct, "培育和开发人力资源，", "", "危害国家安全和社会秩序"⟩
theorem rule_06004adb6b71_21 (e : Evidence) :
    review check_06004adb6b71_21 e = .conflict ↔ conflictFacts check_06004adb6b71_21 e :=
  conflict_iff check_06004adb6b71_21 e
example : tests check_06004adb6b71_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十八条（节选）　任命决定通过以前，不得对外公布。
直接禁止行为
-/
def check_6b30b4b9e108_28 : Rule := ⟨.direct, "任命决定通过以前，", "", "对外公布"⟩
theorem rule_6b30b4b9e108_28 (e : Evidence) :
    review check_6b30b4b9e108_28 e = .conflict ↔ conflictFacts check_6b30b4b9e108_28 e :=
  conflict_iff check_6b30b4b9e108_28 e
example : tests check_6b30b4b9e108_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第七条（节选）　不得以备案、注册、年检、认定、认证、设立分公司、要求特定行政区域业绩、在本地区缴纳税收社保或者与本地经营主体组成联合体等形式设定或者变相设定准入门槛；
直接禁止行为
-/
def check_383ee5cc2574_7 : Rule := ⟨.direct, "", "", "以备案、注册、年检、认定、认证、设立分公司、要求特定行政区域业绩、在本地区缴纳税收社保或者与本地经营主体组成联合体等形式设定或者变相设定准入门槛"⟩
theorem rule_383ee5cc2574_7 (e : Evidence) :
    review check_383ee5cc2574_7 e = .conflict ↔ conflictFacts check_383ee5cc2574_7 e :=
  conflict_iff check_383ee5cc2574_7 e
example : tests check_383ee5cc2574_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第十一条（节选）　任何单位不得擅自设立收费项目、提高收费标准、扩大收费范围。
擅自行为限制
-/
def check_383ee5cc2574_11 : Rule := ⟨.unilateral, "任何单位", "擅自", "设立收费项目、提高收费标准、扩大收费范围"⟩
theorem rule_383ee5cc2574_11 (e : Evidence) :
    review check_383ee5cc2574_11 e = .conflict ↔ conflictFacts check_383ee5cc2574_11 e :=
  conflict_iff check_383ee5cc2574_11 e
example : tests check_383ee5cc2574_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十三条（节选）　不得以拖延服务等方式强迫市场主体接受不合理条件；
直接禁止行为
-/
def check_383ee5cc2574_23 : Rule := ⟨.direct, "", "", "以拖延服务等方式强迫市场主体接受不合理条件"⟩
theorem rule_383ee5cc2574_23 (e : Evidence) :
    review check_383ee5cc2574_23 e = .conflict ↔ conflictFacts check_383ee5cc2574_23 e :=
  conflict_iff check_383ee5cc2574_23 e
example : tests check_383ee5cc2574_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十一条（节选）　禁止利用体育经营活动从事赌博和危害人民群众身心健康以及其他危害社会治安的活动。
直接禁止行为
-/
def check_673dbdadd69f_11 : Rule := ⟨.direct, "", "", "利用体育经营活动从事赌博和危害人民群众身心健康以及其他危害社会治安的活动"⟩
theorem rule_673dbdadd69f_11 (e : Evidence) :
    review check_673dbdadd69f_11 e = .conflict ↔ conflictFacts check_673dbdadd69f_11 e :=
  conflict_iff check_673dbdadd69f_11 e
example : tests check_673dbdadd69f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二十五条（节选）　农业机械驾驶证不得转借、伪造、变造。
直接禁止行为
-/
def check_45a90e957fdf_25 : Rule := ⟨.direct, "农业机械驾驶证", "", "转借、伪造、变造"⟩
theorem rule_45a90e957fdf_25 (e : Evidence) :
    review check_45a90e957fdf_25 e = .conflict ↔ conflictFacts check_45a90e957fdf_25 e :=
  conflict_iff check_45a90e957fdf_25 e
example : tests check_45a90e957fdf_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十条（节选）　禁止在蔬菜、瓜果、茶叶、中草药材的种植过程中及粮食、油料作物生产后期使用剧毒、高毒、高残留农药。
直接禁止行为
-/
def check_0da9261f43f9_10 : Rule := ⟨.direct, "", "", "在蔬菜、瓜果、茶叶、中草药材的种植过程中及粮食、油料作物生产后期使用剧毒、高毒、高残留农药"⟩
theorem rule_0da9261f43f9_10 (e : Evidence) :
    review check_0da9261f43f9_10 e = .conflict ↔ conflictFacts check_0da9261f43f9_10 e :=
  conflict_iff check_0da9261f43f9_10 e
example : tests check_0da9261f43f9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十三条（节选）　禁止在基本农田保护区内处置或者堆放固体废弃物。
直接禁止行为
-/
def check_0da9261f43f9_13 : Rule := ⟨.direct, "", "", "在基本农田保护区内处置或者堆放固体废弃物"⟩
theorem rule_0da9261f43f9_13 (e : Evidence) :
    review check_0da9261f43f9_13 e = .conflict ↔ conflictFacts check_0da9261f43f9_13 e :=
  conflict_iff check_0da9261f43f9_13 e
example : tests check_0da9261f43f9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十一条（节选）　禁止伪造、冒用、转让、买卖无公害农产品产地认定证书、产品认证证书和标志。
直接禁止行为
-/
def check_0da9261f43f9_21 : Rule := ⟨.direct, "", "", "伪造、冒用、转让、买卖无公害农产品产地认定证书、产品认证证书和标志"⟩
theorem rule_0da9261f43f9_21 (e : Evidence) :
    review check_0da9261f43f9_21 e = .conflict ↔ conflictFacts check_0da9261f43f9_21 e :=
  conflict_iff check_0da9261f43f9_21 e
example : tests check_0da9261f43f9_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十三条（节选）　在财政拨款经费中已列支的募捐工作成本，不得在募捐财产中重复列支。
直接禁止行为
-/
def check_34028403cd11_23 : Rule := ⟨.direct, "在财政拨款经费中已列支的募捐工作成本，", "", "在募捐财产中重复列支"⟩
theorem rule_34028403cd11_23 (e : Evidence) :
    review check_34028403cd11_23 e = .conflict ↔ conflictFacts check_34028403cd11_23 e :=
  conflict_iff check_34028403cd11_23 e
example : tests check_34028403cd11_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十二条（节选）　公民参加县级以下人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_27397d0c188a_32 : Rule := ⟨.direct, "公民参加县级以下人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_27397d0c188a_32 (e : Evidence) :
    review check_27397d0c188a_32 e = .conflict ↔ conflictFacts check_27397d0c188a_32 e :=
  conflict_iff check_27397d0c188a_32 e
example : tests check_27397d0c188a_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十五条（节选）　代表候选人及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女等近亲属不得担任监票人、计票人以及流动票箱工作人员。
直接禁止行为
-/
def check_27397d0c188a_35 : Rule := ⟨.direct, "代表候选人及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女等近亲属", "", "担任监票人、计票人以及流动票箱工作人员"⟩
theorem rule_27397d0c188a_35 (e : Evidence) :
    review check_27397d0c188a_35 e = .conflict ↔ conflictFacts check_27397d0c188a_35 e :=
  conflict_iff check_27397d0c188a_35 e
example : tests check_27397d0c188a_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十五条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_6363cb16537e_15 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_6363cb16537e_15 (e : Evidence) :
    review check_6363cb16537e_15 e = .conflict ↔ conflictFacts check_6363cb16537e_15 e :=
  conflict_iff check_6363cb16537e_15 e
example : tests check_6363cb16537e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十条（节选）　禁止在大于二十五度的陡坡地开垦耕地；
直接禁止行为
-/
def check_1cfac0445d67_10 : Rule := ⟨.direct, "", "", "在大于二十五度的陡坡地开垦耕地"⟩
theorem rule_1cfac0445d67_10 (e : Evidence) :
    review check_1cfac0445d67_10 e = .conflict ↔ conflictFacts check_1cfac0445d67_10 e :=
  conflict_iff check_1cfac0445d67_10 e
example : tests check_1cfac0445d67_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十四条（节选）　禁止截留、滞留和挪用。
直接禁止行为
-/
def check_1cfac0445d67_24 : Rule := ⟨.direct, "", "", "截留、滞留和挪用"⟩
theorem rule_1cfac0445d67_24 (e : Evidence) :
    review check_1cfac0445d67_24 e = .conflict ↔ conflictFacts check_1cfac0445d67_24 e :=
  conflict_iff check_1cfac0445d67_24 e
example : tests check_1cfac0445d67_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十三条（节选）　禁止违反规定在城市道路非机动车道、人行道上建设建（构）筑物、摆摊设点和从事其他占道行为。
直接禁止行为
-/
def check_c80f74b9c063_13 : Rule := ⟨.direct, "", "", "违反规定在城市道路非机动车道、人行道上建设建（构）筑物、摆摊设点和从事其他占道行为"⟩
theorem rule_c80f74b9c063_13 (e : Evidence) :
    review check_c80f74b9c063_13 e = .conflict ↔ conflictFacts check_c80f74b9c063_13 e :=
  conflict_iff check_c80f74b9c063_13 e
example : tests check_c80f74b9c063_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十条（节选）　禁止随意更换城市行道树。
直接禁止行为
-/
def check_c80f74b9c063_20 : Rule := ⟨.direct, "", "", "随意更换城市行道树"⟩
theorem rule_c80f74b9c063_20 (e : Evidence) :
    review check_c80f74b9c063_20 e = .conflict ↔ conflictFacts check_c80f74b9c063_20 e :=
  conflict_iff check_c80f74b9c063_20 e
example : tests check_c80f74b9c063_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十二条（节选）　严禁擅自占用或者挖掘城市道路。
擅自行为限制
-/
def check_c80f74b9c063_22 : Rule := ⟨.unilateral, "", "擅自", "占用或者挖掘城市道路"⟩
theorem rule_c80f74b9c063_22 (e : Evidence) :
    review check_c80f74b9c063_22 e = .conflict ↔ conflictFacts check_c80f74b9c063_22 e :=
  conflict_iff check_c80f74b9c063_22 e
example : tests check_c80f74b9c063_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第五条（节选）　禁止在土壤重金属背景值高的地区及与土壤、水源有关的地方病高发区或者造成污染的工矿企业以及垃圾场、医院、生活区附近建蔬菜基地。
直接禁止行为
-/
def check_5265bac1856e_5 : Rule := ⟨.direct, "", "", "在土壤重金属背景值高的地区及与土壤、水源有关的地方病高发区或者造成污染的工矿企业以及垃圾场、医院、生活区附近建蔬菜基地"⟩
theorem rule_5265bac1856e_5 (e : Evidence) :
    review check_5265bac1856e_5 e = .conflict ↔ conflictFacts check_5265bac1856e_5 e :=
  conflict_iff check_5265bac1856e_5 e
example : tests check_5265bac1856e_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十一条（节选）　禁止在蔬菜基地内建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物或者进行其他破坏蔬菜基地的活动。
直接禁止行为
-/
def check_5265bac1856e_11 : Rule := ⟨.direct, "", "", "在蔬菜基地内建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物或者进行其他破坏蔬菜基地的活动"⟩
theorem rule_5265bac1856e_11 (e : Evidence) :
    review check_5265bac1856e_11 e = .conflict ↔ conflictFacts check_5265bac1856e_11 e :=
  conflict_iff check_5265bac1856e_11 e
example : tests check_5265bac1856e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十三条（节选）　禁止在蔬菜基地附近新建污染物排放超过国家规定标准的工程项目。
直接禁止行为
-/
def check_5265bac1856e_13 : Rule := ⟨.direct, "", "", "在蔬菜基地附近新建污染物排放超过国家规定标准的工程项目"⟩
theorem rule_5265bac1856e_13 (e : Evidence) :
    review check_5265bac1856e_13 e = .conflict ↔ conflictFacts check_5265bac1856e_13 e :=
  conflict_iff check_5265bac1856e_13 e
example : tests check_5265bac1856e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十三条（节选）　禁止任何单位和个人闲置、荒芜基本农田。
直接禁止行为
-/
def check_4dcc74973216_13 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜基本农田"⟩
theorem rule_4dcc74973216_13 (e : Evidence) :
    review check_4dcc74973216_13 e = .conflict ↔ conflictFacts check_4dcc74973216_13 e :=
  conflict_iff check_4dcc74973216_13 e
example : tests check_4dcc74973216_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十一条（节选）　禁止引入一类外来物种。
直接禁止行为
-/
def check_a23e6517915b_11 : Rule := ⟨.direct, "", "", "引入一类外来物种"⟩
theorem rule_a23e6517915b_11 (e : Evidence) :
    review check_a23e6517915b_11 e = .conflict ↔ conflictFacts check_a23e6517915b_11 e :=
  conflict_iff check_a23e6517915b_11 e
example : tests check_a23e6517915b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十四条（节选）　有移民工作任务的人民政府设立的城镇迁建工程建设指挥部等临时管理机构不是一级财务核算单位，移民资金不得经其转拨。
直接禁止行为
-/
def check_154248f7cd84_34 : Rule := ⟨.direct, "有移民工作任务的人民政府设立的城镇迁建工程建设指挥部等临时管理机构不是一级财务核算单位，移民资金", "", "经其转拨"⟩
theorem rule_154248f7cd84_34 (e : Evidence) :
    review check_154248f7cd84_34 e = .conflict ↔ conflictFacts check_154248f7cd84_34 e :=
  conflict_iff check_154248f7cd84_34 e
example : tests check_154248f7cd84_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第九条（节选）　鼓励学校投保校方责任保险及附加无过失责任保险，保险费用不得向学生收取。
直接禁止行为
-/
def check_9d2f422ff47c_9 : Rule := ⟨.direct, "鼓励学校投保校方责任保险及附加无过失责任保险，保险费用", "", "向学生收取"⟩
theorem rule_9d2f422ff47c_9 (e : Evidence) :
    review check_9d2f422ff47c_9 e = .conflict ↔ conflictFacts check_9d2f422ff47c_9 e :=
  conflict_iff check_9d2f422ff47c_9 e
example : tests check_9d2f422ff47c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十条（节选）　禁止占用、锁闭、封堵生产经营场所或者员工宿舍的安全出口和疏散通道。
直接禁止行为
-/
def check_a33ab50857a3_20 : Rule := ⟨.direct, "", "", "占用、锁闭、封堵生产经营场所或者员工宿舍的安全出口和疏散通道"⟩
theorem rule_a33ab50857a3_20 (e : Evidence) :
    review check_a33ab50857a3_20 e = .conflict ↔ conflictFacts check_a33ab50857a3_20 e :=
  conflict_iff check_a33ab50857a3_20 e
example : tests check_a33ab50857a3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十八条（节选）　禁止在寺观教堂外利用投影、灯光、绘画等手段营造大型露天宗教图像、影像。
直接禁止行为
-/
def check_39a4b2aab65b_18 : Rule := ⟨.direct, "", "", "在寺观教堂外利用投影、灯光、绘画等手段营造大型露天宗教图像、影像"⟩
theorem rule_39a4b2aab65b_18 (e : Evidence) :
    review check_39a4b2aab65b_18 e = .conflict ↔ conflictFacts check_39a4b2aab65b_18 e :=
  conflict_iff check_39a4b2aab65b_18 e
example : tests check_39a4b2aab65b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十三条（节选）　宗教团体、宗教院校、宗教活动场所以外的组织和个人不得以宗教名义组织开展放生活动。
直接禁止行为
-/
def check_39a4b2aab65b_33 : Rule := ⟨.direct, "宗教团体、宗教院校、宗教活动场所以外的组织和个人", "", "以宗教名义组织开展放生活动"⟩
theorem rule_39a4b2aab65b_33 (e : Evidence) :
    review check_39a4b2aab65b_33 e = .conflict ↔ conflictFacts check_39a4b2aab65b_33 e :=
  conflict_iff check_39a4b2aab65b_33 e
example : tests check_39a4b2aab65b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十四条（节选）　禁止在宗教院校以外的学校以及其他教育机构和托幼场所传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_39a4b2aab65b_34 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校以及其他教育机构和托幼场所传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_39a4b2aab65b_34 (e : Evidence) :
    review check_39a4b2aab65b_34 e = .conflict ↔ conflictFacts check_39a4b2aab65b_34 e :=
  conflict_iff check_39a4b2aab65b_34 e
example : tests check_39a4b2aab65b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十五条（节选）　禁止在宗教活动场所以外的公共场所利用散发宗教内部资料性出版物、光碟、传单等宗教宣传资料和播放宗教音视频等方式扰乱社会秩序。
直接禁止行为
-/
def check_39a4b2aab65b_35 : Rule := ⟨.direct, "", "", "在宗教活动场所以外的公共场所利用散发宗教内部资料性出版物、光碟、传单等宗教宣传资料和播放宗教音视频等方式扰乱社会秩序"⟩
theorem rule_39a4b2aab65b_35 (e : Evidence) :
    review check_39a4b2aab65b_35 e = .conflict ↔ conflictFacts check_39a4b2aab65b_35 e :=
  conflict_iff check_39a4b2aab65b_35 e
example : tests check_39a4b2aab65b_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十三条（节选）　宗教团体、宗教院校、宗教活动场所以外的组织或者个人不得通过设置功德箱、奉献箱、乜贴箱等方式接受或者变相接受宗教性的捐赠。
直接禁止行为
-/
def check_39a4b2aab65b_43 : Rule := ⟨.direct, "宗教团体、宗教院校、宗教活动场所以外的组织或者个人", "", "通过设置功德箱、奉献箱、乜贴箱等方式接受或者变相接受宗教性的捐赠"⟩
theorem rule_39a4b2aab65b_43 (e : Evidence) :
    review check_39a4b2aab65b_43 e = .conflict ↔ conflictFacts check_39a4b2aab65b_43 e :=
  conflict_iff check_39a4b2aab65b_43 e
example : tests check_39a4b2aab65b_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十四条（节选）　宗教团体、宗教院校、宗教活动场所不得接受境外组织和个人附带条件的捐赠。
直接禁止行为
-/
def check_39a4b2aab65b_44 : Rule := ⟨.direct, "宗教团体、宗教院校、宗教活动场所", "", "接受境外组织和个人附带条件的捐赠"⟩
theorem rule_39a4b2aab65b_44 (e : Evidence) :
    review check_39a4b2aab65b_44 e = .conflict ↔ conflictFacts check_39a4b2aab65b_44 e :=
  conflict_iff check_39a4b2aab65b_44 e
example : tests check_39a4b2aab65b_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十条（节选）　禁止在学校周边二百米范围内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的场所。
直接禁止行为
-/
def check_86fa7b368847_20 : Rule := ⟨.direct, "", "", "在学校周边二百米范围内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的场所"⟩
theorem rule_86fa7b368847_20 (e : Evidence) :
    review check_86fa7b368847_20 e = .conflict ↔ conflictFacts check_86fa7b368847_20 e :=
  conflict_iff check_86fa7b368847_20 e
example : tests check_86fa7b368847_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五十四条（节选）　学校不得以捐赠款物作为学生入学的条件。
直接禁止行为
-/
def check_86fa7b368847_54 : Rule := ⟨.direct, "学校", "", "以捐赠款物作为学生入学的条件"⟩
theorem rule_86fa7b368847_54 (e : Evidence) :
    review check_86fa7b368847_54 e = .conflict ↔ conflictFacts check_86fa7b368847_54 e :=
  conflict_iff check_86fa7b368847_54 e
example : tests check_86fa7b368847_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第七条（节选）　单位不得违反会计法和国家统一会计制度的规定设账；
直接禁止行为
-/
def check_a645d43621d8_7 : Rule := ⟨.direct, "单位", "", "违反会计法和国家统一会计制度的规定设账"⟩
theorem rule_a645d43621d8_7 (e : Evidence) :
    review check_a645d43621d8_7 e = .conflict ↔ conflictFacts check_a645d43621d8_7 e :=
  conflict_iff check_a645d43621d8_7 e
example : tests check_a645d43621d8_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第十五条（节选）　总会计师、会计机构负责人、会计主管和出纳的配偶、直系血亲、三代以内旁系血亲及近姻亲，不得在本单位从事会计工作；
直接禁止行为
-/
def check_a645d43621d8_15 : Rule := ⟨.direct, "总会计师、会计机构负责人、会计主管和出纳的配偶、直系血亲、三代以内旁系血亲及近姻亲，", "", "在本单位从事会计工作"⟩
theorem rule_a645d43621d8_15 (e : Evidence) :
    review check_a645d43621d8_15 e = .conflict ↔ conflictFacts check_a645d43621d8_15 e :=
  conflict_iff check_a645d43621d8_15 e
example : tests check_a645d43621d8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十一条（节选）　国家工作人员不得兼职从事代理记账业务。
直接禁止行为
-/
def check_a645d43621d8_21 : Rule := ⟨.direct, "国家工作人员", "", "兼职从事代理记账业务"⟩
theorem rule_a645d43621d8_21 (e : Evidence) :
    review check_a645d43621d8_21 e = .conflict ↔ conflictFacts check_a645d43621d8_21 e :=
  conflict_iff check_a645d43621d8_21 e
example : tests check_a645d43621d8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十八条（节选）　禁止强行通过或者故意堵塞车辆通行收费站车道；
直接禁止行为
-/
def check_34628f8b2e6d_28 : Rule := ⟨.direct, "", "", "强行通过或者故意堵塞车辆通行收费站车道"⟩
theorem rule_34628f8b2e6d_28 (e : Evidence) :
    review check_34628f8b2e6d_28 e = .conflict ↔ conflictFacts check_34628f8b2e6d_28 e :=
  conflict_iff check_34628f8b2e6d_28 e
example : tests check_34628f8b2e6d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第二十二条（节选）　财政部门不得因经济实体取得合法收入减拨农业技术推广事业费。
直接禁止行为
-/
def check_0850954ee4bd_22 : Rule := ⟨.direct, "财政部门", "", "因经济实体取得合法收入减拨农业技术推广事业费"⟩
theorem rule_0850954ee4bd_22 (e : Evidence) :
    review check_0850954ee4bd_22 e = .conflict ↔ conflictFacts check_0850954ee4bd_22 e :=
  conflict_iff check_0850954ee4bd_22 e
example : tests check_0850954ee4bd_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第五条（节选）　农村土地承包及承包合同管理工作经费列入同级财政预算，不得向农民收取。
直接禁止行为
-/
def check_48c22238d545_5 : Rule := ⟨.direct, "农村土地承包及承包合同管理工作经费列入同级财政预算，", "", "向农民收取"⟩
theorem rule_48c22238d545_5 (e : Evidence) :
    review check_48c22238d545_5 e = .conflict ↔ conflictFacts check_48c22238d545_5 e :=
  conflict_iff check_48c22238d545_5 e
example : tests check_48c22238d545_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十三条（节选）　承包方依法取得的农村土地承包经营权受法律保护，任何组织和个人不得侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利。
直接禁止行为
-/
def check_48c22238d545_13 : Rule := ⟨.direct, "承包方依法取得的农村土地承包经营权受法律保护，任何组织和个人", "", "侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利"⟩
theorem rule_48c22238d545_13 (e : Evidence) :
    review check_48c22238d545_13 e = .conflict ↔ conflictFacts check_48c22238d545_13 e :=
  conflict_iff check_48c22238d545_13 e
example : tests check_48c22238d545_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十六条（节选）　农村土地承包经营纠纷仲裁不得向当事人收取费用。
直接禁止行为
-/
def check_48c22238d545_26 : Rule := ⟨.direct, "农村土地承包经营纠纷仲裁", "", "向当事人收取费用"⟩
theorem rule_48c22238d545_26 (e : Evidence) :
    review check_48c22238d545_26 e = .conflict ↔ conflictFacts check_48c22238d545_26 e :=
  conflict_iff check_48c22238d545_26 e
example : tests check_48c22238d545_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第八条（节选）　具有管理公共事务职能的单位及其在职工作人员不得加入农民专业合作社。
直接禁止行为
-/
def check_f303f6afd141_8 : Rule := ⟨.direct, "具有管理公共事务职能的单位及其在职工作人员", "", "加入农民专业合作社"⟩
theorem rule_f303f6afd141_8 (e : Evidence) :
    review check_f303f6afd141_8 e = .conflict ↔ conflictFacts check_f303f6afd141_8 e :=
  conflict_iff check_f303f6afd141_8 e
example : tests check_f303f6afd141_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第九条（节选）　农民专业合作社成员不得以劳务、信用、自然人姓名、商誉、特许经营权或者设定担保的财产等作价出资。
直接禁止行为
-/
def check_f303f6afd141_9 : Rule := ⟨.direct, "农民专业合作社成员", "", "以劳务、信用、自然人姓名、商誉、特许经营权或者设定担保的财产等作价出资"⟩
theorem rule_f303f6afd141_9 (e : Evidence) :
    review check_f303f6afd141_9 e = .conflict ↔ conflictFacts check_f303f6afd141_9 e :=
  conflict_iff check_f303f6afd141_9 e
example : tests check_f303f6afd141_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十二条（节选）　有关部门不得向台湾同胞投资企业或者投资者个人指定中介服务机构或者实行强制服务、强制收费。
直接禁止行为
-/
def check_48b801e6f720_22 : Rule := ⟨.direct, "有关部门", "", "向台湾同胞投资企业或者投资者个人指定中介服务机构或者实行强制服务、强制收费"⟩
theorem rule_48b801e6f720_22 (e : Evidence) :
    review check_48b801e6f720_22 e = .conflict ↔ conflictFacts check_48b801e6f720_22 e :=
  conflict_iff check_48b801e6f720_22 e
example : tests check_48b801e6f720_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第十条（节选）　禁止将农作物秸秆和竹木草等废弃物弃置于河道、湖泊、水库等水体内。
直接禁止行为
-/
def check_fc4674586c53_10 : Rule := ⟨.direct, "", "", "将农作物秸秆和竹木草等废弃物弃置于河道、湖泊、水库等水体内"⟩
theorem rule_fc4674586c53_10 (e : Evidence) :
    review check_fc4674586c53_10 e = .conflict ↔ conflictFacts check_fc4674586c53_10 e :=
  conflict_iff check_fc4674586c53_10 e
example : tests check_fc4674586c53_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第十六条（节选）　禁止将餐厨垃圾及其资源化利用新产品作为食品销售或者用于食品生产。
直接禁止行为
-/
def check_fc4674586c53_16 : Rule := ⟨.direct, "", "", "将餐厨垃圾及其资源化利用新产品作为食品销售或者用于食品生产"⟩
theorem rule_fc4674586c53_16 (e : Evidence) :
    review check_fc4674586c53_16 e = .conflict ↔ conflictFacts check_fc4674586c53_16 e :=
  conflict_iff check_fc4674586c53_16 e
example : tests check_fc4674586c53_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十三条（节选）　被通报批评的国家机关、学校及其他教育机构、新闻媒体、出版单位不得参加文明单位、先进集体等荣誉称号的评选。
直接禁止行为
-/
def check_113011d98c25_23 : Rule := ⟨.direct, "被通报批评的国家机关、学校及其他教育机构、新闻媒体、出版单位", "", "参加文明单位、先进集体等荣誉称号的评选"⟩
theorem rule_113011d98c25_23 (e : Evidence) :
    review check_113011d98c25_23 e = .conflict ↔ conflictFacts check_113011d98c25_23 e :=
  conflict_iff check_113011d98c25_23 e
example : tests check_113011d98c25_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十六条（节选）　转让国有土地使用权不得改变原建设用地规划条件。
直接禁止行为
-/
def check_b1c5fb2e22f5_36 : Rule := ⟨.direct, "转让国有土地使用权", "", "改变原建设用地规划条件"⟩
theorem rule_b1c5fb2e22f5_36 (e : Evidence) :
    review check_b1c5fb2e22f5_36 e = .conflict ↔ conflictFacts check_b1c5fb2e22f5_36 e :=
  conflict_iff check_b1c5fb2e22f5_36 e
example : tests check_b1c5fb2e22f5_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十一条（节选）　居民公约须经居民会议讨论通过，其内容不得与宪法、法律、法规和国家的政策相抵触。
直接禁止行为
-/
def check_6751b24836d2_21 : Rule := ⟨.direct, "居民公约须经居民会议讨论通过，其内容", "", "与宪法、法律、法规和国家的政策相抵触"⟩
theorem rule_6751b24836d2_21 (e : Evidence) :
    review check_6751b24836d2_21 e = .conflict ↔ conflictFacts check_6751b24836d2_21 e :=
  conflict_iff check_6751b24836d2_21 e
example : tests check_6751b24836d2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十二条（节选）　禁止强迫婚育或者利用与精神、智力障碍妇女结婚从事非法活动或者谋取不正当利益。
直接禁止行为
-/
def check_e1ec24e0b964_22 : Rule := ⟨.direct, "", "", "强迫婚育或者利用与精神、智力障碍妇女结婚从事非法活动或者谋取不正当利益"⟩
theorem rule_e1ec24e0b964_22 (e : Evidence) :
    review check_e1ec24e0b964_22 e = .conflict ↔ conflictFacts check_e1ec24e0b964_22 e :=
  conflict_iff check_e1ec24e0b964_22 e
example : tests check_e1ec24e0b964_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十三条（节选）　行政监督部门不得参与编制或者审查、确定标底。
直接禁止行为
-/
def check_4067b4996b07_23 : Rule := ⟨.direct, "行政监督部门", "", "参与编制或者审查、确定标底"⟩
theorem rule_4067b4996b07_23 (e : Evidence) :
    review check_4067b4996b07_23 e = .conflict ↔ conflictFacts check_4067b4996b07_23 e :=
  conflict_iff check_4067b4996b07_23 e
example : tests check_4067b4996b07_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十六条（节选）　招标人、评标委员会成员不得参与投标活动。
直接禁止行为
-/
def check_4067b4996b07_26 : Rule := ⟨.direct, "招标人、评标委员会成员", "", "参与投标活动"⟩
theorem rule_4067b4996b07_26 (e : Evidence) :
    review check_4067b4996b07_26 e = .conflict ↔ conflictFacts check_4067b4996b07_26 e :=
  conflict_iff check_4067b4996b07_26 e
example : tests check_4067b4996b07_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第三十五条（节选）　有关行政监督部门不得以审批等方式干预中标人的确定。
直接禁止行为
-/
def check_4067b4996b07_35 : Rule := ⟨.direct, "有关行政监督部门", "", "以审批等方式干预中标人的确定"⟩
theorem rule_4067b4996b07_35 (e : Evidence) :
    review check_4067b4996b07_35 e = .conflict ↔ conflictFacts check_4067b4996b07_35 e :=
  conflict_iff check_4067b4996b07_35 e
example : tests check_4067b4996b07_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第四条（节选）　教师不得歧视学生；
直接禁止行为
-/
def check_971b2ff5f8e6_4 : Rule := ⟨.direct, "教师", "", "歧视学生"⟩
theorem rule_971b2ff5f8e6_4 (e : Evidence) :
    review check_971b2ff5f8e6_4 e = .conflict ↔ conflictFacts check_971b2ff5f8e6_4 e :=
  conflict_iff check_971b2ff5f8e6_4 e
example : tests check_971b2ff5f8e6_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十四条（节选）　乡村旅游经营者不得在山体滑坡、地表塌陷、泥石流、洪水等自然灾害易发的危险地带开展旅游经营活动。
直接禁止行为
-/
def check_bfc04408d493_24 : Rule := ⟨.direct, "乡村旅游经营者", "", "在山体滑坡、地表塌陷、泥石流、洪水等自然灾害易发的危险地带开展旅游经营活动"⟩
theorem rule_bfc04408d493_24 (e : Evidence) :
    review check_bfc04408d493_24 e = .conflict ↔ conflictFacts check_bfc04408d493_24 e :=
  conflict_iff check_bfc04408d493_24 e
example : tests check_bfc04408d493_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十条（节选）　学校不得违反规定处分未成年学生或者责令义务教育阶段未成年学生停课、转学、退学。
直接禁止行为
-/
def check_b35fcc6b4aaa_10 : Rule := ⟨.direct, "学校", "", "违反规定处分未成年学生或者责令义务教育阶段未成年学生停课、转学、退学"⟩
theorem rule_b35fcc6b4aaa_10 (e : Evidence) :
    review check_b35fcc6b4aaa_10 e = .conflict ↔ conflictFacts check_b35fcc6b4aaa_10 e :=
  conflict_iff check_b35fcc6b4aaa_10 e
example : tests check_b35fcc6b4aaa_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第六条（节选）　一户不得产生二名以上的村民代表。
直接禁止行为
-/
def check_6e5d76538edc_6 : Rule := ⟨.direct, "一户", "", "产生二名以上的村民代表"⟩
theorem rule_6e5d76538edc_6 (e : Evidence) :
    review check_6e5d76538edc_6 e = .conflict ↔ conflictFacts check_6e5d76538edc_6 e :=
  conflict_iff check_6e5d76538edc_6 e
example : tests check_6e5d76538edc_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十三条（节选）　专门用于残疾人就业的公益性岗位不得安排非残疾人就业。
直接禁止行为
-/
def check_8ff6bb81b949_23 : Rule := ⟨.direct, "专门用于残疾人就业的公益性岗位", "", "安排非残疾人就业"⟩
theorem rule_8ff6bb81b949_23 (e : Evidence) :
    review check_8ff6bb81b949_23 e = .conflict ↔ conflictFacts check_8ff6bb81b949_23 e :=
  conflict_iff check_8ff6bb81b949_23 e
example : tests check_8ff6bb81b949_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十七条（节选）　严禁采用技术手段对胎儿进行性别鉴定。
直接禁止行为
-/
def check_d836c11ece02_17 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行性别鉴定"⟩
theorem rule_d836c11ece02_17 (e : Evidence) :
    review check_d836c11ece02_17 e = .conflict ↔ conflictFacts check_d836c11ece02_17 e :=
  conflict_iff check_d836c11ece02_17 e
example : tests check_d836c11ece02_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十二条（节选）　实施义务教育的公办学校不得转为民办学校。
直接禁止行为
-/
def check_72f84cd5052d_12 : Rule := ⟨.direct, "实施义务教育的公办学校", "", "转为民办学校"⟩
theorem rule_72f84cd5052d_12 (e : Evidence) :
    review check_72f84cd5052d_12 e = .conflict ↔ conflictFacts check_72f84cd5052d_12 e :=
  conflict_iff check_72f84cd5052d_12 e
example : tests check_72f84cd5052d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十三条（节选）　民办学校向受教育者收费不得违反国家规定。
直接禁止行为
-/
def check_72f84cd5052d_23 : Rule := ⟨.direct, "民办学校向受教育者收费", "", "违反国家规定"⟩
theorem rule_72f84cd5052d_23 (e : Evidence) :
    review check_72f84cd5052d_23 e = .conflict ↔ conflictFacts check_72f84cd5052d_23 e :=
  conflict_iff check_72f84cd5052d_23 e
example : tests check_72f84cd5052d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十四条（节选）　禁止传播篡改、伪造的天气预报和灾害性天气警报。
直接禁止行为
-/
def check_33a8cb61dc35_14 : Rule := ⟨.direct, "", "", "传播篡改、伪造的天气预报和灾害性天气警报"⟩
theorem rule_33a8cb61dc35_14 (e : Evidence) :
    review check_33a8cb61dc35_14 e = .conflict ↔ conflictFacts check_33a8cb61dc35_14 e :=
  conflict_iff check_33a8cb61dc35_14 e
example : tests check_33a8cb61dc35_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十七条（节选）　禁止新建、扩建取用地下水的建设项目。
直接禁止行为
-/
def check_85db4955626b_27 : Rule := ⟨.direct, "", "", "新建、扩建取用地下水的建设项目"⟩
theorem rule_85db4955626b_27 (e : Evidence) :
    review check_85db4955626b_27 e = .conflict ↔ conflictFacts check_85db4955626b_27 e :=
  conflict_iff check_85db4955626b_27 e
example : tests check_85db4955626b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十九条（节选）　消防救援机构和有关部门及其工作人员不得利用职权为用户指定消防产品的品牌、销售单位或者指定消防技术服务机构、消防设施施工单位。
直接禁止行为
-/
def check_043552042f00_49 : Rule := ⟨.direct, "消防救援机构和有关部门及其工作人员", "", "利用职权为用户指定消防产品的品牌、销售单位或者指定消防技术服务机构、消防设施施工单位"⟩
theorem rule_043552042f00_49 (e : Evidence) :
    review check_043552042f00_49 e = .conflict ↔ conflictFacts check_043552042f00_49 e :=
  conflict_iff check_043552042f00_49 e
example : tests check_043552042f00_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十六条（节选）　禁止任何单位或者个人占用、堵塞、封闭消防车通道。
直接禁止行为
-/
def check_043552042f00_56 : Rule := ⟨.direct, "", "", "任何单位或者个人占用、堵塞、封闭消防车通道"⟩
theorem rule_043552042f00_56 (e : Evidence) :
    review check_043552042f00_56 e = .conflict ↔ conflictFacts check_043552042f00_56 e :=
  conflict_iff check_043552042f00_56 e
example : tests check_043552042f00_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十二条（节选）　禁止在港口水域内从事捕捞、采掘、养殖、种植活动。
直接禁止行为
-/
def check_45418695b22d_32 : Rule := ⟨.direct, "", "", "在港口水域内从事捕捞、采掘、养殖、种植活动"⟩
theorem rule_45418695b22d_32 (e : Evidence) :
    review check_45418695b22d_32 e = .conflict ↔ conflictFacts check_45418695b22d_32 e :=
  conflict_iff check_45418695b22d_32 e
example : tests check_45418695b22d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十七条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_47a5c4ea0190_17 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_47a5c4ea0190_17 (e : Evidence) :
    review check_47a5c4ea0190_17 e = .conflict ↔ conflictFacts check_47a5c4ea0190_17 e :=
  conflict_iff check_47a5c4ea0190_17 e
example : tests check_47a5c4ea0190_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第八条（节选）　建设单位不得委托无证单位承担建设工程设计和施工。
直接禁止行为
-/
def check_fd41d37ee818_8 : Rule := ⟨.direct, "建设单位", "", "委托无证单位承担建设工程设计和施工"⟩
theorem rule_fd41d37ee818_8 (e : Evidence) :
    review check_fd41d37ee818_8 e = .conflict ↔ conflictFacts check_fd41d37ee818_8 e :=
  conflict_iff check_fd41d37ee818_8 e
example : tests check_fd41d37ee818_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第七条（节选）　各级人民政府及其公安、财政等部门不得给公安机关交通管理部门下达或者变相下达罚款指标；
直接禁止行为
-/
def check_bd2f37a387fe_7 : Rule := ⟨.direct, "各级人民政府及其公安、财政等部门", "", "给公安机关交通管理部门下达或者变相下达罚款指标"⟩
theorem rule_bd2f37a387fe_7 (e : Evidence) :
    review check_bd2f37a387fe_7 e = .conflict ↔ conflictFacts check_bd2f37a387fe_7 e :=
  conflict_iff check_bd2f37a387fe_7 e
example : tests check_bd2f37a387fe_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十条（节选）　禁止教练员饮酒后进行随车实操教学。
直接禁止行为
-/
def check_bd2f37a387fe_10 : Rule := ⟨.direct, "", "", "教练员饮酒后进行随车实操教学"⟩
theorem rule_bd2f37a387fe_10 (e : Evidence) :
    review check_bd2f37a387fe_10 e = .conflict ↔ conflictFacts check_bd2f37a387fe_10 e :=
  conflict_iff check_bd2f37a387fe_10 e
example : tests check_bd2f37a387fe_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十四条（节选）　在允许机动车进出非机动车道、人行道的路段，机动车进出时不得妨碍非机动车、行人正常通行。
直接禁止行为
-/
def check_bd2f37a387fe_24 : Rule := ⟨.direct, "在允许机动车进出非机动车道、人行道的路段，机动车进出时", "", "妨碍非机动车、行人正常通行"⟩
theorem rule_bd2f37a387fe_24 (e : Evidence) :
    review check_bd2f37a387fe_24 e = .conflict ↔ conflictFacts check_bd2f37a387fe_24 e :=
  conflict_iff check_bd2f37a387fe_24 e
example : tests check_bd2f37a387fe_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第七条（节选）　禁止在行洪河道内种植阻碍行洪的林木和高秆作物。
直接禁止行为
-/
def check_ec2268f15ef2_7 : Rule := ⟨.direct, "", "", "在行洪河道内种植阻碍行洪的林木和高秆作物"⟩
theorem rule_ec2268f15ef2_7 (e : Evidence) :
    review check_ec2268f15ef2_7 e = .conflict ↔ conflictFacts check_ec2268f15ef2_7 e :=
  conflict_iff check_ec2268f15ef2_7 e
example : tests check_ec2268f15ef2_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十九条（节选）　其他部门和单位不得向社会发布汛情公告。
直接禁止行为
-/
def check_ec2268f15ef2_19 : Rule := ⟨.direct, "其他部门和单位", "", "向社会发布汛情公告"⟩
theorem rule_ec2268f15ef2_19 (e : Evidence) :
    review check_ec2268f15ef2_19 e = .conflict ↔ conflictFacts check_ec2268f15ef2_19 e :=
  conflict_iff check_ec2268f15ef2_19 e
example : tests check_ec2268f15ef2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十六条（节选）　禁止利用未成年人乞讨牟利。
直接禁止行为
-/
def check_edab4d55ca21_16 : Rule := ⟨.direct, "", "", "利用未成年人乞讨牟利"⟩
theorem rule_edab4d55ca21_16 (e : Evidence) :
    review check_edab4d55ca21_16 e = .conflict ↔ conflictFacts check_edab4d55ca21_16 e :=
  conflict_iff check_edab4d55ca21_16 e
example : tests check_edab4d55ca21_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第九条（节选）　家庭教育不得采取溺爱、威胁、禁闭等不适当的方式。
直接禁止行为
-/
def check_1a7c0d9fe3ff_9 : Rule := ⟨.direct, "家庭教育", "", "采取溺爱、威胁、禁闭等不适当的方式"⟩
theorem rule_1a7c0d9fe3ff_9 (e : Evidence) :
    review check_1a7c0d9fe3ff_9 e = .conflict ↔ conflictFacts check_1a7c0d9fe3ff_9 e :=
  conflict_iff check_1a7c0d9fe3ff_9 e
example : tests check_1a7c0d9fe3ff_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十六条（节选）　在崀山风景名胜区外围保护区内，禁止设立造纸、制革、化工、冶炼、印染、炼油、电镀、酿造、制药和其他污染环境的企业。
直接禁止行为
-/
def check_a7a7aa1d3ac1_16 : Rule := ⟨.direct, "在崀山风景名胜区外围保护区内，", "", "设立造纸、制革、化工、冶炼、印染、炼油、电镀、酿造、制药和其他污染环境的企业"⟩
theorem rule_a7a7aa1d3ac1_16 (e : Evidence) :
    review check_a7a7aa1d3ac1_16 e = .conflict ↔ conflictFacts check_a7a7aa1d3ac1_16 e :=
  conflict_iff check_a7a7aa1d3ac1_16 e
example : tests check_a7a7aa1d3ac1_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十七条（节选）　禁止在崀山风景名胜区内学习驾驶机动车辆或者使用非客运车辆载客营运。
直接禁止行为
-/
def check_a7a7aa1d3ac1_27 : Rule := ⟨.direct, "", "", "在崀山风景名胜区内学习驾驶机动车辆或者使用非客运车辆载客营运"⟩
theorem rule_a7a7aa1d3ac1_27 (e : Evidence) :
    review check_a7a7aa1d3ac1_27 e = .conflict ↔ conflictFacts check_a7a7aa1d3ac1_27 e :=
  conflict_iff check_a7a7aa1d3ac1_27 e
example : tests check_a7a7aa1d3ac1_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第四条（节选）　不得损害国家利益、社会公共利益以及他人的合法权益。
直接禁止行为
-/
def check_67368b9b6757_4 : Rule := ⟨.direct, "", "", "损害国家利益、社会公共利益以及他人的合法权益"⟩
theorem rule_67368b9b6757_4 (e : Evidence) :
    review check_67368b9b6757_4 e = .conflict ↔ conflictFacts check_67368b9b6757_4 e :=
  conflict_iff check_67368b9b6757_4 e
example : tests check_67368b9b6757_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十五条（节选）　禁止伪造、涂改、转让设计图签、图章和资质等级证书。
直接禁止行为
-/
def check_67368b9b6757_15 : Rule := ⟨.direct, "", "", "伪造、涂改、转让设计图签、图章和资质等级证书"⟩
theorem rule_67368b9b6757_15 (e : Evidence) :
    review check_67368b9b6757_15 e = .conflict ↔ conflictFacts check_67368b9b6757_15 e :=
  conflict_iff check_67368b9b6757_15 e
example : tests check_67368b9b6757_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十九条（节选）　不得越级、超范围承包。
直接禁止行为
-/
def check_67368b9b6757_19 : Rule := ⟨.direct, "", "", "越级、超范围承包"⟩
theorem rule_67368b9b6757_19 (e : Evidence) :
    review check_67368b9b6757_19 e = .conflict ↔ conflictFacts check_67368b9b6757_19 e :=
  conflict_iff check_67368b9b6757_19 e
example : tests check_67368b9b6757_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十条（节选）　禁止承包方转包工程业务。
直接禁止行为
-/
def check_67368b9b6757_20 : Rule := ⟨.direct, "", "", "承包方转包工程业务"⟩
theorem rule_67368b9b6757_20 (e : Evidence) :
    review check_67368b9b6757_20 e = .conflict ↔ conflictFacts check_67368b9b6757_20 e :=
  conflict_iff check_67368b9b6757_20 e
example : tests check_67368b9b6757_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十一条（节选）　禁止在建筑市场中进行不正当竞争活动。
直接禁止行为
-/
def check_67368b9b6757_21 : Rule := ⟨.direct, "", "", "在建筑市场中进行不正当竞争活动"⟩
theorem rule_67368b9b6757_21 (e : Evidence) :
    review check_67368b9b6757_21 e = .conflict ↔ conflictFacts check_67368b9b6757_21 e :=
  conflict_iff check_67368b9b6757_21 e
example : tests check_67368b9b6757_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十七条（节选）　未进行竣工验收或者验收不合格的建设工程，不得交付使用。
直接禁止行为
-/
def check_67368b9b6757_27 : Rule := ⟨.direct, "未进行竣工验收或者验收不合格的建设工程，", "", "交付使用"⟩
theorem rule_67368b9b6757_27 (e : Evidence) :
    review check_67368b9b6757_27 e = .conflict ↔ conflictFacts check_67368b9b6757_27 e :=
  conflict_iff check_67368b9b6757_27 e
example : tests check_67368b9b6757_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十八条（节选）　禁止在建设工程上使用不符合产品质量标准和设计要求的建筑材料、建筑构配件、设备。
直接禁止行为
-/
def check_67368b9b6757_28 : Rule := ⟨.direct, "", "", "在建设工程上使用不符合产品质量标准和设计要求的建筑材料、建筑构配件、设备"⟩
theorem rule_67368b9b6757_28 (e : Evidence) :
    review check_67368b9b6757_28 e = .conflict ↔ conflictFacts check_67368b9b6757_28 e :=
  conflict_iff check_67368b9b6757_28 e
example : tests check_67368b9b6757_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十三条（节选）　勘察设计人员不得私自承接勘察设计业务。
直接禁止行为
-/
def check_3a45e4edce13_13 : Rule := ⟨.direct, "勘察设计人员", "", "私自承接勘察设计业务"⟩
theorem rule_3a45e4edce13_13 (e : Evidence) :
    review check_3a45e4edce13_13 e = .conflict ↔ conflictFacts check_3a45e4edce13_13 e :=
  conflict_iff check_3a45e4edce13_13 e
example : tests check_3a45e4edce13_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十四条（节选）　勘察设计单位不得允许个人或者其他单位以本单位名义从事勘察设计活动。
直接禁止行为
-/
def check_3a45e4edce13_14 : Rule := ⟨.direct, "勘察设计单位", "", "允许个人或者其他单位以本单位名义从事勘察设计活动"⟩
theorem rule_3a45e4edce13_14 (e : Evidence) :
    review check_3a45e4edce13_14 e = .conflict ↔ conflictFacts check_3a45e4edce13_14 e :=
  conflict_iff check_3a45e4edce13_14 e
example : tests check_3a45e4edce13_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十六条（节选）　禁止转让、涂改、伪造勘察设计单位的资质证书、图签、资质专用章和从业人员执业资格证书、执业印章。
直接禁止行为
-/
def check_3a45e4edce13_16 : Rule := ⟨.direct, "", "", "转让、涂改、伪造勘察设计单位的资质证书、图签、资质专用章和从业人员执业资格证书、执业印章"⟩
theorem rule_3a45e4edce13_16 (e : Evidence) :
    review check_3a45e4edce13_16 e = .conflict ↔ conflictFacts check_3a45e4edce13_16 e :=
  conflict_iff check_3a45e4edce13_16 e
example : tests check_3a45e4edce13_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十一条（节选）　总承包方不得将主体部分业务再分包给其他勘察设计单位。
直接禁止行为
-/
def check_3a45e4edce13_21 : Rule := ⟨.direct, "总承包方", "", "将主体部分业务再分包给其他勘察设计单位"⟩
theorem rule_3a45e4edce13_21 (e : Evidence) :
    review check_3a45e4edce13_21 e = .conflict ↔ conflictFacts check_3a45e4edce13_21 e :=
  conflict_iff check_3a45e4edce13_21 e
example : tests check_3a45e4edce13_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十二条（节选）　禁止勘察设计单位将其承包的勘察设计业务转包给他人。
直接禁止行为
-/
def check_3a45e4edce13_22 : Rule := ⟨.direct, "", "", "勘察设计单位将其承包的勘察设计业务转包给他人"⟩
theorem rule_3a45e4edce13_22 (e : Evidence) :
    review check_3a45e4edce13_22 e = .conflict ↔ conflictFacts check_3a45e4edce13_22 e :=
  conflict_iff check_3a45e4edce13_22 e
example : tests check_3a45e4edce13_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十一条（节选）　设计文件经审查批准后不得随意修改；
直接禁止行为
-/
def check_3a45e4edce13_31 : Rule := ⟨.direct, "设计文件经审查批准后", "", "随意修改"⟩
theorem rule_3a45e4edce13_31 (e : Evidence) :
    review check_3a45e4edce13_31 e = .conflict ↔ conflictFacts check_3a45e4edce13_31 e :=
  conflict_iff check_3a45e4edce13_31 e
example : tests check_3a45e4edce13_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十条（节选）　在职的国家机关工作人员不得在监理单位任职。
直接禁止行为
-/
def check_abcd02e455d4_10 : Rule := ⟨.direct, "在职的国家机关工作人员", "", "在监理单位任职"⟩
theorem rule_abcd02e455d4_10 (e : Evidence) :
    review check_abcd02e455d4_10 e = .conflict ↔ conflictFacts check_abcd02e455d4_10 e :=
  conflict_iff check_abcd02e455d4_10 e
example : tests check_abcd02e455d4_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十一条（节选）　监理单位及其监理工程师与被监理工程的承包单位以及工程材料、构配件和设备供应单位，不得有隶属关系或者其他利害关系。
直接禁止行为
-/
def check_abcd02e455d4_11 : Rule := ⟨.direct, "监理单位及其监理工程师与被监理工程的承包单位以及工程材料、构配件和设备供应单位，", "", "有隶属关系或者其他利害关系"⟩
theorem rule_abcd02e455d4_11 (e : Evidence) :
    review check_abcd02e455d4_11 e = .conflict ↔ conflictFacts check_abcd02e455d4_11 e :=
  conflict_iff check_abcd02e455d4_11 e
example : tests check_abcd02e455d4_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十条（节选）　禁止施工单位和其他有关单位向不具有预拌混凝土、预制构（配）件专业资质的生产单位采购预拌混凝土和预制构（配）件。
直接禁止行为
-/
def check_c7d028f60503_30 : Rule := ⟨.direct, "", "", "施工单位和其他有关单位向不具有预拌混凝土、预制构（配）件专业资质的生产单位采购预拌混凝土和预制构（配）件"⟩
theorem rule_c7d028f60503_30 (e : Evidence) :
    review check_c7d028f60503_30 e = .conflict ↔ conflictFacts check_c7d028f60503_30 e :=
  conflict_iff check_c7d028f60503_30 e
example : tests check_c7d028f60503_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十九条（节选）　县（市、区）人民政府征兵办公室不得擅自接收或者调换被部队退回的新兵。
擅自行为限制
-/
def check_aee67845f267_29 : Rule := ⟨.unilateral, "县（市、区）人民政府征兵办公室", "擅自", "接收或者调换被部队退回的新兵"⟩
theorem rule_aee67845f267_29 (e : Evidence) :
    review check_aee67845f267_29 e = .conflict ↔ conflictFacts check_aee67845f267_29 e :=
  conflict_iff check_aee67845f267_29 e
example : tests check_aee67845f267_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十四条（节选）　新闻报导、文艺创作和电影电视摄制不得有歧视、侮辱、丑化少数民族的内容。
直接禁止行为
-/
def check_1f3a8252a692_24 : Rule := ⟨.direct, "新闻报导、文艺创作和电影电视摄制", "", "有歧视、侮辱、丑化少数民族的内容"⟩
theorem rule_1f3a8252a692_24 (e : Evidence) :
    review check_1f3a8252a692_24 e = .conflict ↔ conflictFacts check_1f3a8252a692_24 e :=
  conflict_iff check_1f3a8252a692_24 e
example : tests check_1f3a8252a692_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十条（节选）　禁止任何单位和个人将水泥生产企业生产的散装水泥进行包装后销售。
直接禁止行为
-/
def check_b23c350477b5_10 : Rule := ⟨.direct, "", "", "任何单位和个人将水泥生产企业生产的散装水泥进行包装后销售"⟩
theorem rule_b23c350477b5_10 (e : Evidence) :
    review check_b23c350477b5_10 e = .conflict ↔ conflictFacts check_b23c350477b5_10 e :=
  conflict_iff check_b23c350477b5_10 e
example : tests check_b23c350477b5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十七条（节选）　设区的市建成区内的建设工程（不含居民家庭装饰装修工程），禁止施工现场机器搅拌砂浆。
直接禁止行为
-/
def check_b23c350477b5_17 : Rule := ⟨.direct, "设区的市建成区内的建设工程（不含居民家庭装饰装修工程），", "", "施工现场机器搅拌砂浆"⟩
theorem rule_b23c350477b5_17 (e : Evidence) :
    review check_b23c350477b5_17 e = .conflict ↔ conflictFacts check_b23c350477b5_17 e :=
  conflict_iff check_b23c350477b5_17 e
example : tests check_b23c350477b5_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十六条（节选）　国有不可移动文物不得转让、抵押。
直接禁止行为
-/
def check_62f449e0197c_16 : Rule := ⟨.direct, "国有不可移动文物", "", "转让、抵押"⟩
theorem rule_62f449e0197c_16 (e : Evidence) :
    review check_62f449e0197c_16 e = .conflict ↔ conflictFacts check_62f449e0197c_16 e :=
  conflict_iff check_62f449e0197c_16 e
example : tests check_62f449e0197c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十二条（节选）　禁止伪造、转让、出租、出借、涂改新型墙体材料产品认定证书。
直接禁止行为
-/
def check_3c67da2c6372_22 : Rule := ⟨.direct, "", "", "伪造、转让、出租、出借、涂改新型墙体材料产品认定证书"⟩
theorem rule_3c67da2c6372_22 (e : Evidence) :
    review check_3c67da2c6372_22 e = .conflict ↔ conflictFacts check_3c67da2c6372_22 e :=
  conflict_iff check_3c67da2c6372_22 e
example : tests check_3c67da2c6372_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十四条（节选）　禁止任何单位和个人占用耕地建窑或者在耕地上取土生产粘土砖。
直接禁止行为
-/
def check_3c67da2c6372_24 : Rule := ⟨.direct, "", "", "任何单位和个人占用耕地建窑或者在耕地上取土生产粘土砖"⟩
theorem rule_3c67da2c6372_24 (e : Evidence) :
    review check_3c67da2c6372_24 e = .conflict ↔ conflictFacts check_3c67da2c6372_24 e :=
  conflict_iff check_3c67da2c6372_24 e
example : tests check_3c67da2c6372_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十三条（节选）　实行政府指导价、政府定价的，经营者不得擅自设立收费项目、扩大收费范围、提高收费标准。
擅自行为限制
-/
def check_5b96e9738f0e_13 : Rule := ⟨.unilateral, "实行政府指导价、政府定价的，经营者", "擅自", "设立收费项目、扩大收费范围、提高收费标准"⟩
theorem rule_5b96e9738f0e_13 (e : Evidence) :
    review check_5b96e9738f0e_13 e = .conflict ↔ conflictFacts check_5b96e9738f0e_13 e :=
  conflict_iff check_5b96e9738f0e_13 e
example : tests check_5b96e9738f0e_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十六条（节选）　森林采伐限额实行分级管理、分项控制，不得突破和串用。
直接禁止行为
-/
def check_fd04f3864540_16 : Rule := ⟨.direct, "森林采伐限额实行分级管理、分项控制，", "", "突破和串用"⟩
theorem rule_fd04f3864540_16 (e : Evidence) :
    review check_fd04f3864540_16 e = .conflict ↔ conflictFacts check_fd04f3864540_16 e :=
  conflict_iff check_fd04f3864540_16 e
example : tests check_fd04f3864540_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十一条（节选）　办理林木采伐许可证，不得在国务院和省人民政府规定的收费以外代扣代收其他税费。
直接禁止行为
-/
def check_fd04f3864540_21 : Rule := ⟨.direct, "办理林木采伐许可证，", "", "在国务院和省人民政府规定的收费以外代扣代收其他税费"⟩
theorem rule_fd04f3864540_21 (e : Evidence) :
    review check_fd04f3864540_21 e = .conflict ↔ conflictFacts check_fd04f3864540_21 e :=
  conflict_iff check_fd04f3864540_21 e
example : tests check_fd04f3864540_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第九条（节选）　禁止在有毒有害物质超过规定标准的区域采集、生产食用林产品或建立食用林产品生产基地。
直接禁止行为
-/
def check_476285bee129_9 : Rule := ⟨.direct, "", "", "在有毒有害物质超过规定标准的区域采集、生产食用林产品或建立食用林产品生产基地"⟩
theorem rule_476285bee129_9 (e : Evidence) :
    review check_476285bee129_9 e = .conflict ↔ conflictFacts check_476285bee129_9 e :=
  conflict_iff check_476285bee129_9 e
example : tests check_476285bee129_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十六条（节选）　上级林业行政主管部门监督抽查的林产品，下级林业行政主管部门不得另行重复抽查。
直接禁止行为
-/
def check_476285bee129_16 : Rule := ⟨.direct, "上级林业行政主管部门监督抽查的林产品，下级林业行政主管部门", "", "另行重复抽查"⟩
theorem rule_476285bee129_16 (e : Evidence) :
    review check_476285bee129_16 e = .conflict ↔ conflictFacts check_476285bee129_16 e :=
  conflict_iff check_476285bee129_16 e
example : tests check_476285bee129_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十六条（节选）　在武陵源世界自然遗产保护范围内，禁止开设航空游览、表演、竞技项目。
直接禁止行为
-/
def check_74947b0dd3d5_26 : Rule := ⟨.direct, "在武陵源世界自然遗产保护范围内，", "", "开设航空游览、表演、竞技项目"⟩
theorem rule_74947b0dd3d5_26 (e : Evidence) :
    review check_74947b0dd3d5_26 e = .conflict ↔ conflictFacts check_74947b0dd3d5_26 e :=
  conflict_iff check_74947b0dd3d5_26 e
example : tests check_74947b0dd3d5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十七条（节选）　禁止超容量接待游人。
直接禁止行为
-/
def check_74947b0dd3d5_27 : Rule := ⟨.direct, "", "", "超容量接待游人"⟩
theorem rule_74947b0dd3d5_27 (e : Evidence) :
    review check_74947b0dd3d5_27 e = .conflict ↔ conflictFacts check_74947b0dd3d5_27 e :=
  conflict_iff check_74947b0dd3d5_27 e
example : tests check_74947b0dd3d5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十五条（节选）　禁止在保护区内设置、张贴商业广告。
直接禁止行为
-/
def check_74947b0dd3d5_35 : Rule := ⟨.direct, "", "", "在保护区内设置、张贴商业广告"⟩
theorem rule_74947b0dd3d5_35 (e : Evidence) :
    review check_74947b0dd3d5_35 e = .conflict ↔ conflictFacts check_74947b0dd3d5_35 e :=
  conflict_iff check_74947b0dd3d5_35 e
example : tests check_74947b0dd3d5_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十二条（节选）　禁止将营运车辆交给无运输资格证件的人员使用。
直接禁止行为
-/
def check_98fe292538e0_22 : Rule := ⟨.direct, "", "", "将营运车辆交给无运输资格证件的人员使用"⟩
theorem rule_98fe292538e0_22 (e : Evidence) :
    review check_98fe292538e0_22 e = .conflict ↔ conflictFacts check_98fe292538e0_22 e :=
  conflict_iff check_98fe292538e0_22 e
example : tests check_98fe292538e0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第二十七条（节选）　从事餐饮、洗浴、洗涤、洗车等经营活动的单位和个人不得向雨水收集管网或者水体直接排放经营活动产生的污水。
直接禁止行为
-/
def check_dae270e2313d_27 : Rule := ⟨.direct, "从事餐饮、洗浴、洗涤、洗车等经营活动的单位和个人", "", "向雨水收集管网或者水体直接排放经营活动产生的污水"⟩
theorem rule_dae270e2313d_27 (e : Evidence) :
    review check_dae270e2313d_27 e = .conflict ↔ conflictFacts check_dae270e2313d_27 e :=
  conflict_iff check_dae270e2313d_27 e
example : tests check_dae270e2313d_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第六条（节选）　禁止规划兴建妨碍防洪安全、严重破坏生态环境的水能资源开发利用项目。
直接禁止行为
-/
def check_f565fc4ebdf5_6 : Rule := ⟨.direct, "", "", "规划兴建妨碍防洪安全、严重破坏生态环境的水能资源开发利用项目"⟩
theorem rule_f565fc4ebdf5_6 (e : Evidence) :
    review check_f565fc4ebdf5_6 e = .conflict ↔ conflictFacts check_f565fc4ebdf5_6 e :=
  conflict_iff check_f565fc4ebdf5_6 e
example : tests check_f565fc4ebdf5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十一条（节选）　禁止生产、销售、使用不符合机动车国家安全技术标准的货运车辆。
直接禁止行为
-/
def check_58d2dc9e7847_11 : Rule := ⟨.direct, "", "", "生产、销售、使用不符合机动车国家安全技术标准的货运车辆"⟩
theorem rule_58d2dc9e7847_11 (e : Evidence) :
    review check_58d2dc9e7847_11 e = .conflict ↔ conflictFacts check_58d2dc9e7847_11 e :=
  conflict_iff check_58d2dc9e7847_11 e
example : tests check_58d2dc9e7847_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十八条（节选）　禁止在湖区布局对生态系统有严重影响的产业。
直接禁止行为
-/
def check_d5d34d1941fb_18 : Rule := ⟨.direct, "", "", "在湖区布局对生态系统有严重影响的产业"⟩
theorem rule_d5d34d1941fb_18 (e : Evidence) :
    review check_d5d34d1941fb_18 e = .conflict ↔ conflictFacts check_d5d34d1941fb_18 e :=
  conflict_iff check_d5d34d1941fb_18 e
example : tests check_d5d34d1941fb_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十九条（节选）　禁止填湖造地、围湖造田、建设矮围网围、填埋湿地等非法侵占河湖水域或者违法利用、占用河湖岸线的行为。
直接禁止行为
-/
def check_d5d34d1941fb_19 : Rule := ⟨.direct, "", "", "填湖造地、围湖造田、建设矮围网围、填埋湿地等非法侵占河湖水域或者违法利用、占用河湖岸线的行为"⟩
theorem rule_d5d34d1941fb_19 (e : Evidence) :
    review check_d5d34d1941fb_19 e = .conflict ↔ conflictFacts check_d5d34d1941fb_19 e :=
  conflict_iff check_d5d34d1941fb_19 e
example : tests check_d5d34d1941fb_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十七条（节选）　禁止在湖区的自然保护区种植欧美黑杨等不利于涵养水源、破坏生物多样性的树种。
直接禁止行为
-/
def check_d5d34d1941fb_37 : Rule := ⟨.direct, "", "", "在湖区的自然保护区种植欧美黑杨等不利于涵养水源、破坏生物多样性的树种"⟩
theorem rule_d5d34d1941fb_37 (e : Evidence) :
    review check_d5d34d1941fb_37 e = .conflict ↔ conflictFacts check_d5d34d1941fb_37 e :=
  conflict_iff check_d5d34d1941fb_37 e
example : tests check_d5d34d1941fb_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十三条（节选）　禁止向水域倾倒污染物。
直接禁止行为
-/
def check_ef5783cf724e_13 : Rule := ⟨.direct, "", "", "向水域倾倒污染物"⟩
theorem rule_ef5783cf724e_13 (e : Evidence) :
    review check_ef5783cf724e_13 e = .conflict ↔ conflictFacts check_ef5783cf724e_13 e :=
  conflict_iff check_ef5783cf724e_13 e
example : tests check_ef5783cf724e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十四条（节选）　禁止在江河、湖泊和渠道内弃置、堆放阻碍行洪的物体和种植妨碍行洪的林木、高秆作物或者设置妨碍行洪的网箱、拦湖拦河渔具。
直接禁止行为
-/
def check_ef5783cf724e_14 : Rule := ⟨.direct, "", "", "在江河、湖泊和渠道内弃置、堆放阻碍行洪的物体和种植妨碍行洪的林木、高秆作物或者设置妨碍行洪的网箱、拦湖拦河渔具"⟩
theorem rule_ef5783cf724e_14 (e : Evidence) :
    review check_ef5783cf724e_14 e = .conflict ↔ conflictFacts check_ef5783cf724e_14 e :=
  conflict_iff check_ef5783cf724e_14 e
example : tests check_ef5783cf724e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十条（节选）　防护林由洞庭湖区水利工程管理机构组织营造和管理，任何单位和个人不得侵占、破坏、任意砍伐。
直接禁止行为
-/
def check_ef5783cf724e_20 : Rule := ⟨.direct, "防护林由洞庭湖区水利工程管理机构组织营造和管理，任何单位和个人", "", "侵占、破坏、任意砍伐"⟩
theorem rule_ef5783cf724e_20 (e : Evidence) :
    review check_ef5783cf724e_20 e = .conflict ↔ conflictFacts check_ef5783cf724e_20 e :=
  conflict_iff check_ef5783cf724e_20 e
example : tests check_ef5783cf724e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十四条（节选）　禁止擅自启闭水闸闸门。
擅自行为限制
-/
def check_ef5783cf724e_24 : Rule := ⟨.unilateral, "", "擅自", "启闭水闸闸门"⟩
theorem rule_ef5783cf724e_24 (e : Evidence) :
    review check_ef5783cf724e_24 e = .conflict ↔ conflictFacts check_ef5783cf724e_24 e :=
  conflict_iff check_ef5783cf724e_24 e
example : tests check_ef5783cf724e_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十八条（节选）　经营者无正当理由，不得拒绝或者延误向消费者提供其所经营的商品或者服务。
直接禁止行为
-/
def check_9719d3949c56_18 : Rule := ⟨.direct, "经营者无正当理由，", "", "拒绝或者延误向消费者提供其所经营的商品或者服务"⟩
theorem rule_9719d3949c56_18 (e : Evidence) :
    review check_9719d3949c56_18 e = .conflict ↔ conflictFacts check_9719d3949c56_18 e :=
  conflict_iff check_9719d3949c56_18 e
example : tests check_9719d3949c56_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十五条（节选）　禁止炸鱼、毒鱼、电力捕鱼。
直接禁止行为
-/
def check_120c656d809b_25 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电力捕鱼"⟩
theorem rule_120c656d809b_25 (e : Evidence) :
    review check_120c656d809b_25 e = .conflict ↔ conflictFacts check_120c656d809b_25 e :=
  conflict_iff check_120c656d809b_25 e
example : tests check_120c656d809b_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十七条（节选）　禁止捕捞散仔鱼和有重要经济价值的水生动物苗种。
直接禁止行为
-/
def check_120c656d809b_27 : Rule := ⟨.direct, "", "", "捕捞散仔鱼和有重要经济价值的水生动物苗种"⟩
theorem rule_120c656d809b_27 (e : Evidence) :
    review check_120c656d809b_27 e = .conflict ↔ conflictFacts check_120c656d809b_27 e :=
  conflict_iff check_120c656d809b_27 e
example : tests check_120c656d809b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二十四条（节选）　禁止在湘江流域饮用水水源一级保护区内从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
直接禁止行为
-/
def check_e44140fc931c_24 : Rule := ⟨.direct, "", "", "在湘江流域饮用水水源一级保护区内从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动"⟩
theorem rule_e44140fc931c_24 (e : Evidence) :
    review check_e44140fc931c_24 e = .conflict ↔ conflictFacts check_e44140fc931c_24 e :=
  conflict_iff check_e44140fc931c_24 e
example : tests check_e44140fc931c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十八条（节选）　禁止无排污许可证或者违反排污许可规定排放污染物。
直接禁止行为
-/
def check_e44140fc931c_38 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可规定排放污染物"⟩
theorem rule_e44140fc931c_38 (e : Evidence) :
    review check_e44140fc931c_38 e = .conflict ↔ conflictFacts check_e44140fc931c_38 e :=
  conflict_iff check_e44140fc931c_38 e
example : tests check_e44140fc931c_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第四十二条（节选）　禁止在湘江干流和一、二级支流水域上经营餐饮业。
直接禁止行为
-/
def check_e44140fc931c_42 : Rule := ⟨.direct, "", "", "在湘江干流和一、二级支流水域上经营餐饮业"⟩
theorem rule_e44140fc931c_42 (e : Evidence) :
    review check_e44140fc931c_42 e = .conflict ↔ conflictFacts check_e44140fc931c_42 e :=
  conflict_iff check_e44140fc931c_42 e
example : tests check_e44140fc931c_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第四十三条（节选）　禁止向水体排放、弃置船舶污染物和废弃物。
直接禁止行为
-/
def check_e44140fc931c_43 : Rule := ⟨.direct, "", "", "向水体排放、弃置船舶污染物和废弃物"⟩
theorem rule_e44140fc931c_43 (e : Evidence) :
    review check_e44140fc931c_43 e = .conflict ↔ conflictFacts check_e44140fc931c_43 e :=
  conflict_iff check_e44140fc931c_43 e
example : tests check_e44140fc931c_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十一条（节选）　禁止船舶吃水高于航道实际水深使用航道。
直接禁止行为
-/
def check_e44140fc931c_61 : Rule := ⟨.direct, "", "", "船舶吃水高于航道实际水深使用航道"⟩
theorem rule_e44140fc931c_61 (e : Evidence) :
    review check_e44140fc931c_61 e = .conflict ↔ conflictFacts check_e44140fc931c_61 e :=
  conflict_iff check_e44140fc931c_61 e
example : tests check_e44140fc931c_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十六条（节选）　受助人及其近亲属，不得捏造事实、诬告陷害救助人或者采取非法手段干扰救助人正常生活。
直接禁止行为
-/
def check_8d908d3a1c8b_16 : Rule := ⟨.direct, "受助人及其近亲属，", "", "捏造事实、诬告陷害救助人或者采取非法手段干扰救助人正常生活"⟩
theorem rule_8d908d3a1c8b_16 (e : Evidence) :
    review check_8d908d3a1c8b_16 e = .conflict ↔ conflictFacts check_8d908d3a1c8b_16 e :=
  conflict_iff check_8d908d3a1c8b_16 e
example : tests check_8d908d3a1c8b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三条（节选）　禁止任何单位和个人实施危害电力设施安全或者破坏供用电秩序的行为。
直接禁止行为
-/
def check_bde946273f03_3 : Rule := ⟨.direct, "", "", "任何单位和个人实施危害电力设施安全或者破坏供用电秩序的行为"⟩
theorem rule_bde946273f03_3 (e : Evidence) :
    review check_bde946273f03_3 e = .conflict ↔ conflictFacts check_bde946273f03_3 e :=
  conflict_iff check_bde946273f03_3 e
example : tests check_bde946273f03_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三十三条（节选）　禁止生产、销售、出租窃电装置。
直接禁止行为
-/
def check_bde946273f03_33 : Rule := ⟨.direct, "", "", "生产、销售、出租窃电装置"⟩
theorem rule_bde946273f03_33 (e : Evidence) :
    review check_bde946273f03_33 e = .conflict ↔ conflictFacts check_bde946273f03_33 e :=
  conflict_iff check_bde946273f03_33 e
example : tests check_bde946273f03_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十一条（节选）　任何地区、部门、单位、个人不得增加支出项目、扩大享受人员范围、提高开支标准、虚报冒领及骗取、套取基金。
直接禁止行为
-/
def check_6201debd981a_11 : Rule := ⟨.direct, "任何地区、部门、单位、个人", "", "增加支出项目、扩大享受人员范围、提高开支标准、虚报冒领及骗取、套取基金"⟩
theorem rule_6201debd981a_11 (e : Evidence) :
    review check_6201debd981a_11 e = .conflict ↔ conflictFacts check_6201debd981a_11 e :=
  conflict_iff check_6201debd981a_11 e
example : tests check_6201debd981a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
