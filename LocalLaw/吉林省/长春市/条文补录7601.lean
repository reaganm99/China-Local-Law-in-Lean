import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十八条（节选）　对不具有或者不提供《专利广告证明》的，广告经营者不得提供设计、制作、代理服务，
禁止行为与对象同案核对
-/
def check_d78400280e99_18 : Rule :=
  ⟨"对不具有或者不提供《专利广告证明》的，广告经营者", .ban, none, "提供", "设计、制作、代理服务"⟩
theorem rule_d78400280e99_18 (e : Evidence) :
    review check_d78400280e99_18 e = .fulfilled ∨ review check_d78400280e99_18 e = .exercised ∨
      review check_d78400280e99_18 e = .prohibited ↔ occurred check_d78400280e99_18 e :=
  event_iff check_d78400280e99_18 e
example : tests check_d78400280e99_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十五条（节选）　市、县（市）区、乡（镇）人民政府应当优化城乡产业发展、基础设施、公共服务设施等布局，
正向行为及其限定核对
-/
def check_d99aee4c0f45_35 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府", .duty, none, "优化", "城乡产业发展、基础设施、公共服务设施等布局"⟩
theorem rule_d99aee4c0f45_35 (e : Evidence) :
    review check_d99aee4c0f45_35 e = .fulfilled ∨ review check_d99aee4c0f45_35 e = .exercised ∨
      review check_d99aee4c0f45_35 e = .prohibited ↔ occurred check_d99aee4c0f45_35 e :=
  event_iff check_d99aee4c0f45_35 e
example : tests check_d99aee4c0f45_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十条（节选）　加强对青年人才的培养支持，在各类研究资助计划中设立青年专项，重大科技项目申报应当提高科研团队中的青年人才比例，
正向行为及其限定核对
-/
def check_fd0676113048_30 : Rule :=
  ⟨"加强对青年人才的培养支持，在各类研究资助计划中设立青年专项，重大科技项目申报", .duty, none, "提高", "科研团队中的青年人才比例"⟩
theorem rule_fd0676113048_30 (e : Evidence) :
    review check_fd0676113048_30 e = .fulfilled ∨ review check_fd0676113048_30 e = .exercised ∨
      review check_fd0676113048_30 e = .prohibited ↔ occurred check_fd0676113048_30 e :=
  event_iff check_fd0676113048_30 e
example : tests check_fd0676113048_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第九条（节选）　专门委员会、常务委员会办事机构、工作机构提请主任会议审议决定的事项应当填写会议议题审核呈报单。
正向行为及其限定核对
-/
def check_9cd8f479527a_9 : Rule :=
  ⟨"专门委员会、常务委员会办事机构、工作机构提请主任会议审议决定的事项", .duty, none, "填写", "会议议题审核呈报单"⟩
theorem rule_9cd8f479527a_9 (e : Evidence) :
    review check_9cd8f479527a_9 e = .fulfilled ∨ review check_9cd8f479527a_9 e = .exercised ∨
      review check_9cd8f479527a_9 e = .prohibited ↔ occurred check_9cd8f479527a_9 e :=
  event_iff check_9cd8f479527a_9 e
example : tests check_9cd8f479527a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十八条（节选）　常务委员会选举或者决定任命的国家工作人员，应当依法进行宪法宣誓。
正向行为及其限定核对
-/
def check_9873515ea450_48 : Rule :=
  ⟨"常务委员会选举或者决定任命的国家工作人员，", .duty, (some "依法"), "进行", "宪法宣誓"⟩
theorem rule_9873515ea450_48 (e : Evidence) :
    review check_9873515ea450_48 e = .fulfilled ∨ review check_9873515ea450_48 e = .exercised ∨
      review check_9873515ea450_48 e = .prohibited ↔ occurred check_9873515ea450_48 e :=
  event_iff check_9873515ea450_48 e
example : tests check_9873515ea450_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十七条（节选）　市人民代表大会选举产生或者表决通过的国家工作人员，应当进行宪法宣誓。
正向行为及其限定核对
-/
def check_ba56b5dabdff_57 : Rule :=
  ⟨"市人民代表大会选举产生或者表决通过的国家工作人员，", .duty, none, "进行", "宪法宣誓"⟩
theorem rule_ba56b5dabdff_57 (e : Evidence) :
    review check_ba56b5dabdff_57 e = .fulfilled ∨ review check_ba56b5dabdff_57 e = .exercised ∨
      review check_ba56b5dabdff_57 e = .prohibited ↔ occurred check_ba56b5dabdff_57 e :=
  event_iff check_ba56b5dabdff_57 e
example : tests check_ba56b5dabdff_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第七条（节选）　伊通河城区段的规划编制、调整，应当服从城市总体规划。
正向行为及其限定核对
-/
def check_e9fe6c53d35b_7 : Rule :=
  ⟨"伊通河城区段的规划编制、调整，", .duty, none, "服从", "城市总体规划"⟩
theorem rule_e9fe6c53d35b_7 (e : Evidence) :
    review check_e9fe6c53d35b_7 e = .fulfilled ∨ review check_e9fe6c53d35b_7 e = .exercised ∨
      review check_e9fe6c53d35b_7 e = .prohibited ↔ occurred check_e9fe6c53d35b_7 e :=
  event_iff check_e9fe6c53d35b_7 e
example : tests check_e9fe6c53d35b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十三条（节选）　公园的各类标识应当保持整洁完备，
正向行为及其限定核对
-/
def check_5dd8178d2b35_33 : Rule :=
  ⟨"公园的各类标识", .duty, none, "保持", "整洁完备"⟩
theorem rule_5dd8178d2b35_33 (e : Evidence) :
    review check_5dd8178d2b35_33 e = .fulfilled ∨ review check_5dd8178d2b35_33 e = .exercised ∨
      review check_5dd8178d2b35_33 e = .prohibited ↔ occurred check_5dd8178d2b35_33 e :=
  event_iff check_5dd8178d2b35_33 e
example : tests check_5dd8178d2b35_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十三条（节选）　市、县（市）、双阳区、九台区人民政府应当建设犬留置所，
正向行为及其限定核对
-/
def check_f608e370159b_33 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府", .duty, none, "建设", "犬留置所"⟩
theorem rule_f608e370159b_33 (e : Evidence) :
    review check_f608e370159b_33 e = .fulfilled ∨ review check_f608e370159b_33 e = .exercised ∨
      review check_f608e370159b_33 e = .prohibited ↔ occurred check_f608e370159b_33 e :=
  event_iff check_f608e370159b_33 e
example : tests check_f608e370159b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十三条（节选）　推广农业技术应当选择热心农业技术，
正向行为及其限定核对
-/
def check_f2cfa542b52f_13 : Rule :=
  ⟨"推广农业技术", .duty, none, "选择", "热心农业技术"⟩
theorem rule_f2cfa542b52f_13 (e : Evidence) :
    review check_f2cfa542b52f_13 e = .fulfilled ∨ review check_f2cfa542b52f_13 e = .exercised ∨
      review check_f2cfa542b52f_13 e = .prohibited ↔ occurred check_f2cfa542b52f_13 e :=
  event_iff check_f2cfa542b52f_13 e
example : tests check_f2cfa542b52f_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十六条（节选）　维修农业机械的单位和个人，应当依法办理营业执照，
正向行为及其限定核对
-/
def check_9a302beea501_16 : Rule :=
  ⟨"维修农业机械的单位和个人，", .duty, (some "依法"), "办理", "营业执照"⟩
theorem rule_9a302beea501_16 (e : Evidence) :
    review check_9a302beea501_16 e = .fulfilled ∨ review check_9a302beea501_16 e = .exercised ∨
      review check_9a302beea501_16 e = .prohibited ↔ occurred check_9a302beea501_16 e :=
  event_iff check_9a302beea501_16 e
example : tests check_9a302beea501_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十七条（节选）　农村集中供水工程推行企业化经营，县（市）区人民政府可以依托城市（自来水）供水企业或者组建农村自来水供水企业进行现代化管理。
可选行为及其限定核对
-/
def check_6c3174938729_17 : Rule :=
  ⟨"农村集中供水工程推行企业化经营，县（市）区人民政府", .option, none, "依托", "城市（自来水）供水企业或者组建农村自来水供水企业进行现代化管理"⟩
theorem rule_6c3174938729_17 (e : Evidence) :
    review check_6c3174938729_17 e = .fulfilled ∨ review check_6c3174938729_17 e = .exercised ∨
      review check_6c3174938729_17 e = .prohibited ↔ occurred check_6c3174938729_17 e :=
  event_iff check_6c3174938729_17 e
example : tests check_6c3174938729_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十五条（节选）　农村生活污水治理应当纳入河（湖）长制管理体系，
正向行为及其限定核对
-/
def check_b66879de6dcf_35 : Rule :=
  ⟨"农村生活污水治理", .duty, none, "纳入", "河（湖）长制管理体系"⟩
theorem rule_b66879de6dcf_35 (e : Evidence) :
    review check_b66879de6dcf_35 e = .fulfilled ∨ review check_b66879de6dcf_35 e = .exercised ∨
      review check_b66879de6dcf_35 e = .prohibited ↔ occurred check_b66879de6dcf_35 e :=
  event_iff check_b66879de6dcf_35 e
example : tests check_b66879de6dcf_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十二条（节选）　畜禽养殖设施应当保持整洁、卫生，
正向行为及其限定核对
-/
def check_b66879de6dcf_42 : Rule :=
  ⟨"畜禽养殖设施", .duty, none, "保持", "整洁、卫生"⟩
theorem rule_b66879de6dcf_42 (e : Evidence) :
    review check_b66879de6dcf_42 e = .fulfilled ∨ review check_b66879de6dcf_42 e = .exercised ∨
      review check_b66879de6dcf_42 e = .prohibited ↔ occurred check_b66879de6dcf_42 e :=
  event_iff check_b66879de6dcf_42 e
example : tests check_b66879de6dcf_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十条（节选）　审议法规案，应当审议法规案草案是否符合实际需要；
正向行为及其限定核对
-/
def check_3808b0159140_50 : Rule :=
  ⟨"审议法规案，", .duty, none, "审议", "法规案草案是否符合实际需要"⟩
theorem rule_3808b0159140_50 (e : Evidence) :
    review check_3808b0159140_50 e = .fulfilled ∨ review check_3808b0159140_50 e = .exercised ∨
      review check_3808b0159140_50 e = .prohibited ↔ occurred check_3808b0159140_50 e :=
  event_iff check_3808b0159140_50 e
example : tests check_3808b0159140_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十四条（节选）　机关、部队、团体、企业、事业单位发布、发放或者制作的公告、文件、证件、商标、广告、牌匾、地图以及出版物等应当使用标准地名。
正向行为及其限定核对
-/
def check_9a81fb0719e0_14 : Rule :=
  ⟨"机关、部队、团体、企业、事业单位发布、发放或者制作的公告、文件、证件、商标、广告、牌匾、地图以及出版物等", .duty, none, "使用", "标准地名"⟩
theorem rule_9a81fb0719e0_14 (e : Evidence) :
    review check_9a81fb0719e0_14 e = .fulfilled ∨ review check_9a81fb0719e0_14 e = .exercised ∨
      review check_9a81fb0719e0_14 e = .prohibited ↔ occurred check_9a81fb0719e0_14 e :=
  event_iff check_9a81fb0719e0_14 e
example : tests check_9a81fb0719e0_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十二条（节选）　建设单位对新建住宅的供热设施，应当承担两个供热期的保修责任。
正向行为及其限定核对
-/
def check_50454684dd2d_42 : Rule :=
  ⟨"建设单位对新建住宅的供热设施，", .duty, none, "承担", "两个供热期的保修责任"⟩
theorem rule_50454684dd2d_42 (e : Evidence) :
    review check_50454684dd2d_42 e = .fulfilled ∨ review check_50454684dd2d_42 e = .exercised ∨
      review check_50454684dd2d_42 e = .prohibited ↔ occurred check_50454684dd2d_42 e :=
  event_iff check_50454684dd2d_42 e
example : tests check_50454684dd2d_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十条（节选）　从事运营的城市公共汽电车车辆应当达到国家机动车行业技术标准和排放标准，
正向行为及其限定核对
-/
def check_73c706626289_30 : Rule :=
  ⟨"从事运营的城市公共汽电车车辆", .duty, none, "达到", "国家机动车行业技术标准和排放标准"⟩
theorem rule_73c706626289_30 (e : Evidence) :
    review check_73c706626289_30 e = .fulfilled ∨ review check_73c706626289_30 e = .exercised ∨
      review check_73c706626289_30 e = .prohibited ↔ occurred check_73c706626289_30 e :=
  event_iff check_73c706626289_30 e
example : tests check_73c706626289_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十二条（节选）　出租汽车应当安装经法定计量检定机构检定合格的计程计价设备。
正向行为及其限定核对
-/
def check_8fad988accee_22 : Rule :=
  ⟨"出租汽车", .duty, none, "安装", "经法定计量检定机构检定合格的计程计价设备"⟩
theorem rule_8fad988accee_22 (e : Evidence) :
    review check_8fad988accee_22 e = .fulfilled ∨ review check_8fad988accee_22 e = .exercised ∨
      review check_8fad988accee_22 e = .prohibited ↔ occurred check_8fad988accee_22 e :=
  event_iff check_8fad988accee_22 e
example : tests check_8fad988accee_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第七条（节选）　公民、法人和其他组织应当维护城市环境和公共秩序，
正向行为及其限定核对
-/
def check_0b4d06f02c98_7 : Rule :=
  ⟨"公民、法人和其他组织", .duty, none, "维护", "城市环境和公共秩序"⟩
theorem rule_0b4d06f02c98_7 (e : Evidence) :
    review check_0b4d06f02c98_7 e = .fulfilled ∨ review check_0b4d06f02c98_7 e = .exercised ∨
      review check_0b4d06f02c98_7 e = .prohibited ↔ occurred check_0b4d06f02c98_7 e :=
  event_iff check_0b4d06f02c98_7 e
example : tests check_0b4d06f02c98_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十一条（节选）　道路、交通等市政公用设施标志的设置，应当符合有关规定和标准，
正向行为及其限定核对
-/
def check_0b4d06f02c98_21 : Rule :=
  ⟨"道路、交通等市政公用设施标志的设置，", .duty, none, "符合", "有关规定和标准"⟩
theorem rule_0b4d06f02c98_21 (e : Evidence) :
    review check_0b4d06f02c98_21 e = .fulfilled ∨ review check_0b4d06f02c98_21 e = .exercised ∨
      review check_0b4d06f02c98_21 e = .prohibited ↔ occurred check_0b4d06f02c98_21 e :=
  event_iff check_0b4d06f02c98_21 e
example : tests check_0b4d06f02c98_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十二条（节选）　城市绿化铺装建设，应当优先选择透水性材料。
正向行为及其限定核对
-/
def check_6bf7c35e6774_12 : Rule :=
  ⟨"城市绿化铺装建设，", .duty, (some "优先"), "选择", "透水性材料"⟩
theorem rule_6bf7c35e6774_12 (e : Evidence) :
    review check_6bf7c35e6774_12 e = .fulfilled ∨ review check_6bf7c35e6774_12 e = .exercised ∨
      review check_6bf7c35e6774_12 e = .prohibited ↔ occurred check_6bf7c35e6774_12 e :=
  event_iff check_6bf7c35e6774_12 e
example : tests check_6bf7c35e6774_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十八条（节选）　绿化工程的设计，应当委托具有相应资质的单位承担。
正向行为及其限定核对
-/
def check_6bf7c35e6774_18 : Rule :=
  ⟨"绿化工程的设计，", .duty, none, "委托", "具有相应资质的单位承担"⟩
theorem rule_6bf7c35e6774_18 (e : Evidence) :
    review check_6bf7c35e6774_18 e = .fulfilled ∨ review check_6bf7c35e6774_18 e = .exercised ∨
      review check_6bf7c35e6774_18 e = .prohibited ↔ occurred check_6bf7c35e6774_18 e :=
  event_iff check_6bf7c35e6774_18 e
example : tests check_6bf7c35e6774_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三十六条（节选）　含有融雪剂等化学产品的积雪不得堆放在绿化带内，
禁止行为与对象同案核对
-/
def check_6bf7c35e6774_36 : Rule :=
  ⟨"含有融雪剂等化学产品的积雪", .ban, none, "堆放", "在绿化带内"⟩
theorem rule_6bf7c35e6774_36 (e : Evidence) :
    review check_6bf7c35e6774_36 e = .fulfilled ∨ review check_6bf7c35e6774_36 e = .exercised ∨
      review check_6bf7c35e6774_36 e = .prohibited ↔ occurred check_6bf7c35e6774_36 e :=
  event_iff check_6bf7c35e6774_36 e
example : tests check_6bf7c35e6774_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十五条（节选）　冲刷室内外地面和车辆应当使用节水型器具和设备。
正向行为及其限定核对
-/
def check_fcab172d4a99_25 : Rule :=
  ⟨"冲刷室内外地面和车辆", .duty, none, "使用", "节水型器具和设备"⟩
theorem rule_fcab172d4a99_25 (e : Evidence) :
    review check_fcab172d4a99_25 e = .fulfilled ∨ review check_fcab172d4a99_25 e = .exercised ∨
      review check_fcab172d4a99_25 e = .prohibited ↔ occurred check_fcab172d4a99_25 e :=
  event_iff check_fcab172d4a99_25 e
example : tests check_fcab172d4a99_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三条（节选）　学前教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_d9106782bc39_3 : Rule :=
  ⟨"学前教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_d9106782bc39_3 (e : Evidence) :
    review check_d9106782bc39_3 e = .fulfilled ∨ review check_d9106782bc39_3 e = .exercised ∨
      review check_d9106782bc39_3 e = .prohibited ↔ occurred check_d9106782bc39_3 e :=
  event_iff check_d9106782bc39_3 e
example : tests check_d9106782bc39_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十六条（节选）　设立幼儿园应当依法取得办学许可。
正向行为及其限定核对
-/
def check_d9106782bc39_16 : Rule :=
  ⟨"设立幼儿园", .duty, (some "依法"), "取得", "办学许可"⟩
theorem rule_d9106782bc39_16 (e : Evidence) :
    review check_d9106782bc39_16 e = .fulfilled ∨ review check_d9106782bc39_16 e = .exercised ∨
      review check_d9106782bc39_16 e = .prohibited ↔ occurred check_d9106782bc39_16 e :=
  event_iff check_d9106782bc39_16 e
example : tests check_d9106782bc39_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十四条（节选）　幼儿园建有食堂并提供用餐服务的，应当依法取得食品经营许可，
正向行为及其限定核对
-/
def check_d9106782bc39_24 : Rule :=
  ⟨"幼儿园建有食堂并提供用餐服务的，", .duty, (some "依法"), "取得", "食品经营许可"⟩
theorem rule_d9106782bc39_24 (e : Evidence) :
    review check_d9106782bc39_24 e = .fulfilled ∨ review check_d9106782bc39_24 e = .exercised ∨
      review check_d9106782bc39_24 e = .prohibited ↔ occurred check_d9106782bc39_24 e :=
  event_iff check_d9106782bc39_24 e
example : tests check_d9106782bc39_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十五条（节选）　在本市行驶的机动车应当保持整洁和外观良好，
正向行为及其限定核对
-/
def check_19bd959a2791_35 : Rule :=
  ⟨"在本市行驶的机动车", .duty, none, "保持", "整洁和外观良好"⟩
theorem rule_19bd959a2791_35 (e : Evidence) :
    review check_19bd959a2791_35 e = .fulfilled ∨ review check_19bd959a2791_35 e = .exercised ∨
      review check_19bd959a2791_35 e = .prohibited ↔ occurred check_19bd959a2791_35 e :=
  event_iff check_19bd959a2791_35 e
example : tests check_19bd959a2791_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第五十八条（节选）　环境卫生设施用地应当纳入城市黄线保护范围，
正向行为及其限定核对
-/
def check_19bd959a2791_58 : Rule :=
  ⟨"环境卫生设施用地", .duty, none, "纳入", "城市黄线保护范围"⟩
theorem rule_19bd959a2791_58 (e : Evidence) :
    review check_19bd959a2791_58 e = .fulfilled ∨ review check_19bd959a2791_58 e = .exercised ∨
      review check_19bd959a2791_58 e = .prohibited ↔ occurred check_19bd959a2791_58 e :=
  event_iff check_19bd959a2791_58 e
example : tests check_19bd959a2791_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三十九条（节选）　本条例第三十八条所列事项发生变化或者发生法律、法规规定变更抵押权的，当事人应当申请抵押权变更登记。
正向行为及其限定核对
-/
def check_d00e61dcbfa1_39 : Rule :=
  ⟨"本条例第三十八条所列事项发生变化或者发生法律、法规规定变更抵押权的，当事人", .duty, none, "申请", "抵押权变更登记"⟩
theorem rule_d00e61dcbfa1_39 (e : Evidence) :
    review check_d00e61dcbfa1_39 e = .fulfilled ∨ review check_d00e61dcbfa1_39 e = .exercised ∨
      review check_d00e61dcbfa1_39 e = .prohibited ↔ occurred check_d00e61dcbfa1_39 e :=
  event_iff check_d00e61dcbfa1_39 e
example : tests check_d00e61dcbfa1_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第四十八条（节选）　变更最高额抵押权登记事项以及法律、法规规定变更最高额抵押权的其他情形，抵押人和抵押权人应当申请最高额抵押权变更登记。
正向行为及其限定核对
-/
def check_d00e61dcbfa1_48 : Rule :=
  ⟨"变更最高额抵押权登记事项以及法律、法规规定变更最高额抵押权的其他情形，抵押人和抵押权人", .duty, none, "申请", "最高额抵押权变更登记"⟩
theorem rule_d00e61dcbfa1_48 (e : Evidence) :
    review check_d00e61dcbfa1_48 e = .fulfilled ∨ review check_d00e61dcbfa1_48 e = .exercised ∨
      review check_d00e61dcbfa1_48 e = .prohibited ↔ occurred check_d00e61dcbfa1_48 e :=
  event_iff check_d00e61dcbfa1_48 e
example : tests check_d00e61dcbfa1_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十六条（节选）　办理集体土地范围内房屋的变更登记、注销登记、地役权登记、预告登记、更正登记、异议登记、查封登记、预查封登记等房屋登记，可以参照适用国有土地范围内房屋登记的有关规定。
可选行为及其限定核对
-/
def check_d00e61dcbfa1_76 : Rule :=
  ⟨"办理集体土地范围内房屋的变更登记、注销登记、地役权登记、预告登记、更正登记、异议登记、查封登记、预查封登记等房屋登记，", .option, none, "参照", "适用国有土地范围内房屋登记的有关规定"⟩
theorem rule_d00e61dcbfa1_76 (e : Evidence) :
    review check_d00e61dcbfa1_76 e = .fulfilled ∨ review check_d00e61dcbfa1_76 e = .exercised ∨
      review check_d00e61dcbfa1_76 e = .prohibited ↔ occurred check_d00e61dcbfa1_76 e :=
  event_iff check_d00e61dcbfa1_76 e
example : tests check_d00e61dcbfa1_76 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十八条（节选）　市散装水泥管理机构的经费应当纳入财政预算。
正向行为及其限定核对
-/
def check_5123af847c24_18 : Rule :=
  ⟨"市散装水泥管理机构的经费", .duty, none, "纳入", "财政预算"⟩
theorem rule_5123af847c24_18 (e : Evidence) :
    review check_5123af847c24_18 e = .fulfilled ∨ review check_5123af847c24_18 e = .exercised ∨
      review check_5123af847c24_18 e = .prohibited ↔ occurred check_5123af847c24_18 e :=
  event_iff check_5123af847c24_18 e
example : tests check_5123af847c24_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三条（节选）　本市旅游业发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_a355a167776d_3 : Rule :=
  ⟨"本市旅游业发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_a355a167776d_3 (e : Evidence) :
    review check_a355a167776d_3 e = .fulfilled ∨ review check_a355a167776d_3 e = .exercised ∨
      review check_a355a167776d_3 e = .prohibited ↔ occurred check_a355a167776d_3 e :=
  event_iff check_a355a167776d_3 e
example : tests check_a355a167776d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第七条（节选）　市、县（市）、区人民政府、档案行政主管部门和机关、团体、企业事业单位以及其他社会组织，对档案安全保护工作成绩突出的单位和个人应当给予奖励或者授予荣誉称号。
正向行为及其限定核对
-/
def check_9ee2f44c6a15_7 : Rule :=
  ⟨"市、县（市）、区人民政府、档案行政主管部门和机关、团体、企业事业单位以及其他社会组织，对档案安全保护工作成绩突出的单位和个人", .duty, none, "给予", "奖励或者授予荣誉称号"⟩
theorem rule_9ee2f44c6a15_7 (e : Evidence) :
    review check_9ee2f44c6a15_7 e = .fulfilled ∨ review check_9ee2f44c6a15_7 e = .exercised ∨
      review check_9ee2f44c6a15_7 e = .prohibited ↔ occurred check_9ee2f44c6a15_7 e :=
  event_iff check_9ee2f44c6a15_7 e
example : tests check_9ee2f44c6a15_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第八条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_1bdda1a1df97_8 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_1bdda1a1df97_8 (e : Evidence) :
    review check_1bdda1a1df97_8 e = .fulfilled ∨ review check_1bdda1a1df97_8 e = .exercised ∨
      review check_1bdda1a1df97_8 e = .prohibited ↔ occurred check_1bdda1a1df97_8 e :=
  event_iff check_1bdda1a1df97_8 e
example : tests check_1bdda1a1df97_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第九条（节选）　开发利用地表水，应当保持江河、湖泊合理流量和合理水位，
正向行为及其限定核对
-/
def check_16ca5008cc00_9 : Rule :=
  ⟨"开发利用地表水，", .duty, none, "保持", "江河、湖泊合理流量和合理水位"⟩
theorem rule_16ca5008cc00_9 (e : Evidence) :
    review check_16ca5008cc00_9 e = .fulfilled ∨ review check_16ca5008cc00_9 e = .exercised ∨
      review check_16ca5008cc00_9 e = .prohibited ↔ occurred check_16ca5008cc00_9 e :=
  event_iff check_16ca5008cc00_9 e
example : tests check_16ca5008cc00_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第四条（节选）　永久基本农田保护应当贯彻全面规划、合理利用、用养结合、严格管理的方针。
正向行为及其限定核对
-/
def check_ed6aa9107147_4 : Rule :=
  ⟨"永久基本农田保护", .duty, none, "贯彻", "全面规划、合理利用、用养结合、严格管理的方针"⟩
theorem rule_ed6aa9107147_4 (e : Evidence) :
    review check_ed6aa9107147_4 e = .fulfilled ∨ review check_ed6aa9107147_4 e = .exercised ∨
      review check_ed6aa9107147_4 e = .prohibited ↔ occurred check_ed6aa9107147_4 e :=
  event_iff check_ed6aa9107147_4 e
example : tests check_ed6aa9107147_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十三条（节选）　预留的燃气设施建设用地，未经法定程序不得改变用途。
禁止行为与对象同案核对
-/
def check_efdbfeede6b7_13 : Rule :=
  ⟨"预留的燃气设施建设用地，未经法定程序", .ban, none, "改变", "用途"⟩
theorem rule_efdbfeede6b7_13 (e : Evidence) :
    review check_efdbfeede6b7_13 e = .fulfilled ∨ review check_efdbfeede6b7_13 e = .exercised ∨
      review check_efdbfeede6b7_13 e = .prohibited ↔ occurred check_efdbfeede6b7_13 e :=
  event_iff check_efdbfeede6b7_13 e
example : tests check_efdbfeede6b7_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十二条（节选）　从事电梯检验和提供检测服务的机构，应当依法取得相应的许可方可从事检验、检测、安全评估工作。
正向行为及其限定核对
-/
def check_e17ad2032e30_32 : Rule :=
  ⟨"从事电梯检验和提供检测服务的机构，", .duty, (some "依法"), "取得", "相应的许可方可从事检验、检测、安全评估工作"⟩
theorem rule_e17ad2032e30_32 (e : Evidence) :
    review check_e17ad2032e30_32 e = .fulfilled ∨ review check_e17ad2032e30_32 e = .exercised ∨
      review check_e17ad2032e30_32 e = .prohibited ↔ occurred check_e17ad2032e30_32 e :=
  event_iff check_e17ad2032e30_32 e
example : tests check_e17ad2032e30_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十九条（节选）　从事肉品加工、经营活动的组织和个人，必须符合法定条件，
正向行为及其限定核对
-/
def check_d77b6c85b624_19 : Rule :=
  ⟨"从事肉品加工、经营活动的组织和个人，", .duty, none, "符合", "法定条件"⟩
theorem rule_d77b6c85b624_19 (e : Evidence) :
    review check_d77b6c85b624_19 e = .fulfilled ∨ review check_d77b6c85b624_19 e = .exercised ∨
      review check_d77b6c85b624_19 e = .prohibited ↔ occurred check_d77b6c85b624_19 e :=
  event_iff check_d77b6c85b624_19 e
example : tests check_d77b6c85b624_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十九条（节选）　以水为原料生产纯净水、矿泉水、饮料的工业企业，应当采用节水生产工艺、技术和设备，
正向行为及其限定核对
-/
def check_3cc866b87cd9_29 : Rule :=
  ⟨"以水为原料生产纯净水、矿泉水、饮料的工业企业，", .duty, none, "采用", "节水生产工艺、技术和设备"⟩
theorem rule_3cc866b87cd9_29 (e : Evidence) :
    review check_3cc866b87cd9_29 e = .fulfilled ∨ review check_3cc866b87cd9_29 e = .exercised ∨
      review check_3cc866b87cd9_29 e = .prohibited ↔ occurred check_3cc866b87cd9_29 e :=
  event_iff check_3cc866b87cd9_29 e
example : tests check_3cc866b87cd9_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第九条（节选）　轨道交通规划应当纳入城市总体规划和土地利用总体规划，
正向行为及其限定核对
-/
def check_2ed894ca30c5_9 : Rule :=
  ⟨"轨道交通规划", .duty, none, "纳入", "城市总体规划和土地利用总体规划"⟩
theorem rule_2ed894ca30c5_9 (e : Evidence) :
    review check_2ed894ca30c5_9 e = .fulfilled ∨ review check_2ed894ca30c5_9 e = .exercised ∨
      review check_2ed894ca30c5_9 e = .prohibited ↔ occurred check_2ed894ca30c5_9 e :=
  event_iff check_2ed894ca30c5_9 e
example : tests check_2ed894ca30c5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
