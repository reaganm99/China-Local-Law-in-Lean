import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十条（节选）　被授予专利权的国有企业事业单位在专利权有效期限内，可以与促进专利实施的发明人或者设计人签订包括税后所得利润的分配比例、支付时间、支付方式等内容的协议。
可选事项正反记录核对
-/
def check_d78400280e99_10 : Rule :=
  ⟨"被授予专利权的国有企业事业单位在专利权有效期限内，", .choice, "与促进专利实施的发明人或者设计人签订包括税后所得利润的分配比例、支付时间、支付方式等内容的协议"⟩
theorem rule_d78400280e99_10 (e : Evidence) :
    (review check_d78400280e99_10 e = present check_d78400280e99_10.mode ↔ eligible check_d78400280e99_10 e ∧
      e.confirms check_d78400280e99_10.conduct = .yes ∧ e.refutes check_d78400280e99_10.conduct = .no) ∧
    (review check_d78400280e99_10 e = absent check_d78400280e99_10.mode ↔ eligible check_d78400280e99_10 e ∧
      e.confirms check_d78400280e99_10.conduct = .no ∧ e.refutes check_d78400280e99_10.conduct = .yes) ∧
    (review check_d78400280e99_10 e = .conflict ↔ eligible check_d78400280e99_10 e ∧
      e.confirms check_d78400280e99_10.conduct = .yes ∧ e.refutes check_d78400280e99_10.conduct = .yes) :=
  outcomes check_d78400280e99_10 e
example : tests check_d78400280e99_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、社会科学界联合会、工商业联合会等人民团体，行业协会、商会等社会组织，应当发挥自身优势，联系和服务各类人才，促进人才发展工作。
应为事项正反记录核对
-/
def check_fd0676113048_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、社会科学界联合会、工商业联合会等人民团体，行业协会、商会等社会组织，", .duty, "发挥自身优势，联系和服务各类人才，促进人才发展工作"⟩
theorem rule_fd0676113048_7 (e : Evidence) :
    (review check_fd0676113048_7 e = present check_fd0676113048_7.mode ↔ eligible check_fd0676113048_7 e ∧
      e.confirms check_fd0676113048_7.conduct = .yes ∧ e.refutes check_fd0676113048_7.conduct = .no) ∧
    (review check_fd0676113048_7 e = absent check_fd0676113048_7.mode ↔ eligible check_fd0676113048_7 e ∧
      e.confirms check_fd0676113048_7.conduct = .no ∧ e.refutes check_fd0676113048_7.conduct = .yes) ∧
    (review check_fd0676113048_7 e = .conflict ↔ eligible check_fd0676113048_7 e ∧
      e.confirms check_fd0676113048_7.conduct = .yes ∧ e.refutes check_fd0676113048_7.conduct = .yes) :=
  outcomes check_fd0676113048_7 e
example : tests check_fd0676113048_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十条（节选）　专门委员会召开会议应当形成会议纪要，写明召开会议时间和地点、会议议题、基本内容和决定事项等。
应为事项正反记录核对
-/
def check_0aaffe2a5415_30 : Rule :=
  ⟨"专门委员会召开会议", .duty, "形成会议纪要，写明召开会议时间和地点、会议议题、基本内容和决定事项等"⟩
theorem rule_0aaffe2a5415_30 (e : Evidence) :
    (review check_0aaffe2a5415_30 e = present check_0aaffe2a5415_30.mode ↔ eligible check_0aaffe2a5415_30 e ∧
      e.confirms check_0aaffe2a5415_30.conduct = .yes ∧ e.refutes check_0aaffe2a5415_30.conduct = .no) ∧
    (review check_0aaffe2a5415_30 e = absent check_0aaffe2a5415_30.mode ↔ eligible check_0aaffe2a5415_30 e ∧
      e.confirms check_0aaffe2a5415_30.conduct = .no ∧ e.refutes check_0aaffe2a5415_30.conduct = .yes) ∧
    (review check_0aaffe2a5415_30 e = .conflict ↔ eligible check_0aaffe2a5415_30 e ∧
      e.confirms check_0aaffe2a5415_30.conduct = .yes ∧ e.refutes check_0aaffe2a5415_30.conduct = .yes) :=
  outcomes check_0aaffe2a5415_30 e
example : tests check_0aaffe2a5415_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十一条（节选）　主任会议召开两日前，常务委员会办事机构应当将会议议题、开会时间和地点通知主任会议组成人员和列席人员，并送达拟提请主任会议讨论的有关材料。
应为事项正反记录核对
-/
def check_9cd8f479527a_11 : Rule :=
  ⟨"主任会议召开两日前，常务委员会办事机构", .duty, "将会议议题、开会时间和地点通知主任会议组成人员和列席人员，并送达拟提请主任会议讨论的有关材料"⟩
theorem rule_9cd8f479527a_11 (e : Evidence) :
    (review check_9cd8f479527a_11 e = present check_9cd8f479527a_11.mode ↔ eligible check_9cd8f479527a_11 e ∧
      e.confirms check_9cd8f479527a_11.conduct = .yes ∧ e.refutes check_9cd8f479527a_11.conduct = .no) ∧
    (review check_9cd8f479527a_11 e = absent check_9cd8f479527a_11.mode ↔ eligible check_9cd8f479527a_11 e ∧
      e.confirms check_9cd8f479527a_11.conduct = .no ∧ e.refutes check_9cd8f479527a_11.conduct = .yes) ∧
    (review check_9cd8f479527a_11 e = .conflict ↔ eligible check_9cd8f479527a_11 e ∧
      e.confirms check_9cd8f479527a_11.conduct = .yes ∧ e.refutes check_9cd8f479527a_11.conduct = .yes) :=
  outcomes check_9cd8f479527a_11 e
example : tests check_9cd8f479527a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十六条（节选）　常务委员会会议应当运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
应为事项正反记录核对
-/
def check_9873515ea450_16 : Rule :=
  ⟨"常务委员会会议", .duty, "运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_9873515ea450_16 (e : Evidence) :
    (review check_9873515ea450_16 e = present check_9873515ea450_16.mode ↔ eligible check_9873515ea450_16 e ∧
      e.confirms check_9873515ea450_16.conduct = .yes ∧ e.refutes check_9873515ea450_16.conduct = .no) ∧
    (review check_9873515ea450_16 e = absent check_9873515ea450_16.mode ↔ eligible check_9873515ea450_16 e ∧
      e.confirms check_9873515ea450_16.conduct = .no ∧ e.refutes check_9873515ea450_16.conduct = .yes) ∧
    (review check_9873515ea450_16 e = .conflict ↔ eligible check_9873515ea450_16 e ∧
      e.confirms check_9873515ea450_16.conduct = .yes ∧ e.refutes check_9873515ea450_16.conduct = .yes) :=
  outcomes check_9873515ea450_16 e
example : tests check_9873515ea450_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十条（节选）　准备提请会议审议的法规草案，常务委员会应当进行审议，于会议举行三十日前发给代表。
应为事项正反记录核对
-/
def check_ba56b5dabdff_10 : Rule :=
  ⟨"准备提请会议审议的法规草案，常务委员会", .duty, "进行审议，于会议举行三十日前发给代表"⟩
theorem rule_ba56b5dabdff_10 (e : Evidence) :
    (review check_ba56b5dabdff_10 e = present check_ba56b5dabdff_10.mode ↔ eligible check_ba56b5dabdff_10 e ∧
      e.confirms check_ba56b5dabdff_10.conduct = .yes ∧ e.refutes check_ba56b5dabdff_10.conduct = .no) ∧
    (review check_ba56b5dabdff_10 e = absent check_ba56b5dabdff_10.mode ↔ eligible check_ba56b5dabdff_10 e ∧
      e.confirms check_ba56b5dabdff_10.conduct = .no ∧ e.refutes check_ba56b5dabdff_10.conduct = .yes) ∧
    (review check_ba56b5dabdff_10 e = .conflict ↔ eligible check_ba56b5dabdff_10 e ∧
      e.confirms check_ba56b5dabdff_10.conduct = .yes ∧ e.refutes check_ba56b5dabdff_10.conduct = .yes) :=
  outcomes check_ba56b5dabdff_10 e
example : tests check_ba56b5dabdff_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十五条（节选）　市人民代表大会会议应当运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利。
应为事项正反记录核对
-/
def check_ba56b5dabdff_25 : Rule :=
  ⟨"市人民代表大会会议", .duty, "运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利"⟩
theorem rule_ba56b5dabdff_25 (e : Evidence) :
    (review check_ba56b5dabdff_25 e = present check_ba56b5dabdff_25.mode ↔ eligible check_ba56b5dabdff_25 e ∧
      e.confirms check_ba56b5dabdff_25.conduct = .yes ∧ e.refutes check_ba56b5dabdff_25.conduct = .no) ∧
    (review check_ba56b5dabdff_25 e = absent check_ba56b5dabdff_25.mode ↔ eligible check_ba56b5dabdff_25 e ∧
      e.confirms check_ba56b5dabdff_25.conduct = .no ∧ e.refutes check_ba56b5dabdff_25.conduct = .yes) ∧
    (review check_ba56b5dabdff_25 e = .conflict ↔ eligible check_ba56b5dabdff_25 e ∧
      e.confirms check_ba56b5dabdff_25.conduct = .yes ∧ e.refutes check_ba56b5dabdff_25.conduct = .yes) :=
  outcomes check_ba56b5dabdff_25 e
example : tests check_ba56b5dabdff_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十条（节选）　经营主体申请注销登记的，市场监管、税务等部门应当同步办理、一次办结。
应为事项正反记录核对
-/
def check_45549668c7df_10 : Rule :=
  ⟨"经营主体申请注销登记的，市场监管、税务等部门", .duty, "同步办理、一次办结"⟩
theorem rule_45549668c7df_10 (e : Evidence) :
    (review check_45549668c7df_10 e = present check_45549668c7df_10.mode ↔ eligible check_45549668c7df_10 e ∧
      e.confirms check_45549668c7df_10.conduct = .yes ∧ e.refutes check_45549668c7df_10.conduct = .no) ∧
    (review check_45549668c7df_10 e = absent check_45549668c7df_10.mode ↔ eligible check_45549668c7df_10 e ∧
      e.confirms check_45549668c7df_10.conduct = .no ∧ e.refutes check_45549668c7df_10.conduct = .yes) ∧
    (review check_45549668c7df_10 e = .conflict ↔ eligible check_45549668c7df_10 e ∧
      e.confirms check_45549668c7df_10.conduct = .yes ∧ e.refutes check_45549668c7df_10.conduct = .yes) :=
  outcomes check_45549668c7df_10 e
example : tests check_45549668c7df_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十八条（节选）　电子证照和加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行确认的电子材料，与实体材料具有同等效力，有关单位不得拒绝办理。
禁止事项正反记录核对
-/
def check_45549668c7df_28 : Rule :=
  ⟨"电子证照和加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行确认的电子材料，与实体材料具有同等效力，有关单位", .ban, "拒绝办理"⟩
theorem rule_45549668c7df_28 (e : Evidence) :
    (review check_45549668c7df_28 e = present check_45549668c7df_28.mode ↔ eligible check_45549668c7df_28 e ∧
      e.confirms check_45549668c7df_28.conduct = .yes ∧ e.refutes check_45549668c7df_28.conduct = .no) ∧
    (review check_45549668c7df_28 e = absent check_45549668c7df_28.mode ↔ eligible check_45549668c7df_28 e ∧
      e.confirms check_45549668c7df_28.conduct = .no ∧ e.refutes check_45549668c7df_28.conduct = .yes) ∧
    (review check_45549668c7df_28 e = .conflict ↔ eligible check_45549668c7df_28 e ∧
      e.confirms check_45549668c7df_28.conduct = .yes ∧ e.refutes check_45549668c7df_28.conduct = .yes) :=
  outcomes check_45549668c7df_28 e
example : tests check_45549668c7df_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十九条（节选）　行政执法机关应当编制行政执法事项清单，全面厘清行政执法责任、明确行政执法措施，严格实施清单管理。
应为事项正反记录核对
-/
def check_45549668c7df_69 : Rule :=
  ⟨"行政执法机关", .duty, "编制行政执法事项清单，全面厘清行政执法责任、明确行政执法措施，严格实施清单管理"⟩
theorem rule_45549668c7df_69 (e : Evidence) :
    (review check_45549668c7df_69 e = present check_45549668c7df_69.mode ↔ eligible check_45549668c7df_69 e ∧
      e.confirms check_45549668c7df_69.conduct = .yes ∧ e.refutes check_45549668c7df_69.conduct = .no) ∧
    (review check_45549668c7df_69 e = absent check_45549668c7df_69.mode ↔ eligible check_45549668c7df_69 e ∧
      e.confirms check_45549668c7df_69.conduct = .no ∧ e.refutes check_45549668c7df_69.conduct = .yes) ∧
    (review check_45549668c7df_69 e = .conflict ↔ eligible check_45549668c7df_69 e ∧
      e.confirms check_45549668c7df_69.conduct = .yes ∧ e.refutes check_45549668c7df_69.conduct = .yes) :=
  outcomes check_45549668c7df_69 e
example : tests check_45549668c7df_69 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十三条（节选）　携带犬只乘坐出租汽车的，应当征得驾驶员和同车乘客的同意，并怀抱犬只或者将犬只装入犬笼或者犬袋。
应为事项正反记录核对
-/
def check_f608e370159b_23 : Rule :=
  ⟨"携带犬只乘坐出租汽车的，", .duty, "征得驾驶员和同车乘客的同意，并怀抱犬只或者将犬只装入犬笼或者犬袋"⟩
theorem rule_f608e370159b_23 (e : Evidence) :
    (review check_f608e370159b_23 e = present check_f608e370159b_23.mode ↔ eligible check_f608e370159b_23 e ∧
      e.confirms check_f608e370159b_23.conduct = .yes ∧ e.refutes check_f608e370159b_23.conduct = .no) ∧
    (review check_f608e370159b_23 e = absent check_f608e370159b_23.mode ↔ eligible check_f608e370159b_23 e ∧
      e.confirms check_f608e370159b_23.conduct = .no ∧ e.refutes check_f608e370159b_23.conduct = .yes) ∧
    (review check_f608e370159b_23 e = .conflict ↔ eligible check_f608e370159b_23 e ∧
      e.confirms check_f608e370159b_23.conduct = .yes ∧ e.refutes check_f608e370159b_23.conduct = .yes) :=
  outcomes check_f608e370159b_23 e
example : tests check_f608e370159b_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十六条（节选）　需要安置老年人的，养老机构应当根据服务合同约定与老年人或者其代理人协商确定安置事宜。
应为事项正反记录核对
-/
def check_1f7058b70cb9_46 : Rule :=
  ⟨"需要安置老年人的，养老机构", .duty, "根据服务合同约定与老年人或者其代理人协商确定安置事宜"⟩
theorem rule_1f7058b70cb9_46 (e : Evidence) :
    (review check_1f7058b70cb9_46 e = present check_1f7058b70cb9_46.mode ↔ eligible check_1f7058b70cb9_46 e ∧
      e.confirms check_1f7058b70cb9_46.conduct = .yes ∧ e.refutes check_1f7058b70cb9_46.conduct = .no) ∧
    (review check_1f7058b70cb9_46 e = absent check_1f7058b70cb9_46.mode ↔ eligible check_1f7058b70cb9_46 e ∧
      e.confirms check_1f7058b70cb9_46.conduct = .no ∧ e.refutes check_1f7058b70cb9_46.conduct = .yes) ∧
    (review check_1f7058b70cb9_46 e = .conflict ↔ eligible check_1f7058b70cb9_46 e ∧
      e.confirms check_1f7058b70cb9_46.conduct = .yes ∧ e.refutes check_1f7058b70cb9_46.conduct = .yes) :=
  outcomes check_1f7058b70cb9_46 e
example : tests check_1f7058b70cb9_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十七条（节选）　农业技术推广行政部门和县级以上农业技术推广机构，应当有计划地对农业技术推广人员进行技术培训，组织专业进修，不断更新知识，提高业务水平。
应为事项正反记录核对
-/
def check_f2cfa542b52f_27 : Rule :=
  ⟨"农业技术推广行政部门和县级以上农业技术推广机构，", .duty, "有计划地对农业技术推广人员进行技术培训，组织专业进修，不断更新知识，提高业务水平"⟩
theorem rule_f2cfa542b52f_27 (e : Evidence) :
    (review check_f2cfa542b52f_27 e = present check_f2cfa542b52f_27.mode ↔ eligible check_f2cfa542b52f_27 e ∧
      e.confirms check_f2cfa542b52f_27.conduct = .yes ∧ e.refutes check_f2cfa542b52f_27.conduct = .no) ∧
    (review check_f2cfa542b52f_27 e = absent check_f2cfa542b52f_27.mode ↔ eligible check_f2cfa542b52f_27 e ∧
      e.confirms check_f2cfa542b52f_27.conduct = .no ∧ e.refutes check_f2cfa542b52f_27.conduct = .yes) ∧
    (review check_f2cfa542b52f_27 e = .conflict ↔ eligible check_f2cfa542b52f_27 e ∧
      e.confirms check_f2cfa542b52f_27.conduct = .yes ∧ e.refutes check_f2cfa542b52f_27.conduct = .yes) :=
  outcomes check_f2cfa542b52f_27 e
example : tests check_f2cfa542b52f_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十九条（节选）　新建、扩建必要的基础设施和公共服务设施的，应当办理规划许可。
应为事项正反记录核对
-/
def check_f7ea3c4dc2b8_29 : Rule :=
  ⟨"新建、扩建必要的基础设施和公共服务设施的，", .duty, "办理规划许可"⟩
theorem rule_f7ea3c4dc2b8_29 (e : Evidence) :
    (review check_f7ea3c4dc2b8_29 e = present check_f7ea3c4dc2b8_29.mode ↔ eligible check_f7ea3c4dc2b8_29 e ∧
      e.confirms check_f7ea3c4dc2b8_29.conduct = .yes ∧ e.refutes check_f7ea3c4dc2b8_29.conduct = .no) ∧
    (review check_f7ea3c4dc2b8_29 e = absent check_f7ea3c4dc2b8_29.mode ↔ eligible check_f7ea3c4dc2b8_29 e ∧
      e.confirms check_f7ea3c4dc2b8_29.conduct = .no ∧ e.refutes check_f7ea3c4dc2b8_29.conduct = .yes) ∧
    (review check_f7ea3c4dc2b8_29 e = .conflict ↔ eligible check_f7ea3c4dc2b8_29 e ∧
      e.confirms check_f7ea3c4dc2b8_29.conduct = .yes ∧ e.refutes check_f7ea3c4dc2b8_29.conduct = .yes) :=
  outcomes check_f7ea3c4dc2b8_29 e
example : tests check_f7ea3c4dc2b8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第二十条（节选）　按照国家有关规定，需要进行环境影响评价的城乡规划，组织编制机关应当在规划编制过程中对规划组织进行环境影响评价。
应为事项正反记录核对
-/
def check_5152916e18a2_20 : Rule :=
  ⟨"按照国家有关规定，需要进行环境影响评价的城乡规划，组织编制机关", .duty, "在规划编制过程中对规划组织进行环境影响评价"⟩
theorem rule_5152916e18a2_20 (e : Evidence) :
    (review check_5152916e18a2_20 e = present check_5152916e18a2_20.mode ↔ eligible check_5152916e18a2_20 e ∧
      e.confirms check_5152916e18a2_20.conduct = .yes ∧ e.refutes check_5152916e18a2_20.conduct = .no) ∧
    (review check_5152916e18a2_20 e = absent check_5152916e18a2_20.mode ↔ eligible check_5152916e18a2_20 e ∧
      e.confirms check_5152916e18a2_20.conduct = .no ∧ e.refutes check_5152916e18a2_20.conduct = .yes) ∧
    (review check_5152916e18a2_20 e = .conflict ↔ eligible check_5152916e18a2_20 e ∧
      e.confirms check_5152916e18a2_20.conduct = .yes ∧ e.refutes check_5152916e18a2_20.conduct = .yes) :=
  outcomes check_5152916e18a2_20 e
example : tests check_5152916e18a2_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十二条（节选）　在已建成和规划建设的热电联产集中供热范围内，不得新建、扩建除供热调峰锅炉以外的永久性供热锅炉。
禁止事项正反记录核对
-/
def check_50454684dd2d_12 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热范围内，", .ban, "新建、扩建除供热调峰锅炉以外的永久性供热锅炉"⟩
theorem rule_50454684dd2d_12 (e : Evidence) :
    (review check_50454684dd2d_12 e = present check_50454684dd2d_12.mode ↔ eligible check_50454684dd2d_12 e ∧
      e.confirms check_50454684dd2d_12.conduct = .yes ∧ e.refutes check_50454684dd2d_12.conduct = .no) ∧
    (review check_50454684dd2d_12 e = absent check_50454684dd2d_12.mode ↔ eligible check_50454684dd2d_12 e ∧
      e.confirms check_50454684dd2d_12.conduct = .no ∧ e.refutes check_50454684dd2d_12.conduct = .yes) ∧
    (review check_50454684dd2d_12 e = .conflict ↔ eligible check_50454684dd2d_12 e ∧
      e.confirms check_50454684dd2d_12.conduct = .yes ∧ e.refutes check_50454684dd2d_12.conduct = .yes) :=
  outcomes check_50454684dd2d_12 e
example : tests check_50454684dd2d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第九条（节选）　建设单位收集、整理建设项目各个环节的文件资料应当与工程进度同步，保证建设工程档案真实、准确、完整。
应为事项正反记录核对
-/
def check_36271675561a_9 : Rule :=
  ⟨"建设单位收集、整理建设项目各个环节的文件资料", .duty, "与工程进度同步，保证建设工程档案真实、准确、完整"⟩
theorem rule_36271675561a_9 (e : Evidence) :
    (review check_36271675561a_9 e = present check_36271675561a_9.mode ↔ eligible check_36271675561a_9 e ∧
      e.confirms check_36271675561a_9.conduct = .yes ∧ e.refutes check_36271675561a_9.conduct = .no) ∧
    (review check_36271675561a_9 e = absent check_36271675561a_9.mode ↔ eligible check_36271675561a_9 e ∧
      e.confirms check_36271675561a_9.conduct = .no ∧ e.refutes check_36271675561a_9.conduct = .yes) ∧
    (review check_36271675561a_9 e = .conflict ↔ eligible check_36271675561a_9 e ∧
      e.confirms check_36271675561a_9.conduct = .yes ∧ e.refutes check_36271675561a_9.conduct = .yes) :=
  outcomes check_36271675561a_9 e
example : tests check_36271675561a_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第二十条（节选）　房屋安全责任人应当按照鉴定报告注明的条件和时限使用。
应为事项正反记录核对
-/
def check_f9676546c285_20 : Rule :=
  ⟨"房屋安全责任人", .duty, "按照鉴定报告注明的条件和时限使用"⟩
theorem rule_f9676546c285_20 (e : Evidence) :
    (review check_f9676546c285_20 e = present check_f9676546c285_20.mode ↔ eligible check_f9676546c285_20 e ∧
      e.confirms check_f9676546c285_20.conduct = .yes ∧ e.refutes check_f9676546c285_20.conduct = .no) ∧
    (review check_f9676546c285_20 e = absent check_f9676546c285_20.mode ↔ eligible check_f9676546c285_20 e ∧
      e.confirms check_f9676546c285_20.conduct = .no ∧ e.refutes check_f9676546c285_20.conduct = .yes) ∧
    (review check_f9676546c285_20 e = .conflict ↔ eligible check_f9676546c285_20 e ∧
      e.confirms check_f9676546c285_20.conduct = .yes ∧ e.refutes check_f9676546c285_20.conduct = .yes) :=
  outcomes check_f9676546c285_20 e
example : tests check_f9676546c285_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十八条（节选）　库房的档案安全保护工作应当有专人负责。
应为事项正反记录核对
-/
def check_9ee2f44c6a15_18 : Rule :=
  ⟨"库房的档案安全保护工作", .duty, "有专人负责"⟩
theorem rule_9ee2f44c6a15_18 (e : Evidence) :
    (review check_9ee2f44c6a15_18 e = present check_9ee2f44c6a15_18.mode ↔ eligible check_9ee2f44c6a15_18 e ∧
      e.confirms check_9ee2f44c6a15_18.conduct = .yes ∧ e.refutes check_9ee2f44c6a15_18.conduct = .no) ∧
    (review check_9ee2f44c6a15_18 e = absent check_9ee2f44c6a15_18.mode ↔ eligible check_9ee2f44c6a15_18 e ∧
      e.confirms check_9ee2f44c6a15_18.conduct = .no ∧ e.refutes check_9ee2f44c6a15_18.conduct = .yes) ∧
    (review check_9ee2f44c6a15_18 e = .conflict ↔ eligible check_9ee2f44c6a15_18 e ∧
      e.confirms check_9ee2f44c6a15_18.conduct = .yes ∧ e.refutes check_9ee2f44c6a15_18.conduct = .yes) :=
  outcomes check_9ee2f44c6a15_18 e
example : tests check_9ee2f44c6a15_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十一条（节选）　机关、团体、企业、事业单位或者其他社会组织撤销或者合并，在撤销或者合并之前，必须将全部档案进行整理，妥善保管，并经档案行政主管部门同意，向档案馆移交或者由有关机关代管。
应为事项正反记录核对
-/
def check_9ee2f44c6a15_31 : Rule :=
  ⟨"机关、团体、企业、事业单位或者其他社会组织撤销或者合并，在撤销或者合并之前，", .duty, "将全部档案进行整理，妥善保管，并经档案行政主管部门同意，向档案馆移交或者由有关机关代管"⟩
theorem rule_9ee2f44c6a15_31 (e : Evidence) :
    (review check_9ee2f44c6a15_31 e = present check_9ee2f44c6a15_31.mode ↔ eligible check_9ee2f44c6a15_31 e ∧
      e.confirms check_9ee2f44c6a15_31.conduct = .yes ∧ e.refutes check_9ee2f44c6a15_31.conduct = .no) ∧
    (review check_9ee2f44c6a15_31 e = absent check_9ee2f44c6a15_31.mode ↔ eligible check_9ee2f44c6a15_31 e ∧
      e.confirms check_9ee2f44c6a15_31.conduct = .no ∧ e.refutes check_9ee2f44c6a15_31.conduct = .yes) ∧
    (review check_9ee2f44c6a15_31 e = .conflict ↔ eligible check_9ee2f44c6a15_31 e ∧
      e.confirms check_9ee2f44c6a15_31.conduct = .yes ∧ e.refutes check_9ee2f44c6a15_31.conduct = .yes) :=
  outcomes check_9ee2f44c6a15_31 e
example : tests check_9ee2f44c6a15_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十五条（节选）　公共服务机构和公共场所应当创造条件为残疾人提供语音、文字提示、盲文、手语等信息交流服务，并提供优先服务和辅助性服务。
应为事项正反记录核对
-/
def check_173809891173_15 : Rule :=
  ⟨"公共服务机构和公共场所", .duty, "创造条件为残疾人提供语音、文字提示、盲文、手语等信息交流服务，并提供优先服务和辅助性服务"⟩
theorem rule_173809891173_15 (e : Evidence) :
    (review check_173809891173_15 e = present check_173809891173_15.mode ↔ eligible check_173809891173_15 e ∧
      e.confirms check_173809891173_15.conduct = .yes ∧ e.refutes check_173809891173_15.conduct = .no) ∧
    (review check_173809891173_15 e = absent check_173809891173_15.mode ↔ eligible check_173809891173_15 e ∧
      e.confirms check_173809891173_15.conduct = .no ∧ e.refutes check_173809891173_15.conduct = .yes) ∧
    (review check_173809891173_15 e = .conflict ↔ eligible check_173809891173_15 e ∧
      e.confirms check_173809891173_15.conduct = .yes ∧ e.refutes check_173809891173_15.conduct = .yes) :=
  outcomes check_173809891173_15 e
example : tests check_173809891173_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十三条（节选）　气象主管机构或者其委托的机构应当组织专家对建设项目的气候可行性论证报告进行评审，并出具书面评审意见。
应为事项正反记录核对
-/
def check_496f77c7568f_23 : Rule :=
  ⟨"气象主管机构或者其委托的机构", .duty, "组织专家对建设项目的气候可行性论证报告进行评审，并出具书面评审意见"⟩
theorem rule_496f77c7568f_23 (e : Evidence) :
    (review check_496f77c7568f_23 e = present check_496f77c7568f_23.mode ↔ eligible check_496f77c7568f_23 e ∧
      e.confirms check_496f77c7568f_23.conduct = .yes ∧ e.refutes check_496f77c7568f_23.conduct = .no) ∧
    (review check_496f77c7568f_23 e = absent check_496f77c7568f_23.mode ↔ eligible check_496f77c7568f_23 e ∧
      e.confirms check_496f77c7568f_23.conduct = .no ∧ e.refutes check_496f77c7568f_23.conduct = .yes) ∧
    (review check_496f77c7568f_23 e = .conflict ↔ eligible check_496f77c7568f_23 e ∧
      e.confirms check_496f77c7568f_23.conduct = .yes ∧ e.refutes check_496f77c7568f_23.conduct = .yes) :=
  outcomes check_496f77c7568f_23 e
example : tests check_496f77c7568f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十六条（节选）　永久基本农田划定后，各级农业、蔬菜行政主管部门必须有计划地组织农业生产经营组织和农业劳动者，进行永久基本农田建设，推广农业科技，提高耕地质量。
应为事项正反记录核对
-/
def check_ed6aa9107147_16 : Rule :=
  ⟨"永久基本农田划定后，各级农业、蔬菜行政主管部门", .duty, "有计划地组织农业生产经营组织和农业劳动者，进行永久基本农田建设，推广农业科技，提高耕地质量"⟩
theorem rule_ed6aa9107147_16 (e : Evidence) :
    (review check_ed6aa9107147_16 e = present check_ed6aa9107147_16.mode ↔ eligible check_ed6aa9107147_16 e ∧
      e.confirms check_ed6aa9107147_16.conduct = .yes ∧ e.refutes check_ed6aa9107147_16.conduct = .no) ∧
    (review check_ed6aa9107147_16 e = absent check_ed6aa9107147_16.mode ↔ eligible check_ed6aa9107147_16 e ∧
      e.confirms check_ed6aa9107147_16.conduct = .no ∧ e.refutes check_ed6aa9107147_16.conduct = .yes) ∧
    (review check_ed6aa9107147_16 e = .conflict ↔ eligible check_ed6aa9107147_16 e ∧
      e.confirms check_ed6aa9107147_16.conduct = .yes ∧ e.refutes check_ed6aa9107147_16.conduct = .yes) :=
  outcomes check_ed6aa9107147_16 e
example : tests check_ed6aa9107147_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十条（节选）　规划和自然资源主管部门供应城市建设用地时，应当在规划条件中明确雨水年径流总量控制率等海绵城市控制指标及相关要求。
应为事项正反记录核对
-/
def check_8538a111b5d9_10 : Rule :=
  ⟨"规划和自然资源主管部门供应城市建设用地时，", .duty, "在规划条件中明确雨水年径流总量控制率等海绵城市控制指标及相关要求"⟩
theorem rule_8538a111b5d9_10 (e : Evidence) :
    (review check_8538a111b5d9_10 e = present check_8538a111b5d9_10.mode ↔ eligible check_8538a111b5d9_10 e ∧
      e.confirms check_8538a111b5d9_10.conduct = .yes ∧ e.refutes check_8538a111b5d9_10.conduct = .no) ∧
    (review check_8538a111b5d9_10 e = absent check_8538a111b5d9_10.mode ↔ eligible check_8538a111b5d9_10 e ∧
      e.confirms check_8538a111b5d9_10.conduct = .no ∧ e.refutes check_8538a111b5d9_10.conduct = .yes) ∧
    (review check_8538a111b5d9_10 e = .conflict ↔ eligible check_8538a111b5d9_10 e ∧
      e.confirms check_8538a111b5d9_10.conduct = .yes ∧ e.refutes check_8538a111b5d9_10.conduct = .yes) :=
  outcomes check_8538a111b5d9_10 e
example : tests check_8538a111b5d9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十一条（节选）　公众聚集场所使用频率较高的电梯以及使用年限超过十五年的电梯，电梯使用管理单位和维护保养单位应当根据电梯运行的实际状况增加维护保养次数和维护保养项目。
应为事项正反记录核对
-/
def check_e17ad2032e30_31 : Rule :=
  ⟨"公众聚集场所使用频率较高的电梯以及使用年限超过十五年的电梯，电梯使用管理单位和维护保养单位", .duty, "根据电梯运行的实际状况增加维护保养次数和维护保养项目"⟩
theorem rule_e17ad2032e30_31 (e : Evidence) :
    (review check_e17ad2032e30_31 e = present check_e17ad2032e30_31.mode ↔ eligible check_e17ad2032e30_31 e ∧
      e.confirms check_e17ad2032e30_31.conduct = .yes ∧ e.refutes check_e17ad2032e30_31.conduct = .no) ∧
    (review check_e17ad2032e30_31 e = absent check_e17ad2032e30_31.mode ↔ eligible check_e17ad2032e30_31 e ∧
      e.confirms check_e17ad2032e30_31.conduct = .no ∧ e.refutes check_e17ad2032e30_31.conduct = .yes) ∧
    (review check_e17ad2032e30_31 e = .conflict ↔ eligible check_e17ad2032e30_31 e ∧
      e.confirms check_e17ad2032e30_31.conduct = .yes ∧ e.refutes check_e17ad2032e30_31.conduct = .yes) :=
  outcomes check_e17ad2032e30_31 e
example : tests check_e17ad2032e30_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十七条（节选）　街道办事处应当依法履行或者配合有关部门履行公共文化服务保障职能，建立完善辖区公共文化服务体系，拓展公共文化体育设施、场所，组织开展群众性文化体育活动。
应为事项正反记录核对
-/
def check_f05c7bb461dc_17 : Rule :=
  ⟨"街道办事处", .duty, "依法履行或者配合有关部门履行公共文化服务保障职能，建立完善辖区公共文化服务体系，拓展公共文化体育设施、场所，组织开展群众性文化体育活动"⟩
theorem rule_f05c7bb461dc_17 (e : Evidence) :
    (review check_f05c7bb461dc_17 e = present check_f05c7bb461dc_17.mode ↔ eligible check_f05c7bb461dc_17 e ∧
      e.confirms check_f05c7bb461dc_17.conduct = .yes ∧ e.refutes check_f05c7bb461dc_17.conduct = .no) ∧
    (review check_f05c7bb461dc_17 e = absent check_f05c7bb461dc_17.mode ↔ eligible check_f05c7bb461dc_17 e ∧
      e.confirms check_f05c7bb461dc_17.conduct = .no ∧ e.refutes check_f05c7bb461dc_17.conduct = .yes) ∧
    (review check_f05c7bb461dc_17 e = .conflict ↔ eligible check_f05c7bb461dc_17 e ∧
      e.confirms check_f05c7bb461dc_17.conduct = .yes ∧ e.refutes check_f05c7bb461dc_17.conduct = .yes) :=
  outcomes check_f05c7bb461dc_17 e
example : tests check_f05c7bb461dc_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十二条（节选）　街道办事处应当构建亲清新型政商关系，建立完善辖区优化营商环境的配套服务措施，针对市场主体需求，提供精准优质服务。
应为事项正反记录核对
-/
def check_f05c7bb461dc_22 : Rule :=
  ⟨"街道办事处", .duty, "构建亲清新型政商关系，建立完善辖区优化营商环境的配套服务措施，针对市场主体需求，提供精准优质服务"⟩
theorem rule_f05c7bb461dc_22 (e : Evidence) :
    (review check_f05c7bb461dc_22 e = present check_f05c7bb461dc_22.mode ↔ eligible check_f05c7bb461dc_22 e ∧
      e.confirms check_f05c7bb461dc_22.conduct = .yes ∧ e.refutes check_f05c7bb461dc_22.conduct = .no) ∧
    (review check_f05c7bb461dc_22 e = absent check_f05c7bb461dc_22.mode ↔ eligible check_f05c7bb461dc_22 e ∧
      e.confirms check_f05c7bb461dc_22.conduct = .no ∧ e.refutes check_f05c7bb461dc_22.conduct = .yes) ∧
    (review check_f05c7bb461dc_22 e = .conflict ↔ eligible check_f05c7bb461dc_22 e ∧
      e.confirms check_f05c7bb461dc_22.conduct = .yes ∧ e.refutes check_f05c7bb461dc_22.conduct = .yes) :=
  outcomes check_f05c7bb461dc_22 e
example : tests check_f05c7bb461dc_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
