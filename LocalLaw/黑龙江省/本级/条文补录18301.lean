import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十一条（节选）　决定代理检察长须报最高人民检察院和全国人大常委会备案。
单字义务词与主语或事项与履行记录
-/
def check_95416d903dba_11 : Rule :=
  ⟨"决定代理检察长", .subject, "须报最高人民检察院和全国人大常委会备案"⟩
theorem rule_95416d903dba_11 (e : Evidence) :
    review check_95416d903dba_11 e = .supports ↔ e.scope check_95416d903dba_11.lead = .yes ∧
      e.subject check_95416d903dba_11.lead = .yes ∧ frameMatches check_95416d903dba_11 e = .yes ∧ e.excepted = .no ∧
      found check_95416d903dba_11 e true = true ∧ found check_95416d903dba_11 e false = false :=
  support_iff check_95416d903dba_11 e
example : tests check_95416d903dba_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十一条（节选）　公路建设项目的设计和施工应符合依法保护环境、保护文物和防止水土流失的要求。
单字义务词与主语或事项与履行记录
-/
def check_847340ced319_11 : Rule :=
  ⟨"公路建设项目的设计和施工", .subject, "应符合依法保护环境、保护文物和防止水土流失的要求"⟩
theorem rule_847340ced319_11 (e : Evidence) :
    review check_847340ced319_11 e = .supports ↔ e.scope check_847340ced319_11.lead = .yes ∧
      e.subject check_847340ced319_11.lead = .yes ∧ frameMatches check_847340ced319_11 e = .yes ∧ e.excepted = .no ∧
      found check_847340ced319_11 e true = true ∧ found check_847340ced319_11 e false = false :=
  support_iff check_847340ced319_11 e
example : tests check_847340ced319_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十九条（节选）　公路养护需要封路时，施工单位应提前发布公告，标明绕行路线，设置安全标志，并采取措施保证通行。
单字义务词与办理场合与履行记录
-/
def check_847340ced319_19 : Rule :=
  ⟨"公路养护需要封路时，施工单位", .event, "应提前发布公告，标明绕行路线，设置安全标志，并采取措施保证通行"⟩
theorem rule_847340ced319_19 (e : Evidence) :
    review check_847340ced319_19 e = .supports ↔ e.scope check_847340ced319_19.lead = .yes ∧
      e.subject check_847340ced319_19.lead = .yes ∧ frameMatches check_847340ced319_19 e = .yes ∧ e.excepted = .no ∧
      found check_847340ced319_19 e true = true ∧ found check_847340ced319_19 e false = false :=
  support_iff check_847340ced319_19 e
example : tests check_847340ced319_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十九条（节选）　对已立项即将开工和正在建设的公路，公路管理机构应依法实施路政管理。
单字义务词与主语或事项与履行记录
-/
def check_847340ced319_29 : Rule :=
  ⟨"对已立项即将开工和正在建设的公路，公路管理机构", .subject, "应依法实施路政管理"⟩
theorem rule_847340ced319_29 (e : Evidence) :
    review check_847340ced319_29 e = .supports ↔ e.scope check_847340ced319_29.lead = .yes ∧
      e.subject check_847340ced319_29.lead = .yes ∧ frameMatches check_847340ced319_29 e = .yes ∧ e.excepted = .no ∧
      found check_847340ced319_29 e true = true ∧ found check_847340ced319_29 e false = false :=
  support_iff check_847340ced319_29 e
example : tests check_847340ced319_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十六条（节选）　在设有乡一级政权地方的林场、农场分场的职工及其家属，应参加所在乡一级人民代表大会代表的选举。
单字义务词与主语或事项与履行记录
-/
def check_187968d4aeae_26 : Rule :=
  ⟨"在设有乡一级政权地方的林场、农场分场的职工及其家属，", .subject, "应参加所在乡一级人民代表大会代表的选举"⟩
theorem rule_187968d4aeae_26 (e : Evidence) :
    review check_187968d4aeae_26 e = .supports ↔ e.scope check_187968d4aeae_26.lead = .yes ∧
      e.subject check_187968d4aeae_26.lead = .yes ∧ frameMatches check_187968d4aeae_26 e = .yes ∧ e.excepted = .no ∧
      found check_187968d4aeae_26 e true = true ∧ found check_187968d4aeae_26 e false = false :=
  support_iff check_187968d4aeae_26 e
example : tests check_187968d4aeae_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第四十三条（节选）　地方各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件违法或者不适当的，应将情况报送接受规范性文件备案的人民代表大会常务委员会。
单字义务词与前件与履行记录
-/
def check_f488c3c61add_43 : Rule :=
  ⟨"地方各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件违法或者不适当的，", .condition, "应将情况报送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_f488c3c61add_43 (e : Evidence) :
    review check_f488c3c61add_43 e = .supports ↔ e.scope check_f488c3c61add_43.lead = .yes ∧
      e.subject check_f488c3c61add_43.lead = .yes ∧ frameMatches check_f488c3c61add_43 e = .yes ∧ e.excepted = .no ∧
      found check_f488c3c61add_43 e true = true ∧ found check_f488c3c61add_43 e false = false :=
  support_iff check_f488c3c61add_43 e
example : tests check_f488c3c61add_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二条（节选）　本省行政区域内的城市民族工作均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_2 : Rule :=
  ⟨"本省行政区域内的城市民族工作均", .subject, "应遵守本条例"⟩
theorem rule_ffe702c5e8ef_2 (e : Evidence) :
    review check_ffe702c5e8ef_2 e = .supports ↔ e.scope check_ffe702c5e8ef_2.lead = .yes ∧
      e.subject check_ffe702c5e8ef_2.lead = .yes ∧ frameMatches check_ffe702c5e8ef_2 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_2 e true = true ∧ found check_ffe702c5e8ef_2 e false = false :=
  support_iff check_ffe702c5e8ef_2 e
example : tests check_ffe702c5e8ef_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第七条（节选）　各级民族工作部门应协助干部管理部门做好培养少数民族干部工作，向干部管理部门推荐优秀的少数民族干部。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_7 : Rule :=
  ⟨"各级民族工作部门", .subject, "应协助干部管理部门做好培养少数民族干部工作，向干部管理部门推荐优秀的少数民族干部"⟩
theorem rule_ffe702c5e8ef_7 (e : Evidence) :
    review check_ffe702c5e8ef_7 e = .supports ↔ e.scope check_ffe702c5e8ef_7.lead = .yes ∧
      e.subject check_ffe702c5e8ef_7.lead = .yes ∧ frameMatches check_ffe702c5e8ef_7 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_7 e true = true ∧ found check_ffe702c5e8ef_7 e false = false :=
  support_iff check_ffe702c5e8ef_7 e
example : tests check_ffe702c5e8ef_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十五条（节选）　城市人民政府有关部门对本市民族企业及外地少数民族人员进入本市兴办企业和进行合法经营活动的，在审批营业执照、选择生产、经营场地和电力供应等方面，应给予支持。
单字义务词与前件与履行记录
-/
def check_ffe702c5e8ef_15 : Rule :=
  ⟨"城市人民政府有关部门对本市民族企业及外地少数民族人员进入本市兴办企业和进行合法经营活动的，在审批营业执照、选择生产、经营场地和电力供应等方面，", .condition, "应给予支持"⟩
theorem rule_ffe702c5e8ef_15 (e : Evidence) :
    review check_ffe702c5e8ef_15 e = .supports ↔ e.scope check_ffe702c5e8ef_15.lead = .yes ∧
      e.subject check_ffe702c5e8ef_15.lead = .yes ∧ frameMatches check_ffe702c5e8ef_15 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_15 e true = true ∧ found check_ffe702c5e8ef_15 e false = false :=
  support_iff check_ffe702c5e8ef_15 e
example : tests check_ffe702c5e8ef_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十七条（节选）　国家照顾少数民族的粮油和副食品，粮食、商业部门应按规定保证供应。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_17 : Rule :=
  ⟨"国家照顾少数民族的粮油和副食品，粮食、商业部门", .subject, "应按规定保证供应"⟩
theorem rule_ffe702c5e8ef_17 (e : Evidence) :
    review check_ffe702c5e8ef_17 e = .supports ↔ e.scope check_ffe702c5e8ef_17.lead = .yes ∧
      e.subject check_ffe702c5e8ef_17.lead = .yes ∧ frameMatches check_ffe702c5e8ef_17 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_17 e true = true ∧ found check_ffe702c5e8ef_17 e false = false :=
  support_iff check_ffe702c5e8ef_17 e
example : tests check_ffe702c5e8ef_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十九条（节选）　居住在城市的具有清真饮食习惯的少数民族在外地的配偶进城落户，有关部门应给予照顾。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_19 : Rule :=
  ⟨"居住在城市的具有清真饮食习惯的少数民族在外地的配偶进城落户，有关部门", .subject, "应给予照顾"⟩
theorem rule_ffe702c5e8ef_19 (e : Evidence) :
    review check_ffe702c5e8ef_19 e = .supports ↔ e.scope check_ffe702c5e8ef_19.lead = .yes ∧
      e.subject check_ffe702c5e8ef_19.lead = .yes ∧ frameMatches check_ffe702c5e8ef_19 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_19 e true = true ∧ found check_ffe702c5e8ef_19 e false = false :=
  support_iff check_ffe702c5e8ef_19 e
example : tests check_ffe702c5e8ef_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十三条（节选）　有条件的市应根据需要建立民族医院，发展少数民族传统医药科学研究工作。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_23 : Rule :=
  ⟨"有条件的市", .subject, "应根据需要建立民族医院，发展少数民族传统医药科学研究工作"⟩
theorem rule_ffe702c5e8ef_23 (e : Evidence) :
    review check_ffe702c5e8ef_23 e = .supports ↔ e.scope check_ffe702c5e8ef_23.lead = .yes ∧
      e.subject check_ffe702c5e8ef_23.lead = .yes ∧ frameMatches check_ffe702c5e8ef_23 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_23 e true = true ∧ found check_ffe702c5e8ef_23 e false = false :=
  support_iff check_ffe702c5e8ef_23 e
example : tests check_ffe702c5e8ef_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十六条（节选）　少数民族职工参加民族节日活动，应按规定放假，并照发工资。
单字义务词与主语或事项与履行记录
-/
def check_ffe702c5e8ef_26 : Rule :=
  ⟨"少数民族职工参加民族节日活动，", .subject, "应按规定放假，并照发工资"⟩
theorem rule_ffe702c5e8ef_26 (e : Evidence) :
    review check_ffe702c5e8ef_26 e = .supports ↔ e.scope check_ffe702c5e8ef_26.lead = .yes ∧
      e.subject check_ffe702c5e8ef_26.lead = .yes ∧ frameMatches check_ffe702c5e8ef_26 e = .yes ∧ e.excepted = .no ∧
      found check_ffe702c5e8ef_26 e true = true ∧ found check_ffe702c5e8ef_26 e false = false :=
  support_iff check_ffe702c5e8ef_26 e
example : tests check_ffe702c5e8ef_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第八条（节选）　公有房屋产权变更或改变用途时，产权单位应向当地房产主管部门办理手续。
单字义务词与办理场合与履行记录
-/
def check_3cb78e362f64_8 : Rule :=
  ⟨"公有房屋产权变更或改变用途时，产权单位", .event, "应向当地房产主管部门办理手续"⟩
theorem rule_3cb78e362f64_8 (e : Evidence) :
    review check_3cb78e362f64_8 e = .supports ↔ e.scope check_3cb78e362f64_8.lead = .yes ∧
      e.subject check_3cb78e362f64_8.lead = .yes ∧ frameMatches check_3cb78e362f64_8 e = .yes ∧ e.excepted = .no ∧
      found check_3cb78e362f64_8 e true = true ∧ found check_3cb78e362f64_8 e false = false :=
  support_iff check_3cb78e362f64_8 e
example : tests check_3cb78e362f64_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十三条（节选）　承租人租用的公有房屋，不使用时，应在迁出前五日内向产权单位办理退租手续，付清租金，交清设备。
单字义务词与办理场合与履行记录
-/
def check_3cb78e362f64_13 : Rule :=
  ⟨"承租人租用的公有房屋，不使用时，", .event, "应在迁出前五日内向产权单位办理退租手续，付清租金，交清设备"⟩
theorem rule_3cb78e362f64_13 (e : Evidence) :
    review check_3cb78e362f64_13 e = .supports ↔ e.scope check_3cb78e362f64_13.lead = .yes ∧
      e.subject check_3cb78e362f64_13.lead = .yes ∧ frameMatches check_3cb78e362f64_13 e = .yes ∧ e.excepted = .no ∧
      found check_3cb78e362f64_13 e true = true ∧ found check_3cb78e362f64_13 e false = false :=
  support_iff check_3cb78e362f64_13 e
example : tests check_3cb78e362f64_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十一条（节选）　产权单位应及时收取租金和采暖费，不准挪用、侵占。
单字义务词与主语或事项与履行记录
-/
def check_3cb78e362f64_21 : Rule :=
  ⟨"产权单位", .subject, "应及时收取租金和采暖费，不准挪用、侵占"⟩
theorem rule_3cb78e362f64_21 (e : Evidence) :
    review check_3cb78e362f64_21 e = .supports ↔ e.scope check_3cb78e362f64_21.lead = .yes ∧
      e.subject check_3cb78e362f64_21.lead = .yes ∧ frameMatches check_3cb78e362f64_21 e = .yes ∧ e.excepted = .no ∧
      found check_3cb78e362f64_21 e true = true ∧ found check_3cb78e362f64_21 e false = false :=
  support_iff check_3cb78e362f64_21 e
example : tests check_3cb78e362f64_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十七条（节选）　承租人需要互换房屋时，应事先征得产权单位同意。
单字义务词与办理场合与履行记录
-/
def check_3cb78e362f64_27 : Rule :=
  ⟨"承租人需要互换房屋时，", .event, "应事先征得产权单位同意"⟩
theorem rule_3cb78e362f64_27 (e : Evidence) :
    review check_3cb78e362f64_27 e = .supports ↔ e.scope check_3cb78e362f64_27.lead = .yes ∧
      e.subject check_3cb78e362f64_27.lead = .yes ∧ frameMatches check_3cb78e362f64_27 e = .yes ∧ e.excepted = .no ∧
      found check_3cb78e362f64_27 e true = true ∧ found check_3cb78e362f64_27 e false = false :=
  support_iff check_3cb78e362f64_27 e
example : tests check_3cb78e362f64_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十一条（节选）　房产主管部门和产权单位的房管工作人员，执行本条例有弄虚作假、徇私舞弊、敲诈勒索、违法乱纪行为的，应从严处理。
单字义务词与前件与履行记录
-/
def check_3cb78e362f64_41 : Rule :=
  ⟨"房产主管部门和产权单位的房管工作人员，执行本条例有弄虚作假、徇私舞弊、敲诈勒索、违法乱纪行为的，", .condition, "应从严处理"⟩
theorem rule_3cb78e362f64_41 (e : Evidence) :
    review check_3cb78e362f64_41 e = .supports ↔ e.scope check_3cb78e362f64_41.lead = .yes ∧
      e.subject check_3cb78e362f64_41.lead = .yes ∧ frameMatches check_3cb78e362f64_41 e = .yes ∧ e.excepted = .no ∧
      found check_3cb78e362f64_41 e true = true ∧ found check_3cb78e362f64_41 e false = false :=
  support_iff check_3cb78e362f64_41 e
example : tests check_3cb78e362f64_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十三条（节选）　对少数民族地区、偏远山区和贫困地区，应在师范院校招生、师资配备、师资培训上给予照顾。
单字义务词与主语或事项与履行记录
-/
def check_32b7abce4e02_23 : Rule :=
  ⟨"对少数民族地区、偏远山区和贫困地区，", .subject, "应在师范院校招生、师资配备、师资培训上给予照顾"⟩
theorem rule_32b7abce4e02_23 (e : Evidence) :
    review check_32b7abce4e02_23 e = .supports ↔ e.scope check_32b7abce4e02_23.lead = .yes ∧
      e.subject check_32b7abce4e02_23.lead = .yes ∧ frameMatches check_32b7abce4e02_23 e = .yes ∧ e.excepted = .no ∧
      found check_32b7abce4e02_23 e true = true ∧ found check_32b7abce4e02_23 e false = false :=
  support_iff check_32b7abce4e02_23 e
example : tests check_32b7abce4e02_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十五条（节选）　城市和乡镇（包括工矿区、新建或改建住宅区）建设发展规划，应根据义务教育实际需要，同时规划中小学校用地，并要征得教育行政部门同意。
单字义务词与主语或事项与履行记录
-/
def check_32b7abce4e02_25 : Rule :=
  ⟨"城市和乡镇（包括工矿区、新建或改建住宅区）建设发展规划，", .subject, "应根据义务教育实际需要，同时规划中小学校用地，并要征得教育行政部门同意"⟩
theorem rule_32b7abce4e02_25 (e : Evidence) :
    review check_32b7abce4e02_25 e = .supports ↔ e.scope check_32b7abce4e02_25.lead = .yes ∧
      e.subject check_32b7abce4e02_25.lead = .yes ∧ frameMatches check_32b7abce4e02_25 e = .yes ∧ e.excepted = .no ∧
      found check_32b7abce4e02_25 e true = true ∧ found check_32b7abce4e02_25 e false = false :=
  support_iff check_32b7abce4e02_25 e
example : tests check_32b7abce4e02_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十一条（节选）　国家拨给少数民族地区的补助费，应安排一部分用于义务教育。
单字义务词与主语或事项与履行记录
-/
def check_32b7abce4e02_31 : Rule :=
  ⟨"国家拨给少数民族地区的补助费，", .subject, "应安排一部分用于义务教育"⟩
theorem rule_32b7abce4e02_31 (e : Evidence) :
    review check_32b7abce4e02_31 e = .supports ↔ e.scope check_32b7abce4e02_31.lead = .yes ∧
      e.subject check_32b7abce4e02_31.lead = .yes ∧ frameMatches check_32b7abce4e02_31 e = .yes ∧ e.excepted = .no ∧
      found check_32b7abce4e02_31 e true = true ∧ found check_32b7abce4e02_31 e false = false :=
  support_iff check_32b7abce4e02_31 e
example : tests check_32b7abce4e02_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十二条（节选）　居民委员会的工作经费标准、来源，居民委员会成员的生活补贴费的范围、标准和来源，离开居民委员会工作岗位、无固定收入、享受生活费人员的范围和生活费的来源，由不设区的市、市（地）辖区、县人民政府或上级人民政府规定，除地方财政拨款外，还应从街道办事处以及居民委员会的经济收入中给予适当补贴。
单字义务词与主语或事项与履行记录
-/
def check_caba268d0afc_22 : Rule :=
  ⟨"居民委员会的工作经费标准、来源，居民委员会成员的生活补贴费的范围、标准和来源，离开居民委员会工作岗位、无固定收入、享受生活费人员的范围和生活费的来源，由不设区的市、市（地）辖区、县人民政府或上级人民政府规定，除地方财政拨款外，还", .subject, "应从街道办事处以及居民委员会的经济收入中给予适当补贴"⟩
theorem rule_caba268d0afc_22 (e : Evidence) :
    review check_caba268d0afc_22 e = .supports ↔ e.scope check_caba268d0afc_22.lead = .yes ∧
      e.subject check_caba268d0afc_22.lead = .yes ∧ frameMatches check_caba268d0afc_22 e = .yes ∧ e.excepted = .no ∧
      found check_caba268d0afc_22 e true = true ∧ found check_caba268d0afc_22 e false = false :=
  support_iff check_caba268d0afc_22 e
example : tests check_caba268d0afc_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应根据教育事业发展需要，按照国家规定标准，规划、建设师范院校和教师进修院校。
单字义务词与主语或事项与履行记录
-/
def check_34ed1c097421_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .subject, "应根据教育事业发展需要，按照国家规定标准，规划、建设师范院校和教师进修院校"⟩
theorem rule_34ed1c097421_17 (e : Evidence) :
    review check_34ed1c097421_17 e = .supports ↔ e.scope check_34ed1c097421_17.lead = .yes ∧
      e.subject check_34ed1c097421_17.lead = .yes ∧ frameMatches check_34ed1c097421_17 e = .yes ∧ e.excepted = .no ∧
      found check_34ed1c097421_17 e true = true ∧ found check_34ed1c097421_17 e false = false :=
  support_iff check_34ed1c097421_17 e
example : tests check_34ed1c097421_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十六条（节选）　各级人民政府应把城市教师住房建设纳入基本建设投资计划和城市建设总体规划，在城市住宅建设费国家投资部分提取百分之二作专项资金，用于中小学教师住房建设。
单字义务词与主语或事项与履行记录
-/
def check_34ed1c097421_26 : Rule :=
  ⟨"各级人民政府", .subject, "应把城市教师住房建设纳入基本建设投资计划和城市建设总体规划，在城市住宅建设费国家投资部分提取百分之二作专项资金，用于中小学教师住房建设"⟩
theorem rule_34ed1c097421_26 (e : Evidence) :
    review check_34ed1c097421_26 e = .supports ↔ e.scope check_34ed1c097421_26.lead = .yes ∧
      e.subject check_34ed1c097421_26.lead = .yes ∧ frameMatches check_34ed1c097421_26 e = .yes ∧ e.excepted = .no ∧
      found check_34ed1c097421_26 e true = true ∧ found check_34ed1c097421_26 e false = false :=
  support_iff check_34ed1c097421_26 e
example : tests check_34ed1c097421_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十二条（节选）　各级人民政府应负责解决救灾物资的转运工作。
单字义务词与主语或事项与履行记录
-/
def check_bc1c7fcb64f3_12 : Rule :=
  ⟨"各级人民政府", .subject, "应负责解决救灾物资的转运工作"⟩
theorem rule_bc1c7fcb64f3_12 (e : Evidence) :
    review check_bc1c7fcb64f3_12 e = .supports ↔ e.scope check_bc1c7fcb64f3_12.lead = .yes ∧
      e.subject check_bc1c7fcb64f3_12.lead = .yes ∧ frameMatches check_bc1c7fcb64f3_12 e = .yes ∧ e.excepted = .no ∧
      found check_bc1c7fcb64f3_12 e true = true ∧ found check_bc1c7fcb64f3_12 e false = false :=
  support_iff check_bc1c7fcb64f3_12 e
example : tests check_bc1c7fcb64f3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十三条（节选）　各级红十字会对接受的捐赠款物应建立专项账目和审查监督制度。
单字义务词与主语或事项与履行记录
-/
def check_bc1c7fcb64f3_13 : Rule :=
  ⟨"各级红十字会对接受的捐赠款物", .subject, "应建立专项账目和审查监督制度"⟩
theorem rule_bc1c7fcb64f3_13 (e : Evidence) :
    review check_bc1c7fcb64f3_13 e = .supports ↔ e.scope check_bc1c7fcb64f3_13.lead = .yes ∧
      e.subject check_bc1c7fcb64f3_13.lead = .yes ∧ frameMatches check_bc1c7fcb64f3_13 e = .yes ∧ e.excepted = .no ∧
      found check_bc1c7fcb64f3_13 e true = true ∧ found check_bc1c7fcb64f3_13 e false = false :=
  support_iff check_bc1c7fcb64f3_13 e
example : tests check_bc1c7fcb64f3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第四条（节选）　技术交易各方应遵守自愿平等、互利有偿、协商一致、诚实信用的原则。
单字义务词与主语或事项与履行记录
-/
def check_67b1e7f64844_4 : Rule :=
  ⟨"技术交易各方", .subject, "应遵守自愿平等、互利有偿、协商一致、诚实信用的原则"⟩
theorem rule_67b1e7f64844_4 (e : Evidence) :
    review check_67b1e7f64844_4 e = .supports ↔ e.scope check_67b1e7f64844_4.lead = .yes ∧
      e.subject check_67b1e7f64844_4.lead = .yes ∧ frameMatches check_67b1e7f64844_4 e = .yes ∧ e.excepted = .no ∧
      found check_67b1e7f64844_4 e true = true ∧ found check_67b1e7f64844_4 e false = false :=
  support_iff check_67b1e7f64844_4 e
example : tests check_67b1e7f64844_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十四条（节选）　使用文物建筑物的单位，应保护建筑物及附属文物的安全并负责其保养和维修。
单字义务词与主语或事项与履行记录
-/
def check_68dcd8146f67_14 : Rule :=
  ⟨"使用文物建筑物的单位，", .subject, "应保护建筑物及附属文物的安全并负责其保养和维修"⟩
theorem rule_68dcd8146f67_14 (e : Evidence) :
    review check_68dcd8146f67_14 e = .supports ↔ e.scope check_68dcd8146f67_14.lead = .yes ∧
      e.subject check_68dcd8146f67_14.lead = .yes ∧ frameMatches check_68dcd8146f67_14 e = .yes ∧ e.excepted = .no ∧
      found check_68dcd8146f67_14 e true = true ∧ found check_68dcd8146f67_14 e false = false :=
  support_iff check_68dcd8146f67_14 e
example : tests check_68dcd8146f67_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十八条（节选）　凡在省文物管理部门划定的地上、地下文物丰富地段内，进行大中型基本建设项目，计划、土地及国土规划等部门应在立项前征求省文物管理机构的意见。
单字义务词与主语或事项与履行记录
-/
def check_68dcd8146f67_18 : Rule :=
  ⟨"凡在省文物管理部门划定的地上、地下文物丰富地段内，进行大中型基本建设项目，计划、土地及国土规划等部门", .subject, "应在立项前征求省文物管理机构的意见"⟩
theorem rule_68dcd8146f67_18 (e : Evidence) :
    review check_68dcd8146f67_18 e = .supports ↔ e.scope check_68dcd8146f67_18.lead = .yes ∧
      e.subject check_68dcd8146f67_18.lead = .yes ∧ frameMatches check_68dcd8146f67_18 e = .yes ∧ e.excepted = .no ∧
      found check_68dcd8146f67_18 e true = true ∧ found check_68dcd8146f67_18 e false = false :=
  support_iff check_68dcd8146f67_18 e
example : tests check_68dcd8146f67_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十一条（节选）　任何单位或个人，在生产、生活中发现的一切出土文物均属国家所有，应立即报告或上交当地文物管理机构，不提擅自处理或据为已有。
单字义务词与主语或事项与履行记录
-/
def check_68dcd8146f67_21 : Rule :=
  ⟨"任何单位或个人，在生产、生活中发现的一切出土文物均属国家所有，", .subject, "应立即报告或上交当地文物管理机构，不提擅自处理或据为已有"⟩
theorem rule_68dcd8146f67_21 (e : Evidence) :
    review check_68dcd8146f67_21 e = .supports ↔ e.scope check_68dcd8146f67_21.lead = .yes ∧
      e.subject check_68dcd8146f67_21.lead = .yes ∧ frameMatches check_68dcd8146f67_21 e = .yes ∧ e.excepted = .no ∧
      found check_68dcd8146f67_21 e true = true ∧ found check_68dcd8146f67_21 e false = false :=
  support_iff check_68dcd8146f67_21 e
example : tests check_68dcd8146f67_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十四条（节选）　省文物管理机构应组织有关专家组成省文物鉴定小组，对全省境内馆藏文物进行分级鉴定。
单字义务词与主语或事项与履行记录
-/
def check_68dcd8146f67_24 : Rule :=
  ⟨"省文物管理机构", .subject, "应组织有关专家组成省文物鉴定小组，对全省境内馆藏文物进行分级鉴定"⟩
theorem rule_68dcd8146f67_24 (e : Evidence) :
    review check_68dcd8146f67_24 e = .supports ↔ e.scope check_68dcd8146f67_24.lead = .yes ∧
      e.subject check_68dcd8146f67_24.lead = .yes ∧ frameMatches check_68dcd8146f67_24 e = .yes ∧ e.excepted = .no ∧
      found check_68dcd8146f67_24 e true = true ∧ found check_68dcd8146f67_24 e false = false :=
  support_iff check_68dcd8146f67_24 e
example : tests check_68dcd8146f67_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三条（节选）　民族乡应坚持党在社会主义初级阶段的基本路线，维护国家的统一，保证宪法和法律的遵守和执行，不断巩固和发展平等、团结、互助的社会主义民族关系，实现各民族的共同繁荣。
单字义务词与主语或事项与履行记录
-/
def check_8d80eb2d91e9_3 : Rule :=
  ⟨"民族乡", .subject, "应坚持党在社会主义初级阶段的基本路线，维护国家的统一，保证宪法和法律的遵守和执行，不断巩固和发展平等、团结、互助的社会主义民族关系，实现各民族的共同繁荣"⟩
theorem rule_8d80eb2d91e9_3 (e : Evidence) :
    review check_8d80eb2d91e9_3 e = .supports ↔ e.scope check_8d80eb2d91e9_3.lead = .yes ∧
      e.subject check_8d80eb2d91e9_3.lead = .yes ∧ frameMatches check_8d80eb2d91e9_3 e = .yes ∧ e.excepted = .no ∧
      found check_8d80eb2d91e9_3 e true = true ∧ found check_8d80eb2d91e9_3 e false = false :=
  support_iff check_8d80eb2d91e9_3 e
example : tests check_8d80eb2d91e9_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第六条（节选）　上级政府和有关部门，对民族乡的各项事业应给予支持，促进民族乡的发展。
单字义务词与主语或事项与履行记录
-/
def check_8d80eb2d91e9_6 : Rule :=
  ⟨"上级政府和有关部门，对民族乡的各项事业", .subject, "应给予支持，促进民族乡的发展"⟩
theorem rule_8d80eb2d91e9_6 (e : Evidence) :
    review check_8d80eb2d91e9_6 e = .supports ↔ e.scope check_8d80eb2d91e9_6.lead = .yes ∧
      e.subject check_8d80eb2d91e9_6.lead = .yes ∧ frameMatches check_8d80eb2d91e9_6 e = .yes ∧ e.excepted = .no ∧
      found check_8d80eb2d91e9_6 e true = true ∧ found check_8d80eb2d91e9_6 e false = false :=
  support_iff check_8d80eb2d91e9_6 e
example : tests check_8d80eb2d91e9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十二条（节选）　上级政府和各有关部门在投放扶贫资金、农业综合开发资金和以工代赈投入时，应优先照顾民族乡的需要。
单字义务词与办理场合与履行记录
-/
def check_8d80eb2d91e9_22 : Rule :=
  ⟨"上级政府和各有关部门在投放扶贫资金、农业综合开发资金和以工代赈投入时，", .event, "应优先照顾民族乡的需要"⟩
theorem rule_8d80eb2d91e9_22 (e : Evidence) :
    review check_8d80eb2d91e9_22 e = .supports ↔ e.scope check_8d80eb2d91e9_22.lead = .yes ∧
      e.subject check_8d80eb2d91e9_22.lead = .yes ∧ frameMatches check_8d80eb2d91e9_22 e = .yes ∧ e.excepted = .no ∧
      found check_8d80eb2d91e9_22 e true = true ∧ found check_8d80eb2d91e9_22 e false = false :=
  support_iff check_8d80eb2d91e9_22 e
example : tests check_8d80eb2d91e9_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十二条（节选）　民族乡应开展群众性的民族传统体育活动，增强人民体质。
单字义务词与主语或事项与履行记录
-/
def check_8d80eb2d91e9_32 : Rule :=
  ⟨"民族乡", .subject, "应开展群众性的民族传统体育活动，增强人民体质"⟩
theorem rule_8d80eb2d91e9_32 (e : Evidence) :
    review check_8d80eb2d91e9_32 e = .supports ↔ e.scope check_8d80eb2d91e9_32.lead = .yes ∧
      e.subject check_8d80eb2d91e9_32.lead = .yes ∧ frameMatches check_8d80eb2d91e9_32 e = .yes ∧ e.excepted = .no ∧
      found check_8d80eb2d91e9_32 e true = true ∧ found check_8d80eb2d91e9_32 e false = false :=
  support_iff check_8d80eb2d91e9_32 e
example : tests check_8d80eb2d91e9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十四条（节选）　在民族乡工作的干部和各类专业技术人员，应由民族乡按月发给民族乡工作津贴。
单字义务词与主语或事项与履行记录
-/
def check_8d80eb2d91e9_34 : Rule :=
  ⟨"在民族乡工作的干部和各类专业技术人员，", .subject, "应由民族乡按月发给民族乡工作津贴"⟩
theorem rule_8d80eb2d91e9_34 (e : Evidence) :
    review check_8d80eb2d91e9_34 e = .supports ↔ e.scope check_8d80eb2d91e9_34.lead = .yes ∧
      e.subject check_8d80eb2d91e9_34.lead = .yes ∧ frameMatches check_8d80eb2d91e9_34 e = .yes ∧ e.excepted = .no ∧
      found check_8d80eb2d91e9_34 e true = true ∧ found check_8d80eb2d91e9_34 e false = false :=
  support_iff check_8d80eb2d91e9_34 e
example : tests check_8d80eb2d91e9_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十九条（节选）　水利工程供水应坚持统一调配，分级管理，保证重点，兼顾全面的原则，实行计划用水，科学用水，节约用水。
单字义务词与主语或事项与履行记录
-/
def check_8db6c6f9919e_29 : Rule :=
  ⟨"水利工程供水", .subject, "应坚持统一调配，分级管理，保证重点，兼顾全面的原则，实行计划用水，科学用水，节约用水"⟩
theorem rule_8db6c6f9919e_29 (e : Evidence) :
    review check_8db6c6f9919e_29 e = .supports ↔ e.scope check_8db6c6f9919e_29.lead = .yes ∧
      e.subject check_8db6c6f9919e_29.lead = .yes ∧ frameMatches check_8db6c6f9919e_29 e = .yes ∧ e.excepted = .no ∧
      found check_8db6c6f9919e_29 e true = true ∧ found check_8db6c6f9919e_29 e false = false :=
  support_iff check_8db6c6f9919e_29 e
example : tests check_8db6c6f9919e_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第六条（节选）　在本省境内的个人和单位均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_7ef417de5629_6 : Rule :=
  ⟨"在本省境内的个人和单位均", .subject, "应遵守本条例"⟩
theorem rule_7ef417de5629_6 (e : Evidence) :
    review check_7ef417de5629_6 e = .supports ↔ e.scope check_7ef417de5629_6.lead = .yes ∧
      e.subject check_7ef417de5629_6.lead = .yes ∧ frameMatches check_7ef417de5629_6 e = .yes ∧ e.excepted = .no ∧
      found check_7ef417de5629_6 e true = true ∧ found check_7ef417de5629_6 e false = false :=
  support_iff check_7ef417de5629_6 e
example : tests check_7ef417de5629_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第九条（节选）　机关、团体、学校、街道、企业事业、部队等单位均应设立爱国卫生组织，在本地区爱国卫生运动委员会的指导下负责开展本单位的爱国卫生工作。
单字义务词与主语或事项与履行记录
-/
def check_7ef417de5629_9 : Rule :=
  ⟨"机关、团体、学校、街道、企业事业、部队等单位均", .subject, "应设立爱国卫生组织，在本地区爱国卫生运动委员会的指导下负责开展本单位的爱国卫生工作"⟩
theorem rule_7ef417de5629_9 (e : Evidence) :
    review check_7ef417de5629_9 e = .supports ↔ e.scope check_7ef417de5629_9.lead = .yes ∧
      e.subject check_7ef417de5629_9.lead = .yes ∧ frameMatches check_7ef417de5629_9 e = .yes ∧ e.excepted = .no ∧
      found check_7ef417de5629_9 e true = true ∧ found check_7ef417de5629_9 e false = false :=
  support_iff check_7ef417de5629_9 e
example : tests check_7ef417de5629_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二条（节选）　在本省辖区内从事绿色食品生产、经营和管理活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_b37d833d52df_2 : Rule :=
  ⟨"在本省辖区内从事绿色食品生产、经营和管理活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_b37d833d52df_2 (e : Evidence) :
    review check_b37d833d52df_2 e = .supports ↔ e.scope check_b37d833d52df_2.lead = .yes ∧
      e.subject check_b37d833d52df_2.lead = .yes ∧ frameMatches check_b37d833d52df_2 e = .yes ∧ e.excepted = .no ∧
      found check_b37d833d52df_2 e true = true ∧ found check_b37d833d52df_2 e false = false :=
  support_iff check_b37d833d52df_2 e
example : tests check_b37d833d52df_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
