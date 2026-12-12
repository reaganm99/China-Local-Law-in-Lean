import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第十六条（节选）　在学校周边施工的单位和个人，应当采取安全防护措施，保证施工安全。
明示途径核对
-/
def check_86f0be16c33f_16 : Rule := ⟨"在学校周边施工的单位和个人，", .means, "采取", "安全防护措施", "保证施工安全"⟩
theorem rule_86f0be16c33f_16 (e : Evidence) :
    review check_86f0be16c33f_16 e = .met ↔ fulfilled check_86f0be16c33f_16 e :=
  met_iff check_86f0be16c33f_16 e
example : tests check_86f0be16c33f_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第八条（节选）　市、县、区人民政府及其相关部门、乡镇人民政府、街道办事处应当通过广播、电视、报刊、网络等多种途径开展依法养犬、文明养犬以及狂犬病防治等宣传教育。
明示途径核对
-/
def check_9b3fd1a20095_8 : Rule := ⟨"市、县、区人民政府及其相关部门、乡镇人民政府、街道办事处", .means, "通过", "广播、电视、报刊、网络等多种途径", "开展依法养犬、文明养犬以及狂犬病防治等宣传教育"⟩
theorem rule_9b3fd1a20095_8 (e : Evidence) :
    review check_9b3fd1a20095_8 e = .met ↔ fulfilled check_9b3fd1a20095_8 e :=
  met_iff check_9b3fd1a20095_8 e
example : tests check_9b3fd1a20095_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十三条（节选）　历史文化名城、街区、名镇保护规划的规划期限应当与城市、镇总体规划的规划期限相一致；
一致关系核对
-/
def check_a3a759068a4b_13 : Rule := ⟨"历史文化名城、街区、名镇保护规划的规划期限", .relation, "与", "城市、镇总体规划的规划期限", "相一致"⟩
theorem rule_a3a759068a4b_13 (e : Evidence) :
    review check_a3a759068a4b_13 e = .met ↔ fulfilled check_a3a759068a4b_13 e :=
  met_iff check_a3a759068a4b_13 e
example : tests check_a3a759068a4b_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十条（节选）　城市河渠的规划、建设和管理应当与历史文化名城保护相结合，
结合关系核对
-/
def check_cb13cb02385b_10 : Rule := ⟨"城市河渠的规划、建设和管理", .relation, "与", "历史文化名城保护", "相结合"⟩
theorem rule_cb13cb02385b_10 (e : Evidence) :
    review check_cb13cb02385b_10 e = .met ↔ fulfilled check_cb13cb02385b_10 e :=
  met_iff check_cb13cb02385b_10 e
example : tests check_cb13cb02385b_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第九条（节选）　城市轨道交通规划应当依据本市国民经济和社会发展规划、国土空间规划、城市综合交通规划和环境保护规划等编制，
遵照依据核对
-/
def check_cbeff2c52096_9 : Rule := ⟨"城市轨道交通规划", .source, "依据", "本市国民经济和社会发展规划、国土空间规划、城市综合交通规划和环境", "保护规划等编制"⟩
theorem rule_cbeff2c52096_9 (e : Evidence) :
    review check_cbeff2c52096_9 e = .met ↔ fulfilled check_cbeff2c52096_9 e :=
  met_iff check_cbeff2c52096_9 e
example : tests check_cbeff2c52096_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十四条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_93b9ec6be6c3_24 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_93b9ec6be6c3_24 (e : Evidence) :
    review check_93b9ec6be6c3_24 e = .met ↔ fulfilled check_93b9ec6be6c3_24 e :=
  met_iff check_93b9ec6be6c3_24 e
example : tests check_93b9ec6be6c3_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十一条（节选）　城市道路养护管理单位，应当按照城市道路养护技术规范的规定，对城市道路的车行道、人行道、道牙、路肩、边坡、边沟、路名牌等设施进行养护，
遵照依据核对
-/
def check_9ed1898c7425_11 : Rule := ⟨"城市道路养护管理单位，", .source, "按照", "城市道路养护技术规范的规定", "对城市道路的车行道、人行道、道牙、路肩、边坡、边沟、路名牌等设施进行养护"⟩
theorem rule_9ed1898c7425_11 (e : Evidence) :
    review check_9ed1898c7425_11 e = .met ↔ fulfilled check_9ed1898c7425_11 e :=
  met_iff check_9ed1898c7425_11 e
example : tests check_9ed1898c7425_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十二条（节选）　城市桥涵设施养护管理单位，应当按照养护技术要求，对桥涵进行养护、维修和管理，
遵照依据核对
-/
def check_9ed1898c7425_12 : Rule := ⟨"城市桥涵设施养护管理单位，", .source, "按照", "养护技术要求", "对桥涵进行养护、维修和管理"⟩
theorem rule_9ed1898c7425_12 (e : Evidence) :
    review check_9ed1898c7425_12 e = .met ↔ fulfilled check_9ed1898c7425_12 e :=
  met_iff check_9ed1898c7425_12 e
example : tests check_9ed1898c7425_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据实际情况安排资金，
遵照依据核对
-/
def check_e01f23aefe45_6 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "实际情况", "安排资金"⟩
theorem rule_e01f23aefe45_6 (e : Evidence) :
    review check_e01f23aefe45_6 e = .met ↔ fulfilled check_e01f23aefe45_6 e :=
  met_iff check_e01f23aefe45_6 e
example : tests check_e01f23aefe45_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十四条（节选）　公园内新建、改建和扩建配套设施项目必须按照批准的设计方案进行，
遵照依据核对
-/
def check_2c8faa8e105d_14 : Rule := ⟨"公园内新建、改建和扩建配套设施项目", .source, "按照", "批准的设计方案", "进行"⟩
theorem rule_2c8faa8e105d_14 (e : Evidence) :
    review check_2c8faa8e105d_14 e = .met ↔ fulfilled check_2c8faa8e105d_14 e :=
  met_iff check_2c8faa8e105d_14 e
example : tests check_2c8faa8e105d_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十八条（节选）　公园设置的游乐、健身和公共服务设施应当与公园功能、规模、景观相适应。
适应关系核对
-/
def check_2c8faa8e105d_18 : Rule := ⟨"公园设置的游乐、健身和公共服务设施", .relation, "与", "公园功能、规模、景观", "相适应"⟩
theorem rule_2c8faa8e105d_18 (e : Evidence) :
    review check_2c8faa8e105d_18 e = .met ↔ fulfilled check_2c8faa8e105d_18 e :=
  met_iff check_2c8faa8e105d_18 e
example : tests check_2c8faa8e105d_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十二条（节选）　市、县（市）节约用水管理机构应当根据全市年度用水总量计划、用水定额以及相应的产业政策，参照计划用水单位的水平衡测试结果、合理用水水平、近年度用水量和发展需求等核定计划用水单位的年度用水计划指标，
遵照依据核对
-/
def check_e0e9044255aa_12 : Rule := ⟨"市、县（市）节约用水管理机构", .source, "根据", "全市年度用水总量计划、用水定额以及相应的产业政策", "参照计划用水单位的水平衡测试结果、合理用水水平、近年度用水量和发展需求等核定计划用水单位的年度用水计划指标"⟩
theorem rule_e0e9044255aa_12 (e : Evidence) :
    review check_e0e9044255aa_12 e = .met ↔ fulfilled check_e0e9044255aa_12 e :=
  met_iff check_e0e9044255aa_12 e
example : tests check_e0e9044255aa_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
