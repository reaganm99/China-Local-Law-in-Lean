import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第十六条（节选）　公民不得在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威。
直接禁止行为
-/
def check_8fdd60fcc0de_16 : Rule := ⟨.direct, "公民", "", "在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威"⟩
theorem rule_8fdd60fcc0de_16 (e : Evidence) :
    review check_8fdd60fcc0de_16 e = .conflict ↔ conflictFacts check_8fdd60fcc0de_16 e :=
  conflict_iff check_8fdd60fcc0de_16 e
example : tests check_8fdd60fcc0de_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十八条（节选）　参加集会、游行、示威应坚持自愿的原则，任何人不得胁迫、诱骗他人参加集会、游行、示威。
直接禁止行为
-/
def check_8fdd60fcc0de_28 : Rule := ⟨.direct, "参加集会、游行、示威应坚持自愿的原则，任何人", "", "胁迫、诱骗他人参加集会、游行、示威"⟩
theorem rule_8fdd60fcc0de_28 (e : Evidence) :
    review check_8fdd60fcc0de_28 e = .conflict ↔ conflictFacts check_8fdd60fcc0de_28 e :=
  conflict_iff check_8fdd60fcc0de_28 e
example : tests check_8fdd60fcc0de_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十六条（节选）　外国人未经主管机关批准，不得参加中国公民在本省行政区域内举行的集会、游行、示威。
须事先取得批准
-/
def check_8fdd60fcc0de_36 : Rule := ⟨.prior .approval, "外国人未经主管机关批准，", "未经主管机关批准", "参加中国公民在本省行政区域内举行的集会、游行、示威"⟩
theorem rule_8fdd60fcc0de_36 (e : Evidence) :
    review check_8fdd60fcc0de_36 e = .conflict ↔ conflictFacts check_8fdd60fcc0de_36 e :=
  conflict_iff check_8fdd60fcc0de_36 e
example : tests check_8fdd60fcc0de_36 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十六条（节选）　专利管理部门处理决定或者人民法院判决生效后，侵权人不得继续侵犯同一专利权、扰乱市场秩序。
直接禁止行为
-/
def check_7c9c807c1a6a_26 : Rule := ⟨.direct, "专利管理部门处理决定或者人民法院判决生效后，侵权人", "", "继续侵犯同一专利权、扰乱市场秩序"⟩
theorem rule_7c9c807c1a6a_26 (e : Evidence) :
    review check_7c9c807c1a6a_26 e = .conflict ↔ conflictFacts check_7c9c807c1a6a_26 e :=
  conflict_iff check_7c9c807c1a6a_26 e
example : tests check_7c9c807c1a6a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第四条（节选）　禁止擅自改变科研产业用地性质。
擅自行为限制
-/
def check_118ab34e5335_4 : Rule := ⟨.unilateral, "", "擅自", "改变科研产业用地性质"⟩
theorem rule_118ab34e5335_4 (e : Evidence) :
    review check_118ab34e5335_4 e = .conflict ↔ conflictFacts check_118ab34e5335_4 e :=
  conflict_iff check_118ab34e5335_4 e
example : tests check_118ab34e5335_4 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十四条（节选）　不得使用不符合强制性标准的包装物包装产品。
直接禁止行为
-/
def check_b58a1ca4ad30_24 : Rule := ⟨.direct, "", "", "使用不符合强制性标准的包装物包装产品"⟩
theorem rule_b58a1ca4ad30_24 (e : Evidence) :
    review check_b58a1ca4ad30_24 e = .conflict ↔ conflictFacts check_b58a1ca4ad30_24 e :=
  conflict_iff check_b58a1ca4ad30_24 e
example : tests check_b58a1ca4ad30_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十七条（节选）　生产者、销售者不得伪造、涂改或者冒用产品质量检验机构的检验报告。
直接禁止行为
-/
def check_b58a1ca4ad30_27 : Rule := ⟨.direct, "生产者、销售者", "", "伪造、涂改或者冒用产品质量检验机构的检验报告"⟩
theorem rule_b58a1ca4ad30_27 (e : Evidence) :
    review check_b58a1ca4ad30_27 e = .conflict ↔ conflictFacts check_b58a1ca4ad30_27 e :=
  conflict_iff check_b58a1ca4ad30_27 e
example : tests check_b58a1ca4ad30_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十九条（节选）　生产者、销售者不得伪造或者冒用认证标志、原产地域产品专用标志、免检标志、名牌产品标志等质量标志。
直接禁止行为
-/
def check_b58a1ca4ad30_29 : Rule := ⟨.direct, "生产者、销售者", "", "伪造或者冒用认证标志、原产地域产品专用标志、免检标志、名牌产品标志等质量标志"⟩
theorem rule_b58a1ca4ad30_29 (e : Evidence) :
    review check_b58a1ca4ad30_29 e = .conflict ↔ conflictFacts check_b58a1ca4ad30_29 e :=
  conflict_iff check_b58a1ca4ad30_29 e
example : tests check_b58a1ca4ad30_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十四条（节选）　各承办单位不得自行转交。
直接禁止行为
-/
def check_399f28a2a29b_14 : Rule := ⟨.direct, "各承办单位", "", "自行转交"⟩
theorem rule_399f28a2a29b_14 (e : Evidence) :
    review check_399f28a2a29b_14 e = .conflict ↔ conflictFacts check_399f28a2a29b_14 e :=
  conflict_iff check_399f28a2a29b_14 e
example : tests check_399f28a2a29b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十条（节选）　省人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_a3d9d05d8c08_10 : Rule := ⟨.direct, "省人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_a3d9d05d8c08_10 (e : Evidence) :
    review check_a3d9d05d8c08_10 e = .conflict ↔ conflictFacts check_a3d9d05d8c08_10 e :=
  conflict_iff check_a3d9d05d8c08_10 e
example : tests check_a3d9d05d8c08_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十二条（节选）　在人民法院工作，但不行使国家审判权的人员不得任命为审判员。
直接禁止行为
-/
def check_a3d9d05d8c08_22 : Rule := ⟨.direct, "在人民法院工作，但不行使国家审判权的人员", "", "任命为审判员"⟩
theorem rule_a3d9d05d8c08_22 (e : Evidence) :
    review check_a3d9d05d8c08_22 e = .conflict ↔ conflictFacts check_a3d9d05d8c08_22 e :=
  conflict_iff check_a3d9d05d8c08_22 e
example : tests check_a3d9d05d8c08_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十八条（节选）　在人民检察院工作，但不行使国家检察权的人员不得任命为检察员。
直接禁止行为
-/
def check_a3d9d05d8c08_28 : Rule := ⟨.direct, "在人民检察院工作，但不行使国家检察权的人员", "", "任命为检察员"⟩
theorem rule_a3d9d05d8c08_28 (e : Evidence) :
    review check_a3d9d05d8c08_28 e = .conflict ↔ conflictFacts check_a3d9d05d8c08_28 e :=
  conflict_iff check_a3d9d05d8c08_28 e
example : tests check_a3d9d05d8c08_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十四条（节选）　工会工作人员不得担任企业方的协商代表；
直接禁止行为
-/
def check_1cd99d1303c2_14 : Rule := ⟨.direct, "工会工作人员", "", "担任企业方的协商代表"⟩
theorem rule_1cd99d1303c2_14 (e : Evidence) :
    review check_1cd99d1303c2_14 e = .conflict ↔ conflictFacts check_1cd99d1303c2_14 e :=
  conflict_iff check_1cd99d1303c2_14 e
example : tests check_1cd99d1303c2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第十三条（节选）　住房公积金管理中心主任、副主任不得兼任其他社会公职。
直接禁止行为
-/
def check_df76a975640b_13 : Rule := ⟨.direct, "住房公积金管理中心主任、副主任", "", "兼任其他社会公职"⟩
theorem rule_df76a975640b_13 (e : Evidence) :
    review check_df76a975640b_13 e = .conflict ↔ conflictFacts check_df76a975640b_13 e :=
  conflict_iff check_df76a975640b_13 e
example : tests check_df76a975640b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十四条（节选）　禁止住房公积金管理中心向任何单位和个人提供担保。
直接禁止行为
-/
def check_df76a975640b_34 : Rule := ⟨.direct, "", "", "住房公积金管理中心向任何单位和个人提供担保"⟩
theorem rule_df76a975640b_34 (e : Evidence) :
    review check_df76a975640b_34 e = .conflict ↔ conflictFacts check_df76a975640b_34 e :=
  conflict_iff check_df76a975640b_34 e
example : tests check_df76a975640b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十二条（节选）　禁止任何部门和单位出具虚假体育成绩证明。
直接禁止行为
-/
def check_4568346432a9_22 : Rule := ⟨.direct, "", "", "任何部门和单位出具虚假体育成绩证明"⟩
theorem rule_4568346432a9_22 (e : Evidence) :
    review check_4568346432a9_22 e = .conflict ↔ conflictFacts check_4568346432a9_22 e :=
  conflict_iff check_4568346432a9_22 e
example : tests check_4568346432a9_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第十七条（节选）　受委托转供电单位、物业小区和其他代收电费单位不得无故对用电人拉闸停电。
直接禁止行为
-/
def check_257d9f1ff3e6_17 : Rule := ⟨.direct, "受委托转供电单位、物业小区和其他代收电费单位", "", "无故对用电人拉闸停电"⟩
theorem rule_257d9f1ff3e6_17 (e : Evidence) :
    review check_257d9f1ff3e6_17 e = .conflict ↔ conflictFacts check_257d9f1ff3e6_17 e :=
  conflict_iff check_257d9f1ff3e6_17 e
example : tests check_257d9f1ff3e6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第十八条（节选）　用电人对其投资建设的用电设施享有产权，任何人不得侵占、破坏。
直接禁止行为
-/
def check_257d9f1ff3e6_18 : Rule := ⟨.direct, "用电人对其投资建设的用电设施享有产权，任何人", "", "侵占、破坏"⟩
theorem rule_257d9f1ff3e6_18 (e : Evidence) :
    review check_257d9f1ff3e6_18 e = .conflict ↔ conflictFacts check_257d9f1ff3e6_18 e :=
  conflict_iff check_257d9f1ff3e6_18 e
example : tests check_257d9f1ff3e6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十五条（节选）　供销合作社理事、财务人员不得担任本社监事。
直接禁止行为
-/
def check_c61d383ebe2d_15 : Rule := ⟨.direct, "供销合作社理事、财务人员", "", "担任本社监事"⟩
theorem rule_c61d383ebe2d_15 (e : Evidence) :
    review check_c61d383ebe2d_15 e = .conflict ↔ conflictFacts check_c61d383ebe2d_15 e :=
  conflict_iff check_c61d383ebe2d_15 e
example : tests check_c61d383ebe2d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十七条（节选）　距水库兴利水位线300米以内陆域不得从事餐饮、住宿等经营活动。
直接禁止行为
-/
def check_396681e8ad0c_17 : Rule := ⟨.direct, "距水库兴利水位线300米以内陆域", "", "从事餐饮、住宿等经营活动"⟩
theorem rule_396681e8ad0c_17 (e : Evidence) :
    review check_396681e8ad0c_17 e = .conflict ↔ conflictFacts check_396681e8ad0c_17 e :=
  conflict_iff check_396681e8ad0c_17 e
example : tests check_396681e8ad0c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十八条（节选）　南湾水库汇水区域内禁止建设制纸浆、印染、染料、制革、电解电镀、炼油、农药以及其他严重污染水环境的企业。
直接禁止行为
-/
def check_396681e8ad0c_18 : Rule := ⟨.direct, "南湾水库汇水区域内", "", "建设制纸浆、印染、染料、制革、电解电镀、炼油、农药以及其他严重污染水环境的企业"⟩
theorem rule_396681e8ad0c_18 (e : Evidence) :
    review check_396681e8ad0c_18 e = .conflict ↔ conflictFacts check_396681e8ad0c_18 e :=
  conflict_iff check_396681e8ad0c_18 e
example : tests check_396681e8ad0c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第十八条（节选）　公安机关和其他执法机关对当事人的同一个违法行为，不得给予两次以上罚款的行政处罚；
直接禁止行为
-/
def check_3cac3d42e318_18 : Rule := ⟨.direct, "公安机关和其他执法机关对当事人的同一个违法行为，", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_3cac3d42e318_18 (e : Evidence) :
    review check_3cac3d42e318_18 e = .conflict ↔ conflictFacts check_3cac3d42e318_18 e :=
  conflict_iff check_3cac3d42e318_18 e
example : tests check_3cac3d42e318_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第四条（节选）　公路、公路用地和公路设施受法律保护，任何单位和个人不得侵占或破坏。
直接禁止行为
-/
def check_23b4da955db5_4 : Rule := ⟨.direct, "公路、公路用地和公路设施受法律保护，任何单位和个人", "", "侵占或破坏"⟩
theorem rule_23b4da955db5_4 (e : Evidence) :
    review check_23b4da955db5_4 e = .conflict ↔ conflictFacts check_23b4da955db5_4 e :=
  conflict_iff check_23b4da955db5_4 e
example : tests check_23b4da955db5_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十六条（节选）　不得移动、涂改和损坏公路标志、测桩、界碑、护栏及其他设施；
直接禁止行为
-/
def check_23b4da955db5_26 : Rule := ⟨.direct, "", "", "移动、涂改和损坏公路标志、测桩、界碑、护栏及其他设施"⟩
theorem rule_23b4da955db5_26 (e : Evidence) :
    review check_23b4da955db5_26 e = .conflict ↔ conflictFacts check_23b4da955db5_26 e :=
  conflict_iff check_23b4da955db5_26 e
example : tests check_23b4da955db5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十七条（节选）　各种履带车和铁轮车不得在铺有路面的公路上行驶。
直接禁止行为
-/
def check_23b4da955db5_27 : Rule := ⟨.direct, "各种履带车和铁轮车", "", "在铺有路面的公路上行驶"⟩
theorem rule_23b4da955db5_27 (e : Evidence) :
    review check_23b4da955db5_27 e = .conflict ↔ conflictFacts check_23b4da955db5_27 e :=
  conflict_iff check_23b4da955db5_27 e
example : tests check_23b4da955db5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十九条（节选）　禁止在公路及公路用地范围内进行集市贸易。
直接禁止行为
-/
def check_23b4da955db5_29 : Rule := ⟨.direct, "", "", "在公路及公路用地范围内进行集市贸易"⟩
theorem rule_23b4da955db5_29 (e : Evidence) :
    review check_23b4da955db5_29 e = .conflict ↔ conflictFacts check_23b4da955db5_29 e :=
  conflict_iff check_23b4da955db5_29 e
example : tests check_23b4da955db5_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十四条（节选）　禁止采取欺骗手段取得养老服务设施建设用地。
直接禁止行为
-/
def check_6c7ad6bbc85f_24 : Rule := ⟨.direct, "", "", "采取欺骗手段取得养老服务设施建设用地"⟩
theorem rule_6c7ad6bbc85f_24 (e : Evidence) :
    review check_6c7ad6bbc85f_24 e = .conflict ↔ conflictFacts check_6c7ad6bbc85f_24 e :=
  conflict_iff check_6c7ad6bbc85f_24 e
example : tests check_6c7ad6bbc85f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三十七条（节选）　禁止利用养老机构的场地、建筑物、服务设施开展与养老服务无关的活动。
直接禁止行为
-/
def check_6c7ad6bbc85f_37 : Rule := ⟨.direct, "", "", "利用养老机构的场地、建筑物、服务设施开展与养老服务无关的活动"⟩
theorem rule_6c7ad6bbc85f_37 (e : Evidence) :
    review check_6c7ad6bbc85f_37 e = .conflict ↔ conflictFacts check_6c7ad6bbc85f_37 e :=
  conflict_iff check_6c7ad6bbc85f_37 e
example : tests check_6c7ad6bbc85f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第八条（节选）　禁止任何单位和个人在农村公路上非法设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_9104310cc12f_8 : Rule := ⟨.direct, "", "", "任何单位和个人在农村公路上非法设卡、收费、罚款和拦截车辆"⟩
theorem rule_9104310cc12f_8 (e : Evidence) :
    review check_9104310cc12f_8 e = .conflict ↔ conflictFacts check_9104310cc12f_8 e :=
  conflict_iff check_9104310cc12f_8 e
example : tests check_9104310cc12f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十七条（节选）　禁止超限车辆在农村公路上行驶。
直接禁止行为
-/
def check_9104310cc12f_47 : Rule := ⟨.direct, "", "", "超限车辆在农村公路上行驶"⟩
theorem rule_9104310cc12f_47 (e : Evidence) :
    review check_9104310cc12f_47 e = .conflict ↔ conflictFacts check_9104310cc12f_47 e :=
  conflict_iff check_9104310cc12f_47 e
example : tests check_9104310cc12f_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第四十二条（节选）　禁止新建国家产业结构调整指导目录和本省国家重点生态功能区产业准入负面清单的限制类项目。
直接禁止行为
-/
def check_8c4887704ab6_42 : Rule := ⟨.direct, "", "", "新建国家产业结构调整指导目录和本省国家重点生态功能区产业准入负面清单的限制类项目"⟩
theorem rule_8c4887704ab6_42 (e : Evidence) :
    review check_8c4887704ab6_42 e = .conflict ↔ conflictFacts check_8c4887704ab6_42 e :=
  conflict_iff check_8c4887704ab6_42 e
example : tests check_8c4887704ab6_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十二条（节选）　经营者不得以财物或者采用其他手段进行贿赂以销售或者购买商品。
直接禁止行为
-/
def check_3f887d66067d_12 : Rule := ⟨.direct, "经营者", "", "以财物或者采用其他手段进行贿赂以销售或者购买商品"⟩
theorem rule_3f887d66067d_12 (e : Evidence) :
    review check_3f887d66067d_12 e = .conflict ↔ conflictFacts check_3f887d66067d_12 e :=
  conflict_iff check_3f887d66067d_12 e
example : tests check_3f887d66067d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十四条（节选）　大众传播媒体不得发布有碍公平竞争的宣传报道。
直接禁止行为
-/
def check_3f887d66067d_14 : Rule := ⟨.direct, "大众传播媒体", "", "发布有碍公平竞争的宣传报道"⟩
theorem rule_3f887d66067d_14 (e : Evidence) :
    review check_3f887d66067d_14 e = .conflict ↔ conflictFacts check_3f887d66067d_14 e :=
  conflict_iff check_3f887d66067d_14 e
example : tests check_3f887d66067d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十条（节选）　经营者不得利用有奖销售推销质次价高的商品。
直接禁止行为
-/
def check_3f887d66067d_20 : Rule := ⟨.direct, "经营者", "", "利用有奖销售推销质次价高的商品"⟩
theorem rule_3f887d66067d_20 (e : Evidence) :
    review check_3f887d66067d_20 e = .conflict ↔ conflictFacts check_3f887d66067d_20 e :=
  conflict_iff check_3f887d66067d_20 e
example : tests check_3f887d66067d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十五条（节选）　经营者在经营活动中，不得实施强买强卖、欺行霸市以及其他方法强迫对方接受不合理的交易条件的行为。
直接禁止行为
-/
def check_3f887d66067d_25 : Rule := ⟨.direct, "经营者在经营活动中，", "", "实施强买强卖、欺行霸市以及其他方法强迫对方接受不合理的交易条件的行为"⟩
theorem rule_3f887d66067d_25 (e : Evidence) :
    review check_3f887d66067d_25 e = .conflict ↔ conflictFacts check_3f887d66067d_25 e :=
  conflict_iff check_3f887d66067d_25 e
example : tests check_3f887d66067d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三条（节选）　禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_88c8522c2377_3 : Rule := ⟨.direct, "", "", "任何形式的家庭暴力"⟩
theorem rule_88c8522c2377_3 (e : Evidence) :
    review check_88c8522c2377_3 e = .conflict ↔ conflictFacts check_88c8522c2377_3 e :=
  conflict_iff check_88c8522c2377_3 e
example : tests check_88c8522c2377_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十四条（节选）　禁止宣扬家庭暴力。
直接禁止行为
-/
def check_88c8522c2377_14 : Rule := ⟨.direct, "", "", "宣扬家庭暴力"⟩
theorem rule_88c8522c2377_14 (e : Evidence) :
    review check_88c8522c2377_14 e = .conflict ↔ conflictFacts check_88c8522c2377_14 e :=
  conflict_iff check_88c8522c2377_14 e
example : tests check_88c8522c2377_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十三条（节选）　司法机关内设的鉴定机构不得面向社会从事有偿鉴定活动。
直接禁止行为
-/
def check_d3a4547c00b5_13 : Rule := ⟨.direct, "司法机关内设的鉴定机构", "", "面向社会从事有偿鉴定活动"⟩
theorem rule_d3a4547c00b5_13 (e : Evidence) :
    review check_d3a4547c00b5_13 e = .conflict ↔ conflictFacts check_d3a4547c00b5_13 e :=
  conflict_iff check_d3a4547c00b5_13 e
example : tests check_d3a4547c00b5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二十八条（节选）　农业投入品生产者、销售者不得拒收其销售的非全生物降解废弃农用薄膜、农业投入品包装废弃物。
直接禁止行为
-/
def check_044d9136fc0b_28 : Rule := ⟨.direct, "农业投入品生产者、销售者", "", "拒收其销售的非全生物降解废弃农用薄膜、农业投入品包装废弃物"⟩
theorem rule_044d9136fc0b_28 (e : Evidence) :
    review check_044d9136fc0b_28 e = .conflict ↔ conflictFacts check_044d9136fc0b_28 e :=
  conflict_iff check_044d9136fc0b_28 e
example : tests check_044d9136fc0b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四十七条（节选）　禁止擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。
擅自行为限制
-/
def check_044d9136fc0b_47 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥"⟩
theorem rule_044d9136fc0b_47 (e : Evidence) :
    review check_044d9136fc0b_47 e = .conflict ↔ conflictFacts check_044d9136fc0b_47 e :=
  conflict_iff check_044d9136fc0b_47 e
example : tests check_044d9136fc0b_47 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十四条（节选）　禁止在土壤中使用重金属含量超标的降阻产品。
直接禁止行为
-/
def check_e299141fd178_24 : Rule := ⟨.direct, "", "", "在土壤中使用重金属含量超标的降阻产品"⟩
theorem rule_e299141fd178_24 (e : Evidence) :
    review check_e299141fd178_24 e = .conflict ↔ conflictFacts check_e299141fd178_24 e :=
  conflict_iff check_e299141fd178_24 e
example : tests check_e299141fd178_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十三条（节选）　禁止在地质遗迹保护区、地质公园范围内建设可能对地质遗迹造成污染或者破坏的建（构）筑物。
直接禁止行为
-/
def check_c9dd69faef50_33 : Rule := ⟨.direct, "", "", "在地质遗迹保护区、地质公园范围内建设可能对地质遗迹造成污染或者破坏的建（构）筑物"⟩
theorem rule_c9dd69faef50_33 (e : Evidence) :
    review check_c9dd69faef50_33 e = .conflict ↔ conflictFacts check_c9dd69faef50_33 e :=
  conflict_iff check_c9dd69faef50_33 e
example : tests check_c9dd69faef50_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十三条（节选）　租赁合同不得违背法律、法规和土地使用权出让合同的约定。
直接禁止行为
-/
def check_169e13b00238_33 : Rule := ⟨.direct, "租赁合同", "", "违背法律、法规和土地使用权出让合同的约定"⟩
theorem rule_169e13b00238_33 (e : Evidence) :
    review check_169e13b00238_33 e = .conflict ↔ conflictFacts check_169e13b00238_33 e :=
  conflict_iff check_169e13b00238_33 e
example : tests check_169e13b00238_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十六条（节选）　抵押合同不得违背法律、法规和土地使用权出让合同的约定。
直接禁止行为
-/
def check_169e13b00238_36 : Rule := ⟨.direct, "抵押合同", "", "违背法律、法规和土地使用权出让合同的约定"⟩
theorem rule_169e13b00238_36 (e : Evidence) :
    review check_169e13b00238_36 e = .conflict ↔ conflictFacts check_169e13b00238_36 e :=
  conflict_iff check_169e13b00238_36 e
example : tests check_169e13b00238_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十条（节选）　对当事人的同一个违法行为，不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_169e13b00238_50 : Rule := ⟨.direct, "对当事人的同一个违法行为，", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_169e13b00238_50 (e : Evidence) :
    review check_169e13b00238_50 e = .conflict ↔ conflictFacts check_169e13b00238_50 e :=
  conflict_iff check_169e13b00238_50 e
example : tests check_169e13b00238_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十三条（节选）　新建、改建、扩建建设工程，不得影响城镇排水与污水处理设施安全。
直接禁止行为
-/
def check_3cca5c803ff5_23 : Rule := ⟨.direct, "新建、改建、扩建建设工程，", "", "影响城镇排水与污水处理设施安全"⟩
theorem rule_3cca5c803ff5_23 (e : Evidence) :
    review check_3cca5c803ff5_23 e = .conflict ↔ conflictFacts check_3cca5c803ff5_23 e :=
  conflict_iff check_3cca5c803ff5_23 e
example : tests check_3cca5c803ff5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十二条（节选）　禁止将再生水用于生活饮用、食品生产、水产养殖、游泳洗浴等影响人身健康的用途。
直接禁止行为
-/
def check_3cca5c803ff5_42 : Rule := ⟨.direct, "", "", "将再生水用于生活饮用、食品生产、水产养殖、游泳洗浴等影响人身健康的用途"⟩
theorem rule_3cca5c803ff5_42 (e : Evidence) :
    review check_3cca5c803ff5_42 e = .conflict ↔ conflictFacts check_3cca5c803ff5_42 e :=
  conflict_iff check_3cca5c803ff5_42 e
example : tests check_3cca5c803ff5_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十六条（节选）　禁止任何单位和个人闲置、荒芜基本农田。
直接禁止行为
-/
def check_f35c2731f1ab_26 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜基本农田"⟩
theorem rule_f35c2731f1ab_26 (e : Evidence) :
    review check_f35c2731f1ab_26 e = .conflict ↔ conflictFacts check_f35c2731f1ab_26 e :=
  conflict_iff check_f35c2731f1ab_26 e
example : tests check_f35c2731f1ab_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五十四条（节选）　禁止向未成年人出售烟酒。
直接禁止行为
-/
def check_d03b0556b916_54 : Rule := ⟨.direct, "", "", "向未成年人出售烟酒"⟩
theorem rule_d03b0556b916_54 (e : Evidence) :
    review check_d03b0556b916_54 e = .conflict ↔ conflictFacts check_d03b0556b916_54 e :=
  conflict_iff check_d03b0556b916_54 e
example : tests check_d03b0556b916_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十六条（节选）　禁止无排污许可证或者违反排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_770015c23e98_16 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证的规定排放大气污染物"⟩
theorem rule_770015c23e98_16 (e : Evidence) :
    review check_770015c23e98_16 e = .conflict ↔ conflictFacts check_770015c23e98_16 e :=
  conflict_iff check_770015c23e98_16 e
example : tests check_770015c23e98_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十一条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_770015c23e98_31 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_770015c23e98_31 (e : Evidence) :
    review check_770015c23e98_31 e = .conflict ↔ conflictFacts check_770015c23e98_31 e :=
  conflict_iff check_770015c23e98_31 e
example : tests check_770015c23e98_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十五条（节选）　禁止生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_770015c23e98_45 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_770015c23e98_45 (e : Evidence) :
    review check_770015c23e98_45 e = .conflict ↔ conflictFacts check_770015c23e98_45 e :=
  conflict_iff check_770015c23e98_45 e
example : tests check_770015c23e98_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十五条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧电子废弃物、油毡、橡胶、塑料、皮革、沥青、垃圾等产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_770015c23e98_55 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧电子废弃物、油毡、橡胶、塑料、皮革、沥青、垃圾等产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_770015c23e98_55 (e : Evidence) :
    review check_770015c23e98_55 e = .conflict ↔ conflictFacts check_770015c23e98_55 e :=
  conflict_iff check_770015c23e98_55 e
example : tests check_770015c23e98_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第六十条（节选）　省、设区的市人民政府依据重污染天气预报信息统一发布预警信息，其他任何单位和个人不得擅自向社会发布。
擅自行为限制
-/
def check_770015c23e98_60 : Rule := ⟨.unilateral, "省、设区的市人民政府依据重污染天气预报信息统一发布预警信息，其他任何单位和个人", "擅自", "向社会发布"⟩
theorem rule_770015c23e98_60 (e : Evidence) :
    review check_770015c23e98_60 e = .conflict ↔ conflictFacts check_770015c23e98_60 e :=
  conflict_iff check_770015c23e98_60 e
example : tests check_770015c23e98_60 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十条（节选）　生产经营单位和个人，不得擅自改变建筑主体、承重结构、布局或者使用性质。
擅自行为限制
-/
def check_7112b0c8b543_20 : Rule := ⟨.unilateral, "生产经营单位和个人，", "擅自", "改变建筑主体、承重结构、布局或者使用性质"⟩
theorem rule_7112b0c8b543_20 (e : Evidence) :
    review check_7112b0c8b543_20 e = .conflict ↔ conflictFacts check_7112b0c8b543_20 e :=
  conflict_iff check_7112b0c8b543_20 e
example : tests check_7112b0c8b543_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十四条（节选）　其他任何组织和个人不得组织朝觐。
直接禁止行为
-/
def check_8ac7202f8442_44 : Rule := ⟨.direct, "其他任何组织和个人", "", "组织朝觐"⟩
theorem rule_8ac7202f8442_44 (e : Evidence) :
    review check_8ac7202f8442_44 e = .conflict ↔ conflictFacts check_8ac7202f8442_44 e :=
  conflict_iff check_8ac7202f8442_44 e
example : tests check_8ac7202f8442_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十七条（节选）　其他组织和个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
直接禁止行为
-/
def check_8ac7202f8442_47 : Rule := ⟨.direct, "其他组织和个人在对外经济、文化等合作、交流活动中", "", "接受附加的宗教条件"⟩
theorem rule_8ac7202f8442_47 (e : Evidence) :
    review check_8ac7202f8442_47 e = .conflict ↔ conflictFacts check_8ac7202f8442_47 e :=
  conflict_iff check_8ac7202f8442_47 e
example : tests check_8ac7202f8442_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十八条（节选）　禁止在宗教院校以外的学校及其他教育培训机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_8ac7202f8442_48 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育培训机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_8ac7202f8442_48 (e : Evidence) :
    review check_8ac7202f8442_48 e = .conflict ↔ conflictFacts check_8ac7202f8442_48 e :=
  conflict_iff check_8ac7202f8442_48 e
example : tests check_8ac7202f8442_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十九条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_e172c3ca7463_39 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_e172c3ca7463_39 (e : Evidence) :
    review check_e172c3ca7463_39 e = .conflict ↔ conflictFacts check_e172c3ca7463_39 e :=
  conflict_iff check_e172c3ca7463_39 e
example : tests check_e172c3ca7463_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十四条（节选）　代表候选人及其近亲属不得主持本选区的投票选举。
直接禁止行为
-/
def check_e172c3ca7463_44 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "主持本选区的投票选举"⟩
theorem rule_e172c3ca7463_44 (e : Evidence) :
    review check_e172c3ca7463_44 e = .conflict ↔ conflictFacts check_e172c3ca7463_44 e :=
  conflict_iff check_e172c3ca7463_44 e
example : tests check_e172c3ca7463_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十五条（节选）　禁止任何单位或个人违法向农产品生产区排放或倾倒有毒有害物质。
直接禁止行为
-/
def check_b94ffa642ef2_15 : Rule := ⟨.direct, "", "", "任何单位或个人违法向农产品生产区排放或倾倒有毒有害物质"⟩
theorem rule_b94ffa642ef2_15 (e : Evidence) :
    review check_b94ffa642ef2_15 e = .conflict ↔ conflictFacts check_b94ffa642ef2_15 e :=
  conflict_iff check_b94ffa642ef2_15 e
example : tests check_b94ffa642ef2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五十二条（节选）　建设单位或者个人不得擅自改变临时建设和临时用地的用途。
擅自行为限制
-/
def check_dfa23be1148e_52 : Rule := ⟨.unilateral, "建设单位或者个人", "擅自", "改变临时建设和临时用地的用途"⟩
theorem rule_dfa23be1148e_52 (e : Evidence) :
    review check_dfa23be1148e_52 e = .conflict ↔ conflictFacts check_dfa23be1148e_52 e :=
  conflict_iff check_dfa23be1148e_52 e
example : tests check_dfa23be1148e_52 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十六条（节选）　禁止拐卖、绑架妇女；
直接禁止行为
-/
def check_cdbfca7e26ee_26 : Rule := ⟨.direct, "", "", "拐卖、绑架妇女"⟩
theorem rule_cdbfca7e26ee_26 (e : Evidence) :
    review check_cdbfca7e26ee_26 e = .conflict ↔ conflictFacts check_cdbfca7e26ee_26 e :=
  conflict_iff check_cdbfca7e26ee_26 e
example : tests check_cdbfca7e26ee_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十七条（节选）　禁止通过亵渎女性身体和性别特征作商品推销广告和消费引导。
直接禁止行为
-/
def check_cdbfca7e26ee_27 : Rule := ⟨.direct, "", "", "通过亵渎女性身体和性别特征作商品推销广告和消费引导"⟩
theorem rule_cdbfca7e26ee_27 (e : Evidence) :
    review check_cdbfca7e26ee_27 e = .conflict ↔ conflictFacts check_cdbfca7e26ee_27 e :=
  conflict_iff check_cdbfca7e26ee_27 e
example : tests check_cdbfca7e26ee_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十九条（节选）　禁止对妇女实施任何形式的家庭暴力。
直接禁止行为
-/
def check_cdbfca7e26ee_29 : Rule := ⟨.direct, "", "", "对妇女实施任何形式的家庭暴力"⟩
theorem rule_cdbfca7e26ee_29 (e : Evidence) :
    review check_cdbfca7e26ee_29 e = .conflict ↔ conflictFacts check_cdbfca7e26ee_29 e :=
  conflict_iff check_cdbfca7e26ee_29 e
example : tests check_cdbfca7e26ee_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十三条（节选）　归侨、侨眷申请出境，各单位不得作出损害其权益的规定。
直接禁止行为
-/
def check_89606e9ec8ea_23 : Rule := ⟨.direct, "归侨、侨眷申请出境，各单位", "", "作出损害其权益的规定"⟩
theorem rule_89606e9ec8ea_23 (e : Evidence) :
    review check_89606e9ec8ea_23 e = .conflict ↔ conflictFacts check_89606e9ec8ea_23 e :=
  conflict_iff check_89606e9ec8ea_23 e
example : tests check_89606e9ec8ea_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四十五条（节选）　招标人不得选择中标候选人以外的投标人中标。
直接禁止行为
-/
def check_25a91bd07b24_45 : Rule := ⟨.direct, "招标人", "", "选择中标候选人以外的投标人中标"⟩
theorem rule_25a91bd07b24_45 (e : Evidence) :
    review check_25a91bd07b24_45 e = .conflict ↔ conflictFacts check_25a91bd07b24_45 e :=
  conflict_iff check_25a91bd07b24_45 e
example : tests check_25a91bd07b24_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十条（节选）　招标人也不得要求中标人转让中标项目或者将中标项目肢解后向他人转让、分包。
直接禁止行为
-/
def check_25a91bd07b24_50 : Rule := ⟨.direct, "招标人也", "", "要求中标人转让中标项目或者将中标项目肢解后向他人转让、分包"⟩
theorem rule_25a91bd07b24_50 (e : Evidence) :
    review check_25a91bd07b24_50 e = .conflict ↔ conflictFacts check_25a91bd07b24_50 e :=
  conflict_iff check_25a91bd07b24_50 e
example : tests check_25a91bd07b24_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第九条（节选）　被取消教师资格的自取消之日起五年内不得申请教师资格。
直接禁止行为
-/
def check_4b1068a9293d_9 : Rule := ⟨.direct, "被取消教师资格的自取消之日起五年内", "", "申请教师资格"⟩
theorem rule_4b1068a9293d_9 (e : Evidence) :
    review check_4b1068a9293d_9 e = .conflict ↔ conflictFacts check_4b1068a9293d_9 e :=
  conflict_iff check_4b1068a9293d_9 e
example : tests check_4b1068a9293d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十二条（节选）　正常晋资不得冲销浮动工资和浮动后固定的工资。
直接禁止行为
-/
def check_4b1068a9293d_22 : Rule := ⟨.direct, "正常晋资", "", "冲销浮动工资和浮动后固定的工资"⟩
theorem rule_4b1068a9293d_22 (e : Evidence) :
    review check_4b1068a9293d_22 e = .conflict ↔ conflictFacts check_4b1068a9293d_22 e :=
  conflict_iff check_4b1068a9293d_22 e
example : tests check_4b1068a9293d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十五条（节选）　安装、使用消防和避雷设施不得对文物造成损坏。
直接禁止行为
-/
def check_25ba3f7da0ea_25 : Rule := ⟨.direct, "安装、使用消防和避雷设施", "", "对文物造成损坏"⟩
theorem rule_25ba3f7da0ea_25 (e : Evidence) :
    review check_25ba3f7da0ea_25 e = .conflict ↔ conflictFacts check_25ba3f7da0ea_25 e :=
  conflict_iff check_25ba3f7da0ea_25 e
example : tests check_25ba3f7da0ea_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十八条（节选）　国有文物收藏单位不得与非国有文物收藏单位交换馆藏文物。
直接禁止行为
-/
def check_25ba3f7da0ea_38 : Rule := ⟨.direct, "国有文物收藏单位", "", "与非国有文物收藏单位交换馆藏文物"⟩
theorem rule_25ba3f7da0ea_38 (e : Evidence) :
    review check_25ba3f7da0ea_38 e = .conflict ↔ conflictFacts check_25ba3f7da0ea_38 e :=
  conflict_iff check_25ba3f7da0ea_38 e
example : tests check_25ba3f7da0ea_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十三条（节选）　严禁采伐名胜古迹和革命纪念地的林木、自然保护区的森林。
直接禁止行为
-/
def check_e22dfacb51db_13 : Rule := ⟨.direct, "", "", "采伐名胜古迹和革命纪念地的林木、自然保护区的森林"⟩
theorem rule_e22dfacb51db_13 (e : Evidence) :
    review check_e22dfacb51db_13 e = .conflict ↔ conflictFacts check_e22dfacb51db_13 e :=
  conflict_iff check_e22dfacb51db_13 e
example : tests check_e22dfacb51db_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十三条（节选）　禁止擅自进入森林和野生动物自然保护地采集标本、狩猎、采矿、采砂、垦植、放牧。
擅自行为限制
-/
def check_e22dfacb51db_23 : Rule := ⟨.unilateral, "", "擅自", "进入森林和野生动物自然保护地采集标本、狩猎、采矿、采砂、垦植、放牧"⟩
theorem rule_e22dfacb51db_23 (e : Evidence) :
    review check_e22dfacb51db_23 e = .conflict ↔ conflictFacts check_e22dfacb51db_23 e :=
  conflict_iff check_e22dfacb51db_23 e
example : tests check_e22dfacb51db_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十五条（节选）　禁止毁林开垦和毁林采石、采砂、采土、采种、采脂、砍柴及其他毁林行为。
直接禁止行为
-/
def check_e22dfacb51db_25 : Rule := ⟨.direct, "", "", "毁林开垦和毁林采石、采砂、采土、采种、采脂、砍柴及其他毁林行为"⟩
theorem rule_e22dfacb51db_25 (e : Evidence) :
    review check_e22dfacb51db_25 e = .conflict ↔ conflictFacts check_e22dfacb51db_25 e :=
  conflict_iff check_e22dfacb51db_25 e
example : tests check_e22dfacb51db_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十条（节选）　在封山育林区域内，禁止放牧和采土、采砂、采石及其他采掘行为。
直接禁止行为
-/
def check_e22dfacb51db_30 : Rule := ⟨.direct, "在封山育林区域内，", "", "放牧和采土、采砂、采石及其他采掘行为"⟩
theorem rule_e22dfacb51db_30 (e : Evidence) :
    review check_e22dfacb51db_30 e = .conflict ↔ conflictFacts check_e22dfacb51db_30 e :=
  conflict_iff check_e22dfacb51db_30 e
example : tests check_e22dfacb51db_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十条（节选）　禁止弄虚作假、以欺骗手段骗取林木采伐许可证。
直接禁止行为
-/
def check_e22dfacb51db_40 : Rule := ⟨.direct, "", "", "弄虚作假、以欺骗手段骗取林木采伐许可证"⟩
theorem rule_e22dfacb51db_40 (e : Evidence) :
    review check_e22dfacb51db_40 e = .conflict ↔ conflictFacts check_e22dfacb51db_40 e :=
  conflict_iff check_e22dfacb51db_40 e
example : tests check_e22dfacb51db_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第八条（节选）　残疾人的亲属及监护人不得虐待和遗弃残疾人。
直接禁止行为
-/
def check_69a281abd2c7_8 : Rule := ⟨.direct, "残疾人的亲属及监护人", "", "虐待和遗弃残疾人"⟩
theorem rule_69a281abd2c7_8 (e : Evidence) :
    review check_69a281abd2c7_8 e = .conflict ↔ conflictFacts check_69a281abd2c7_8 e :=
  conflict_iff check_69a281abd2c7_8 e
example : tests check_69a281abd2c7_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十七条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_2b68b592b27e_17 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_2b68b592b27e_17 (e : Evidence) :
    review check_2b68b592b27e_17 e = .conflict ↔ conflictFacts check_2b68b592b27e_17 e :=
  conflict_iff check_2b68b592b27e_17 e
example : tests check_2b68b592b27e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十二条（节选）　任何单位和个人引水、蓄水、排水或在水域兴建其他工程，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_3241d34b8d9a_12 : Rule := ⟨.direct, "任何单位和个人引水、蓄水、排水或在水域兴建其他工程，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_3241d34b8d9a_12 (e : Evidence) :
    review check_3241d34b8d9a_12 e = .conflict ↔ conflictFacts check_3241d34b8d9a_12 e :=
  conflict_iff check_3241d34b8d9a_12 e
example : tests check_3241d34b8d9a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十四条（节选）　建设单位不得委托无证单位承担矿山建设工程设计和施工。
直接禁止行为
-/
def check_6ecc53321c72_14 : Rule := ⟨.direct, "建设单位", "", "委托无证单位承担矿山建设工程设计和施工"⟩
theorem rule_6ecc53321c72_14 (e : Evidence) :
    review check_6ecc53321c72_14 e = .conflict ↔ conflictFacts check_6ecc53321c72_14 e :=
  conflict_iff check_6ecc53321c72_14 e
example : tests check_6ecc53321c72_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第四条（节选）　农业、林业行政主管部门及其工作人员、种子管理机构及其工作人员不得参与和从事种子生产、经营活动。
直接禁止行为
-/
def check_58f859f8a158_4 : Rule := ⟨.direct, "农业、林业行政主管部门及其工作人员、种子管理机构及其工作人员", "", "参与和从事种子生产、经营活动"⟩
theorem rule_58f859f8a158_4 (e : Evidence) :
    review check_58f859f8a158_4 e = .conflict ↔ conflictFacts check_58f859f8a158_4 e :=
  conflict_iff check_58f859f8a158_4 e
example : tests check_58f859f8a158_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十九条（节选）　不得重复抽查。
直接禁止行为
-/
def check_58f859f8a158_19 : Rule := ⟨.direct, "", "", "重复抽查"⟩
theorem rule_58f859f8a158_19 (e : Evidence) :
    review check_58f859f8a158_19 e = .conflict ↔ conflictFacts check_58f859f8a158_19 e :=
  conflict_iff check_58f859f8a158_19 e
example : tests check_58f859f8a158_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十一条（节选）　禁止非法出售、收购、利用野生动物及其制品。
直接禁止行为
-/
def check_e509b97f3bfb_21 : Rule := ⟨.direct, "", "", "非法出售、收购、利用野生动物及其制品"⟩
theorem rule_e509b97f3bfb_21 (e : Evidence) :
    review check_e509b97f3bfb_21 e = .conflict ↔ conflictFacts check_e509b97f3bfb_21 e :=
  conflict_iff check_e509b97f3bfb_21 e
example : tests check_e509b97f3bfb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十五条（节选）　对同一违法行为不得作重复处罚。
直接禁止行为
-/
def check_e509b97f3bfb_35 : Rule := ⟨.direct, "对同一违法行为", "", "作重复处罚"⟩
theorem rule_e509b97f3bfb_35 (e : Evidence) :
    review check_e509b97f3bfb_35 e = .conflict ↔ conflictFacts check_e509b97f3bfb_35 e :=
  conflict_iff check_e509b97f3bfb_35 e
example : tests check_e509b97f3bfb_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第八条（节选）　依法划定的规划保留区内不得新建、改建、扩建与防洪工程无关的工矿工程设施；
直接禁止行为
-/
def check_2c856d295ec0_8 : Rule := ⟨.direct, "依法划定的规划保留区内", "", "新建、改建、扩建与防洪工程无关的工矿工程设施"⟩
theorem rule_2c856d295ec0_8 (e : Evidence) :
    review check_2c856d295ec0_8 e = .conflict ↔ conflictFacts check_2c856d295ec0_8 e :=
  conflict_iff check_2c856d295ec0_8 e
example : tests check_2c856d295ec0_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十九条（节选）　禁止擅自在黄河干支流河道管理范围内设置砂场、堆积砂石或者废弃物；
擅自行为限制
-/
def check_4cc19201a494_39 : Rule := ⟨.unilateral, "", "擅自", "在黄河干支流河道管理范围内设置砂场、堆积砂石或者废弃物"⟩
theorem rule_4cc19201a494_39 (e : Evidence) :
    review check_4cc19201a494_39 e = .conflict ↔ conflictFacts check_4cc19201a494_39 e :=
  conflict_iff check_4cc19201a494_39 e
example : tests check_4cc19201a494_39 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十六条（节选）　在取得探矿权的勘查作业区范围内不得设置新的探矿权和采矿权。
直接禁止行为
-/
def check_82a48a07c49f_16 : Rule := ⟨.direct, "在取得探矿权的勘查作业区范围内", "", "设置新的探矿权和采矿权"⟩
theorem rule_82a48a07c49f_16 (e : Evidence) :
    review check_82a48a07c49f_16 e = .conflict ↔ conflictFacts check_82a48a07c49f_16 e :=
  conflict_iff check_82a48a07c49f_16 e
example : tests check_82a48a07c49f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十六条（节选）　严禁国家机关和参照实行国家公务员制度的单位及其工作人员以各种方式办矿或参与办矿牟取利益。
直接禁止行为
-/
def check_82a48a07c49f_26 : Rule := ⟨.direct, "", "", "国家机关和参照实行国家公务员制度的单位及其工作人员以各种方式办矿或参与办矿牟取利益"⟩
theorem rule_82a48a07c49f_26 (e : Evidence) :
    review check_82a48a07c49f_26 e = .conflict ↔ conflictFacts check_82a48a07c49f_26 e :=
  conflict_iff check_82a48a07c49f_26 e
example : tests check_82a48a07c49f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十七条（节选）　承包人、承租人不得转包、转租。
直接禁止行为
-/
def check_82a48a07c49f_37 : Rule := ⟨.direct, "承包人、承租人", "", "转包、转租"⟩
theorem rule_82a48a07c49f_37 (e : Evidence) :
    review check_82a48a07c49f_37 e = .conflict ↔ conflictFacts check_82a48a07c49f_37 e :=
  conflict_iff check_82a48a07c49f_37 e
example : tests check_82a48a07c49f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十四条（节选）　禁止在行洪的沟壑、滩地、岸坡堆放或贮存矿石、废碴和尾矿。
直接禁止行为
-/
def check_82a48a07c49f_44 : Rule := ⟨.direct, "", "", "在行洪的沟壑、滩地、岸坡堆放或贮存矿石、废碴和尾矿"⟩
theorem rule_82a48a07c49f_44 (e : Evidence) :
    review check_82a48a07c49f_44 e = .conflict ↔ conflictFacts check_82a48a07c49f_44 e :=
  conflict_iff check_82a48a07c49f_44 e
example : tests check_82a48a07c49f_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十条（节选）　禁止使用带有侮辱少数民族性质的称谓、地名；
直接禁止行为
-/
def check_07f843d22685_10 : Rule := ⟨.direct, "", "", "使用带有侮辱少数民族性质的称谓、地名"⟩
theorem rule_07f843d22685_10 (e : Evidence) :
    review check_07f843d22685_10 e = .conflict ↔ conflictFacts check_07f843d22685_10 e :=
  conflict_iff check_07f843d22685_10 e
example : tests check_07f843d22685_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十三条（节选）　民族乡（镇）一经建立，不得随意撤销或合并。
直接禁止行为
-/
def check_07f843d22685_13 : Rule := ⟨.direct, "民族乡（镇）一经建立，", "", "随意撤销或合并"⟩
theorem rule_07f843d22685_13 (e : Evidence) :
    review check_07f843d22685_13 e = .conflict ↔ conflictFacts check_07f843d22685_13 e :=
  conflict_iff check_07f843d22685_13 e
example : tests check_07f843d22685_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十三条（节选）　清真牌证不得转让、借用或伪造。
直接禁止行为
-/
def check_07f843d22685_43 : Rule := ⟨.direct, "清真牌证", "", "转让、借用或伪造"⟩
theorem rule_07f843d22685_43 (e : Evidence) :
    review check_07f843d22685_43 e = .conflict ↔ conflictFacts check_07f843d22685_43 e :=
  conflict_iff check_07f843d22685_43 e
example : tests check_07f843d22685_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十八条（节选）　任何组织和个人不得侵占、挪用、任意调拨工会财产、经费和各级人民政府、用人单位拨给工会使用的不动产；
直接禁止行为
-/
def check_7ed7c9915be5_38 : Rule := ⟨.direct, "任何组织和个人", "", "侵占、挪用、任意调拨工会财产、经费和各级人民政府、用人单位拨给工会使用的不动产"⟩
theorem rule_7ed7c9915be5_38 (e : Evidence) :
    review check_7ed7c9915be5_38 e = .conflict ↔ conflictFacts check_7ed7c9915be5_38 e :=
  conflict_iff check_7ed7c9915be5_38 e
example : tests check_7ed7c9915be5_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第四十三条（节选）　禁止任何单位和个人干扰、妨害广播电视节目制作、发射、传送、接收和监测活动。
直接禁止行为
-/
def check_ea0cb3dc4372_43 : Rule := ⟨.direct, "", "", "任何单位和个人干扰、妨害广播电视节目制作、发射、传送、接收和监测活动"⟩
theorem rule_ea0cb3dc4372_43 (e : Evidence) :
    review check_ea0cb3dc4372_43 e = .conflict ↔ conflictFacts check_ea0cb3dc4372_43 e :=
  conflict_iff check_ea0cb3dc4372_43 e
example : tests check_ea0cb3dc4372_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第四十四条（节选）　广播电视工作人员依法从事广播电视活动受法律保护，任何单位和个人不得非法干涉和阻碍。
直接禁止行为
-/
def check_ea0cb3dc4372_44 : Rule := ⟨.direct, "广播电视工作人员依法从事广播电视活动受法律保护，任何单位和个人", "", "非法干涉和阻碍"⟩
theorem rule_ea0cb3dc4372_44 (e : Evidence) :
    review check_ea0cb3dc4372_44 e = .conflict ↔ conflictFacts check_ea0cb3dc4372_44 e :=
  conflict_iff check_ea0cb3dc4372_44 e
example : tests check_ea0cb3dc4372_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十二条（节选）　对当事人的同一个违法行为，不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_ea0cb3dc4372_52 : Rule := ⟨.direct, "对当事人的同一个违法行为，", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_ea0cb3dc4372_52 (e : Evidence) :
    review check_ea0cb3dc4372_52 e = .conflict ↔ conflictFacts check_ea0cb3dc4372_52 e :=
  conflict_iff check_ea0cb3dc4372_52 e
example : tests check_ea0cb3dc4372_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十条（节选）　禁止建设单位为规避申请领取施工许可证将建设工程项目分解为若干限额以下的工程项目。
直接禁止行为
-/
def check_7e283fb819b8_10 : Rule := ⟨.direct, "", "", "建设单位为规避申请领取施工许可证将建设工程项目分解为若干限额以下的工程项目"⟩
theorem rule_7e283fb819b8_10 (e : Evidence) :
    review check_7e283fb819b8_10 e = .conflict ↔ conflictFacts check_7e283fb819b8_10 e :=
  conflict_iff check_7e283fb819b8_10 e
example : tests check_7e283fb819b8_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十四条（节选）　禁止承包单位将工程分包给不具备相应资质条件的单位。
直接禁止行为
-/
def check_7e283fb819b8_14 : Rule := ⟨.direct, "", "", "承包单位将工程分包给不具备相应资质条件的单位"⟩
theorem rule_7e283fb819b8_14 (e : Evidence) :
    review check_7e283fb819b8_14 e = .conflict ↔ conflictFacts check_7e283fb819b8_14 e :=
  conflict_iff check_7e283fb819b8_14 e
example : tests check_7e283fb819b8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十三条（节选）　项目管理单位不得与承包企业具有利害关系。
直接禁止行为
-/
def check_7e283fb819b8_23 : Rule := ⟨.direct, "项目管理单位", "", "与承包企业具有利害关系"⟩
theorem rule_7e283fb819b8_23 (e : Evidence) :
    review check_7e283fb819b8_23 e = .conflict ↔ conflictFacts check_7e283fb819b8_23 e :=
  conflict_iff check_7e283fb819b8_23 e
example : tests check_7e283fb819b8_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二十一条（节选）　建设单位不得要求施工单位在工程上使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件。
直接禁止行为
-/
def check_904001405ac8_21 : Rule := ⟨.direct, "建设单位", "", "要求施工单位在工程上使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件"⟩
theorem rule_904001405ac8_21 (e : Evidence) :
    review check_904001405ac8_21 e = .conflict ↔ conflictFacts check_904001405ac8_21 e :=
  conflict_iff check_904001405ac8_21 e
example : tests check_904001405ac8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二十二条（节选）　勘察、设计单位不得伪造、涂改、买卖、出借、借用资质证书和设计图签、图章、执业证章。
直接禁止行为
-/
def check_904001405ac8_22 : Rule := ⟨.direct, "勘察、设计单位", "", "伪造、涂改、买卖、出借、借用资质证书和设计图签、图章、执业证章"⟩
theorem rule_904001405ac8_22 (e : Evidence) :
    review check_904001405ac8_22 e = .conflict ↔ conflictFacts check_904001405ac8_22 e :=
  conflict_iff check_904001405ac8_22 e
example : tests check_904001405ac8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第九条（节选）　禁止提供虚假技术和虚假技术信息。
直接禁止行为
-/
def check_d08c58887238_9 : Rule := ⟨.direct, "", "", "提供虚假技术和虚假技术信息"⟩
theorem rule_d08c58887238_9 (e : Evidence) :
    review check_d08c58887238_9 e = .conflict ↔ conflictFacts check_d08c58887238_9 e :=
  conflict_iff check_d08c58887238_9 e
example : tests check_d08c58887238_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十八条（节选）　对当事人的同一个违法行为不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_d08c58887238_28 : Rule := ⟨.direct, "对当事人的同一个违法行为", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_d08c58887238_28 (e : Evidence) :
    review check_d08c58887238_28 e = .conflict ↔ conflictFacts check_d08c58887238_28 e :=
  conflict_iff check_d08c58887238_28 e
example : tests check_d08c58887238_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十五条（节选）　被授权的审计机关不得再将该政府投资建设项目授权或者委托其他单位审计。
直接禁止行为
-/
def check_53c7c4463d2e_15 : Rule := ⟨.direct, "被授权的审计机关", "", "再将该政府投资建设项目授权或者委托其他单位审计"⟩
theorem rule_53c7c4463d2e_15 (e : Evidence) :
    review check_53c7c4463d2e_15 e = .conflict ↔ conflictFacts check_53c7c4463d2e_15 e :=
  conflict_iff check_53c7c4463d2e_15 e
example : tests check_53c7c4463d2e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十六条（节选）　委托审计费用由委托方负责支付，受委托方不得向被审计单位收取或变相收取任何费用。
直接禁止行为
-/
def check_53c7c4463d2e_16 : Rule := ⟨.direct, "委托审计费用由委托方负责支付，受委托方", "", "向被审计单位收取或变相收取任何费用"⟩
theorem rule_53c7c4463d2e_16 (e : Evidence) :
    review check_53c7c4463d2e_16 e = .conflict ↔ conflictFacts check_53c7c4463d2e_16 e :=
  conflict_iff check_53c7c4463d2e_16 e
example : tests check_53c7c4463d2e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十一条（节选）　征收单位不得以任何形式将政府非税收入自行交付上级部门或者拨付下级部门。
直接禁止行为
-/
def check_f9862573d194_21 : Rule := ⟨.direct, "征收单位", "", "以任何形式将政府非税收入自行交付上级部门或者拨付下级部门"⟩
theorem rule_f9862573d194_21 (e : Evidence) :
    review check_f9862573d194_21 e = .conflict ↔ conflictFacts check_f9862573d194_21 e :=
  conflict_iff check_f9862573d194_21 e
example : tests check_f9862573d194_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三十条（节选）　政府非税收入票据由省财政部门依法确定的印制企业印制，其他任何单位和个人不得印制政府非税收入票据。
直接禁止行为
-/
def check_f9862573d194_30 : Rule := ⟨.direct, "政府非税收入票据由省财政部门依法确定的印制企业印制，其他任何单位和个人", "", "印制政府非税收入票据"⟩
theorem rule_f9862573d194_30 (e : Evidence) :
    review check_f9862573d194_30 e = .conflict ↔ conflictFacts check_f9862573d194_30 e :=
  conflict_iff check_f9862573d194_30 e
example : tests check_f9862573d194_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十二条（节选）　数据资源开发者对其开发的数字技术和数据产品依法享有知识产权，任何单位和个人不得非法侵占、使用。
直接禁止行为
-/
def check_377cd21f679c_22 : Rule := ⟨.direct, "数据资源开发者对其开发的数字技术和数据产品依法享有知识产权，任何单位和个人", "", "非法侵占、使用"⟩
theorem rule_377cd21f679c_22 (e : Evidence) :
    review check_377cd21f679c_22 e = .conflict ↔ conflictFacts check_377cd21f679c_22 e :=
  conflict_iff check_377cd21f679c_22 e
example : tests check_377cd21f679c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十条（节选）　在潞简王墓保护范围内，不得建造与潞简王墓保护无关的建筑物、构筑物。
直接禁止行为
-/
def check_380f58847a3a_10 : Rule := ⟨.direct, "在潞简王墓保护范围内，", "", "建造与潞简王墓保护无关的建筑物、构筑物"⟩
theorem rule_380f58847a3a_10 (e : Evidence) :
    review check_380f58847a3a_10 e = .conflict ↔ conflictFacts check_380f58847a3a_10 e :=
  conflict_iff check_380f58847a3a_10 e
example : tests check_380f58847a3a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十一条（节选）　在潞简王墓建设控制地带内不得建设风格、高度、体量、色调等与潞简王墓环境风貌不相协调的建筑物、构筑物。
直接禁止行为
-/
def check_380f58847a3a_11 : Rule := ⟨.direct, "在潞简王墓建设控制地带内", "", "建设风格、高度、体量、色调等与潞简王墓环境风貌不相协调的建筑物、构筑物"⟩
theorem rule_380f58847a3a_11 (e : Evidence) :
    review check_380f58847a3a_11 e = .conflict ↔ conflictFacts check_380f58847a3a_11 e :=
  conflict_iff check_380f58847a3a_11 e
example : tests check_380f58847a3a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十二条（节选）　未成年人的父母分居或者离婚的，任何一方不得拒绝或者怠于履行家庭教育和抚养的责任。
直接禁止行为
-/
def check_fdb00678f43a_12 : Rule := ⟨.direct, "未成年人的父母分居或者离婚的，任何一方", "", "拒绝或者怠于履行家庭教育和抚养的责任"⟩
theorem rule_fdb00678f43a_12 (e : Evidence) :
    review check_fdb00678f43a_12 e = .conflict ↔ conflictFacts check_fdb00678f43a_12 e :=
  conflict_iff check_fdb00678f43a_12 e
example : tests check_fdb00678f43a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十条（节选）　学校周边二百米、幼儿园周边一定范围内不得设置营业性娱乐场所、酒吧、文身服务场所、互联网上网服务营业场所等不适宜未成年人活动的场所。
直接禁止行为
-/
def check_fdb00678f43a_30 : Rule := ⟨.direct, "学校周边二百米、幼儿园周边一定范围内", "", "设置营业性娱乐场所、酒吧、文身服务场所、互联网上网服务营业场所等不适宜未成年人活动的场所"⟩
theorem rule_fdb00678f43a_30 (e : Evidence) :
    review check_fdb00678f43a_30 e = .conflict ↔ conflictFacts check_fdb00678f43a_30 e :=
  conflict_iff check_fdb00678f43a_30 e
example : tests check_fdb00678f43a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十七条（节选）　森林植被恢复费实行专款专用，不得挪作他用。
直接禁止行为
-/
def check_d27e3fa95473_27 : Rule := ⟨.direct, "森林植被恢复费实行专款专用，", "", "挪作他用"⟩
theorem rule_d27e3fa95473_27 (e : Evidence) :
    review check_d27e3fa95473_27 e = .conflict ↔ conflictFacts check_d27e3fa95473_27 e :=
  conflict_iff check_d27e3fa95473_27 e
example : tests check_d27e3fa95473_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十三条（节选）　承担地方标准起草工作的人员不得参与该标准相关的技术审查。
直接禁止行为
-/
def check_e1751eec006a_13 : Rule := ⟨.direct, "承担地方标准起草工作的人员", "", "参与该标准相关的技术审查"⟩
theorem rule_e1751eec006a_13 (e : Evidence) :
    review check_e1751eec006a_13 e = .conflict ↔ conflictFacts check_e1751eec006a_13 e :=
  conflict_iff check_e1751eec006a_13 e
example : tests check_e1751eec006a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十四条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_e1751eec006a_24 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_e1751eec006a_24 (e : Evidence) :
    review check_e1751eec006a_24 e = .conflict ↔ conflictFacts check_e1751eec006a_24 e :=
  conflict_iff check_e1751eec006a_24 e
example : tests check_e1751eec006a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十条（节选）　农村的公益性墓地不得对本村村民以外的其他人员提供墓穴用地。
直接禁止行为
-/
def check_64bafba1d763_10 : Rule := ⟨.direct, "农村的公益性墓地", "", "对本村村民以外的其他人员提供墓穴用地"⟩
theorem rule_64bafba1d763_10 (e : Evidence) :
    review check_64bafba1d763_10 e = .conflict ↔ conflictFacts check_64bafba1d763_10 e :=
  conflict_iff check_64bafba1d763_10 e
example : tests check_64bafba1d763_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十二条（节选）　公墓不得一次性收取超过二十年的墓穴管理费。
直接禁止行为
-/
def check_64bafba1d763_12 : Rule := ⟨.direct, "公墓", "", "一次性收取超过二十年的墓穴管理费"⟩
theorem rule_64bafba1d763_12 (e : Evidence) :
    review check_64bafba1d763_12 e = .conflict ↔ conflictFacts check_64bafba1d763_12 e :=
  conflict_iff check_64bafba1d763_12 e
example : tests check_64bafba1d763_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十七条（节选）　禁止任何单位和个人转让和非法买卖墓地、墓穴。
直接禁止行为
-/
def check_64bafba1d763_27 : Rule := ⟨.direct, "", "", "任何单位和个人转让和非法买卖墓地、墓穴"⟩
theorem rule_64bafba1d763_27 (e : Evidence) :
    review check_64bafba1d763_27 e = .conflict ↔ conflictFacts check_64bafba1d763_27 e :=
  conflict_iff check_64bafba1d763_27 e
example : tests check_64bafba1d763_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十四条（节选）　禁止制造、销售冥币、纸扎实物等封建迷信的殡葬用品。
直接禁止行为
-/
def check_64bafba1d763_34 : Rule := ⟨.direct, "", "", "制造、销售冥币、纸扎实物等封建迷信的殡葬用品"⟩
theorem rule_64bafba1d763_34 (e : Evidence) :
    review check_64bafba1d763_34 e = .conflict ↔ conflictFacts check_64bafba1d763_34 e :=
  conflict_iff check_64bafba1d763_34 e
example : tests check_64bafba1d763_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十五条（节选）　禁止在丧事活动中使用封建迷信用品和从事定阴阳、看风水等封建迷信活动。
直接禁止行为
-/
def check_64bafba1d763_35 : Rule := ⟨.direct, "", "", "在丧事活动中使用封建迷信用品和从事定阴阳、看风水等封建迷信活动"⟩
theorem rule_64bafba1d763_35 (e : Evidence) :
    review check_64bafba1d763_35 e = .conflict ↔ conflictFacts check_64bafba1d763_35 e :=
  conflict_iff check_64bafba1d763_35 e
example : tests check_64bafba1d763_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十四条（节选）　严禁采用技术手段对胎儿进行性别鉴定。
直接禁止行为
-/
def check_e2026acef7d8_14 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行性别鉴定"⟩
theorem rule_e2026acef7d8_14 (e : Evidence) :
    review check_e2026acef7d8_14 e = .conflict ↔ conflictFacts check_e2026acef7d8_14 e :=
  conflict_iff check_e2026acef7d8_14 e
example : tests check_e2026acef7d8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十四条（节选）　在机场净空保护区域内禁止升放影响飞行安全的气球、孔明灯和其他升空物体。
直接禁止行为
-/
def check_4f52c375c26f_14 : Rule := ⟨.direct, "在机场净空保护区域内", "", "升放影响飞行安全的气球、孔明灯和其他升空物体"⟩
theorem rule_4f52c375c26f_14 (e : Evidence) :
    review check_4f52c375c26f_14 e = .conflict ↔ conflictFacts check_4f52c375c26f_14 e :=
  conflict_iff check_4f52c375c26f_14 e
example : tests check_4f52c375c26f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第九条（节选）　其他任何组织或者个人不得以任何形式向社会发布气象预报预警。
直接禁止行为
-/
def check_f6cfb5b52b2d_9 : Rule := ⟨.direct, "其他任何组织或者个人", "", "以任何形式向社会发布气象预报预警"⟩
theorem rule_f6cfb5b52b2d_9 (e : Evidence) :
    review check_f6cfb5b52b2d_9 e = .conflict ↔ conflictFacts check_f6cfb5b52b2d_9 e :=
  conflict_iff check_f6cfb5b52b2d_9 e
example : tests check_f6cfb5b52b2d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十五条（节选）　禁止向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_59572cad7cb7_45 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_59572cad7cb7_45 (e : Evidence) :
    review check_59572cad7cb7_45 e = .conflict ↔ conflictFacts check_59572cad7cb7_45 e :=
  conflict_iff check_59572cad7cb7_45 e
example : tests check_59572cad7cb7_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第五十一条（节选）　在饮用水水源准保护区内禁止新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_59572cad7cb7_51 : Rule := ⟨.direct, "在饮用水水源准保护区内", "", "新建、扩建对水体污染严重的建设项目"⟩
theorem rule_59572cad7cb7_51 (e : Evidence) :
    review check_59572cad7cb7_51 e = .conflict ↔ conflictFacts check_59572cad7cb7_51 e :=
  conflict_iff check_59572cad7cb7_51 e
example : tests check_59572cad7cb7_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十条（节选）　禁止在毗邻江河、湖泊、水库、运河、渠道、湿地、坑塘的区域和蓄滞洪区内建设垃圾处理场、堆放场和垃圾处理设施；
直接禁止行为
-/
def check_59572cad7cb7_60 : Rule := ⟨.direct, "", "", "在毗邻江河、湖泊、水库、运河、渠道、湿地、坑塘的区域和蓄滞洪区内建设垃圾处理场、堆放场和垃圾处理设施"⟩
theorem rule_59572cad7cb7_60 (e : Evidence) :
    review check_59572cad7cb7_60 e = .conflict ↔ conflictFacts check_59572cad7cb7_60 e :=
  conflict_iff check_59572cad7cb7_60 e
example : tests check_59572cad7cb7_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十三条（节选）　在江河、湖泊、水库、运河、渠道最高水位线以下的滩地和岸坡上，禁止倾倒、堆放、贮存固体废弃物和其他污染物。
直接禁止行为
-/
def check_59572cad7cb7_63 : Rule := ⟨.direct, "在江河、湖泊、水库、运河、渠道最高水位线以下的滩地和岸坡上，", "", "倾倒、堆放、贮存固体废弃物和其他污染物"⟩
theorem rule_59572cad7cb7_63 (e : Evidence) :
    review check_59572cad7cb7_63 e = .conflict ↔ conflictFacts check_59572cad7cb7_63 e :=
  conflict_iff check_59572cad7cb7_63 e
example : tests check_59572cad7cb7_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第六条（节选）　不得生产、销售不符合国家安全技术标准和技术数据要求的货运车辆。
直接禁止行为
-/
def check_980af972a570_6 : Rule := ⟨.direct, "", "", "生产、销售不符合国家安全技术标准和技术数据要求的货运车辆"⟩
theorem rule_980af972a570_6 (e : Evidence) :
    review check_980af972a570_6 e = .conflict ↔ conflictFacts check_980af972a570_6 e :=
  conflict_iff check_980af972a570_6 e
example : tests check_980af972a570_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第八条（节选）　货运源头单位不得为无号牌或者无车辆行驶证、车辆营运证的货运车辆装载货物；
直接禁止行为
-/
def check_980af972a570_8 : Rule := ⟨.direct, "货运源头单位", "", "为无号牌或者无车辆行驶证、车辆营运证的货运车辆装载货物"⟩
theorem rule_980af972a570_8 (e : Evidence) :
    review check_980af972a570_8 e = .conflict ↔ conflictFacts check_980af972a570_8 e :=
  conflict_iff check_980af972a570_8 e
example : tests check_980af972a570_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十四条（节选）　禁止超限超载货运车辆在公路上行驶。
直接禁止行为
-/
def check_980af972a570_14 : Rule := ⟨.direct, "", "", "超限超载货运车辆在公路上行驶"⟩
theorem rule_980af972a570_14 (e : Evidence) :
    review check_980af972a570_14 e = .conflict ↔ conflictFacts check_980af972a570_14 e :=
  conflict_iff check_980af972a570_14 e
example : tests check_980af972a570_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十六条（节选）　交通运输综合执法机构和公安机关交通管理部门对货运车辆进行超限超载检测，不得收取检测费用；
直接禁止行为
-/
def check_980af972a570_16 : Rule := ⟨.direct, "交通运输综合执法机构和公安机关交通管理部门对货运车辆进行超限超载检测，", "", "收取检测费用"⟩
theorem rule_980af972a570_16 (e : Evidence) :
    review check_980af972a570_16 e = .conflict ↔ conflictFacts check_980af972a570_16 e :=
  conflict_iff check_980af972a570_16 e
example : tests check_980af972a570_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十七条（节选）　任何单位和个人不得故意堵塞超限超载检测站点通行车道、强行通过超限超载检测站点或者以其他方式扰乱超限超载检测秩序；
直接禁止行为
-/
def check_980af972a570_17 : Rule := ⟨.direct, "任何单位和个人", "", "故意堵塞超限超载检测站点通行车道、强行通过超限超载检测站点或者以其他方式扰乱超限超载检测秩序"⟩
theorem rule_980af972a570_17 (e : Evidence) :
    review check_980af972a570_17 e = .conflict ↔ conflictFacts check_980af972a570_17 e :=
  conflict_iff check_980af972a570_17 e
example : tests check_980af972a570_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十二条（节选）　人员密集场所的安全出口、疏散通道不得使用影响疏散的镜面材料和设置影响逃生、灭火救援的障碍物。
直接禁止行为
-/
def check_c61207ddad50_32 : Rule := ⟨.direct, "人员密集场所的安全出口、疏散通道", "", "使用影响疏散的镜面材料和设置影响逃生、灭火救援的障碍物"⟩
theorem rule_c61207ddad50_32 (e : Evidence) :
    review check_c61207ddad50_32 e = .conflict ↔ conflictFacts check_c61207ddad50_32 e :=
  conflict_iff check_c61207ddad50_32 e
example : tests check_c61207ddad50_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十六条（节选）　在具有火灾危险的车间、商场、集贸市场、仓库和公共娱乐场所内不得设置员工宿舍。
直接禁止行为
-/
def check_c61207ddad50_36 : Rule := ⟨.direct, "在具有火灾危险的车间、商场、集贸市场、仓库和公共娱乐场所内", "", "设置员工宿舍"⟩
theorem rule_c61207ddad50_36 (e : Evidence) :
    review check_c61207ddad50_36 e = .conflict ↔ conflictFacts check_c61207ddad50_36 e :=
  conflict_iff check_c61207ddad50_36 e
example : tests check_c61207ddad50_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十二条（节选）　司法机关、行政执法机关保管、退还涉案财物，不得向当事人收取任何费用。
直接禁止行为
-/
def check_7a7a9e3bc31f_12 : Rule := ⟨.direct, "司法机关、行政执法机关保管、退还涉案财物，", "", "向当事人收取任何费用"⟩
theorem rule_7a7a9e3bc31f_12 (e : Evidence) :
    review check_7a7a9e3bc31f_12 e = .conflict ↔ conflictFacts check_7a7a9e3bc31f_12 e :=
  conflict_iff check_7a7a9e3bc31f_12 e
example : tests check_7a7a9e3bc31f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十七条（节选）　司法机关、行政执法机关设立的涉案资金暂存款专用账户，不得冻结和强制划拨。
直接禁止行为
-/
def check_7a7a9e3bc31f_17 : Rule := ⟨.direct, "司法机关、行政执法机关设立的涉案资金暂存款专用账户，", "", "冻结和强制划拨"⟩
theorem rule_7a7a9e3bc31f_17 (e : Evidence) :
    review check_7a7a9e3bc31f_17 e = .conflict ↔ conflictFacts check_7a7a9e3bc31f_17 e :=
  conflict_iff check_7a7a9e3bc31f_17 e
example : tests check_7a7a9e3bc31f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十二条（节选）　禁止建设防洪防汛和湿地保护之外的工程项目。
直接禁止行为
-/
def check_759913f3cad4_32 : Rule := ⟨.direct, "", "", "建设防洪防汛和湿地保护之外的工程项目"⟩
theorem rule_759913f3cad4_32 (e : Evidence) :
    review check_759913f3cad4_32 e = .conflict ↔ conflictFacts check_759913f3cad4_32 e :=
  conflict_iff check_759913f3cad4_32 e
example : tests check_759913f3cad4_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十八条（节选）　禁止销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品。
直接禁止行为
-/
def check_c80d7d012819_28 : Rule := ⟨.direct, "", "", "销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品"⟩
theorem rule_c80d7d012819_28 (e : Evidence) :
    review check_c80d7d012819_28 e = .conflict ↔ conflictFacts check_c80d7d012819_28 e :=
  conflict_iff check_c80d7d012819_28 e
example : tests check_c80d7d012819_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
