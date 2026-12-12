import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十三条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_f9df89fcc933_13 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_f9df89fcc933_13 (e : Evidence) :
    review check_f9df89fcc933_13 e = .met ↔ fulfilled check_f9df89fcc933_13 e :=
  met_iff check_f9df89fcc933_13 e
example : tests check_f9df89fcc933_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第五条（节选）　已经取得使用权的地方铁路建设用地，应当按照批准的范围和用途使用，
遵照依据核对
-/
def check_cb0a7a86f671_5 : Rule := ⟨"已经取得使用权的地方铁路建设用地，", .source, "按照", "批准的范围和用途", "使用"⟩
theorem rule_cb0a7a86f671_5 (e : Evidence) :
    review check_cb0a7a86f671_5 e = .met ↔ fulfilled check_cb0a7a86f671_5 e :=
  met_iff check_cb0a7a86f671_5 e
example : tests check_cb0a7a86f671_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十九条（节选）　志愿服务组织为志愿者安排的志愿服务活动，应当与志愿者的年龄、身体和智力状况相适应，
适应关系核对
-/
def check_984b0df7da74_19 : Rule := ⟨"志愿服务组织为志愿者安排的志愿服务活动，", .relation, "与", "志愿者的年龄、身体和智力状况", "相适应"⟩
theorem rule_984b0df7da74_19 (e : Evidence) :
    review check_984b0df7da74_19 e = .met ↔ fulfilled check_984b0df7da74_19 e :=
  met_iff check_984b0df7da74_19 e
example : tests check_984b0df7da74_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当通过多种形式宣传热线功能以及相关法律法规，
明示途径核对
-/
def check_91d11344c4e4_8 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .means, "通过", "多种形式", "宣传热线功能以及相关法律法规"⟩
theorem rule_91d11344c4e4_8 (e : Evidence) :
    review check_91d11344c4e4_8 e = .met ↔ fulfilled check_91d11344c4e4_8 e :=
  met_iff check_91d11344c4e4_8 e
example : tests check_91d11344c4e4_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十六条（节选）　市、县（市）区人民政府和企业事业组织应当采取措施，提高科学技术人员的社会地位和工资、福利待遇，
明示途径核对
-/
def check_fa3276c16b72_36 : Rule := ⟨"市、县（市）区人民政府和企业事业组织", .means, "采取", "措施", "提高科学技术人员的社会地位和工资、福利待遇"⟩
theorem rule_fa3276c16b72_36 (e : Evidence) :
    review check_fa3276c16b72_36 e = .met ↔ fulfilled check_fa3276c16b72_36 e :=
  met_iff check_fa3276c16b72_36 e
example : tests check_fa3276c16b72_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十条（节选）　对有突出贡献的中青年科学技术人员应当按照有关规定，破格晋升技术职称。
遵照依据核对
-/
def check_fa3276c16b72_40 : Rule := ⟨"对有突出贡献的中青年科学技术人员", .source, "按照", "有关规定", "破格晋升技术职称"⟩
theorem rule_fa3276c16b72_40 (e : Evidence) :
    review check_fa3276c16b72_40 e = .met ↔ fulfilled check_fa3276c16b72_40 e :=
  met_iff check_fa3276c16b72_40 e
example : tests check_fa3276c16b72_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第八条（节选）　计划用水指标应当根据省政府规定的行业用水定额确定。
遵照依据核对
-/
def check_28f13bc2917b_8 : Rule := ⟨"计划用水指标", .source, "根据", "省政府规定的行业用水定额", "确定"⟩
theorem rule_28f13bc2917b_8 (e : Evidence) :
    review check_28f13bc2917b_8 e = .met ↔ fulfilled check_28f13bc2917b_8 e :=
  met_iff check_28f13bc2917b_8 e
example : tests check_28f13bc2917b_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十七条（节选）　工业用水应当采取循环用水、一水多用等节水措施，降低水的消耗量，
明示途径核对
-/
def check_28f13bc2917b_17 : Rule := ⟨"工业用水", .means, "采取", "循环用水、一水多用等节水措施", "降低水的消耗量"⟩
theorem rule_28f13bc2917b_17 (e : Evidence) :
    review check_28f13bc2917b_17 e = .met ↔ fulfilled check_28f13bc2917b_17 e :=
  met_iff check_28f13bc2917b_17 e
example : tests check_28f13bc2917b_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十五条（节选）　建筑物的设计和建造应当依照有关法律、行政法规的规定，采用节能型的建筑结构、材料、器具和产品，
遵照依据核对
-/
def check_8849bf7d82dd_15 : Rule := ⟨"建筑物的设计和建造", .source, "依照", "有关法律、行政法规的规定", "采用节能型的建筑结构、材料、器具和产品"⟩
theorem rule_8849bf7d82dd_15 (e : Evidence) :
    review check_8849bf7d82dd_15 e = .met ↔ fulfilled check_8849bf7d82dd_15 e :=
  met_iff check_8849bf7d82dd_15 e
example : tests check_8849bf7d82dd_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十八条（节选）　管委会应当根据风景区规划确定风景区内商业网点的设置和经营业户总量。
遵照依据核对
-/
def check_f9b6e26766b2_18 : Rule := ⟨"管委会", .source, "根据", "风景区规划", "确定风景区内商业网点的设置和经营业户总量"⟩
theorem rule_f9b6e26766b2_18 (e : Evidence) :
    review check_f9b6e26766b2_18 e = .met ↔ fulfilled check_f9b6e26766b2_18 e :=
  met_iff check_f9b6e26766b2_18 e
example : tests check_f9b6e26766b2_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
