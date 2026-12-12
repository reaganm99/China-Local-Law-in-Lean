import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第八条（节选）　禁止在五当召保护范围和建设控制地带损坏树木、草地、水源、山体等自然风貌和资源。
直接禁止行为
-/
def check_4028106d266e_8 : Rule := ⟨.direct, "", "", "在五当召保护范围和建设控制地带损坏树木、草地、水源、山体等自然风貌和资源"⟩
theorem rule_4028106d266e_8 (e : Evidence) :
    review check_4028106d266e_8 e = .conflict ↔ conflictFacts check_4028106d266e_8 e :=
  conflict_iff check_4028106d266e_8 e
example : tests check_4028106d266e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第十一条（节选）　对古建筑物、附属建筑物进行修缮，不得改变原状。
直接禁止行为
-/
def check_4028106d266e_11 : Rule := ⟨.direct, "对古建筑物、附属建筑物进行修缮，", "", "改变原状"⟩
theorem rule_4028106d266e_11 (e : Evidence) :
    review check_4028106d266e_11 e = .conflict ↔ conflictFacts check_4028106d266e_11 e :=
  conflict_iff check_4028106d266e_11 e
example : tests check_4028106d266e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十四条（节选）　没有法律、法规、规章依据，不得增设政务服务事项的办理条件和环节。
直接禁止行为
-/
def check_bdab6769688f_24 : Rule := ⟨.direct, "没有法律、法规、规章依据，", "", "增设政务服务事项的办理条件和环节"⟩
theorem rule_bdab6769688f_24 (e : Evidence) :
    review check_bdab6769688f_24 e = .conflict ↔ conflictFacts check_bdab6769688f_24 e :=
  conflict_iff check_bdab6769688f_24 e
example : tests check_bdab6769688f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十八条（节选）　清单之外，政府部门、公用企业事业单位和服务机构不得索要证明。
直接禁止行为
-/
def check_bdab6769688f_28 : Rule := ⟨.direct, "清单之外，政府部门、公用企业事业单位和服务机构", "", "索要证明"⟩
theorem rule_bdab6769688f_28 (e : Evidence) :
    review check_bdab6769688f_28 e = .conflict ↔ conflictFacts check_bdab6769688f_28 e :=
  conflict_iff check_bdab6769688f_28 e
example : tests check_bdab6769688f_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十六条（节选）　严格区分经济纠纷与经济违法犯罪，禁止利用行政、刑事手段干预经济纠纷。
直接禁止行为
-/
def check_bdab6769688f_46 : Rule := ⟨.direct, "严格区分经济纠纷与经济违法犯罪，", "", "利用行政、刑事手段干预经济纠纷"⟩
theorem rule_bdab6769688f_46 (e : Evidence) :
    review check_bdab6769688f_46 e = .conflict ↔ conflictFacts check_bdab6769688f_46 e :=
  conflict_iff check_bdab6769688f_46 e
example : tests check_bdab6769688f_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十二条（节选）　在城镇公共供水能够提供用水的区域范围内，用水单位不得建设自备水源。
直接禁止行为
-/
def check_dd076b7da067_12 : Rule := ⟨.direct, "在城镇公共供水能够提供用水的区域范围内，用水单位", "", "建设自备水源"⟩
theorem rule_dd076b7da067_12 (e : Evidence) :
    review check_dd076b7da067_12 e = .conflict ↔ conflictFacts check_dd076b7da067_12 e :=
  conflict_iff check_dd076b7da067_12 e
example : tests check_dd076b7da067_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十六条（节选）　自建设施供水管道不得擅自与公共供水管道直接连接。
擅自行为限制
-/
def check_dd076b7da067_26 : Rule := ⟨.unilateral, "自建设施供水管道", "擅自", "与公共供水管道直接连接"⟩
theorem rule_dd076b7da067_26 (e : Evidence) :
    review check_dd076b7da067_26 e = .conflict ↔ conflictFacts check_dd076b7da067_26 e :=
  conflict_iff check_dd076b7da067_26 e
example : tests check_dd076b7da067_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十六条（节选）　供水单位不得擅自转让供水设施；
擅自行为限制
-/
def check_dd076b7da067_36 : Rule := ⟨.unilateral, "供水单位", "擅自", "转让供水设施"⟩
theorem rule_dd076b7da067_36 (e : Evidence) :
    review check_dd076b7da067_36 e = .conflict ↔ conflictFacts check_dd076b7da067_36 e :=
  conflict_iff check_dd076b7da067_36 e
example : tests check_dd076b7da067_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十八条（节选）　养犬人不得斗犬、弃犬、虐犬。
直接禁止行为
-/
def check_b1f6bf4449de_18 : Rule := ⟨.direct, "养犬人", "", "斗犬、弃犬、虐犬"⟩
theorem rule_b1f6bf4449de_18 (e : Evidence) :
    review check_b1f6bf4449de_18 e = .conflict ↔ conflictFacts check_b1f6bf4449de_18 e :=
  conflict_iff check_b1f6bf4449de_18 e
example : tests check_b1f6bf4449de_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十七条（节选）　禁止任何单位和个人非法买卖或者以其他形式非法转让湿地保护区内的土地。
直接禁止行为
-/
def check_f60b14a063bb_17 : Rule := ⟨.direct, "", "", "任何单位和个人非法买卖或者以其他形式非法转让湿地保护区内的土地"⟩
theorem rule_f60b14a063bb_17 (e : Evidence) :
    review check_f60b14a063bb_17 e = .conflict ↔ conflictFacts check_f60b14a063bb_17 e :=
  conflict_iff check_f60b14a063bb_17 e
example : tests check_f60b14a063bb_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十二条（节选）　不得占用城市道路和公共用地从事商品经营活动。
直接禁止行为
-/
def check_16cacf10d39e_22 : Rule := ⟨.direct, "", "", "占用城市道路和公共用地从事商品经营活动"⟩
theorem rule_16cacf10d39e_22 (e : Evidence) :
    review check_16cacf10d39e_22 e = .conflict ↔ conflictFacts check_16cacf10d39e_22 e :=
  conflict_iff check_16cacf10d39e_22 e
example : tests check_16cacf10d39e_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十三条（节选）　在居民住宅楼底层或者与之相邻的商业网点内以及学校、机关等附近的商业网点内，不得从事影响居民生活、污染环境和影响学校教学、机关工作的经营活动。
直接禁止行为
-/
def check_16cacf10d39e_23 : Rule := ⟨.direct, "在居民住宅楼底层或者与之相邻的商业网点内以及学校、机关等附近的商业网点内，", "", "从事影响居民生活、污染环境和影响学校教学、机关工作的经营活动"⟩
theorem rule_16cacf10d39e_23 (e : Evidence) :
    review check_16cacf10d39e_23 e = .conflict ↔ conflictFacts check_16cacf10d39e_23 e :=
  conflict_iff check_16cacf10d39e_23 e
example : tests check_16cacf10d39e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十条（节选）　在城市总体规划、镇总体规划确定的建设用地范围之外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_4bcc27febdad_30 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围之外，", "", "设立各类开发区和城市新区"⟩
theorem rule_4bcc27febdad_30 (e : Evidence) :
    review check_4bcc27febdad_30 e = .conflict ↔ conflictFacts check_4bcc27febdad_30 e :=
  conflict_iff check_4bcc27febdad_30 e
example : tests check_4bcc27febdad_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十四条（节选）　在城市主导风向的上风向和饮用水水源地保护区范围内以及城际公路两侧一公里范围内禁止规划新建、改建、扩建影响大气环境质量和水资源质量的项目。
直接禁止行为
-/
def check_4bcc27febdad_34 : Rule := ⟨.direct, "在城市主导风向的上风向和饮用水水源地保护区范围内以及城际公路两侧一公里范围内", "", "规划新建、改建、扩建影响大气环境质量和水资源质量的项目"⟩
theorem rule_4bcc27febdad_34 (e : Evidence) :
    review check_4bcc27febdad_34 e = .conflict ↔ conflictFacts check_4bcc27febdad_34 e :=
  conflict_iff check_4bcc27febdad_34 e
example : tests check_4bcc27febdad_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十一条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_4bcc27febdad_41 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_4bcc27febdad_41 (e : Evidence) :
    review check_4bcc27febdad_41 e = .conflict ↔ conflictFacts check_4bcc27febdad_41 e :=
  conflict_iff check_4bcc27febdad_41 e
example : tests check_4bcc27febdad_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十二条（节选）　城市公共交通主管部门不得拍卖城市公共汽车线路运营权；
直接禁止行为
-/
def check_843d252c2bb0_22 : Rule := ⟨.direct, "城市公共交通主管部门", "", "拍卖城市公共汽车线路运营权"⟩
theorem rule_843d252c2bb0_22 (e : Evidence) :
    review check_843d252c2bb0_22 e = .conflict ↔ conflictFacts check_843d252c2bb0_22 e :=
  conflict_iff check_843d252c2bb0_22 e
example : tests check_843d252c2bb0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十四条（节选）　城镇集中开发建设用地不得突破城镇开发边界。
直接禁止行为
-/
def check_6b6085fcc2d8_14 : Rule := ⟨.direct, "城镇集中开发建设用地", "", "突破城镇开发边界"⟩
theorem rule_6b6085fcc2d8_14 (e : Evidence) :
    review check_6b6085fcc2d8_14 e = .conflict ↔ conflictFacts check_6b6085fcc2d8_14 e :=
  conflict_iff check_6b6085fcc2d8_14 e
example : tests check_6b6085fcc2d8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第十条（节选）　禁止新建、扩建严重污染大气环境的项目。
直接禁止行为
-/
def check_c5a1cc5473a8_10 : Rule := ⟨.direct, "", "", "新建、扩建严重污染大气环境的项目"⟩
theorem rule_c5a1cc5473a8_10 (e : Evidence) :
    review check_c5a1cc5473a8_10 e = .conflict ↔ conflictFacts check_c5a1cc5473a8_10 e :=
  conflict_iff check_c5a1cc5473a8_10 e
example : tests check_c5a1cc5473a8_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第十三条（节选）　不得擅自拆除、闲置大气污染防治设施；
擅自行为限制
-/
def check_c5a1cc5473a8_13 : Rule := ⟨.unilateral, "", "擅自", "拆除、闲置大气污染防治设施"⟩
theorem rule_c5a1cc5473a8_13 (e : Evidence) :
    review check_c5a1cc5473a8_13 e = .conflict ↔ conflictFacts check_c5a1cc5473a8_13 e :=
  conflict_iff check_c5a1cc5473a8_13 e
example : tests check_c5a1cc5473a8_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十条（节选）　国家机关、社会团体、企业事业单位在评定专业技术职务、派出留学、继续教育和职业技能培训等方面，不得对女性作出歧视性规定和附加限制条件。
直接禁止行为
-/
def check_a0e9d924ed5c_20 : Rule := ⟨.direct, "国家机关、社会团体、企业事业单位在评定专业技术职务、派出留学、继续教育和职业技能培训等方面，", "", "对女性作出歧视性规定和附加限制条件"⟩
theorem rule_a0e9d924ed5c_20 (e : Evidence) :
    review check_a0e9d924ed5c_20 e = .conflict ↔ conflictFacts check_a0e9d924ed5c_20 e :=
  conflict_iff check_a0e9d924ed5c_20 e
example : tests check_a0e9d924ed5c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十条（节选）　妇女对家庭共有财产享有与其他家庭成员平等的占有、使用、收益和处分的权利，其他家庭成员不得限制或者剥夺。
直接禁止行为
-/
def check_a0e9d924ed5c_30 : Rule := ⟨.direct, "妇女对家庭共有财产享有与其他家庭成员平等的占有、使用、收益和处分的权利，其他家庭成员", "", "限制或者剥夺"⟩
theorem rule_a0e9d924ed5c_30 (e : Evidence) :
    review check_a0e9d924ed5c_30 e = .conflict ↔ conflictFacts check_a0e9d924ed5c_30 e :=
  conflict_iff check_a0e9d924ed5c_30 e
example : tests check_a0e9d924ed5c_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十一条（节选）　嘎查村民委员会、嘎查村民会议、嘎查村民代表会议的决议、决定或者制定的村规民约、村民自治章程、农牧民专业合作社及其他股份制合作组织章程不得有歧视、侵害妇女财产权益的内容。
直接禁止行为
-/
def check_a0e9d924ed5c_31 : Rule := ⟨.direct, "嘎查村民委员会、嘎查村民会议、嘎查村民代表会议的决议、决定或者制定的村规民约、村民自治章程、农牧民专业合作社及其他股份制合作组织章程", "", "有歧视、侵害妇女财产权益的内容"⟩
theorem rule_a0e9d924ed5c_31 (e : Evidence) :
    review check_a0e9d924ed5c_31 e = .conflict ↔ conflictFacts check_a0e9d924ed5c_31 e :=
  conflict_iff check_a0e9d924ed5c_31 e
example : tests check_a0e9d924ed5c_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十三条（节选）　不得损害妇女在农村牧区土地（草场、林地）承包经营、集体经济组织收益分配、股权分配、土地征收补偿费使用分配以及宅基地划分等方面的经济利益；
直接禁止行为
-/
def check_a0e9d924ed5c_33 : Rule := ⟨.direct, "", "", "损害妇女在农村牧区土地（草场、林地）承包经营、集体经济组织收益分配、股权分配、土地征收补偿费使用分配以及宅基地划分等方面的经济利益"⟩
theorem rule_a0e9d924ed5c_33 (e : Evidence) :
    review check_a0e9d924ed5c_33 e = .conflict ↔ conflictFacts check_a0e9d924ed5c_33 e :=
  conflict_iff check_a0e9d924ed5c_33 e
example : tests check_a0e9d924ed5c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十七条（节选）　禁止包办、买卖婚姻及其他违背妇女意愿和妨碍婚姻自由的行为。
直接禁止行为
-/
def check_a0e9d924ed5c_37 : Rule := ⟨.direct, "", "", "包办、买卖婚姻及其他违背妇女意愿和妨碍婚姻自由的行为"⟩
theorem rule_a0e9d924ed5c_37 (e : Evidence) :
    review check_a0e9d924ed5c_37 e = .conflict ↔ conflictFacts check_a0e9d924ed5c_37 e :=
  conflict_iff check_a0e9d924ed5c_37 e
example : tests check_a0e9d924ed5c_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十九条（节选）　新建、改建、扩建城市道路时，禁止在机动车道和非机动车道留存各类线杆等妨碍正常交通的设施。
直接禁止行为
-/
def check_2adbdcce9b70_39 : Rule := ⟨.direct, "新建、改建、扩建城市道路时，", "", "在机动车道和非机动车道留存各类线杆等妨碍正常交通的设施"⟩
theorem rule_2adbdcce9b70_39 (e : Evidence) :
    review check_2adbdcce9b70_39 e = .conflict ↔ conflictFacts check_2adbdcce9b70_39 e :=
  conflict_iff check_2adbdcce9b70_39 e
example : tests check_2adbdcce9b70_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第十一条（节选）　不得安排志愿者从事超出其自身能力的志愿服务活动。
直接禁止行为
-/
def check_194f17f0e88d_11 : Rule := ⟨.direct, "", "", "安排志愿者从事超出其自身能力的志愿服务活动"⟩
theorem rule_194f17f0e88d_11 (e : Evidence) :
    review check_194f17f0e88d_11 e = .conflict ↔ conflictFacts check_194f17f0e88d_11 e :=
  conflict_iff check_194f17f0e88d_11 e
example : tests check_194f17f0e88d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十六条（节选）　父母或者其他监护人不得因未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务。
直接禁止行为
-/
def check_99d6c6655cee_16 : Rule := ⟨.direct, "父母或者其他监护人", "", "因未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务"⟩
theorem rule_99d6c6655cee_16 (e : Evidence) :
    review check_99d6c6655cee_16 e = .conflict ↔ conflictFacts check_99d6c6655cee_16 e :=
  conflict_iff check_99d6c6655cee_16 e
example : tests check_99d6c6655cee_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第二十条（节选）　学校及其教职员工不得组织未成年人参加与其年龄、身心健康不相适应的活动。
直接禁止行为
-/
def check_99d6c6655cee_20 : Rule := ⟨.direct, "学校及其教职员工", "", "组织未成年人参加与其年龄、身心健康不相适应的活动"⟩
theorem rule_99d6c6655cee_20 (e : Evidence) :
    review check_99d6c6655cee_20 e = .conflict ↔ conflictFacts check_99d6c6655cee_20 e :=
  conflict_iff check_99d6c6655cee_20 e
example : tests check_99d6c6655cee_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第四条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_b020486b7c59_4 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_b020486b7c59_4 (e : Evidence) :
    review check_b020486b7c59_4 e = .conflict ↔ conflictFacts check_b020486b7c59_4 e :=
  conflict_iff check_b020486b7c59_4 e
example : tests check_b020486b7c59_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十五条（节选）　普通小学、初级中等学校，不得拒绝招收能适应其学习、生活的残疾儿童、少年入学；
直接禁止行为
-/
def check_b020486b7c59_15 : Rule := ⟨.direct, "普通小学、初级中等学校，", "", "拒绝招收能适应其学习、生活的残疾儿童、少年入学"⟩
theorem rule_b020486b7c59_15 (e : Evidence) :
    review check_b020486b7c59_15 e = .conflict ↔ conflictFacts check_b020486b7c59_15 e :=
  conflict_iff check_b020486b7c59_15 e
example : tests check_b020486b7c59_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十九条（节选）　各类用人单位在人员招聘录用中不得拒绝接收符合录用条件的残疾人。
直接禁止行为
-/
def check_b020486b7c59_19 : Rule := ⟨.direct, "各类用人单位在人员招聘录用中", "", "拒绝接收符合录用条件的残疾人"⟩
theorem rule_b020486b7c59_19 (e : Evidence) :
    review check_b020486b7c59_19 e = .conflict ↔ conflictFacts check_b020486b7c59_19 e :=
  conflict_iff check_b020486b7c59_19 e
example : tests check_b020486b7c59_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十二条（节选）　用人单位在职工的转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面，不得歧视残疾人。
直接禁止行为
-/
def check_b020486b7c59_22 : Rule := ⟨.direct, "用人单位在职工的转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面，", "", "歧视残疾人"⟩
theorem rule_b020486b7c59_22 (e : Evidence) :
    review check_b020486b7c59_22 e = .conflict ↔ conflictFacts check_b020486b7c59_22 e :=
  conflict_iff check_b020486b7c59_22 e
example : tests check_b020486b7c59_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第二十五条（节选）　禁止生产、销售或者在生产经营中使用国家明令淘汰的、耗水量高的工艺、设备和器具。
直接禁止行为
-/
def check_58721e56d333_25 : Rule := ⟨.direct, "", "", "生产、销售或者在生产经营中使用国家明令淘汰的、耗水量高的工艺、设备和器具"⟩
theorem rule_58721e56d333_25 (e : Evidence) :
    review check_58721e56d333_25 e = .conflict ↔ conflictFacts check_58721e56d333_25 e :=
  conflict_iff check_58721e56d333_25 e
example : tests check_58721e56d333_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十一条（节选）　禁止任何单位和个人违法占用或者破坏永久基本农田。
直接禁止行为
-/
def check_e86f86c458f6_11 : Rule := ⟨.direct, "", "", "任何单位和个人违法占用或者破坏永久基本农田"⟩
theorem rule_e86f86c458f6_11 (e : Evidence) :
    review check_e86f86c458f6_11 e = .conflict ↔ conflictFacts check_e86f86c458f6_11 e :=
  conflict_iff check_e86f86c458f6_11 e
example : tests check_e86f86c458f6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十二条（节选）　城市排水管网覆盖的区域，一律不得增设入河排污口。
直接禁止行为
-/
def check_882f73f9d970_22 : Rule := ⟨.direct, "城市排水管网覆盖的区域，一律", "", "增设入河排污口"⟩
theorem rule_882f73f9d970_22 (e : Evidence) :
    review check_882f73f9d970_22 e = .conflict ↔ conflictFacts check_882f73f9d970_22 e :=
  conflict_iff check_882f73f9d970_22 e
example : tests check_882f73f9d970_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第十五条（节选）　货物运输车辆驾驶人不得驾驶违法超限超载运输车辆。
直接禁止行为
-/
def check_9192bddd54e8_15 : Rule := ⟨.direct, "货物运输车辆驾驶人", "", "驾驶违法超限超载运输车辆"⟩
theorem rule_9192bddd54e8_15 (e : Evidence) :
    review check_9192bddd54e8_15 e = .conflict ↔ conflictFacts check_9192bddd54e8_15 e :=
  conflict_iff check_9192bddd54e8_15 e
example : tests check_9192bddd54e8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第十八条（节选）　禁止违法超限超载货物运输车辆在道路上行驶。
直接禁止行为
-/
def check_9192bddd54e8_18 : Rule := ⟨.direct, "", "", "违法超限超载货物运输车辆在道路上行驶"⟩
theorem rule_9192bddd54e8_18 (e : Evidence) :
    review check_9192bddd54e8_18 e = .conflict ↔ conflictFacts check_9192bddd54e8_18 e :=
  conflict_iff check_9192bddd54e8_18 e
example : tests check_9192bddd54e8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第四十条（节选）　任何单位和个人不得阻挠或者干扰燃气设施抢修作业；
直接禁止行为
-/
def check_7ab5320e6888_40 : Rule := ⟨.direct, "任何单位和个人", "", "阻挠或者干扰燃气设施抢修作业"⟩
theorem rule_7ab5320e6888_40 (e : Evidence) :
    review check_7ab5320e6888_40 e = .conflict ↔ conflictFacts check_7ab5320e6888_40 e :=
  conflict_iff check_7ab5320e6888_40 e
example : tests check_7ab5320e6888_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十一条（节选）　任何单位、组织和个人不得要求老年人承担任何形式、任何性质的筹资、筹劳义务。
直接禁止行为
-/
def check_a54a85d9a01c_41 : Rule := ⟨.direct, "任何单位、组织和个人", "", "要求老年人承担任何形式、任何性质的筹资、筹劳义务"⟩
theorem rule_a54a85d9a01c_41 (e : Evidence) :
    review check_a54a85d9a01c_41 e = .conflict ↔ conflictFacts check_a54a85d9a01c_41 e :=
  conflict_iff check_a54a85d9a01c_41 e
example : tests check_a54a85d9a01c_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十七条（节选）　在控制保护区内，禁止建设污染环境、破坏资源、影响自然生态功能的生产经营设施。
直接禁止行为
-/
def check_36e36358ffd1_17 : Rule := ⟨.direct, "在控制保护区内，", "", "建设污染环境、破坏资源、影响自然生态功能的生产经营设施"⟩
theorem rule_36e36358ffd1_17 (e : Evidence) :
    review check_36e36358ffd1_17 e = .conflict ↔ conflictFacts check_36e36358ffd1_17 e :=
  conflict_iff check_36e36358ffd1_17 e
example : tests check_36e36358ffd1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十条（节选）　禁止各种机动车辆进入核心保护区内。
直接禁止行为
-/
def check_36e36358ffd1_20 : Rule := ⟨.direct, "", "", "各种机动车辆进入核心保护区内"⟩
theorem rule_36e36358ffd1_20 (e : Evidence) :
    review check_36e36358ffd1_20 e = .conflict ↔ conflictFacts check_36e36358ffd1_20 e :=
  conflict_iff check_36e36358ffd1_20 e
example : tests check_36e36358ffd1_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十一条（节选）　禁止在核心保护区内举办损坏植被的活动。
直接禁止行为
-/
def check_36e36358ffd1_21 : Rule := ⟨.direct, "", "", "在核心保护区内举办损坏植被的活动"⟩
theorem rule_36e36358ffd1_21 (e : Evidence) :
    review check_36e36358ffd1_21 e = .conflict ↔ conflictFacts check_36e36358ffd1_21 e :=
  conflict_iff check_36e36358ffd1_21 e
example : tests check_36e36358ffd1_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十二条（节选）　禁止在核心保护区内圈养、放养牲畜和禽类。
直接禁止行为
-/
def check_36e36358ffd1_22 : Rule := ⟨.direct, "", "", "在核心保护区内圈养、放养牲畜和禽类"⟩
theorem rule_36e36358ffd1_22 (e : Evidence) :
    review check_36e36358ffd1_22 e = .conflict ↔ conflictFacts check_36e36358ffd1_22 e :=
  conflict_iff check_36e36358ffd1_22 e
example : tests check_36e36358ffd1_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
