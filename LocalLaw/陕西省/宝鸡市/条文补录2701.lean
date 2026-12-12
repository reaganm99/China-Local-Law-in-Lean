import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第八条（节选）　市、县（区）人民政府及其相关部门应当通过多种形式，开展依法文明养犬、狂犬病防治等宣传教育工作。
明示途径核对
-/
def check_15b3136bd09d_8 : Rule := ⟨"市、县（区）人民政府及其相关部门", .means, "通过", "多种形式", "开展依法文明养犬、狂犬病防治等宣传教育工作"⟩
theorem rule_15b3136bd09d_8 (e : Evidence) :
    review check_15b3136bd09d_8 e = .met ↔ fulfilled check_15b3136bd09d_8 e :=
  met_iff check_15b3136bd09d_8 e
example : tests check_15b3136bd09d_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八十四条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_b74a5cc24ea3_84 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_b74a5cc24ea3_84 (e : Evidence) :
    review check_b74a5cc24ea3_84 e = .met ↔ fulfilled check_b74a5cc24ea3_84 e :=
  met_iff check_b74a5cc24ea3_84 e
example : tests check_b74a5cc24ea3_84 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二十三条（节选）　城市公共交通企业应当依照法律、法规和国家有关规定，对老年人、残疾人、现役军人等相关群体乘坐公共交通工具提供优待。
遵照依据核对
-/
def check_9eb9a0c108b6_23 : Rule := ⟨"城市公共交通企业", .source, "依照", "法律、法规和国家有关规定", "对老年人、残疾人、现役军人等相关群体乘坐公共交通工具提供优待"⟩
theorem rule_9eb9a0c108b6_23 (e : Evidence) :
    review check_9eb9a0c108b6_23 e = .met ↔ fulfilled check_9eb9a0c108b6_23 e :=
  met_iff check_9eb9a0c108b6_23 e
example : tests check_9eb9a0c108b6_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十条（节选）　市、县（区）、镇人民政府和街道办事处应当采取措施，调整能源结构，
明示途径核对
-/
def check_0af3265117b0_20 : Rule := ⟨"市、县（区）、镇人民政府和街道办事处", .means, "采取", "措施", "调整能源结构"⟩
theorem rule_0af3265117b0_20 (e : Evidence) :
    review check_0af3265117b0_20 e = .met ↔ fulfilled check_0af3265117b0_20 e :=
  met_iff check_0af3265117b0_20 e
example : tests check_0af3265117b0_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等措施，减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_0af3265117b0_40 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等措施", "减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_0af3265117b0_40 (e : Evidence) :
    review check_0af3265117b0_40 e = .met ↔ fulfilled check_0af3265117b0_40 e :=
  met_iff check_0af3265117b0_40 e
example : tests check_0af3265117b0_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十二条（节选）　储油库、加油站和油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_0af3265117b0_42 : Rule := ⟨"储油库、加油站和油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_0af3265117b0_42 (e : Evidence) :
    review check_0af3265117b0_42 e = .met ↔ fulfilled check_0af3265117b0_42 e :=
  met_iff check_0af3265117b0_42 e
example : tests check_0af3265117b0_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
