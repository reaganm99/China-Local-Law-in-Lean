import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第十五条（节选）　职工住房公积金的缴存基数，应当按照职工本人上一年度月平均工资标准计算。
主语或事项与履行记录
-/
def check_ed219cc9e0fa_15 : Rule :=
  ⟨"职工住房公积金的缴存基数，", .subject, "应当按照职工本人上一年度月平均工资标准计算"⟩
theorem rule_ed219cc9e0fa_15 (e : Evidence) :
    review check_ed219cc9e0fa_15 e = .supports ↔ e.scope check_ed219cc9e0fa_15.lead = .yes ∧
      e.subject check_ed219cc9e0fa_15.lead = .yes ∧ frameMatches check_ed219cc9e0fa_15 e = .yes ∧ e.excepted = .no ∧
      found check_ed219cc9e0fa_15 e true = true ∧ found check_ed219cc9e0fa_15 e false = false :=
  support_iff check_ed219cc9e0fa_15 e
example : tests check_ed219cc9e0fa_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十一条（节选）　住房公积金的增值收益应当存入受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、市管理中心的管理费用和建设城市廉租住房的补充资金。
主语或事项与履行记录
-/
def check_ed219cc9e0fa_31 : Rule :=
  ⟨"住房公积金的增值收益", .subject, "应当存入受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、市管理中心的管理费用和建设城市廉租住房的补充资金"⟩
theorem rule_ed219cc9e0fa_31 (e : Evidence) :
    review check_ed219cc9e0fa_31 e = .supports ↔ e.scope check_ed219cc9e0fa_31.lead = .yes ∧
      e.subject check_ed219cc9e0fa_31.lead = .yes ∧ frameMatches check_ed219cc9e0fa_31 e = .yes ∧ e.excepted = .no ∧
      found check_ed219cc9e0fa_31 e true = true ∧ found check_ed219cc9e0fa_31 e false = false :=
  support_iff check_ed219cc9e0fa_31 e
example : tests check_ed219cc9e0fa_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三十四条（节选）　大型商店必须设有供顾客使用的厕所。
主语或事项与履行记录
-/
def check_04c0d6be4552_34 : Rule :=
  ⟨"大型商店", .subject, "必须设有供顾客使用的厕所"⟩
theorem rule_04c0d6be4552_34 (e : Evidence) :
    review check_04c0d6be4552_34 e = .supports ↔ e.scope check_04c0d6be4552_34.lead = .yes ∧
      e.subject check_04c0d6be4552_34.lead = .yes ∧ frameMatches check_04c0d6be4552_34 e = .yes ∧ e.excepted = .no ∧
      found check_04c0d6be4552_34 e true = true ∧ found check_04c0d6be4552_34 e false = false :=
  support_iff check_04c0d6be4552_34 e
example : tests check_04c0d6be4552_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十三条（节选）　依照规定修缮房屋，是房屋所有人和其他对修缮负有责任的人应当履行的责任。
主语或事项与履行记录
-/
def check_0b7d940cc60a_23 : Rule :=
  ⟨"依照规定修缮房屋，是房屋所有人和其他对修缮负有责任的人", .subject, "应当履行的责任"⟩
theorem rule_0b7d940cc60a_23 (e : Evidence) :
    review check_0b7d940cc60a_23 e = .supports ↔ e.scope check_0b7d940cc60a_23.lead = .yes ∧
      e.subject check_0b7d940cc60a_23.lead = .yes ∧ frameMatches check_0b7d940cc60a_23 e = .yes ∧ e.excepted = .no ∧
      found check_0b7d940cc60a_23 e true = true ∧ found check_0b7d940cc60a_23 e false = false :=
  support_iff check_0b7d940cc60a_23 e
example : tests check_0b7d940cc60a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十一条（节选）　新建、改建、扩建工程配套建设的燃气设施，应当与主体工程同步规划、同步设计、同步施工、同步竣工验收。
主语或事项与履行记录
-/
def check_8474f0cee302_11 : Rule :=
  ⟨"新建、改建、扩建工程配套建设的燃气设施，", .subject, "应当与主体工程同步规划、同步设计、同步施工、同步竣工验收"⟩
theorem rule_8474f0cee302_11 (e : Evidence) :
    review check_8474f0cee302_11 e = .supports ↔ e.scope check_8474f0cee302_11.lead = .yes ∧
      e.subject check_8474f0cee302_11.lead = .yes ∧ frameMatches check_8474f0cee302_11 e = .yes ∧ e.excepted = .no ∧
      found check_8474f0cee302_11 e true = true ∧ found check_8474f0cee302_11 e false = false :=
  support_iff check_8474f0cee302_11 e
example : tests check_8474f0cee302_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十二条（节选）　城镇绿化建设，应当结合本地地理气候特征，选择适宜本地生长的优良树种，控制易产生飞絮等污染物的植物品种，保护植物多样性，符合生态要求，体现地方特色。
主语或事项与履行记录
-/
def check_b6151985deb4_22 : Rule :=
  ⟨"城镇绿化建设，", .subject, "应当结合本地地理气候特征，选择适宜本地生长的优良树种，控制易产生飞絮等污染物的植物品种，保护植物多样性，符合生态要求，体现地方特色"⟩
theorem rule_b6151985deb4_22 (e : Evidence) :
    review check_b6151985deb4_22 e = .supports ↔ e.scope check_b6151985deb4_22.lead = .yes ∧
      e.subject check_b6151985deb4_22.lead = .yes ∧ frameMatches check_b6151985deb4_22 e = .yes ∧ e.excepted = .no ∧
      found check_b6151985deb4_22 e true = true ∧ found check_b6151985deb4_22 e false = false :=
  support_iff check_b6151985deb4_22 e
example : tests check_b6151985deb4_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十五条（节选）　志愿者应当具有与其所从事的志愿服务活动相适应的能力。
主语或事项与履行记录
-/
def check_984b0df7da74_15 : Rule :=
  ⟨"志愿者", .subject, "应当具有与其所从事的志愿服务活动相适应的能力"⟩
theorem rule_984b0df7da74_15 (e : Evidence) :
    review check_984b0df7da74_15 e = .supports ↔ e.scope check_984b0df7da74_15.lead = .yes ∧
      e.subject check_984b0df7da74_15.lead = .yes ∧ frameMatches check_984b0df7da74_15 e = .yes ∧ e.excepted = .no ∧
      found check_984b0df7da74_15 e true = true ∧ found check_984b0df7da74_15 e false = false :=
  support_iff check_984b0df7da74_15 e
example : tests check_984b0df7da74_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十二条（节选）　市科学技术管理部门对认定符合登记条件的合同，应当分类登记和存档，向当事人发放技术合同登记证明，并载明经核定的技术性收入额。
主语或事项与履行记录
-/
def check_2b88db53c693_12 : Rule :=
  ⟨"市科学技术管理部门对认定符合登记条件的合同，", .subject, "应当分类登记和存档，向当事人发放技术合同登记证明，并载明经核定的技术性收入额"⟩
theorem rule_2b88db53c693_12 (e : Evidence) :
    review check_2b88db53c693_12 e = .supports ↔ e.scope check_2b88db53c693_12.lead = .yes ∧
      e.subject check_2b88db53c693_12.lead = .yes ∧ frameMatches check_2b88db53c693_12 e = .yes ∧ e.excepted = .no ∧
      found check_2b88db53c693_12 e true = true ∧ found check_2b88db53c693_12 e false = false :=
  support_iff check_2b88db53c693_12 e
example : tests check_2b88db53c693_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第九条（节选）　新闻媒体应当积极宣传文明行为，传播文明理念，加强舆论引导，营造全社会促进文明行为的氛围。
主语或事项与履行记录
-/
def check_b1296230f444_9 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，加强舆论引导，营造全社会促进文明行为的氛围"⟩
theorem rule_b1296230f444_9 (e : Evidence) :
    review check_b1296230f444_9 e = .supports ↔ e.scope check_b1296230f444_9.lead = .yes ∧
      e.subject check_b1296230f444_9.lead = .yes ∧ frameMatches check_b1296230f444_9 e = .yes ∧ e.excepted = .no ∧
      found check_b1296230f444_9 e true = true ∧ found check_b1296230f444_9 e false = false :=
  support_iff check_b1296230f444_9 e
example : tests check_b1296230f444_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十五条（节选）　市、县（市）区人民政府、各工业园区应当对国家和省已批准的战略性新兴产业基地，建立专项资金给予支持，支持企业重点和重大项目产业化。
主语或事项与履行记录
-/
def check_fa3276c16b72_25 : Rule :=
  ⟨"市、县（市）区人民政府、各工业园区", .subject, "应当对国家和省已批准的战略性新兴产业基地，建立专项资金给予支持，支持企业重点和重大项目产业化"⟩
theorem rule_fa3276c16b72_25 (e : Evidence) :
    review check_fa3276c16b72_25 e = .supports ↔ e.scope check_fa3276c16b72_25.lead = .yes ∧
      e.subject check_fa3276c16b72_25.lead = .yes ∧ frameMatches check_fa3276c16b72_25 e = .yes ∧ e.excepted = .no ∧
      found check_fa3276c16b72_25 e true = true ∧ found check_fa3276c16b72_25 e false = false :=
  support_iff check_fa3276c16b72_25 e
example : tests check_fa3276c16b72_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十三条（节选）　市、县（市）区财政用于科技经费的增长幅度应当高于财政经常性收入的增长幅度。
主语或事项与履行记录
-/
def check_fa3276c16b72_43 : Rule :=
  ⟨"市、县（市）区财政用于科技经费的增长幅度", .subject, "应当高于财政经常性收入的增长幅度"⟩
theorem rule_fa3276c16b72_43 (e : Evidence) :
    review check_fa3276c16b72_43 e = .supports ↔ e.scope check_fa3276c16b72_43.lead = .yes ∧
      e.subject check_fa3276c16b72_43.lead = .yes ∧ frameMatches check_fa3276c16b72_43 e = .yes ∧ e.excepted = .no ∧
      found check_fa3276c16b72_43 e true = true ∧ found check_fa3276c16b72_43 e false = false :=
  support_iff check_fa3276c16b72_43 e
example : tests check_fa3276c16b72_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
