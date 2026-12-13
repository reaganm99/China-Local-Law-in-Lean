import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六条（节选）　示范区建设应当纳入本市国民经济和社会发展规划和计划，
正向行为及其限定核对
-/
def check_735b9808b856_6 : Rule :=
  ⟨"示范区建设", .duty, none, "纳入", "本市国民经济和社会发展规划和计划"⟩
theorem rule_735b9808b856_6 (e : Evidence) :
    review check_735b9808b856_6 e = .fulfilled ∨ review check_735b9808b856_6 e = .exercised ∨
      review check_735b9808b856_6 e = .prohibited ↔ occurred check_735b9808b856_6 e :=
  event_iff check_735b9808b856_6 e
example : tests check_735b9808b856_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十八条（节选）　示范区应当推进自主创新资源配置方式改革，
正向行为及其限定核对
-/
def check_735b9808b856_18 : Rule :=
  ⟨"示范区", .duty, none, "推进", "自主创新资源配置方式改革"⟩
theorem rule_735b9808b856_18 (e : Evidence) :
    review check_735b9808b856_18 e = .fulfilled ∨ review check_735b9808b856_18 e = .exercised ∨
      review check_735b9808b856_18 e = .prohibited ↔ occurred check_735b9808b856_18 e :=
  event_iff check_735b9808b856_18 e
example : tests check_735b9808b856_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十四条（节选）　城市副中心应当优化完善生育保障服务支持政策，
正向行为及其限定核对
-/
def check_a6bfe7439702_54 : Rule :=
  ⟨"城市副中心", .duty, none, "优化", "完善生育保障服务支持政策"⟩
theorem rule_a6bfe7439702_54 (e : Evidence) :
    review check_a6bfe7439702_54 e = .fulfilled ∨ review check_a6bfe7439702_54 e = .exercised ∨
      review check_a6bfe7439702_54 e = .prohibited ↔ occurred check_a6bfe7439702_54 e :=
  event_iff check_a6bfe7439702_54 e
example : tests check_a6bfe7439702_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十四条（节选）　与学生学习和生活有关的产品与服务的提供者，应当保证其所提供的产品与服务符合国家和本市的相关质量和安全标准。
正向行为及其限定核对
-/
def check_d83eea7a6cd1_14 : Rule :=
  ⟨"与学生学习和生活有关的产品与服务的提供者，", .duty, none, "保证", "其所提供的产品与服务符合国家和本市的相关质量和安全标准"⟩
theorem rule_d83eea7a6cd1_14 (e : Evidence) :
    review check_d83eea7a6cd1_14 e = .fulfilled ∨ review check_d83eea7a6cd1_14 e = .exercised ∨
      review check_d83eea7a6cd1_14 e = .prohibited ↔ occurred check_d83eea7a6cd1_14 e :=
  event_iff check_d83eea7a6cd1_14 e
example : tests check_d83eea7a6cd1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第七条（节选）　乡、民族乡、镇人民代表大会的工作经费和本级人民代表大会代表的活动经费，应当列入本级财政预算予以保障。
正向行为及其限定核对
-/
def check_e99c62bae113_7 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会的工作经费和本级人民代表大会代表的活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_e99c62bae113_7 (e : Evidence) :
    review check_e99c62bae113_7 e = .fulfilled ∨ review check_e99c62bae113_7 e = .exercised ∨
      review check_e99c62bae113_7 e = .prohibited ↔ occurred check_e99c62bae113_7 e :=
  event_iff check_e99c62bae113_7 e
example : tests check_e99c62bae113_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十八条（节选）　乡、民族乡、镇人民代表大会代表出席人民代表大会会议、参加闭会期间统一组织和安排的代表履职活动，代表所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_e99c62bae113_48 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表出席人民代表大会会议、参加闭会期间统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_e99c62bae113_48 (e : Evidence) :
    review check_e99c62bae113_48 e = .fulfilled ∨ review check_e99c62bae113_48 e = .exercised ∨
      review check_e99c62bae113_48 e = .prohibited ↔ occurred check_e99c62bae113_48 e :=
  event_iff check_e99c62bae113_48 e
example : tests check_e99c62bae113_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三条（节选）　本市乡村振兴促进工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_9233738b5baf_3 : Rule :=
  ⟨"本市乡村振兴促进工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_9233738b5baf_3 (e : Evidence) :
    review check_9233738b5baf_3 e = .fulfilled ∨ review check_9233738b5baf_3 e = .exercised ∨
      review check_9233738b5baf_3 e = .prohibited ↔ occurred check_9233738b5baf_3 e :=
  event_iff check_9233738b5baf_3 e
example : tests check_9233738b5baf_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十七条（节选）　实施避孕、节育手术应当保证受术者的安全。
正向行为及其限定核对
-/
def check_5640cfd8d364_37 : Rule :=
  ⟨"实施避孕、节育手术", .duty, none, "保证", "受术者的安全"⟩
theorem rule_5640cfd8d364_37 (e : Evidence) :
    review check_5640cfd8d364_37 e = .fulfilled ∨ review check_5640cfd8d364_37 e = .exercised ∨
      review check_5640cfd8d364_37 e = .prohibited ↔ occurred check_5640cfd8d364_37 e :=
  event_iff check_5640cfd8d364_37 e
example : tests check_5640cfd8d364_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第五条（节选）　国家机关、企业事业单位、城乡社区、社会团体及其他组织应当保障职工或者成员的健身权益，
正向行为及其限定核对
-/
def check_a0ef8dd9b933_5 : Rule :=
  ⟨"国家机关、企业事业单位、城乡社区、社会团体及其他组织", .duty, none, "保障", "职工或者成员的健身权益"⟩
theorem rule_a0ef8dd9b933_5 (e : Evidence) :
    review check_a0ef8dd9b933_5 e = .fulfilled ∨ review check_a0ef8dd9b933_5 e = .exercised ∨
      review check_a0ef8dd9b933_5 e = .prohibited ↔ occurred check_a0ef8dd9b933_5 e :=
  event_iff check_a0ef8dd9b933_5 e
example : tests check_a0ef8dd9b933_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十三条（节选）　对历史名园保护的经费各级人民政府应当给予财政保障。
正向行为及其限定核对
-/
def check_ddf273c16e37_33 : Rule :=
  ⟨"对历史名园保护的经费各级人民政府", .duty, none, "给予", "财政保障"⟩
theorem rule_ddf273c16e37_33 (e : Evidence) :
    review check_ddf273c16e37_33 e = .fulfilled ∨ review check_ddf273c16e37_33 e = .exercised ∨
      review check_ddf273c16e37_33 e = .prohibited ↔ occurred check_ddf273c16e37_33 e :=
  event_iff check_ddf273c16e37_33 e
example : tests check_ddf273c16e37_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十条（节选）　经许可在公路用地范围内设置非公路标志的，非公路标志应当符合国家和本市有关标准和规定，
正向行为及其限定核对
-/
def check_45c91a7b44e6_30 : Rule :=
  ⟨"经许可在公路用地范围内设置非公路标志的，非公路标志", .duty, none, "符合", "国家和本市有关标准和规定"⟩
theorem rule_45c91a7b44e6_30 (e : Evidence) :
    review check_45c91a7b44e6_30 e = .fulfilled ∨ review check_45c91a7b44e6_30 e = .exercised ∨
      review check_45c91a7b44e6_30 e = .prohibited ↔ occurred check_45c91a7b44e6_30 e :=
  event_iff check_45c91a7b44e6_30 e
example : tests check_45c91a7b44e6_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十五条（节选）　国家机关有关部门、公共服务机构、社会组织、新闻媒体应当做好养老服务相关法律、法规、政策宣传。
正向行为及其限定核对
-/
def check_a5d1e412c3da_15 : Rule :=
  ⟨"国家机关有关部门、公共服务机构、社会组织、新闻媒体", .duty, none, "做好", "养老服务相关法律、法规、政策宣传"⟩
theorem rule_a5d1e412c3da_15 (e : Evidence) :
    review check_a5d1e412c3da_15 e = .fulfilled ∨ review check_a5d1e412c3da_15 e = .exercised ∨
      review check_a5d1e412c3da_15 e = .prohibited ↔ occurred check_a5d1e412c3da_15 e :=
  event_iff check_a5d1e412c3da_15 e
example : tests check_a5d1e412c3da_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第六条（节选）　政府和任何组织及个人不得干预农村股份合作企业的合法经营活动，
禁止行为与对象同案核对
-/
def check_60370634f57d_6 : Rule :=
  ⟨"政府和任何组织及个人", .ban, none, "干预", "农村股份合作企业的合法经营活动"⟩
theorem rule_60370634f57d_6 (e : Evidence) :
    review check_60370634f57d_6 e = .fulfilled ∨ review check_60370634f57d_6 e = .exercised ∨
      review check_60370634f57d_6 e = .prohibited ↔ occurred check_60370634f57d_6 e :=
  event_iff check_60370634f57d_6 e
example : tests check_60370634f57d_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十八条（节选）　市、县（区）农村合作经济管理部门对损害农村集体资产的行为，可以支持受损害的乡联社、村合作社向人民法院起诉。
可选行为及其限定核对
-/
def check_e89f1cef2b5d_38 : Rule :=
  ⟨"市、县（区）农村合作经济管理部门对损害农村集体资产的行为，", .option, none, "支持", "受损害的乡联社、村合作社向人民法院起诉"⟩
theorem rule_e89f1cef2b5d_38 (e : Evidence) :
    review check_e89f1cef2b5d_38 e = .fulfilled ∨ review check_e89f1cef2b5d_38 e = .exercised ∨
      review check_e89f1cef2b5d_38 e = .prohibited ↔ occurred check_e89f1cef2b5d_38 e :=
  event_iff check_e89f1cef2b5d_38 e
example : tests check_e89f1cef2b5d_38 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_8d2ac0144783_7 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_8d2ac0144783_7 (e : Evidence) :
    review check_8d2ac0144783_7 e = .fulfilled ∨ review check_8d2ac0144783_7 e = .exercised ∨
      review check_8d2ac0144783_7 e = .prohibited ↔ occurred check_8d2ac0144783_7 e :=
  event_iff check_8d2ac0144783_7 e
example : tests check_8d2ac0144783_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_8d2ac0144783_10 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_8d2ac0144783_10 (e : Evidence) :
    review check_8d2ac0144783_10 e = .fulfilled ∨ review check_8d2ac0144783_10 e = .exercised ∨
      review check_8d2ac0144783_10 e = .prohibited ↔ occurred check_8d2ac0144783_10 e :=
  event_iff check_8d2ac0144783_10 e
example : tests check_8d2ac0144783_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六条（节选）　区、乡、民族乡、镇人民代表大会代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_ca5e1d356da0_6 : Rule :=
  ⟨"区、乡、民族乡、镇人民代表大会代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_ca5e1d356da0_6 (e : Evidence) :
    review check_ca5e1d356da0_6 e = .fulfilled ∨ review check_ca5e1d356da0_6 e = .exercised ∨
      review check_ca5e1d356da0_6 e = .prohibited ↔ occurred check_ca5e1d356da0_6 e :=
  event_iff check_ca5e1d356da0_6 e
example : tests check_ca5e1d356da0_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十九条（节选）　各选区对于合法提出的代表候选人都应当列入代表候选人名单，
正向行为及其限定核对
-/
def check_ca5e1d356da0_39 : Rule :=
  ⟨"各选区对于合法提出的代表候选人都", .duty, none, "列入", "代表候选人名单"⟩
theorem rule_ca5e1d356da0_39 (e : Evidence) :
    review check_ca5e1d356da0_39 e = .fulfilled ∨ review check_ca5e1d356da0_39 e = .exercised ∨
      review check_ca5e1d356da0_39 e = .prohibited ↔ occurred check_ca5e1d356da0_39 e :=
  event_iff check_ca5e1d356da0_39 e
example : tests check_ca5e1d356da0_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十一条（节选）　利用可再生能源生产的燃气、热力、氢，符合国家燃气管网和热力管网入网技术标准的，经营燃气管网和热力管网的企业应当接受其入网。
正向行为及其限定核对
-/
def check_b70f2588d1a3_21 : Rule :=
  ⟨"利用可再生能源生产的燃气、热力、氢，符合国家燃气管网和热力管网入网技术标准的，经营燃气管网和热力管网的企业", .duty, none, "接受", "其入网"⟩
theorem rule_b70f2588d1a3_21 (e : Evidence) :
    review check_b70f2588d1a3_21 e = .fulfilled ∨ review check_b70f2588d1a3_21 e = .exercised ∨
      review check_b70f2588d1a3_21 e = .prohibited ↔ occurred check_b70f2588d1a3_21 e :=
  event_iff check_b70f2588d1a3_21 e
example : tests check_b70f2588d1a3_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第二十七条（节选）　对规范性文件进行审查，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构应当加强调查研究，
正向行为及其限定核对
-/
def check_7b82e8237dfb_27 : Rule :=
  ⟨"对规范性文件进行审查，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构", .duty, none, "加强", "调查研究"⟩
theorem rule_7b82e8237dfb_27 (e : Evidence) :
    review check_7b82e8237dfb_27 e = .fulfilled ∨ review check_7b82e8237dfb_27 e = .exercised ∨
      review check_7b82e8237dfb_27 e = .prohibited ↔ occurred check_7b82e8237dfb_27 e :=
  event_iff check_7b82e8237dfb_27 e
example : tests check_7b82e8237dfb_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十二条（节选）　经国家和市人民政府批准设立的开发区的管理机构应当合理规划建设环境保护基础设施，
正向行为及其限定核对
-/
def check_d51425112e1d_22 : Rule :=
  ⟨"经国家和市人民政府批准设立的开发区的管理机构", .duty, (some "合理"), "规划", "建设环境保护基础设施"⟩
theorem rule_d51425112e1d_22 (e : Evidence) :
    review check_d51425112e1d_22 e = .fulfilled ∨ review check_d51425112e1d_22 e = .exercised ∨
      review check_d51425112e1d_22 e = .prohibited ↔ occurred check_d51425112e1d_22 e :=
  event_iff check_d51425112e1d_22 e
example : tests check_d51425112e1d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七条（节选）　本市城乡规划和建设应当尊重城市的历史与文化，
正向行为及其限定核对
-/
def check_6265f046b122_7 : Rule :=
  ⟨"本市城乡规划和建设", .duty, none, "尊重", "城市的历史与文化"⟩
theorem rule_6265f046b122_7 (e : Evidence) :
    review check_6265f046b122_7 e = .fulfilled ∨ review check_6265f046b122_7 e = .exercised ∨
      review check_6265f046b122_7 e = .prohibited ↔ occurred check_6265f046b122_7 e :=
  event_iff check_6265f046b122_7 e
example : tests check_6265f046b122_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十五条（节选）　城乡规划实施中的重大建设项目应当依法提请本级人民代表大会常务委员会审议。
正向行为及其限定核对
-/
def check_6265f046b122_55 : Rule :=
  ⟨"城乡规划实施中的重大建设项目", .duty, (some "依法"), "提请", "本级人民代表大会常务委员会审议"⟩
theorem rule_6265f046b122_55 (e : Evidence) :
    review check_6265f046b122_55 e = .fulfilled ∨ review check_6265f046b122_55 e = .exercised ∨
      review check_6265f046b122_55 e = .prohibited ↔ occurred check_6265f046b122_55 e :=
  event_iff check_6265f046b122_55 e
example : tests check_6265f046b122_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第八条（节选）　城市基础设施特许经营项目应当符合本市经济和社会发展规划、城市总体规划、城市基础设施行业发展规划和城市发展需要。
正向行为及其限定核对
-/
def check_fa34ceb6e8d4_8 : Rule :=
  ⟨"城市基础设施特许经营项目", .duty, none, "符合", "本市经济和社会发展规划、城市总体规划、城市基础设施行业发展规划和城市发展需要"⟩
theorem rule_fa34ceb6e8d4_8 (e : Evidence) :
    review check_fa34ceb6e8d4_8 e = .fulfilled ∨ review check_fa34ceb6e8d4_8 e = .exercised ∨
      review check_fa34ceb6e8d4_8 e = .prohibited ↔ occurred check_fa34ceb6e8d4_8 e :=
  event_iff check_fa34ceb6e8d4_8 e
example : tests check_fa34ceb6e8d4_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十一条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染防治设施的正常使用。
正向行为及其限定核对
-/
def check_070b03337fb1_31 : Rule :=
  ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .duty, none, "保持", "大气污染防治设施的正常使用"⟩
theorem rule_070b03337fb1_31 (e : Evidence) :
    review check_070b03337fb1_31 e = .fulfilled ∨ review check_070b03337fb1_31 e = .exercised ∨
      review check_070b03337fb1_31 e = .prohibited ↔ occurred check_070b03337fb1_31 e :=
  event_iff check_070b03337fb1_31 e
example : tests check_070b03337fb1_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第十条（节选）　各级妇联组织和居民委员会、村民委员会以及社区内的其他社会组织，应当协助当地人民政府为社区内未进入学前教育机构的儿童及其父母或者其他监护人以及从事家庭看护学龄前儿童的从业人员提供学前教育的指导与服务。
正向行为及其限定核对
-/
def check_6d5ae69b36cc_10 : Rule :=
  ⟨"各级妇联组织和居民委员会、村民委员会以及社区内的其他社会组织，", .duty, none, "协助", "当地人民政府为社区内未进入学前教育机构的儿童及其父母或者其他监护人以及从事家庭看护学龄前儿童的从业人员提供学前教育的指导与服务"⟩
theorem rule_6d5ae69b36cc_10 (e : Evidence) :
    review check_6d5ae69b36cc_10 e = .fulfilled ∨ review check_6d5ae69b36cc_10 e = .exercised ∨
      review check_6d5ae69b36cc_10 e = .prohibited ↔ occurred check_6d5ae69b36cc_10 e :=
  event_iff check_6d5ae69b36cc_10 e
example : tests check_6d5ae69b36cc_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_30bb351ee42a_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_30bb351ee42a_7 (e : Evidence) :
    review check_30bb351ee42a_7 e = .fulfilled ∨ review check_30bb351ee42a_7 e = .exercised ∨
      review check_30bb351ee42a_7 e = .prohibited ↔ occurred check_30bb351ee42a_7 e :=
  event_iff check_30bb351ee42a_7 e
example : tests check_30bb351ee42a_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十条（节选）　宗教团体、宗教院校、宗教活动场所举办或者与其他组织、个人合作举办研讨会、论坛等活动，应当符合其宗旨和章程规定，
正向行为及其限定核对
-/
def check_30bb351ee42a_30 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所举办或者与其他组织、个人合作举办研讨会、论坛等活动，", .duty, none, "符合", "其宗旨和章程规定"⟩
theorem rule_30bb351ee42a_30 (e : Evidence) :
    review check_30bb351ee42a_30 e = .fulfilled ∨ review check_30bb351ee42a_30 e = .exercised ∨
      review check_30bb351ee42a_30 e = .prohibited ↔ occurred check_30bb351ee42a_30 e :=
  event_iff check_30bb351ee42a_30 e
example : tests check_30bb351ee42a_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_92bcc0147d61_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_92bcc0147d61_4 (e : Evidence) :
    review check_92bcc0147d61_4 e = .fulfilled ∨ review check_92bcc0147d61_4 e = .exercised ∨
      review check_92bcc0147d61_4 e = .prohibited ↔ occurred check_92bcc0147d61_4 e :=
  event_iff check_92bcc0147d61_4 e
example : tests check_92bcc0147d61_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十八条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_92bcc0147d61_38 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_92bcc0147d61_38 (e : Evidence) :
    review check_92bcc0147d61_38 e = .fulfilled ∨ review check_92bcc0147d61_38 e = .exercised ∨
      review check_92bcc0147d61_38 e = .prohibited ↔ occurred check_92bcc0147d61_38 e :=
  event_iff check_92bcc0147d61_38 e
example : tests check_92bcc0147d61_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十九条（节选）　代表活动经费应当列入本级财政预算，
正向行为及其限定核对
-/
def check_c2c574d595ee_39 : Rule :=
  ⟨"代表活动经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_c2c574d595ee_39 (e : Evidence) :
    review check_c2c574d595ee_39 e = .fulfilled ∨ review check_c2c574d595ee_39 e = .exercised ∨
      review check_c2c574d595ee_39 e = .prohibited ↔ occurred check_c2c574d595ee_39 e :=
  event_iff check_c2c574d595ee_39 e
example : tests check_c2c574d595ee_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十四条（节选）　推广的农业技术必须具有先进性、适用性和经济合理性。
正向行为及其限定核对
-/
def check_d0c79d6bb059_14 : Rule :=
  ⟨"推广的农业技术", .duty, none, "具有", "先进性、适用性和经济合理性"⟩
theorem rule_d0c79d6bb059_14 (e : Evidence) :
    review check_d0c79d6bb059_14 e = .fulfilled ∨ review check_d0c79d6bb059_14 e = .exercised ∨
      review check_d0c79d6bb059_14 e = .prohibited ↔ occurred check_d0c79d6bb059_14 e :=
  event_iff check_d0c79d6bb059_14 e
example : tests check_d0c79d6bb059_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第六条（节选）　本市国家机关的会议用语、公共场合的讲话用语、公务活动中的交际用语、机关内部的工作语言等应当使用普通话。
正向行为及其限定核对
-/
def check_99d9be40e227_6 : Rule :=
  ⟨"本市国家机关的会议用语、公共场合的讲话用语、公务活动中的交际用语、机关内部的工作语言等", .duty, none, "使用", "普通话"⟩
theorem rule_99d9be40e227_6 (e : Evidence) :
    review check_99d9be40e227_6 e = .fulfilled ∨ review check_99d9be40e227_6 e = .exercised ∨
      review check_99d9be40e227_6 e = .prohibited ↔ occurred check_99d9be40e227_6 e :=
  event_iff check_99d9be40e227_6 e
example : tests check_99d9be40e227_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第九条（节选）　新闻、出版、广播、电视等单位应当进行男女平等基本国策和维护妇女权益方面的宣传、教育，
正向行为及其限定核对
-/
def check_608c67bfe4b5_9 : Rule :=
  ⟨"新闻、出版、广播、电视等单位", .duty, none, "进行", "男女平等基本国策和维护妇女权益方面的宣传、教育"⟩
theorem rule_608c67bfe4b5_9 (e : Evidence) :
    review check_608c67bfe4b5_9 e = .fulfilled ∨ review check_608c67bfe4b5_9 e = .exercised ∨
      review check_608c67bfe4b5_9 e = .prohibited ↔ occurred check_608c67bfe4b5_9 e :=
  event_iff check_608c67bfe4b5_9 e
example : tests check_608c67bfe4b5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十条（节选）　对保障妇女权益成绩显著的组织和个人，本市各级人民政府和有关部门应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_608c67bfe4b5_10 : Rule :=
  ⟨"对保障妇女权益成绩显著的组织和个人，本市各级人民政府和有关部门", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_608c67bfe4b5_10 (e : Evidence) :
    review check_608c67bfe4b5_10 e = .fulfilled ∨ review check_608c67bfe4b5_10 e = .exercised ∨
      review check_608c67bfe4b5_10 e = .prohibited ↔ occurred check_608c67bfe4b5_10 e :=
  event_iff check_608c67bfe4b5_10 e
example : tests check_608c67bfe4b5_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十七条（节选）　婚姻关系依法解除后，男方不得干扰女方的人身自由、财产权利及其正常生活。
禁止行为与对象同案核对
-/
def check_608c67bfe4b5_37 : Rule :=
  ⟨"婚姻关系依法解除后，男方", .ban, none, "干扰", "女方的人身自由、财产权利及其正常生活"⟩
theorem rule_608c67bfe4b5_37 (e : Evidence) :
    review check_608c67bfe4b5_37 e = .fulfilled ∨ review check_608c67bfe4b5_37 e = .exercised ∨
      review check_608c67bfe4b5_37 e = .prohibited ↔ occurred check_608c67bfe4b5_37 e :=
  event_iff check_608c67bfe4b5_37 e
example : tests check_608c67bfe4b5_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第九条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_b6dee3f2f244_9 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_b6dee3f2f244_9 (e : Evidence) :
    review check_b6dee3f2f244_9 e = .fulfilled ∨ review check_b6dee3f2f244_9 e = .exercised ∨
      review check_b6dee3f2f244_9 e = .prohibited ↔ occurred check_b6dee3f2f244_9 e :=
  event_iff check_b6dee3f2f244_9 e
example : tests check_b6dee3f2f244_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十二条（节选）　对在社会主义建设中有突出贡献的归侨、侨眷，对维护归侨、侨眷合法权益做出显著成绩的单位和个人，人民政府应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_5a30ec14cc75_12 : Rule :=
  ⟨"对在社会主义建设中有突出贡献的归侨、侨眷，对维护归侨、侨眷合法权益做出显著成绩的单位和个人，人民政府", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_5a30ec14cc75_12 (e : Evidence) :
    review check_5a30ec14cc75_12 e = .fulfilled ∨ review check_5a30ec14cc75_12 e = .exercised ∨
      review check_5a30ec14cc75_12 e = .prohibited ↔ occurred check_5a30ec14cc75_12 e :=
  event_iff check_5a30ec14cc75_12 e
example : tests check_5a30ec14cc75_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十四条（节选）　交换馆藏文物不得破坏原有馆藏文物正常序列，
禁止行为与对象同案核对
-/
def check_d7fd767c9e16_24 : Rule :=
  ⟨"交换馆藏文物", .ban, none, "破坏", "原有馆藏文物正常序列"⟩
theorem rule_d7fd767c9e16_24 (e : Evidence) :
    review check_d7fd767c9e16_24 e = .fulfilled ∨ review check_d7fd767c9e16_24 e = .exercised ∨
      review check_d7fd767c9e16_24 e = .prohibited ↔ occurred check_d7fd767c9e16_24 e :=
  event_iff check_d7fd767c9e16_24 e
example : tests check_d7fd767c9e16_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十七条（节选）　用人单位应当合理安排残疾职工的工种和岗位，
正向行为及其限定核对
-/
def check_d4c0b22ca88a_37 : Rule :=
  ⟨"用人单位", .duty, (some "合理"), "安排", "残疾职工的工种和岗位"⟩
theorem rule_d4c0b22ca88a_37 (e : Evidence) :
    review check_d4c0b22ca88a_37 e = .fulfilled ∨ review check_d4c0b22ca88a_37 e = .exercised ∨
      review check_d4c0b22ca88a_37 e = .prohibited ↔ occurred check_d4c0b22ca88a_37 e :=
  event_iff check_d4c0b22ca88a_37 e
example : tests check_d4c0b22ca88a_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十八条（节选）　用人单位录用残疾职工，应当签订劳动合同或者聘用合同。
正向行为及其限定核对
-/
def check_d4c0b22ca88a_38 : Rule :=
  ⟨"用人单位录用残疾职工，", .duty, none, "签订", "劳动合同或者聘用合同"⟩
theorem rule_d4c0b22ca88a_38 (e : Evidence) :
    review check_d4c0b22ca88a_38 e = .fulfilled ∨ review check_d4c0b22ca88a_38 e = .exercised ∨
      review check_d4c0b22ca88a_38 e = .prohibited ↔ occurred check_d4c0b22ca88a_38 e :=
  event_iff check_d4c0b22ca88a_38 e
example : tests check_d4c0b22ca88a_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第五条（节选）　公民应当自觉履行母婴保健法和本办法规定的义务。
正向行为及其限定核对
-/
def check_2d953da17fac_5 : Rule :=
  ⟨"公民", .duty, (some "自觉"), "履行", "母婴保健法和本办法规定的义务"⟩
theorem rule_2d953da17fac_5 (e : Evidence) :
    review check_2d953da17fac_5 e = .fulfilled ∨ review check_2d953da17fac_5 e = .exercised ∨
      review check_2d953da17fac_5 e = .prohibited ↔ occurred check_2d953da17fac_5 e :=
  event_iff check_2d953da17fac_5 e
example : tests check_2d953da17fac_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第三条（节选）　实施职业教育必须贯彻国家教育方针，
正向行为及其限定核对
-/
def check_27499f068498_3 : Rule :=
  ⟨"实施职业教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_27499f068498_3 (e : Evidence) :
    review check_27499f068498_3 e = .fulfilled ∨ review check_27499f068498_3 e = .exercised ∨
      review check_27499f068498_3 e = .prohibited ↔ occurred check_27499f068498_3 e :=
  event_iff check_27499f068498_3 e
example : tests check_27499f068498_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十三条（节选）　本市劳动者和外地来京务工经商人员，就业前或者上岗前应当接受相应的职业学校教育或者职业培训。
正向行为及其限定核对
-/
def check_27499f068498_13 : Rule :=
  ⟨"本市劳动者和外地来京务工经商人员，就业前或者上岗前", .duty, none, "接受", "相应的职业学校教育或者职业培训"⟩
theorem rule_27499f068498_13 (e : Evidence) :
    review check_27499f068498_13 e = .fulfilled ∨ review check_27499f068498_13 e = .exercised ∨
      review check_27499f068498_13 e = .prohibited ↔ occurred check_27499f068498_13 e :=
  event_iff check_27499f068498_13 e
example : tests check_27499f068498_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十七条（节选）　本市行业、企业组织应当负责安排下岗待工人员和企业富余人员的转岗、转业培训。
正向行为及其限定核对
-/
def check_27499f068498_17 : Rule :=
  ⟨"本市行业、企业组织", .duty, none, "负责", "安排下岗待工人员和企业富余人员的转岗、转业培训"⟩
theorem rule_27499f068498_17 (e : Evidence) :
    review check_27499f068498_17 e = .fulfilled ∨ review check_27499f068498_17 e = .exercised ∨
      review check_27499f068498_17 e = .prohibited ↔ occurred check_27499f068498_17 e :=
  event_iff check_27499f068498_17 e
example : tests check_27499f068498_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十五条（节选）　市和区、县人民政府、有关部门应当采取优惠政策，
正向行为及其限定核对
-/
def check_27499f068498_25 : Rule :=
  ⟨"市和区、县人民政府、有关部门", .duty, none, "采取", "优惠政策"⟩
theorem rule_27499f068498_25 (e : Evidence) :
    review check_27499f068498_25 e = .fulfilled ∨ review check_27499f068498_25 e = .exercised ∨
      review check_27499f068498_25 e = .prohibited ↔ occurred check_27499f068498_25 e :=
  event_iff check_27499f068498_25 e
example : tests check_27499f068498_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十四条（节选）　防洪工程设施勘察、设计、施工、监理单位，必须具备相应的资质等级。
正向行为及其限定核对
-/
def check_48a8b1488034_14 : Rule :=
  ⟨"防洪工程设施勘察、设计、施工、监理单位，", .duty, none, "具备", "相应的资质等级"⟩
theorem rule_48a8b1488034_14 (e : Evidence) :
    review check_48a8b1488034_14 e = .fulfilled ∨ review check_48a8b1488034_14 e = .exercised ∨
      review check_48a8b1488034_14 e = .prohibited ↔ occurred check_48a8b1488034_14 e :=
  event_iff check_48a8b1488034_14 e
example : tests check_48a8b1488034_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十九条（节选）　住房城乡建设、规划自然资源、城市管理等部门应当加强房屋、人防工程和其他地下建筑物、市政设施等防洪安全的检查，
正向行为及其限定核对
-/
def check_48a8b1488034_39 : Rule :=
  ⟨"住房城乡建设、规划自然资源、城市管理等部门", .duty, none, "加强", "房屋、人防工程和其他地下建筑物、市政设施等防洪安全的检查"⟩
theorem rule_48a8b1488034_39 (e : Evidence) :
    review check_48a8b1488034_39 e = .fulfilled ∨ review check_48a8b1488034_39 e = .exercised ∨
      review check_48a8b1488034_39 e = .prohibited ↔ occurred check_48a8b1488034_39 e :=
  event_iff check_48a8b1488034_39 e
example : tests check_48a8b1488034_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第十八条（节选）　审计结果以及整改情况应当纳入本市绩效考核。
正向行为及其限定核对
-/
def check_acffbde165ae_18 : Rule :=
  ⟨"审计结果以及整改情况", .duty, none, "纳入", "本市绩效考核"⟩
theorem rule_acffbde165ae_18 (e : Evidence) :
    review check_acffbde165ae_18 e = .fulfilled ∨ review check_acffbde165ae_18 e = .exercised ∨
      review check_acffbde165ae_18 e = .prohibited ↔ occurred check_acffbde165ae_18 e :=
  event_iff check_acffbde165ae_18 e
example : tests check_acffbde165ae_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十一条（节选）　申请实施新建翻建抗震节能农宅建设政策支持的建筑工程，应当达到本市建筑绿色发展相关要求。
正向行为及其限定核对
-/
def check_869b4067cc8c_21 : Rule :=
  ⟨"申请实施新建翻建抗震节能农宅建设政策支持的建筑工程，", .duty, none, "达到", "本市建筑绿色发展相关要求"⟩
theorem rule_869b4067cc8c_21 (e : Evidence) :
    review check_869b4067cc8c_21 e = .fulfilled ∨ review check_869b4067cc8c_21 e = .exercised ∨
      review check_869b4067cc8c_21 e = .prohibited ↔ occurred check_869b4067cc8c_21 e :=
  event_iff check_869b4067cc8c_21 e
example : tests check_869b4067cc8c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十一条（节选）　从事工程建设活动的专业技术人员应当具备相应专业技术资格或者注册执业资格，
正向行为及其限定核对
-/
def check_635dcb8af2d1_21 : Rule :=
  ⟨"从事工程建设活动的专业技术人员", .duty, none, "具备", "相应专业技术资格或者注册执业资格"⟩
theorem rule_635dcb8af2d1_21 (e : Evidence) :
    review check_635dcb8af2d1_21 e = .fulfilled ∨ review check_635dcb8af2d1_21 e = .exercised ∨
      review check_635dcb8af2d1_21 e = .prohibited ↔ occurred check_635dcb8af2d1_21 e :=
  event_iff check_635dcb8af2d1_21 e
example : tests check_635dcb8af2d1_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第八条（节选）　市和区、县人民政府征兵办公室开展征兵工作所需经费，应当列入同级财政年度预算。
正向行为及其限定核对
-/
def check_c8e0383d6045_8 : Rule :=
  ⟨"市和区、县人民政府征兵办公室开展征兵工作所需经费，", .duty, none, "列入", "同级财政年度预算"⟩
theorem rule_c8e0383d6045_8 (e : Evidence) :
    review check_c8e0383d6045_8 e = .fulfilled ∨ review check_c8e0383d6045_8 e = .exercised ∨
      review check_c8e0383d6045_8 e = .prohibited ↔ occurred check_c8e0383d6045_8 e :=
  event_iff check_c8e0383d6045_8 e
example : tests check_c8e0383d6045_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十条（节选）　全社会应当尊重志愿者和志愿者的劳动。
正向行为及其限定核对
-/
def check_1c2eccfbe339_10 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "志愿者和志愿者的劳动"⟩
theorem rule_1c2eccfbe339_10 (e : Evidence) :
    review check_1c2eccfbe339_10 e = .fulfilled ∨ review check_1c2eccfbe339_10 e = .exercised ∨
      review check_1c2eccfbe339_10 e = .prohibited ↔ occurred check_1c2eccfbe339_10 e :=
  event_iff check_1c2eccfbe339_10 e
example : tests check_1c2eccfbe339_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十一条（节选）　行政监督部门应当依法履行监督职责，
正向行为及其限定核对
-/
def check_2acedd4bc502_41 : Rule :=
  ⟨"行政监督部门", .duty, (some "依法"), "履行", "监督职责"⟩
theorem rule_2acedd4bc502_41 (e : Evidence) :
    review check_2acedd4bc502_41 e = .fulfilled ∨ review check_2acedd4bc502_41 e = .exercised ∨
      review check_2acedd4bc502_41 e = .prohibited ↔ occurred check_2acedd4bc502_41 e :=
  event_iff check_2acedd4bc502_41 e
example : tests check_2acedd4bc502_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十六条（节选）　发展改革、市场监管、网信、经济和信息化等部门应当优化平台经济发展环境，
正向行为及其限定核对
-/
def check_38d40b066a52_26 : Rule :=
  ⟨"发展改革、市场监管、网信、经济和信息化等部门", .duty, none, "优化", "平台经济发展环境"⟩
theorem rule_38d40b066a52_26 (e : Evidence) :
    review check_38d40b066a52_26 e = .fulfilled ∨ review check_38d40b066a52_26 e = .exercised ∨
      review check_38d40b066a52_26 e = .prohibited ↔ occurred check_38d40b066a52_26 e :=
  event_iff check_38d40b066a52_26 e
example : tests check_38d40b066a52_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第九条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_f169fc7964b5_9 : Rule :=
  ⟨"企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_f169fc7964b5_9 (e : Evidence) :
    review check_f169fc7964b5_9 e = .fulfilled ∨ review check_f169fc7964b5_9 e = .exercised ∨
      review check_f169fc7964b5_9 e = .prohibited ↔ occurred check_f169fc7964b5_9 e :=
  event_iff check_f169fc7964b5_9 e
example : tests check_f169fc7964b5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三条（节选）　本市发展旅游业，应当符合首都城市战略定位，
正向行为及其限定核对
-/
def check_4c578a87a59e_3 : Rule :=
  ⟨"本市发展旅游业，", .duty, none, "符合", "首都城市战略定位"⟩
theorem rule_4c578a87a59e_3 (e : Evidence) :
    review check_4c578a87a59e_3 e = .fulfilled ∨ review check_4c578a87a59e_3 e = .exercised ∨
      review check_4c578a87a59e_3 e = .prohibited ↔ occurred check_4c578a87a59e_3 e :=
  event_iff check_4c578a87a59e_3 e
example : tests check_4c578a87a59e_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十九条（节选）　网络信息搜索服务提供者的主要负责人被约谈的信息，应当纳入本市信用信息系统，
正向行为及其限定核对
-/
def check_4c578a87a59e_79 : Rule :=
  ⟨"网络信息搜索服务提供者的主要负责人被约谈的信息，", .duty, none, "纳入", "本市信用信息系统"⟩
theorem rule_4c578a87a59e_79 (e : Evidence) :
    review check_4c578a87a59e_79 e = .fulfilled ∨ review check_4c578a87a59e_79 e = .exercised ∨
      review check_4c578a87a59e_79 e = .prohibited ↔ occurred check_4c578a87a59e_79 e :=
  event_iff check_4c578a87a59e_79 e
example : tests check_4c578a87a59e_79 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十五条（节选）　110、119、120、122等紧急呼叫系统应当具备文字信息传送和语音呼叫功能，
正向行为及其限定核对
-/
def check_79c697495497_25 : Rule :=
  ⟨"110、119、120、122等紧急呼叫系统", .duty, none, "具备", "文字信息传送和语音呼叫功能"⟩
theorem rule_79c697495497_25 (e : Evidence) :
    review check_79c697495497_25 e = .fulfilled ∨ review check_79c697495497_25 e = .exercised ∨
      review check_79c697495497_25 e = .prohibited ↔ occurred check_79c697495497_25 e :=
  event_iff check_79c697495497_25 e
example : tests check_79c697495497_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十七条（节选）　平面停车设施进行机械式或者自走式立体化改造的，应当符合相关安全规定，
正向行为及其限定核对
-/
def check_68a446d89fc1_17 : Rule :=
  ⟨"平面停车设施进行机械式或者自走式立体化改造的，", .duty, none, "符合", "相关安全规定"⟩
theorem rule_68a446d89fc1_17 (e : Evidence) :
    review check_68a446d89fc1_17 e = .fulfilled ∨ review check_68a446d89fc1_17 e = .exercised ∨
      review check_68a446d89fc1_17 e = .prohibited ↔ occurred check_68a446d89fc1_17 e :=
  event_iff check_68a446d89fc1_17 e
example : tests check_68a446d89fc1_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十五条（节选）　国家机关、社会团体、企事业组织、个体工商户等单位，应当做好门前停车管理责任区内的停车秩序维护工作，
正向行为及其限定核对
-/
def check_68a446d89fc1_25 : Rule :=
  ⟨"国家机关、社会团体、企事业组织、个体工商户等单位，", .duty, none, "做好", "门前停车管理责任区内的停车秩序维护工作"⟩
theorem rule_68a446d89fc1_25 (e : Evidence) :
    review check_68a446d89fc1_25 e = .fulfilled ∨ review check_68a446d89fc1_25 e = .exercised ∨
      review check_68a446d89fc1_25 e = .prohibited ↔ occurred check_68a446d89fc1_25 e :=
  event_iff check_68a446d89fc1_25 e
example : tests check_68a446d89fc1_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十六条（节选）　编制城乡规划时，组织编制机关应当进行气候可行性论证，
正向行为及其限定核对
-/
def check_3672cad15814_16 : Rule :=
  ⟨"编制城乡规划时，组织编制机关", .duty, none, "进行", "气候可行性论证"⟩
theorem rule_3672cad15814_16 (e : Evidence) :
    review check_3672cad15814_16 e = .fulfilled ∨ review check_3672cad15814_16 e = .exercised ∨
      review check_3672cad15814_16 e = .prohibited ↔ occurred check_3672cad15814_16 e :=
  event_iff check_3672cad15814_16 e
example : tests check_3672cad15814_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十三条（节选）　建筑物、构筑物、场所和设施应当安装符合国家和本市有关标准的防雷装置。
正向行为及其限定核对
-/
def check_3672cad15814_43 : Rule :=
  ⟨"建筑物、构筑物、场所和设施", .duty, none, "安装", "符合国家和本市有关标准的防雷装置"⟩
theorem rule_3672cad15814_43 (e : Evidence) :
    review check_3672cad15814_43 e = .fulfilled ∨ review check_3672cad15814_43 e = .exercised ∨
      review check_3672cad15814_43 e = .prohibited ↔ occurred check_3672cad15814_43 e :=
  event_iff check_3672cad15814_43 e
example : tests check_3672cad15814_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第六条（节选）　任何单位和个人应当依法履行保护水土资源、预防和治理水土流失的义务，
正向行为及其限定核对
-/
def check_59c897e1fced_6 : Rule :=
  ⟨"任何单位和个人", .duty, (some "依法"), "履行", "保护水土资源、预防和治理水土流失的义务"⟩
theorem rule_59c897e1fced_6 (e : Evidence) :
    review check_59c897e1fced_6 e = .fulfilled ∨ review check_59c897e1fced_6 e = .exercised ∨
      review check_59c897e1fced_6 e = .prohibited ↔ occurred check_59c897e1fced_6 e :=
  event_iff check_59c897e1fced_6 e
example : tests check_59c897e1fced_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十条（节选）　生态环境部门应当加强对永定河入河排污口的监督监测和现场检查，
正向行为及其限定核对
-/
def check_a1d28a3cc3d7_40 : Rule :=
  ⟨"生态环境部门", .duty, none, "加强", "对永定河入河排污口的监督监测和现场检查"⟩
theorem rule_a1d28a3cc3d7_40 (e : Evidence) :
    review check_a1d28a3cc3d7_40 e = .fulfilled ∨ review check_a1d28a3cc3d7_40 e = .exercised ∨
      review check_a1d28a3cc3d7_40 e = .prohibited ↔ occurred check_a1d28a3cc3d7_40 e :=
  event_iff check_a1d28a3cc3d7_40 e
example : tests check_a1d28a3cc3d7_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第五条（节选）　在本市从事测绘活动，应当使用国家规定的测绘基准，
正向行为及其限定核对
-/
def check_c48ba73bd3a9_5 : Rule :=
  ⟨"在本市从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准"⟩
theorem rule_c48ba73bd3a9_5 (e : Evidence) :
    review check_c48ba73bd3a9_5 e = .fulfilled ∨ review check_c48ba73bd3a9_5 e = .exercised ∨
      review check_c48ba73bd3a9_5 e = .prohibited ↔ occurred check_c48ba73bd3a9_5 e :=
  event_iff check_c48ba73bd3a9_5 e
example : tests check_c48ba73bd3a9_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十二条（节选）　接受委托提供物业服务的企业应当具有独立法人资格，
正向行为及其限定核对
-/
def check_f6387d871123_62 : Rule :=
  ⟨"接受委托提供物业服务的企业", .duty, none, "具有", "独立法人资格"⟩
theorem rule_f6387d871123_62 (e : Evidence) :
    review check_f6387d871123_62 e = .fulfilled ∨ review check_f6387d871123_62 e = .exercised ∨
      review check_f6387d871123_62 e = .prohibited ↔ occurred check_f6387d871123_62 e :=
  event_iff check_f6387d871123_62 e
example : tests check_f6387d871123_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十三条（节选）　从事生活垃圾收集、运输服务的企业，应当取得生活垃圾收集、运输经营许可。
正向行为及其限定核对
-/
def check_1cbc7a1b3f49_43 : Rule :=
  ⟨"从事生活垃圾收集、运输服务的企业，", .duty, none, "取得", "生活垃圾收集、运输经营许可"⟩
theorem rule_1cbc7a1b3f49_43 (e : Evidence) :
    review check_1cbc7a1b3f49_43 e = .fulfilled ∨ review check_1cbc7a1b3f49_43 e = .exercised ∨
      review check_1cbc7a1b3f49_43 e = .prohibited ↔ occurred check_1cbc7a1b3f49_43 e :=
  event_iff check_1cbc7a1b3f49_43 e
example : tests check_1cbc7a1b3f49_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十四条（节选）　运输生活垃圾的车辆应当取得生活垃圾准运证。
正向行为及其限定核对
-/
def check_1cbc7a1b3f49_44 : Rule :=
  ⟨"运输生活垃圾的车辆", .duty, none, "取得", "生活垃圾准运证"⟩
theorem rule_1cbc7a1b3f49_44 (e : Evidence) :
    review check_1cbc7a1b3f49_44 e = .fulfilled ∨ review check_1cbc7a1b3f49_44 e = .exercised ∨
      review check_1cbc7a1b3f49_44 e = .prohibited ↔ occurred check_1cbc7a1b3f49_44 e :=
  event_iff check_1cbc7a1b3f49_44 e
example : tests check_1cbc7a1b3f49_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十九条（节选）　申请进行市级科技成果鉴定或者申报科技进步奖的科技人员在提交科技成果的同时，应当提供介绍该成果或者与该成果相关的科普文章，
正向行为及其限定核对
-/
def check_d02355c26278_29 : Rule :=
  ⟨"申请进行市级科技成果鉴定或者申报科技进步奖的科技人员在提交科技成果的同时，", .duty, none, "提供", "介绍该成果或者与该成果相关的科普文章"⟩
theorem rule_d02355c26278_29 (e : Evidence) :
    review check_d02355c26278_29 e = .fulfilled ∨ review check_d02355c26278_29 e = .exercised ∨
      review check_d02355c26278_29 e = .prohibited ↔ occurred check_d02355c26278_29 e :=
  event_iff check_d02355c26278_29 e
example : tests check_d02355c26278_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十七条（节选）　街道办事处、乡镇人民政府应当宣传精神卫生知识，
正向行为及其限定核对
-/
def check_20a816d10e6c_17 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, none, "宣传", "精神卫生知识"⟩
theorem rule_20a816d10e6c_17 (e : Evidence) :
    review check_20a816d10e6c_17 e = .fulfilled ∨ review check_20a816d10e6c_17 e = .exercised ∨
      review check_20a816d10e6c_17 e = .prohibited ↔ occurred check_20a816d10e6c_17 e :=
  event_iff check_20a816d10e6c_17 e
example : tests check_20a816d10e6c_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三条（节选）　本市绿化工作应当贯彻科学发展观，
正向行为及其限定核对
-/
def check_0073d439641f_3 : Rule :=
  ⟨"本市绿化工作", .duty, none, "贯彻", "科学发展观"⟩
theorem rule_0073d439641f_3 (e : Evidence) :
    review check_0073d439641f_3 e = .fulfilled ∨ review check_0073d439641f_3 e = .exercised ∨
      review check_0073d439641f_3 e = .prohibited ↔ occurred check_0073d439641f_3 e :=
  event_iff check_0073d439641f_3 e
example : tests check_0073d439641f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十八条（节选）　对老年人兴办的社会公益事业和以积累老年福利基金为目的的生产经营企业，政府应当给予支持和帮助。
正向行为及其限定核对
-/
def check_e5aafec255f5_28 : Rule :=
  ⟨"对老年人兴办的社会公益事业和以积累老年福利基金为目的的生产经营企业，政府", .duty, none, "给予", "支持和帮助"⟩
theorem rule_e5aafec255f5_28 (e : Evidence) :
    review check_e5aafec255f5_28 e = .fulfilled ∨ review check_e5aafec255f5_28 e = .exercised ∨
      review check_e5aafec255f5_28 e = .prohibited ↔ occurred check_e5aafec255f5_28 e :=
  event_iff check_e5aafec255f5_28 e
example : tests check_e5aafec255f5_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十二条（节选）　街道办事处应当推动居民委员会制定和完善居民公约；
正向行为及其限定核对
-/
def check_bb64a57ec8c1_32 : Rule :=
  ⟨"街道办事处", .duty, none, "推动", "居民委员会制定和完善居民公约"⟩
theorem rule_bb64a57ec8c1_32 (e : Evidence) :
    review check_bb64a57ec8c1_32 e = .fulfilled ∨ review check_bb64a57ec8c1_32 e = .exercised ∨
      review check_bb64a57ec8c1_32 e = .prohibited ↔ occurred check_bb64a57ec8c1_32 e :=
  event_iff check_bb64a57ec8c1_32 e
example : tests check_bb64a57ec8c1_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第三十八条（节选）　视力残障者携带导盲犬进站乘车，应当出示视力残障证件和导盲犬证。
正向行为及其限定核对
-/
def check_74c873796ae2_38 : Rule :=
  ⟨"视力残障者携带导盲犬进站乘车，", .duty, none, "出示", "视力残障证件和导盲犬证"⟩
theorem rule_74c873796ae2_38 (e : Evidence) :
    review check_74c873796ae2_38 e = .fulfilled ∨ review check_74c873796ae2_38 e = .exercised ∨
      review check_74c873796ae2_38 e = .prohibited ↔ occurred check_74c873796ae2_38 e :=
  event_iff check_74c873796ae2_38 e
example : tests check_74c873796ae2_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十四条（节选）　国家机关、企业事业单位、社会团体、个体工商户等，应当做好市容环境卫生责任区内的非机动车停车秩序维护工作，
正向行为及其限定核对
-/
def check_3b6d4c5db074_34 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、个体工商户等，", .duty, none, "做好", "市容环境卫生责任区内的非机动车停车秩序维护工作"⟩
theorem rule_3b6d4c5db074_34 (e : Evidence) :
    review check_3b6d4c5db074_34 e = .fulfilled ∨ review check_3b6d4c5db074_34 e = .exercised ∨
      review check_3b6d4c5db074_34 e = .prohibited ↔ occurred check_3b6d4c5db074_34 e :=
  event_iff check_3b6d4c5db074_34 e
example : tests check_3b6d4c5db074_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四条（节选）　非物质文化遗产保护应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_b5d83e6244aa_4 : Rule :=
  ⟨"非物质文化遗产保护", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_b5d83e6244aa_4 (e : Evidence) :
    review check_b5d83e6244aa_4 e = .fulfilled ∨ review check_b5d83e6244aa_4 e = .exercised ∨
      review check_b5d83e6244aa_4 e = .prohibited ↔ occurred check_b5d83e6244aa_4 e :=
  event_iff check_b5d83e6244aa_4 e
example : tests check_b5d83e6244aa_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第五条（节选）　开发区应当建设完善的基础设施，
正向行为及其限定核对
-/
def check_a4db9d566f2a_5 : Rule :=
  ⟨"开发区", .duty, none, "建设", "完善的基础设施"⟩
theorem rule_a4db9d566f2a_5 (e : Evidence) :
    review check_a4db9d566f2a_5 e = .fulfilled ∨ review check_a4db9d566f2a_5 e = .exercised ∨
      review check_a4db9d566f2a_5 e = .prohibited ↔ occurred check_a4db9d566f2a_5 e :=
  event_iff check_a4db9d566f2a_5 e
example : tests check_a4db9d566f2a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
