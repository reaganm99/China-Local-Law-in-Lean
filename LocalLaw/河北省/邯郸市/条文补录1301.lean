import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第八条（节选）　禁止在犬只重点管理区内开办犬只养殖场和进行经营性屠宰犬只活动。
直接禁止行为
-/
def check_4695495632b4_8 : Rule := ⟨.direct, "", "", "在犬只重点管理区内开办犬只养殖场和进行经营性屠宰犬只活动"⟩
theorem rule_4695495632b4_8 (e : Evidence) :
    review check_4695495632b4_8 e = .conflict ↔ conflictFacts check_4695495632b4_8 e :=
  conflict_iff check_4695495632b4_8 e
example : tests check_4695495632b4_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十条（节选）　在列入近期改造计划的城中村和旧城区范围内，不得新建、扩建各类建设项目。
直接禁止行为
-/
def check_9bed9089730c_20 : Rule := ⟨.direct, "在列入近期改造计划的城中村和旧城区范围内，", "", "新建、扩建各类建设项目"⟩
theorem rule_9bed9089730c_20 (e : Evidence) :
    review check_9bed9089730c_20 e = .conflict ↔ conflictFacts check_9bed9089730c_20 e :=
  conflict_iff check_9bed9089730c_20 e
example : tests check_9bed9089730c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十八条（节选）　任何单位和个人不得擅自改变建筑物、构筑物及其他设施的形式、色彩、材质等；
擅自行为限制
-/
def check_9bed9089730c_48 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "改变建筑物、构筑物及其他设施的形式、色彩、材质等"⟩
theorem rule_9bed9089730c_48 (e : Evidence) :
    review check_9bed9089730c_48 e = .conflict ↔ conflictFacts check_9bed9089730c_48 e :=
  conflict_iff check_9bed9089730c_48 e
example : tests check_9bed9089730c_48 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第八条（节选）　在城市饮用水水源保护区内，禁止一切污染水质的行为。
直接禁止行为
-/
def check_fa176c358cbc_8 : Rule := ⟨.direct, "在城市饮用水水源保护区内，", "", "一切污染水质的行为"⟩
theorem rule_fa176c358cbc_8 (e : Evidence) :
    review check_fa176c358cbc_8 e = .conflict ↔ conflictFacts check_fa176c358cbc_8 e :=
  conflict_iff check_fa176c358cbc_8 e
example : tests check_fa176c358cbc_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十四条（节选）　凡在城市规划区城市公共供水管网覆盖范围内，不得建设自备水源。
直接禁止行为
-/
def check_fa176c358cbc_14 : Rule := ⟨.direct, "凡在城市规划区城市公共供水管网覆盖范围内，", "", "建设自备水源"⟩
theorem rule_fa176c358cbc_14 (e : Evidence) :
    review check_fa176c358cbc_14 e = .conflict ↔ conflictFacts check_fa176c358cbc_14 e :=
  conflict_iff check_fa176c358cbc_14 e
example : tests check_fa176c358cbc_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三十八条（节选）　新建住宅小区首次整体供热的热费由建设单位按照小区整体用热面积统一向供热单位交纳，建设单位、供热单位、物业服务企业均不得向热用户另行收取。
直接禁止行为
-/
def check_f0c5a083d1f8_38 : Rule := ⟨.direct, "新建住宅小区首次整体供热的热费由建设单位按照小区整体用热面积统一向供热单位交纳，建设单位、供热单位、物业服务企业均", "", "向热用户另行收取"⟩
theorem rule_f0c5a083d1f8_38 (e : Evidence) :
    review check_f0c5a083d1f8_38 e = .conflict ↔ conflictFacts check_f0c5a083d1f8_38 e :=
  conflict_iff check_f0c5a083d1f8_38 e
example : tests check_f0c5a083d1f8_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十三条（节选）　政府部门、相关机构不得对供热计量装置强制检定收费。
直接禁止行为
-/
def check_f0c5a083d1f8_43 : Rule := ⟨.direct, "政府部门、相关机构", "", "对供热计量装置强制检定收费"⟩
theorem rule_f0c5a083d1f8_43 (e : Evidence) :
    review check_f0c5a083d1f8_43 e = .conflict ↔ conflictFacts check_f0c5a083d1f8_43 e :=
  conflict_iff check_f0c5a083d1f8_43 e
example : tests check_f0c5a083d1f8_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十一条（节选）　禁止在街道及其两侧和公共场地露天从事维修、加工、制作、喷漆、烧烤、店外摆放物品等经营活动。
直接禁止行为
-/
def check_2b7615f24642_21 : Rule := ⟨.direct, "", "", "在街道及其两侧和公共场地露天从事维修、加工、制作、喷漆、烧烤、店外摆放物品等经营活动"⟩
theorem rule_2b7615f24642_21 (e : Evidence) :
    review check_2b7615f24642_21 e = .conflict ↔ conflictFacts check_2b7615f24642_21 e :=
  conflict_iff check_2b7615f24642_21 e
example : tests check_2b7615f24642_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十二条（节选）　不得擅自在街道及其两侧和公共场地摆摊设点或从事商业促销宣传活动。
擅自行为限制
-/
def check_2b7615f24642_22 : Rule := ⟨.unilateral, "", "擅自", "在街道及其两侧和公共场地摆摊设点或从事商业促销宣传活动"⟩
theorem rule_2b7615f24642_22 (e : Evidence) :
    review check_2b7615f24642_22 e = .conflict ↔ conflictFacts check_2b7615f24642_22 e :=
  conflict_iff check_2b7615f24642_22 e
example : tests check_2b7615f24642_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十七条（节选）　禁止在临街建筑物顶部搭棚、设架、堆放物品。
直接禁止行为
-/
def check_2b7615f24642_27 : Rule := ⟨.direct, "", "", "在临街建筑物顶部搭棚、设架、堆放物品"⟩
theorem rule_2b7615f24642_27 (e : Evidence) :
    review check_2b7615f24642_27 e = .conflict ↔ conflictFacts check_2b7615f24642_27 e :=
  conflict_iff check_2b7615f24642_27 e
example : tests check_2b7615f24642_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十八条（节选）　禁止在街道及其两侧的护栏、路牌、电杆、树木、绿篱等处晾晒衣物或者吊挂物品。
直接禁止行为
-/
def check_2b7615f24642_28 : Rule := ⟨.direct, "", "", "在街道及其两侧的护栏、路牌、电杆、树木、绿篱等处晾晒衣物或者吊挂物品"⟩
theorem rule_2b7615f24642_28 (e : Evidence) :
    review check_2b7615f24642_28 e = .conflict ↔ conflictFacts check_2b7615f24642_28 e :=
  conflict_iff check_2b7615f24642_28 e
example : tests check_2b7615f24642_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十九条（节选）　不得有在橱窗、树木、地面、建筑物、构筑物或者其他设施上粘贴、刻画、喷涂、涂写及沿街散发小广告等影响城市容貌的行为。
直接禁止行为
-/
def check_2b7615f24642_39 : Rule := ⟨.direct, "", "", "有在橱窗、树木、地面、建筑物、构筑物或者其他设施上粘贴、刻画、喷涂、涂写及沿街散发小广告等影响城市容貌的行为"⟩
theorem rule_2b7615f24642_39 (e : Evidence) :
    review check_2b7615f24642_39 e = .conflict ↔ conflictFacts check_2b7615f24642_39 e :=
  conflict_iff check_2b7615f24642_39 e
example : tests check_2b7615f24642_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第六条（节选）　禁止任何单位和个人将污水管与雨水管连接。
直接禁止行为
-/
def check_b6fa0ff1c522_6 : Rule := ⟨.direct, "", "", "任何单位和个人将污水管与雨水管连接"⟩
theorem rule_b6fa0ff1c522_6 (e : Evidence) :
    review check_b6fa0ff1c522_6 e = .conflict ↔ conflictFacts check_b6fa0ff1c522_6 e :=
  conflict_iff check_b6fa0ff1c522_6 e
example : tests check_b6fa0ff1c522_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十六条（节选）　严禁砍伐或者迁移古树名木。
直接禁止行为
-/
def check_1639ddf492bc_26 : Rule := ⟨.direct, "", "", "砍伐或者迁移古树名木"⟩
theorem rule_1639ddf492bc_26 (e : Evidence) :
    review check_1639ddf492bc_26 e = .conflict ↔ conflictFacts check_1639ddf492bc_26 e :=
  conflict_iff check_1639ddf492bc_26 e
example : tests check_1639ddf492bc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十四条（节选）　禁止弃耕抛荒或者掠夺性经营。
直接禁止行为
-/
def check_057d1334abd3_14 : Rule := ⟨.direct, "", "", "弃耕抛荒或者掠夺性经营"⟩
theorem rule_057d1334abd3_14 (e : Evidence) :
    review check_057d1334abd3_14 e = .conflict ↔ conflictFacts check_057d1334abd3_14 e :=
  conflict_iff check_057d1334abd3_14 e
example : tests check_057d1334abd3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十七条（节选）　禁止露天焚烧秸秆、树叶、杂草、垃圾等。
直接禁止行为
-/
def check_fe6e45bc579f_17 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、树叶、杂草、垃圾等"⟩
theorem rule_fe6e45bc579f_17 (e : Evidence) :
    review check_fe6e45bc579f_17 e = .conflict ↔ conflictFacts check_fe6e45bc579f_17 e :=
  conflict_iff check_fe6e45bc579f_17 e
example : tests check_fe6e45bc579f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第二十条（节选）　学校不得借用、租用没有有效安全检测证明的车辆接送学生。
直接禁止行为
-/
def check_a968ed3179a0_20 : Rule := ⟨.direct, "学校", "", "借用、租用没有有效安全检测证明的车辆接送学生"⟩
theorem rule_a968ed3179a0_20 (e : Evidence) :
    review check_a968ed3179a0_20 e = .conflict ↔ conflictFacts check_a968ed3179a0_20 e :=
  conflict_iff check_a968ed3179a0_20 e
example : tests check_a968ed3179a0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第二十三条（节选）　中小学校周边200米范围内不得设置网吧、歌厅等限制未成年人进入的场所。
直接禁止行为
-/
def check_a968ed3179a0_23 : Rule := ⟨.direct, "中小学校周边200米范围内", "", "设置网吧、歌厅等限制未成年人进入的场所"⟩
theorem rule_a968ed3179a0_23 (e : Evidence) :
    review check_a968ed3179a0_23 e = .conflict ↔ conflictFacts check_a968ed3179a0_23 e :=
  conflict_iff check_a968ed3179a0_23 e
example : tests check_a968ed3179a0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第二十四条（节选）　学校门前及其两侧50米范围内不得设置集贸市场、摆摊设点、堆放杂物；
直接禁止行为
-/
def check_a968ed3179a0_24 : Rule := ⟨.direct, "学校门前及其两侧50米范围内", "", "设置集贸市场、摆摊设点、堆放杂物"⟩
theorem rule_a968ed3179a0_24 (e : Evidence) :
    review check_a968ed3179a0_24 e = .conflict ↔ conflictFacts check_a968ed3179a0_24 e :=
  conflict_iff check_a968ed3179a0_24 e
example : tests check_a968ed3179a0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十四条（节选）　患有不宜从事教育教学工作疾病、心理疾患的教职工，学校不得安排其从事教育教学及教学辅助工作。
直接禁止行为
-/
def check_a968ed3179a0_34 : Rule := ⟨.direct, "患有不宜从事教育教学工作疾病、心理疾患的教职工，学校", "", "安排其从事教育教学及教学辅助工作"⟩
theorem rule_a968ed3179a0_34 (e : Evidence) :
    review check_a968ed3179a0_34 e = .conflict ↔ conflictFacts check_a968ed3179a0_34 e :=
  conflict_iff check_a968ed3179a0_34 e
example : tests check_a968ed3179a0_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十九条（节选）　办理签注、变更手续不得收取费用。
直接禁止行为
-/
def check_6a37607592b5_19 : Rule := ⟨.direct, "办理签注、变更手续", "", "收取费用"⟩
theorem rule_6a37607592b5_19 (e : Evidence) :
    review check_6a37607592b5_19 e = .conflict ↔ conflictFacts check_6a37607592b5_19 e :=
  conflict_iff check_6a37607592b5_19 e
example : tests check_6a37607592b5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第七条（节选）　禁止涂改、倒卖、出租、出借或者以其他形式非法转让城市建筑垃圾处置核准文件。
直接禁止行为
-/
def check_72e9a35c3025_7 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者以其他形式非法转让城市建筑垃圾处置核准文件"⟩
theorem rule_72e9a35c3025_7 (e : Evidence) :
    review check_72e9a35c3025_7 e = .conflict ↔ conflictFacts check_72e9a35c3025_7 e :=
  conflict_iff check_72e9a35c3025_7 e
example : tests check_72e9a35c3025_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十三条（节选）　建筑垃圾消纳场所不得受纳工业垃圾、生活垃圾、有毒有害垃圾。
直接禁止行为
-/
def check_72e9a35c3025_23 : Rule := ⟨.direct, "建筑垃圾消纳场所", "", "受纳工业垃圾、生活垃圾、有毒有害垃圾"⟩
theorem rule_72e9a35c3025_23 (e : Evidence) :
    review check_72e9a35c3025_23 e = .conflict ↔ conflictFacts check_72e9a35c3025_23 e :=
  conflict_iff check_72e9a35c3025_23 e
example : tests check_72e9a35c3025_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十条（节选）　禁止搞封建迷信活动。
直接禁止行为
-/
def check_57bc783eebab_10 : Rule := ⟨.direct, "", "", "搞封建迷信活动"⟩
theorem rule_57bc783eebab_10 (e : Evidence) :
    review check_57bc783eebab_10 e = .conflict ↔ conflictFacts check_57bc783eebab_10 e :=
  conflict_iff check_57bc783eebab_10 e
example : tests check_57bc783eebab_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十五条（节选）　无考古勘探团体领队资格的单位及个人，不得单独进行文物勘探。
直接禁止行为
-/
def check_57bc783eebab_15 : Rule := ⟨.direct, "无考古勘探团体领队资格的单位及个人，", "", "单独进行文物勘探"⟩
theorem rule_57bc783eebab_15 (e : Evidence) :
    review check_57bc783eebab_15 e = .conflict ↔ conflictFacts check_57bc783eebab_15 e :=
  conflict_iff check_57bc783eebab_15 e
example : tests check_57bc783eebab_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十二条（节选）　禁止在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物。
直接禁止行为
-/
def check_77217e2e99d3_22 : Rule := ⟨.direct, "", "", "在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物"⟩
theorem rule_77217e2e99d3_22 (e : Evidence) :
    review check_77217e2e99d3_22 e = .conflict ↔ conflictFacts check_77217e2e99d3_22 e :=
  conflict_iff check_77217e2e99d3_22 e
example : tests check_77217e2e99d3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十九条（节选）　其他任何组织或者个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_f1b305a135e4_19 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_f1b305a135e4_19 (e : Evidence) :
    review check_f1b305a135e4_19 e = .conflict ↔ conflictFacts check_f1b305a135e4_19 e :=
  conflict_iff check_f1b305a135e4_19 e
example : tests check_f1b305a135e4_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第八条（节选）　安全保护范围内的土地权属不变，使用时不得危害水利工程安全。
直接禁止行为
-/
def check_5c1e708df34f_8 : Rule := ⟨.direct, "安全保护范围内的土地权属不变，使用时", "", "危害水利工程安全"⟩
theorem rule_5c1e708df34f_8 (e : Evidence) :
    review check_5c1e708df34f_8 e = .conflict ↔ conflictFacts check_5c1e708df34f_8 e :=
  conflict_iff check_5c1e708df34f_8 e
example : tests check_5c1e708df34f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十条（节选）　在安全保护范围内不得兴建危害水利工程安全的建筑物及设施。
直接禁止行为
-/
def check_5c1e708df34f_10 : Rule := ⟨.direct, "在安全保护范围内", "", "兴建危害水利工程安全的建筑物及设施"⟩
theorem rule_5c1e708df34f_10 (e : Evidence) :
    review check_5c1e708df34f_10 e = .conflict ↔ conflictFacts check_5c1e708df34f_10 e :=
  conflict_iff check_5c1e708df34f_10 e
example : tests check_5c1e708df34f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第六条（节选）　禁止毁林开荒、烧山开荒、幼林地放牧。
直接禁止行为
-/
def check_77b68d9072af_6 : Rule := ⟨.direct, "", "", "毁林开荒、烧山开荒、幼林地放牧"⟩
theorem rule_77b68d9072af_6 (e : Evidence) :
    review check_77b68d9072af_6 e = .conflict ↔ conflictFacts check_77b68d9072af_6 e :=
  conflict_iff check_77b68d9072af_6 e
example : tests check_77b68d9072af_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第八条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_77b68d9072af_8 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_77b68d9072af_8 (e : Evidence) :
    review check_77b68d9072af_8 e = .conflict ↔ conflictFacts check_77b68d9072af_8 e :=
  conflict_iff check_77b68d9072af_8 e
example : tests check_77b68d9072af_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十条（节选）　严格管护草地，禁止超载放牧。
直接禁止行为
-/
def check_77b68d9072af_10 : Rule := ⟨.direct, "严格管护草地，", "", "超载放牧"⟩
theorem rule_77b68d9072af_10 (e : Evidence) :
    review check_77b68d9072af_10 e = .conflict ↔ conflictFacts check_77b68d9072af_10 e :=
  conflict_iff check_77b68d9072af_10 e
example : tests check_77b68d9072af_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十三条（节选）　严禁在崩塌滑坡危险区、泥石流易发区和严重沙化区开矿、取土、挖砂、采石和破坏植被。
直接禁止行为
-/
def check_77b68d9072af_13 : Rule := ⟨.direct, "", "", "在崩塌滑坡危险区、泥石流易发区和严重沙化区开矿、取土、挖砂、采石和破坏植被"⟩
theorem rule_77b68d9072af_13 (e : Evidence) :
    review check_77b68d9072af_13 e = .conflict ↔ conflictFacts check_77b68d9072af_13 e :=
  conflict_iff check_77b68d9072af_13 e
example : tests check_77b68d9072af_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十四条（节选）　安全保护范围内不得兴建危害水利工程安全的建筑物及设施。
直接禁止行为
-/
def check_f6018a5a9fe2_14 : Rule := ⟨.direct, "安全保护范围内", "", "兴建危害水利工程安全的建筑物及设施"⟩
theorem rule_f6018a5a9fe2_14 (e : Evidence) :
    review check_f6018a5a9fe2_14 e = .conflict ↔ conflictFacts check_f6018a5a9fe2_14 e :=
  conflict_iff check_f6018a5a9fe2_14 e
example : tests check_f6018a5a9fe2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十七条（节选）　在滏阳河河道安全保护范围内，不得兴建危害河道工程安全的建筑及设施。
直接禁止行为
-/
def check_f146e5a771be_17 : Rule := ⟨.direct, "在滏阳河河道安全保护范围内，", "", "兴建危害河道工程安全的建筑及设施"⟩
theorem rule_f146e5a771be_17 (e : Evidence) :
    review check_f146e5a771be_17 e = .conflict ↔ conflictFacts check_f146e5a771be_17 e :=
  conflict_iff check_f146e5a771be_17 e
example : tests check_f146e5a771be_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第九条（节选）　在市政燃气管网覆盖范围内不得另行建设独立的管道燃气设施。
直接禁止行为
-/
def check_d2e797ab5d2c_9 : Rule := ⟨.direct, "在市政燃气管网覆盖范围内", "", "另行建设独立的管道燃气设施"⟩
theorem rule_d2e797ab5d2c_9 (e : Evidence) :
    review check_d2e797ab5d2c_9 e = .conflict ↔ conflictFacts check_d2e797ab5d2c_9 e :=
  conflict_iff check_d2e797ab5d2c_9 e
example : tests check_d2e797ab5d2c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第十六条（节选）　禁止个人从事管道燃气经营活动。
直接禁止行为
-/
def check_d2e797ab5d2c_16 : Rule := ⟨.direct, "", "", "个人从事管道燃气经营活动"⟩
theorem rule_d2e797ab5d2c_16 (e : Evidence) :
    review check_d2e797ab5d2c_16 e = .conflict ↔ conflictFacts check_d2e797ab5d2c_16 e :=
  conflict_iff check_d2e797ab5d2c_16 e
example : tests check_d2e797ab5d2c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十一条（节选）　禁止未成年人吸烟。
直接禁止行为
-/
def check_6106e8ddad70_11 : Rule := ⟨.direct, "", "", "未成年人吸烟"⟩
theorem rule_6106e8ddad70_11 (e : Evidence) :
    review check_6106e8ddad70_11 e = .conflict ↔ conflictFacts check_6106e8ddad70_11 e :=
  conflict_iff check_6106e8ddad70_11 e
example : tests check_6106e8ddad70_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第十一条（节选）　受托单位不得再委托或者变相再委托。
直接禁止行为
-/
def check_27b225a0a9f6_11 : Rule := ⟨.direct, "受托单位", "", "再委托或者变相再委托"⟩
theorem rule_27b225a0a9f6_11 (e : Evidence) :
    review check_27b225a0a9f6_11 e = .conflict ↔ conflictFacts check_27b225a0a9f6_11 e :=
  conflict_iff check_27b225a0a9f6_11 e
example : tests check_27b225a0a9f6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第二十五条（节选）　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。
直接禁止行为
-/
def check_27b225a0a9f6_25 : Rule := ⟨.direct, "电梯维护保养单位", "", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包"⟩
theorem rule_27b225a0a9f6_25 (e : Evidence) :
    review check_27b225a0a9f6_25 e = .conflict ↔ conflictFacts check_27b225a0a9f6_25 e :=
  conflict_iff check_27b225a0a9f6_25 e
example : tests check_27b225a0a9f6_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十九条（节选）　非经有管辖权的水行政主管部门同意，任何单位和个人不得擅自填堵山洪沟道等原有的河道、沟渠或者废除原有的闸、坝和防洪围堤等防洪工程设施。
擅自行为限制
-/
def check_2870ed6439a8_19 : Rule := ⟨.unilateral, "非经有管辖权的水行政主管部门同意，任何单位和个人", "擅自", "填堵山洪沟道等原有的河道、沟渠或者废除原有的闸、坝和防洪围堤等防洪工程设施"⟩
theorem rule_2870ed6439a8_19 (e : Evidence) :
    review check_2870ed6439a8_19 e = .conflict ↔ conflictFacts check_2870ed6439a8_19 e :=
  conflict_iff check_2870ed6439a8_19 e
example : tests check_2870ed6439a8_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
