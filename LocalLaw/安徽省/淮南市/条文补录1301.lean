import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十一条（节选）　中小学校存续期间，其不动产不得用于担保。
直接禁止行为
-/
def check_e1c557807f48_11 : Rule := ⟨.direct, "中小学校存续期间，其不动产", "", "用于担保"⟩
theorem rule_e1c557807f48_11 (e : Evidence) :
    review check_e1c557807f48_11 e = .conflict ↔ conflictFacts check_e1c557807f48_11 e :=
  conflict_iff check_e1c557807f48_11 e
example : tests check_e1c557807f48_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十二条（节选）　学校举办者和学校不得将校舍、场地以及其他教育教学和生活设施设备用于其他用途。
直接禁止行为
-/
def check_328fb01f80c8_12 : Rule := ⟨.direct, "学校举办者和学校", "", "将校舍、场地以及其他教育教学和生活设施设备用于其他用途"⟩
theorem rule_328fb01f80c8_12 (e : Evidence) :
    review check_328fb01f80c8_12 e = .conflict ↔ conflictFacts check_328fb01f80c8_12 e :=
  conflict_iff check_328fb01f80c8_12 e
example : tests check_328fb01f80c8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第三条（节选）　未纳入目录清单的事项不得实施或者变相实施行政审批。
直接禁止行为
-/
def check_0e9bc235eedd_3 : Rule := ⟨.direct, "未纳入目录清单的事项", "", "实施或者变相实施行政审批"⟩
theorem rule_0e9bc235eedd_3 (e : Evidence) :
    review check_0e9bc235eedd_3 e = .conflict ↔ conflictFacts check_0e9bc235eedd_3 e :=
  conflict_iff check_0e9bc235eedd_3 e
example : tests check_0e9bc235eedd_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第二十条（节选）　项目单位和竞得人不得再行订立背离合同实质性内容的其他协议。
直接禁止行为
-/
def check_ce3e65f7da7d_20 : Rule := ⟨.direct, "项目单位和竞得人", "", "再行订立背离合同实质性内容的其他协议"⟩
theorem rule_ce3e65f7da7d_20 (e : Evidence) :
    review check_ce3e65f7da7d_20 e = .conflict ↔ conflictFacts check_ce3e65f7da7d_20 e :=
  conflict_iff check_ce3e65f7da7d_20 e
example : tests check_ce3e65f7da7d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第十条（节选）　禁止个人饲养烈性犬。
直接禁止行为
-/
def check_78121957ff9c_10 : Rule := ⟨.direct, "", "", "个人饲养烈性犬"⟩
theorem rule_78121957ff9c_10 (e : Evidence) :
    review check_78121957ff9c_10 e = .conflict ↔ conflictFacts check_78121957ff9c_10 e :=
  conflict_iff check_78121957ff9c_10 e
example : tests check_78121957ff9c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第十七条（节选）　禁止转让、伪造或者变造犬只狂犬病免疫证明。
直接禁止行为
-/
def check_78121957ff9c_17 : Rule := ⟨.direct, "", "", "转让、伪造或者变造犬只狂犬病免疫证明"⟩
theorem rule_78121957ff9c_17 (e : Evidence) :
    review check_78121957ff9c_17 e = .conflict ↔ conflictFacts check_78121957ff9c_17 e :=
  conflict_iff check_78121957ff9c_17 e
example : tests check_78121957ff9c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第十九条（节选）　养犬人不得驱使或者放任犬只恐吓、伤害他人。
直接禁止行为
-/
def check_78121957ff9c_19 : Rule := ⟨.direct, "养犬人", "", "驱使或者放任犬只恐吓、伤害他人"⟩
theorem rule_78121957ff9c_19 (e : Evidence) :
    review check_78121957ff9c_19 e = .conflict ↔ conflictFacts check_78121957ff9c_19 e :=
  conflict_iff check_78121957ff9c_19 e
example : tests check_78121957ff9c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十三条（节选）　养犬人不得在居民区楼道、露台等公共区域养犬。
直接禁止行为
-/
def check_78121957ff9c_23 : Rule := ⟨.direct, "养犬人", "", "在居民区楼道、露台等公共区域养犬"⟩
theorem rule_78121957ff9c_23 (e : Evidence) :
    review check_78121957ff9c_23 e = .conflict ↔ conflictFacts check_78121957ff9c_23 e :=
  conflict_iff check_78121957ff9c_23 e
example : tests check_78121957ff9c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十四条（节选）　养犬人不得遗弃、虐待犬只。
直接禁止行为
-/
def check_78121957ff9c_24 : Rule := ⟨.direct, "养犬人", "", "遗弃、虐待犬只"⟩
theorem rule_78121957ff9c_24 (e : Evidence) :
    review check_78121957ff9c_24 e = .conflict ↔ conflictFacts check_78121957ff9c_24 e :=
  conflict_iff check_78121957ff9c_24 e
example : tests check_78121957ff9c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十六条（节选）　被销名的地名不得再作为同类地名使用。
直接禁止行为
-/
def check_d817c29c4d9b_16 : Rule := ⟨.direct, "被销名的地名", "", "再作为同类地名使用"⟩
theorem rule_d817c29c4d9b_16 (e : Evidence) :
    review check_d817c29c4d9b_16 e = .conflict ↔ conflictFacts check_d817c29c4d9b_16 e :=
  conflict_iff check_d817c29c4d9b_16 e
example : tests check_d817c29c4d9b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十七条（节选）　禁止涂改、污损、遮挡、覆盖地名标志或者在地名标志上悬挂物品。
直接禁止行为
-/
def check_d817c29c4d9b_27 : Rule := ⟨.direct, "", "", "涂改、污损、遮挡、覆盖地名标志或者在地名标志上悬挂物品"⟩
theorem rule_d817c29c4d9b_27 (e : Evidence) :
    review check_d817c29c4d9b_27 e = .conflict ↔ conflictFacts check_d817c29c4d9b_27 e :=
  conflict_iff check_d817c29c4d9b_27 e
example : tests check_d817c29c4d9b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十五条（节选）　任何组织、单位或者个人不得擅自改变城乡规划。
擅自行为限制
-/
def check_52f23aa4c87d_15 : Rule := ⟨.unilateral, "任何组织、单位或者个人", "擅自", "改变城乡规划"⟩
theorem rule_52f23aa4c87d_15 (e : Evidence) :
    review check_52f23aa4c87d_15 e = .conflict ↔ conflictFacts check_52f23aa4c87d_15 e :=
  conflict_iff check_52f23aa4c87d_15 e
example : tests check_52f23aa4c87d_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第三十一条（节选）　禁止机动车辆在人行道、盖板以及绿地上行驶、停放。
直接禁止行为
-/
def check_8c9f6a70c9f2_31 : Rule := ⟨.direct, "", "", "机动车辆在人行道、盖板以及绿地上行驶、停放"⟩
theorem rule_8c9f6a70c9f2_31 (e : Evidence) :
    review check_8c9f6a70c9f2_31 e = .conflict ↔ conflictFacts check_8c9f6a70c9f2_31 e :=
  conflict_iff check_8c9f6a70c9f2_31 e
example : tests check_8c9f6a70c9f2_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十五条（节选）　住宅小区配套建设的公用设施，不得擅自改变规划用途。
擅自行为限制
-/
def check_46977e581c83_15 : Rule := ⟨.unilateral, "住宅小区配套建设的公用设施，", "擅自", "改变规划用途"⟩
theorem rule_46977e581c83_15 (e : Evidence) :
    review check_46977e581c83_15 e = .conflict ↔ conflictFacts check_46977e581c83_15 e :=
  conflict_iff check_46977e581c83_15 e
example : tests check_46977e581c83_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十三条（节选）　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化，但不得侵害他人合法权益或者影响建筑物安全和公共安全。
直接禁止行为
-/
def check_108a9d5d5014_13 : Rule := ⟨.direct, "鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化，但", "", "侵害他人合法权益或者影响建筑物安全和公共安全"⟩
theorem rule_108a9d5d5014_13 (e : Evidence) :
    review check_108a9d5d5014_13 e = .conflict ↔ conflictFacts check_108a9d5d5014_13 e :=
  conflict_iff check_108a9d5d5014_13 e
example : tests check_108a9d5d5014_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十条（节选）　城市供热管网覆盖的区域，不得新建燃煤供热锅炉；
直接禁止行为
-/
def check_3915041743a0_10 : Rule := ⟨.direct, "城市供热管网覆盖的区域，", "", "新建燃煤供热锅炉"⟩
theorem rule_3915041743a0_10 (e : Evidence) :
    review check_3915041743a0_10 e = .conflict ↔ conflictFacts check_3915041743a0_10 e :=
  conflict_iff check_3915041743a0_10 e
example : tests check_3915041743a0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十四条（节选）　环境风貌协调区建筑的布局、高度、形体、色彩、风格不得影响古城传统风貌。
直接禁止行为
-/
def check_946d9b13395d_14 : Rule := ⟨.direct, "环境风貌协调区建筑的布局、高度、形体、色彩、风格", "", "影响古城传统风貌"⟩
theorem rule_946d9b13395d_14 (e : Evidence) :
    review check_946d9b13395d_14 e = .conflict ↔ conflictFacts check_946d9b13395d_14 e :=
  conflict_iff check_946d9b13395d_14 e
example : tests check_946d9b13395d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十七条（节选）　禁止任何单位和个人向护城河以及湖塘、湿地等排放污水或者实施其他污染、危害水体的行为。
直接禁止行为
-/
def check_946d9b13395d_17 : Rule := ⟨.direct, "", "", "任何单位和个人向护城河以及湖塘、湿地等排放污水或者实施其他污染、危害水体的行为"⟩
theorem rule_946d9b13395d_17 (e : Evidence) :
    review check_946d9b13395d_17 e = .conflict ↔ conflictFacts check_946d9b13395d_17 e :=
  conflict_iff check_946d9b13395d_17 e
example : tests check_946d9b13395d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十八条（节选）　其他单位或者个人不得撤除、侵占城市道路临时停车泊位。
直接禁止行为
-/
def check_060a05c4725d_38 : Rule := ⟨.direct, "其他单位或者个人", "", "撤除、侵占城市道路临时停车泊位"⟩
theorem rule_060a05c4725d_38 (e : Evidence) :
    review check_060a05c4725d_38 e = .conflict ↔ conflictFacts check_060a05c4725d_38 e :=
  conflict_iff check_060a05c4725d_38 e
example : tests check_060a05c4725d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十九条（节选）　禁止在城市防洪排涝设施保护范围内设置建筑物、构筑物等有损城市防洪排涝的设施。
直接禁止行为
-/
def check_060a05c4725d_39 : Rule := ⟨.direct, "", "", "在城市防洪排涝设施保护范围内设置建筑物、构筑物等有损城市防洪排涝的设施"⟩
theorem rule_060a05c4725d_39 (e : Evidence) :
    review check_060a05c4725d_39 e = .conflict ↔ conflictFacts check_060a05c4725d_39 e :=
  conflict_iff check_060a05c4725d_39 e
example : tests check_060a05c4725d_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十条（节选）　城市排水实行雨污分流，不得将污水排入城市雨水管网。
直接禁止行为
-/
def check_060a05c4725d_40 : Rule := ⟨.direct, "城市排水实行雨污分流，", "", "将污水排入城市雨水管网"⟩
theorem rule_060a05c4725d_40 (e : Evidence) :
    review check_060a05c4725d_40 e = .conflict ↔ conflictFacts check_060a05c4725d_40 e :=
  conflict_iff check_060a05c4725d_40 e
example : tests check_060a05c4725d_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十八条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_a2f3a4273e43_28 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_a2f3a4273e43_28 (e : Evidence) :
    review check_a2f3a4273e43_28 e = .conflict ↔ conflictFacts check_a2f3a4273e43_28 e :=
  conflict_iff check_a2f3a4273e43_28 e
example : tests check_a2f3a4273e43_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第二十一条（节选）　探亲假不得计入带薪年休假的假期。
直接禁止行为
-/
def check_1733519e77a0_21 : Rule := ⟨.direct, "探亲假", "", "计入带薪年休假的假期"⟩
theorem rule_1733519e77a0_21 (e : Evidence) :
    review check_1733519e77a0_21 e = .conflict ↔ conflictFacts check_1733519e77a0_21 e :=
  conflict_iff check_1733519e77a0_21 e
example : tests check_1733519e77a0_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第八条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_7faa80535d7c_8 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_7faa80535d7c_8 (e : Evidence) :
    review check_7faa80535d7c_8 e = .conflict ↔ conflictFacts check_7faa80535d7c_8 e :=
  conflict_iff check_7faa80535d7c_8 e
example : tests check_7faa80535d7c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十条（节选）　在城市公共供水管网覆盖的区域内，禁止新建地下水取水井用于餐饮、洗浴、洗车等服务业和水空调、小区和单位集中供水等；
直接禁止行为
-/
def check_7faa80535d7c_20 : Rule := ⟨.direct, "在城市公共供水管网覆盖的区域内，", "", "新建地下水取水井用于餐饮、洗浴、洗车等服务业和水空调、小区和单位集中供水等"⟩
theorem rule_7faa80535d7c_20 (e : Evidence) :
    review check_7faa80535d7c_20 e = .conflict ↔ conflictFacts check_7faa80535d7c_20 e :=
  conflict_iff check_7faa80535d7c_20 e
example : tests check_7faa80535d7c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第二十四条（节选）　禁止吸烟的具体区域、场所以及管理办法由市人民政府作出具体规定。
直接禁止行为
-/
def check_0af7a851c4f7_24 : Rule := ⟨.direct, "", "", "吸烟的具体区域、场所以及管理办法由市人民政府作出具体规定"⟩
theorem rule_0af7a851c4f7_24 (e : Evidence) :
    review check_0af7a851c4f7_24 e = .conflict ↔ conflictFacts check_0af7a851c4f7_24 e :=
  conflict_iff check_0af7a851c4f7_24 e
example : tests check_0af7a851c4f7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十八条（节选）　风景区内禁止新建、改建、扩建坟墓。
直接禁止行为
-/
def check_3b54be59c4c1_18 : Rule := ⟨.direct, "风景区内", "", "新建、改建、扩建坟墓"⟩
theorem rule_3b54be59c4c1_18 (e : Evidence) :
    review check_3b54be59c4c1_18 e = .conflict ↔ conflictFacts check_3b54be59c4c1_18 e :=
  conflict_iff check_3b54be59c4c1_18 e
example : tests check_3b54be59c4c1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十二条（节选）　未施划停放地点的，停放时不得妨碍其他车辆和行人通行。
直接禁止行为
-/
def check_1310f342a142_42 : Rule := ⟨.direct, "未施划停放地点的，停放时", "", "妨碍其他车辆和行人通行"⟩
theorem rule_1310f342a142_42 (e : Evidence) :
    review check_1310f342a142_42 e = .conflict ↔ conflictFacts check_1310f342a142_42 e :=
  conflict_iff check_1310f342a142_42 e
example : tests check_1310f342a142_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
