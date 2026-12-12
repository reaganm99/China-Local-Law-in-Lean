import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十四条（节选）　政府投资建设的城市绿地应当通过招标投标等方式，确定绿化养护企业，
明示途径核对
-/
def check_6b9dbf899700_24 : Rule := ⟨"政府投资建设的城市绿地", .means, "通过", "招标投标等方式", "确定绿化养护企业"⟩
theorem rule_6b9dbf899700_24 (e : Evidence) :
    review check_6b9dbf899700_24 e = .met ↔ fulfilled check_6b9dbf899700_24 e :=
  met_iff check_6b9dbf899700_24 e
example : tests check_6b9dbf899700_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十六条（节选）　城市绿化行政主管部门和养护单位以及个人，应当按照城市绿化养护标准，对管辖范围内的树木花草和绿化设施加强养护和管理。
遵照依据核对
-/
def check_6b9dbf899700_26 : Rule := ⟨"城市绿化行政主管部门和养护单位以及个人，", .source, "按照", "城市绿化养护标准", "对管辖范围内的树木花草和绿化设施加强养护和管理"⟩
theorem rule_6b9dbf899700_26 (e : Evidence) :
    review check_6b9dbf899700_26 e = .met ↔ fulfilled check_6b9dbf899700_26 e :=
  met_iff check_6b9dbf899700_26 e
example : tests check_6b9dbf899700_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当根据国家、省和市制定的标准，搞好本单位的环境卫生。
遵照依据核对
-/
def check_3ae52e018cc5_9 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .source, "根据", "国家、省和市制定的标准", "搞好本单位的环境卫生"⟩
theorem rule_3ae52e018cc5_9 (e : Evidence) :
    review check_3ae52e018cc5_9 e = .met ↔ fulfilled check_3ae52e018cc5_9 e :=
  met_iff check_3ae52e018cc5_9 e
example : tests check_3ae52e018cc5_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第十一条（节选）　建设单位采购电梯的选型、配置应当与建筑结构设计、使用需求相适应，
适应关系核对
-/
def check_5b0652b90ba5_11 : Rule := ⟨"建设单位采购电梯的选型、配置", .relation, "与", "建筑结构设计、使用需求", "相适应"⟩
theorem rule_5b0652b90ba5_11 (e : Evidence) :
    review check_5b0652b90ba5_11 e = .met ↔ fulfilled check_5b0652b90ba5_11 e :=
  met_iff check_5b0652b90ba5_11 e
example : tests check_5b0652b90ba5_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十五条（节选）　市、县（区）人民政府及其相关部门、相关单位应当按照红色文化资源保护传承的实际需要，加强专业人员培养和队伍建设，
遵照依据核对
-/
def check_c71f2b232db9_15 : Rule := ⟨"市、县（区）人民政府及其相关部门、相关单位", .source, "按照", "红色文化资源保护传承的实际需要", "加强专业人员培养和队伍建设"⟩
theorem rule_c71f2b232db9_15 (e : Evidence) :
    review check_c71f2b232db9_15 e = .met ↔ fulfilled check_c71f2b232db9_15 e :=
  met_iff check_c71f2b232db9_15 e
example : tests check_c71f2b232db9_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
