import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十九条（节选）　人民调解员由人民调解委员会委员和人民调解委员会聘任的人员担任。
事项与原文指定办理方
-/
def check_b073536c1d8f_19 : Rule :=
  ⟨"人民调解员", "由人民调解委员会委员和人民调解委员会聘任的人员担任", .assignment⟩
theorem rule_b073536c1d8f_19 (e : Evidence) :
    applyRule check_b073536c1d8f_19 e = result check_b073536c1d8f_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b073536c1d8f_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b073536c1d8f_19.response = .yes :=
  triggered_iff check_b073536c1d8f_19 e
example : tests check_b073536c1d8f_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第十一条（节选）　企业方首席代表由法定代表人担任或者书面委托其他协商代表担任。
事项与原文指定办理方
-/
def check_4b1ba96c0783_11 : Rule :=
  ⟨"企业方首席代表", "由法定代表人担任或者书面委托其他协商代表担任", .assignment⟩
theorem rule_4b1ba96c0783_11 (e : Evidence) :
    applyRule check_4b1ba96c0783_11 e = result check_4b1ba96c0783_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b1ba96c0783_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b1ba96c0783_11.response = .yes :=
  triggered_iff check_4b1ba96c0783_11 e
example : tests check_4b1ba96c0783_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第二十九条（节选）　具体认定标准、条件以及适当照顾的办法由省人民政府公安机关会同公务员主管、人力资源社会保障部门制定。
事项与原文指定办理方
-/
def check_0eed7c43ff5b_29 : Rule :=
  ⟨"具体认定标准、条件以及适当照顾的办法", "由省人民政府公安机关会同公务员主管、人力资源社会保障部门制定", .assignment⟩
theorem rule_0eed7c43ff5b_29 (e : Evidence) :
    applyRule check_0eed7c43ff5b_29 e = result check_0eed7c43ff5b_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0eed7c43ff5b_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0eed7c43ff5b_29.response = .yes :=
  triggered_iff check_0eed7c43ff5b_29 e
example : tests check_0eed7c43ff5b_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十七条（节选）　违反本条例第四十四条规定，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为，由公安机关依法处理。
事项与原文指定办理方
-/
def check_0eed7c43ff5b_47 : Rule :=
  ⟨"违反本条例第四十四条规定，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为，", "由公安机关依法处理", .assignment⟩
theorem rule_0eed7c43ff5b_47 (e : Evidence) :
    applyRule check_0eed7c43ff5b_47 e = result check_0eed7c43ff5b_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0eed7c43ff5b_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0eed7c43ff5b_47.response = .yes :=
  triggered_iff check_0eed7c43ff5b_47 e
example : tests check_0eed7c43ff5b_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十六条（节选）　公证事项由当事人户籍所在地、经常居住地、法律行为或者事实发生地的公证机构管辖。
事项与原文指定办理方
-/
def check_a9b8c7ab3dbf_16 : Rule :=
  ⟨"公证事项", "由当事人户籍所在地、经常居住地、法律行为或者事实发生地的公证机构管辖", .assignment⟩
theorem rule_a9b8c7ab3dbf_16 (e : Evidence) :
    applyRule check_a9b8c7ab3dbf_16 e = result check_a9b8c7ab3dbf_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9b8c7ab3dbf_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9b8c7ab3dbf_16.response = .yes :=
  triggered_iff check_a9b8c7ab3dbf_16 e
example : tests check_a9b8c7ab3dbf_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十五条（节选）　实习期满人员，由省人民政府司法行政部门进行考核。
事项与原文指定办理方
-/
def check_a9b8c7ab3dbf_35 : Rule :=
  ⟨"实习期满人员，", "由省人民政府司法行政部门进行考核", .assignment⟩
theorem rule_a9b8c7ab3dbf_35 (e : Evidence) :
    applyRule check_a9b8c7ab3dbf_35 e = result check_a9b8c7ab3dbf_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9b8c7ab3dbf_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9b8c7ab3dbf_35.response = .yes :=
  triggered_iff check_a9b8c7ab3dbf_35 e
example : tests check_a9b8c7ab3dbf_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十七条（节选）　地方各级人民代表大会代表的代表证，由本级人民代表大会常务委员会或者乡级人民代表大会制发。
事项与原文指定办理方
-/
def check_e5d95655f0a8_47 : Rule :=
  ⟨"地方各级人民代表大会代表的代表证，", "由本级人民代表大会常务委员会或者乡级人民代表大会制发", .assignment⟩
theorem rule_e5d95655f0a8_47 (e : Evidence) :
    applyRule check_e5d95655f0a8_47 e = result check_e5d95655f0a8_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5d95655f0a8_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5d95655f0a8_47.response = .yes :=
  triggered_iff check_e5d95655f0a8_47 e
example : tests check_e5d95655f0a8_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十二条（节选）　出租汽车客运临时停靠站点、入厕点的设置，由各市州、县（市、区）客运管理机构和公安机关交通管理部门确定。
事项与原文指定办理方
-/
def check_92abd2f60118_12 : Rule :=
  ⟨"出租汽车客运临时停靠站点、入厕点的设置，", "由各市州、县（市、区）客运管理机构和公安机关交通管理部门确定", .assignment⟩
theorem rule_92abd2f60118_12 (e : Evidence) :
    applyRule check_92abd2f60118_12 e = result check_92abd2f60118_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92abd2f60118_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92abd2f60118_12.response = .yes :=
  triggered_iff check_92abd2f60118_12 e
example : tests check_92abd2f60118_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十一条（节选）　县级人民政府交通运输、价格、财政主管部门制订的经营许可方案，由同级人民政府核准后报市、州人民政府批准；
事项与原文指定办理方
-/
def check_92abd2f60118_21 : Rule :=
  ⟨"县级人民政府交通运输、价格、财政主管部门制订的经营许可方案，", "由同级人民政府核准后报市、州人民政府批准", .assignment⟩
theorem rule_92abd2f60118_21 (e : Evidence) :
    applyRule check_92abd2f60118_21 e = result check_92abd2f60118_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92abd2f60118_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92abd2f60118_21.response = .yes :=
  triggered_iff check_92abd2f60118_21 e
example : tests check_92abd2f60118_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十条（节选）　涉及固定资产投资、工程建设等领域的,由涉及政务服务机构共同的上级人民政府确定牵头办理机构,开展联合办理、集中办理。
事项与原文指定办理方
-/
def check_8c04426c8c57_30 : Rule :=
  ⟨"涉及固定资产投资、工程建设等领域的,", "由涉及政务服务机构共同的上级人民政府确定牵头办理机构,开展联合办理、集中办理", .assignment⟩
theorem rule_8c04426c8c57_30 (e : Evidence) :
    applyRule check_8c04426c8c57_30 e = result check_8c04426c8c57_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c04426c8c57_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c04426c8c57_30.response = .yes :=
  triggered_iff check_8c04426c8c57_30 e
example : tests check_8c04426c8c57_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十七条（节选）　对造成人员死亡或者产生社会影响的一般及以上火灾事故，由县级以上人民政府根据有关规定负责调查处理。
事项与原文指定办理方
-/
def check_662daf1c56b6_57 : Rule :=
  ⟨"对造成人员死亡或者产生社会影响的一般及以上火灾事故，", "由县级以上人民政府根据有关规定负责调查处理", .assignment⟩
theorem rule_662daf1c56b6_57 (e : Evidence) :
    applyRule check_662daf1c56b6_57 e = result check_662daf1c56b6_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_662daf1c56b6_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_662daf1c56b6_57.response = .yes :=
  triggered_iff check_662daf1c56b6_57 e
example : tests check_662daf1c56b6_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第八十一条（节选）　业主委员会成员违反法律、法规规定或者管理规约约定，挪用、侵占、擅自处分业主共有财产，篡改、隐匿、毁弃保管的文件、物品，非法收集、使用、加工、传输、买卖、提供或者公开在物业服务活动中获取的业主个人信息，以及侵害业主其他合法权益，由有关主管机关依法处理；
事项与原文指定办理方
-/
def check_6294190bf7d2_81 : Rule :=
  ⟨"业主委员会成员违反法律、法规规定或者管理规约约定，挪用、侵占、擅自处分业主共有财产，篡改、隐匿、毁弃保管的文件、物品，非法收集、使用、加工、传输、买卖、提供或者公开在物业服务活动中获取的业主个人信息，以及侵害业主其他合法权益，", "由有关主管机关依法处理", .assignment⟩
theorem rule_6294190bf7d2_81 (e : Evidence) :
    applyRule check_6294190bf7d2_81 e = result check_6294190bf7d2_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6294190bf7d2_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6294190bf7d2_81.response = .yes :=
  triggered_iff check_6294190bf7d2_81 e
example : tests check_6294190bf7d2_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十三条（节选）　对符合国家无偿献血评奖条件的单位和个人，由省人民政府卫生行政部门、省红十字会推荐，参加全国评奖。
事项与原文指定办理方
-/
def check_fc22918bcd9f_23 : Rule :=
  ⟨"对符合国家无偿献血评奖条件的单位和个人，", "由省人民政府卫生行政部门、省红十字会推荐，参加全国评奖", .assignment⟩
theorem rule_fc22918bcd9f_23 (e : Evidence) :
    applyRule check_fc22918bcd9f_23 e = result check_fc22918bcd9f_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc22918bcd9f_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc22918bcd9f_23.response = .yes :=
  triggered_iff check_fc22918bcd9f_23 e
example : tests check_fc22918bcd9f_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十八条（节选）　社区戒毒人员戒毒期满，由社区戒毒、社区康复工作小组作出评估报告，城市街道办事处、乡镇人民政府提出意见，社区戒毒执行地公安机关开具解除社区戒毒通知书，并通知原决定公安机关。
事项与原文指定办理方
-/
def check_e776f1680922_18 : Rule :=
  ⟨"社区戒毒人员戒毒期满，", "由社区戒毒、社区康复工作小组作出评估报告，城市街道办事处、乡镇人民政府提出意见，社区戒毒执行地公安机关开具解除社区戒毒通知书，并通知原决定公安机关", .assignment⟩
theorem rule_e776f1680922_18 (e : Evidence) :
    applyRule check_e776f1680922_18 e = result check_e776f1680922_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e776f1680922_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e776f1680922_18.response = .yes :=
  triggered_iff check_e776f1680922_18 e
example : tests check_e776f1680922_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十六条（节选）　铁路沿线两侧的绿化，由铁路主管部门负责；
事项与原文指定办理方
-/
def check_e9f8a6ff89a5_16 : Rule :=
  ⟨"铁路沿线两侧的绿化，", "由铁路主管部门负责", .assignment⟩
theorem rule_e9f8a6ff89a5_16 (e : Evidence) :
    applyRule check_e9f8a6ff89a5_16 e = result check_e9f8a6ff89a5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9f8a6ff89a5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9f8a6ff89a5_16.response = .yes :=
  triggered_iff check_e9f8a6ff89a5_16 e
example : tests check_e9f8a6ff89a5_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第十七条（节选）　享受最低生活保障的老年人和符合条件的低收入家庭中的老年人，以及特困供养的老年人，由县级以上人民政府给予医疗救助。
事项与原文指定办理方
-/
def check_cf0eaed83d48_17 : Rule :=
  ⟨"享受最低生活保障的老年人和符合条件的低收入家庭中的老年人，以及特困供养的老年人，", "由县级以上人民政府给予医疗救助", .assignment⟩
theorem rule_cf0eaed83d48_17 (e : Evidence) :
    applyRule check_cf0eaed83d48_17 e = result check_cf0eaed83d48_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf0eaed83d48_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf0eaed83d48_17.response = .yes :=
  triggered_iff check_cf0eaed83d48_17 e
example : tests check_cf0eaed83d48_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第三十一条（节选）　再生水价格由供需双方自行协商，按照与城镇供水保持竞争优势的原则合理确定。
事项与原文指定办理方
-/
def check_ee156d4894e9_31 : Rule :=
  ⟨"再生水价格", "由供需双方自行协商，按照与城镇供水保持竞争优势的原则合理确定", .assignment⟩
theorem rule_ee156d4894e9_31 (e : Evidence) :
    applyRule check_ee156d4894e9_31 e = result check_ee156d4894e9_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee156d4894e9_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee156d4894e9_31.response = .yes :=
  triggered_iff check_ee156d4894e9_31 e
example : tests check_ee156d4894e9_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二十八条（节选）　计量监督检查由县以上市场监督管理部门在规定的区域内组织实施。
事项与原文指定办理方
-/
def check_ecb8dece76b6_28 : Rule :=
  ⟨"计量监督检查", "由县以上市场监督管理部门在规定的区域内组织实施", .assignment⟩
theorem rule_ecb8dece76b6_28 (e : Evidence) :
    applyRule check_ecb8dece76b6_28 e = result check_ecb8dece76b6_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ecb8dece76b6_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ecb8dece76b6_28.response = .yes :=
  triggered_iff check_ecb8dece76b6_28 e
example : tests check_ecb8dece76b6_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十条（节选）　赤水河流域跨行政区域的环境污染，由有关人民政府生态环境主管部门协商处理；
事项与原文指定办理方
-/
def check_346715be7abf_70 : Rule :=
  ⟨"赤水河流域跨行政区域的环境污染，", "由有关人民政府生态环境主管部门协商处理", .assignment⟩
theorem rule_346715be7abf_70 (e : Evidence) :
    applyRule check_346715be7abf_70 e = result check_346715be7abf_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_346715be7abf_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_346715be7abf_70.response = .yes :=
  triggered_iff check_346715be7abf_70 e
example : tests check_346715be7abf_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十五条（节选）　本条例规定的行政处罚，由县级以上人民政府有关部门按照各自职责依法实施。
事项与原文指定办理方
-/
def check_346715be7abf_75 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府有关部门按照各自职责依法实施", .assignment⟩
theorem rule_346715be7abf_75 (e : Evidence) :
    applyRule check_346715be7abf_75 e = result check_346715be7abf_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_346715be7abf_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_346715be7abf_75.response = .yes :=
  triggered_iff check_346715be7abf_75 e
example : tests check_346715be7abf_75 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十一条（节选）　对违反道路交通安全法律、法规和本条例规定的行为，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和本条例以及其他有关法律、法规的规定给予处罚。
事项与原文指定办理方
-/
def check_38af5d638033_61 : Rule :=
  ⟨"对违反道路交通安全法律、法规和本条例规定的行为，", "由公安机关交通管理部门依照《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和本条例以及其他有关法律、法规的规定给予处罚", .assignment⟩
theorem rule_38af5d638033_61 (e : Evidence) :
    applyRule check_38af5d638033_61 e = result check_38af5d638033_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_38af5d638033_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_38af5d638033_61.response = .yes :=
  triggered_iff check_38af5d638033_61 e
example : tests check_38af5d638033_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第二十六条（节选）　符合国家《划拨用地目录》所列的邮政设施项目，建设用地由有批准权的人民政府批准后按照城市基础设施和公益设施用地依法划拨，免征城市基础设施建设配套费。
事项与原文指定办理方
-/
def check_9f258ebe6e1e_26 : Rule :=
  ⟨"符合国家《划拨用地目录》所列的邮政设施项目，建设用地", "由有批准权的人民政府批准后按照城市基础设施和公益设施用地依法划拨，免征城市基础设施建设配套费", .assignment⟩
theorem rule_9f258ebe6e1e_26 (e : Evidence) :
    applyRule check_9f258ebe6e1e_26 e = result check_9f258ebe6e1e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f258ebe6e1e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f258ebe6e1e_26.response = .yes :=
  triggered_iff check_9f258ebe6e1e_26 e
example : tests check_9f258ebe6e1e_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十九条（节选）　防汛指挥车辆和抗洪抢险救灾救济车辆免缴过路（桥）费的通行证，由省人民政府防汛指挥机构会同省人民政府交通行政部门核发。
事项与原文指定办理方
-/
def check_a817a50ad380_29 : Rule :=
  ⟨"防汛指挥车辆和抗洪抢险救灾救济车辆免缴过路（桥）费的通行证，", "由省人民政府防汛指挥机构会同省人民政府交通行政部门核发", .assignment⟩
theorem rule_a817a50ad380_29 (e : Evidence) :
    applyRule check_a817a50ad380_29 e = result check_a817a50ad380_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a817a50ad380_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a817a50ad380_29.response = .yes :=
  triggered_iff check_a817a50ad380_29 e
example : tests check_a817a50ad380_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十三条（节选）　本条第三款规定的情形消除后，由公安机关交通管理部门通知高速公路经营者及时关闭。
事项与原文指定办理方
-/
def check_286b61528f3a_43 : Rule :=
  ⟨"本条第三款规定的情形消除后，", "由公安机关交通管理部门通知高速公路经营者及时关闭", .assignment⟩
theorem rule_286b61528f3a_43 (e : Evidence) :
    applyRule check_286b61528f3a_43 e = result check_286b61528f3a_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_286b61528f3a_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_286b61528f3a_43.response = .yes :=
  triggered_iff check_286b61528f3a_43 e
example : tests check_286b61528f3a_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
