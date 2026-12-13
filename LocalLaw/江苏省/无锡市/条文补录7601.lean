import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十八条（节选）　市、县级市、区人民政府及其教育行政部门应当贯彻执行国家和省义务教育相关质量标准，
正向行为及其限定核对
-/
def check_823bd5d3c5d8_28 : Rule :=
  ⟨"市、县级市、区人民政府及其教育行政部门", .duty, none, "贯彻", "执行国家和省义务教育相关质量标准"⟩
theorem rule_823bd5d3c5d8_28 (e : Evidence) :
    review check_823bd5d3c5d8_28 e = .fulfilled ∨ review check_823bd5d3c5d8_28 e = .exercised ∨
      review check_823bd5d3c5d8_28 e = .prohibited ↔ occurred check_823bd5d3c5d8_28 e :=
  event_iff check_823bd5d3c5d8_28 e
example : tests check_823bd5d3c5d8_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十四条（节选）　生产者应当具备相应的检测条件和能力，
正向行为及其限定核对
-/
def check_c211ec5f449d_24 : Rule :=
  ⟨"生产者", .duty, none, "具备", "相应的检测条件和能力"⟩
theorem rule_c211ec5f449d_24 (e : Evidence) :
    review check_c211ec5f449d_24 e = .fulfilled ∨ review check_c211ec5f449d_24 e = .exercised ∨
      review check_c211ec5f449d_24 e = .prohibited ↔ occurred check_c211ec5f449d_24 e :=
  event_iff check_c211ec5f449d_24 e
example : tests check_c211ec5f449d_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第二十四条（节选）　工资协议文本草案应当提交职工代表大会或者职工大会讨论通过。
正向行为及其限定核对
-/
def check_6678eb062d16_24 : Rule :=
  ⟨"工资协议文本草案", .duty, none, "提交", "职工代表大会或者职工大会讨论通过"⟩
theorem rule_6678eb062d16_24 (e : Evidence) :
    review check_6678eb062d16_24 e = .fulfilled ∨ review check_6678eb062d16_24 e = .exercised ∨
      review check_6678eb062d16_24 e = .prohibited ↔ occurred check_6678eb062d16_24 e :=
  event_iff check_6678eb062d16_24 e
example : tests check_6678eb062d16_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第五条（节选）　行业协会设立应当具有行业代表性。
正向行为及其限定核对
-/
def check_67a330f6da48_5 : Rule :=
  ⟨"行业协会设立", .duty, none, "具有", "行业代表性"⟩
theorem rule_67a330f6da48_5 (e : Evidence) :
    review check_67a330f6da48_5 e = .fulfilled ∨ review check_67a330f6da48_5 e = .exercised ∨
      review check_67a330f6da48_5 e = .prohibited ↔ occurred check_67a330f6da48_5 e :=
  event_iff check_67a330f6da48_5 e
example : tests check_67a330f6da48_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十七条（节选）　公共交通经营企业因承担免费和优惠乘车、开通冷僻线路、执行抢险救灾等政府指令性任务所增加的支出，市、县级市、区人民政府应当给予合理补贴、补偿。
正向行为及其限定核对
-/
def check_2d1b19d5a5cd_47 : Rule :=
  ⟨"公共交通经营企业因承担免费和优惠乘车、开通冷僻线路、执行抢险救灾等政府指令性任务所增加的支出，市、县级市、区人民政府", .duty, none, "给予", "合理补贴、补偿"⟩
theorem rule_2d1b19d5a5cd_47 (e : Evidence) :
    review check_2d1b19d5a5cd_47 e = .fulfilled ∨ review check_2d1b19d5a5cd_47 e = .exercised ∨
      review check_2d1b19d5a5cd_47 e = .prohibited ↔ occurred check_2d1b19d5a5cd_47 e :=
  event_iff check_2d1b19d5a5cd_47 e
example : tests check_2d1b19d5a5cd_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三条（节选）　公路发展应当贯彻安全、绿色发展理念，
正向行为及其限定核对
-/
def check_583625fa1c80_3 : Rule :=
  ⟨"公路发展", .duty, none, "贯彻", "安全、绿色发展理念"⟩
theorem rule_583625fa1c80_3 (e : Evidence) :
    review check_583625fa1c80_3 e = .fulfilled ∨ review check_583625fa1c80_3 e = .exercised ∨
      review check_583625fa1c80_3 e = .prohibited ↔ occurred check_583625fa1c80_3 e :=
  event_iff check_583625fa1c80_3 e
example : tests check_583625fa1c80_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十七条（节选）　运输管理机构实施出租汽车管理所需经费应当列入财政预算，
正向行为及其限定核对
-/
def check_75b813b18933_37 : Rule :=
  ⟨"运输管理机构实施出租汽车管理所需经费", .duty, none, "列入", "财政预算"⟩
theorem rule_75b813b18933_37 (e : Evidence) :
    review check_75b813b18933_37 e = .fulfilled ∨ review check_75b813b18933_37 e = .exercised ∨
      review check_75b813b18933_37 e = .prohibited ↔ occurred check_75b813b18933_37 e :=
  event_iff check_75b813b18933_37 e
example : tests check_75b813b18933_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十六条（节选）　地方性法规应当采用适当的体例、结构，
正向行为及其限定核对
-/
def check_277a9dd402aa_16 : Rule :=
  ⟨"地方性法规", .duty, none, "采用", "适当的体例、结构"⟩
theorem rule_277a9dd402aa_16 (e : Evidence) :
    review check_277a9dd402aa_16 e = .fulfilled ∨ review check_277a9dd402aa_16 e = .exercised ∨
      review check_277a9dd402aa_16 e = .prohibited ↔ occurred check_277a9dd402aa_16 e :=
  event_iff check_277a9dd402aa_16 e
example : tests check_277a9dd402aa_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十七条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_277a9dd402aa_37 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_277a9dd402aa_37 (e : Evidence) :
    review check_277a9dd402aa_37 e = .fulfilled ∨ review check_277a9dd402aa_37 e = .exercised ∨
      review check_277a9dd402aa_37 e = .prohibited ↔ occurred check_277a9dd402aa_37 e :=
  event_iff check_277a9dd402aa_37 e
example : tests check_277a9dd402aa_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第六十一条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_277a9dd402aa_61 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_277a9dd402aa_61 (e : Evidence) :
    review check_277a9dd402aa_61 e = .fulfilled ∨ review check_277a9dd402aa_61 e = .exercised ∨
      review check_277a9dd402aa_61 e = .prohibited ↔ occurred check_277a9dd402aa_61 e :=
  event_iff check_277a9dd402aa_61 e
example : tests check_277a9dd402aa_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十四条（节选）　发展改革部门拟订国民经济和社会发展年度计划草案，应当贯彻发展规划提出的发展目标和重点任务，
正向行为及其限定核对
-/
def check_f20523b276f8_24 : Rule :=
  ⟨"发展改革部门拟订国民经济和社会发展年度计划草案，", .duty, none, "贯彻", "发展规划提出的发展目标和重点任务"⟩
theorem rule_f20523b276f8_24 (e : Evidence) :
    review check_f20523b276f8_24 e = .fulfilled ∨ review check_f20523b276f8_24 e = .exercised ∨
      review check_f20523b276f8_24 e = .prohibited ↔ occurred check_f20523b276f8_24 e :=
  event_iff check_f20523b276f8_24 e
example : tests check_f20523b276f8_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十一条（节选）　具有商务功能的大型建筑物（群）称为广场的，应当具有配套的公共服务设施和场地，
正向行为及其限定核对
-/
def check_38bfce2b8504_11 : Rule :=
  ⟨"具有商务功能的大型建筑物（群）称为广场的，", .duty, none, "具有", "配套的公共服务设施和场地"⟩
theorem rule_38bfce2b8504_11 (e : Evidence) :
    review check_38bfce2b8504_11 e = .fulfilled ∨ review check_38bfce2b8504_11 e = .exercised ∨
      review check_38bfce2b8504_11 e = .prohibited ↔ occurred check_38bfce2b8504_11 e :=
  event_iff check_38bfce2b8504_11 e
example : tests check_38bfce2b8504_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十七条（节选）　地名主管部门应当向社会公布标准地名，
正向行为及其限定核对
-/
def check_38bfce2b8504_37 : Rule :=
  ⟨"地名主管部门", .duty, none, "向社会公布", "标准地名"⟩
theorem rule_38bfce2b8504_37 (e : Evidence) :
    review check_38bfce2b8504_37 e = .fulfilled ∨ review check_38bfce2b8504_37 e = .exercised ∨
      review check_38bfce2b8504_37 e = .prohibited ↔ occurred check_38bfce2b8504_37 e :=
  event_iff check_38bfce2b8504_37 e
example : tests check_38bfce2b8504_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十七条（节选）　滨水公共空间的设施应当符合滨水公共空间建设导则，
正向行为及其限定核对
-/
def check_411d801f030f_17 : Rule :=
  ⟨"滨水公共空间的设施", .duty, none, "符合", "滨水公共空间建设导则"⟩
theorem rule_411d801f030f_17 (e : Evidence) :
    review check_411d801f030f_17 e = .fulfilled ∨ review check_411d801f030f_17 e = .exercised ∨
      review check_411d801f030f_17 e = .prohibited ↔ occurred check_411d801f030f_17 e :=
  event_iff check_411d801f030f_17 e
example : tests check_411d801f030f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十七条（节选）　户外广告和招牌设施带有光源、声音或者使用反光材料的，应当符合国家、省相关标准和规范的要求，
正向行为及其限定核对
-/
def check_c19bf90261c5_27 : Rule :=
  ⟨"户外广告和招牌设施带有光源、声音或者使用反光材料的，", .duty, none, "符合", "国家、省相关标准和规范的要求"⟩
theorem rule_c19bf90261c5_27 (e : Evidence) :
    review check_c19bf90261c5_27 e = .fulfilled ∨ review check_c19bf90261c5_27 e = .exercised ∨
      review check_c19bf90261c5_27 e = .prohibited ↔ occurred check_c19bf90261c5_27 e :=
  event_iff check_c19bf90261c5_27 e
example : tests check_c19bf90261c5_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第八条（节选）　开展数据处理活动不得危害国家安全、公共利益，
禁止行为与对象同案核对
-/
def check_e2b87a45285a_8 : Rule :=
  ⟨"开展数据处理活动", .ban, none, "危害", "国家安全、公共利益"⟩
theorem rule_e2b87a45285a_8 (e : Evidence) :
    review check_e2b87a45285a_8 e = .fulfilled ∨ review check_e2b87a45285a_8 e = .exercised ∨
      review check_e2b87a45285a_8 e = .prohibited ↔ occurred check_e2b87a45285a_8 e :=
  event_iff check_e2b87a45285a_8 e
example : tests check_e2b87a45285a_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第三十九条（节选）　镇人民政府、街道办事处应当保护历史文化风貌，
正向行为及其限定核对
-/
def check_f8e4ccbfedfb_39 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, none, "保护", "历史文化风貌"⟩
theorem rule_f8e4ccbfedfb_39 (e : Evidence) :
    review check_f8e4ccbfedfb_39 e = .fulfilled ∨ review check_f8e4ccbfedfb_39 e = .exercised ∨
      review check_f8e4ccbfedfb_39 e = .prohibited ↔ occurred check_f8e4ccbfedfb_39 e :=
  event_iff check_f8e4ccbfedfb_39 e
example : tests check_f8e4ccbfedfb_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三条（节选）　旅游市场应当纳入全域旅游发展规划，
正向行为及其限定核对
-/
def check_59f5b49100cd_3 : Rule :=
  ⟨"旅游市场", .duty, none, "纳入", "全域旅游发展规划"⟩
theorem rule_59f5b49100cd_3 (e : Evidence) :
    review check_59f5b49100cd_3 e = .fulfilled ∨ review check_59f5b49100cd_3 e = .exercised ∨
      review check_59f5b49100cd_3 e = .prohibited ↔ occurred check_59f5b49100cd_3 e :=
  event_iff check_59f5b49100cd_3 e
example : tests check_59f5b49100cd_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第六条（节选）　为档案事业做出显著成绩或者向国家捐赠重要、珍贵档案的单位和个人，各级人民政府、档案行政管理部门、有关单位应当给予表彰或者奖励。
正向行为及其限定核对
-/
def check_494774c1e335_6 : Rule :=
  ⟨"为档案事业做出显著成绩或者向国家捐赠重要、珍贵档案的单位和个人，各级人民政府、档案行政管理部门、有关单位", .duty, none, "给予", "表彰或者奖励"⟩
theorem rule_494774c1e335_6 (e : Evidence) :
    review check_494774c1e335_6 e = .fulfilled ∨ review check_494774c1e335_6 e = .exercised ∨
      review check_494774c1e335_6 e = .prohibited ↔ occurred check_494774c1e335_6 e :=
  event_iff check_494774c1e335_6 e
example : tests check_494774c1e335_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十二条（节选）　举报人不得捏造事实，
禁止行为与对象同案核对
-/
def check_814abf84965b_12 : Rule :=
  ⟨"举报人", .ban, none, "捏造", "事实"⟩
theorem rule_814abf84965b_12 (e : Evidence) :
    review check_814abf84965b_12 e = .fulfilled ∨ review check_814abf84965b_12 e = .exercised ∨
      review check_814abf84965b_12 e = .prohibited ↔ occurred check_814abf84965b_12 e :=
  event_iff check_814abf84965b_12 e
example : tests check_814abf84965b_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十六条（节选）　对举报有功人员应当给予精神奖励和物质奖励。
正向行为及其限定核对
-/
def check_814abf84965b_26 : Rule :=
  ⟨"对举报有功人员", .duty, none, "给予", "精神奖励和物质奖励"⟩
theorem rule_814abf84965b_26 (e : Evidence) :
    review check_814abf84965b_26 e = .fulfilled ∨ review check_814abf84965b_26 e = .exercised ∨
      review check_814abf84965b_26 e = .prohibited ↔ occurred check_814abf84965b_26 e :=
  event_iff check_814abf84965b_26 e
example : tests check_814abf84965b_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十四条（节选）　市、县级市、区人民政府及其相关部门，应当依法加强对下级人民政府及其相关部门的水生态环境保护工作的监督。
正向行为及其限定核对
-/
def check_163d6b0a7b41_54 : Rule :=
  ⟨"市、县级市、区人民政府及其相关部门，", .duty, (some "依法"), "加强", "对下级人民政府及其相关部门的水生态环境保护工作的监督"⟩
theorem rule_163d6b0a7b41_54 (e : Evidence) :
    review check_163d6b0a7b41_54 e = .fulfilled ∨ review check_163d6b0a7b41_54 e = .exercised ∨
      review check_163d6b0a7b41_54 e = .prohibited ↔ occurred check_163d6b0a7b41_54 e :=
  event_iff check_163d6b0a7b41_54 e
example : tests check_163d6b0a7b41_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十七条（节选）　以水为主要原料生产饮料、饮用水等产品的企业，应当采用节水型生产工艺、技术和设备。
正向行为及其限定核对
-/
def check_27c77244cd8b_17 : Rule :=
  ⟨"以水为主要原料生产饮料、饮用水等产品的企业，", .duty, none, "采用", "节水型生产工艺、技术和设备"⟩
theorem rule_27c77244cd8b_17 (e : Evidence) :
    review check_27c77244cd8b_17 e = .fulfilled ∨ review check_27c77244cd8b_17 e = .exercised ∨
      review check_27c77244cd8b_17 e = .prohibited ↔ occurred check_27c77244cd8b_17 e :=
  event_iff check_27c77244cd8b_17 e
example : tests check_27c77244cd8b_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十一条（节选）　从事测绘活动，应当采用国家规定的测绘系统和测绘基准，
正向行为及其限定核对
-/
def check_e4502911af3b_11 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "采用", "国家规定的测绘系统和测绘基准"⟩
theorem rule_e4502911af3b_11 (e : Evidence) :
    review check_e4502911af3b_11 e = .fulfilled ∨ review check_e4502911af3b_11 e = .exercised ∨
      review check_e4502911af3b_11 e = .prohibited ↔ occurred check_e4502911af3b_11 e :=
  event_iff check_e4502911af3b_11 e
example : tests check_e4502911af3b_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十三条（节选）　住宅专项维修资金专项用于国家规定的保修期届满后物业共有部分、共用设施设备的维修、更新和改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_0ff0fc08b1af_53 : Rule :=
  ⟨"住宅专项维修资金专项用于国家规定的保修期届满后物业共有部分、共用设施设备的维修、更新和改造，", .ban, none, "挪作", "他用"⟩
theorem rule_0ff0fc08b1af_53 (e : Evidence) :
    review check_0ff0fc08b1af_53 e = .fulfilled ∨ review check_0ff0fc08b1af_53 e = .exercised ∨
      review check_0ff0fc08b1af_53 e = .prohibited ↔ occurred check_0ff0fc08b1af_53 e :=
  event_iff check_0ff0fc08b1af_53 e
example : tests check_0ff0fc08b1af_53 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十六条（节选）　从事电梯检验、检测工作的机构，应当依法取得相应资质，
正向行为及其限定核对
-/
def check_899c1a097606_36 : Rule :=
  ⟨"从事电梯检验、检测工作的机构，", .duty, (some "依法"), "取得", "相应资质"⟩
theorem rule_899c1a097606_36 (e : Evidence) :
    review check_899c1a097606_36 e = .fulfilled ∨ review check_899c1a097606_36 e = .exercised ∨
      review check_899c1a097606_36 e = .prohibited ↔ occurred check_899c1a097606_36 e :=
  event_iff check_899c1a097606_36 e
example : tests check_899c1a097606_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
