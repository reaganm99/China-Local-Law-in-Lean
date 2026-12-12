import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十九条（节选）　市人民政府年度立法计划，应当与常务委员会的年度立法计划相衔接。
衔接关系核对
-/
def check_a86f31bf00d7_19 : Rule := ⟨"市人民政府年度立法计划，", .relation, "与", "常务委员会的年度立法计划", "相衔接"⟩
theorem rule_a86f31bf00d7_19 (e : Evidence) :
    review check_a86f31bf00d7_19 e = .met ↔ fulfilled check_a86f31bf00d7_19 e :=
  met_iff check_a86f31bf00d7_19 e
example : tests check_a86f31bf00d7_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十五条（节选）　对本市地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_a86f31bf00d7_65 : Rule := ⟨"对本市地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_a86f31bf00d7_65 (e : Evidence) :
    review check_a86f31bf00d7_65 e = .met ↔ fulfilled check_a86f31bf00d7_65 e :=
  met_iff check_a86f31bf00d7_65 e
example : tests check_a86f31bf00d7_65 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十条（节选）　市、县级人民政府应当依据城市公园规划和分类建设的要求，加快建设城市公园。
遵照依据核对
-/
def check_95a3f9332520_20 : Rule := ⟨"市、县级人民政府", .source, "依据", "城市公园规划和分类建设的要求", "加快建设城市公园"⟩
theorem rule_95a3f9332520_20 (e : Evidence) :
    review check_95a3f9332520_20 e = .met ↔ fulfilled check_95a3f9332520_20 e :=
  met_iff check_95a3f9332520_20 e
example : tests check_95a3f9332520_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十五条（节选）　城市环境卫生设施建设规划应当与经济社会发展状况、人口分布情况相适应。
适应关系核对
-/
def check_74345f4028a3_25 : Rule := ⟨"城市环境卫生设施建设规划", .relation, "与", "经济社会发展状况、人口分布情况", "相适应"⟩
theorem rule_74345f4028a3_25 (e : Evidence) :
    review check_74345f4028a3_25 e = .met ↔ fulfilled check_74345f4028a3_25 e :=
  met_iff check_74345f4028a3_25 e
example : tests check_74345f4028a3_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三条（节选）　文明行为促进工作应当与本市经济社会发展实际相符合，
符合关系核对
-/
def check_f7999c9f8478_3 : Rule := ⟨"文明行为促进工作", .relation, "与", "本市经济社会发展实际", "相符合"⟩
theorem rule_f7999c9f8478_3 (e : Evidence) :
    review check_f7999c9f8478_3 e = .met ↔ fulfilled check_f7999c9f8478_3 e :=
  met_iff check_f7999c9f8478_3 e
example : tests check_f7999c9f8478_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第九条（节选）　市、县级人民政府住房城乡建设主管部门应当依据海绵城市建设专项规划，将海绵城市年度建设任务纳入城市基础设施建设年度计划，
遵照依据核对
-/
def check_5e4999fb96d6_9 : Rule := ⟨"市、县级人民政府住房城乡建设主管部门", .source, "依据", "海绵城市建设专项规划", "将海绵城市年度建设任务纳入城市基础设施建设年度计划"⟩
theorem rule_5e4999fb96d6_9 (e : Evidence) :
    review check_5e4999fb96d6_9 e = .met ↔ fulfilled check_5e4999fb96d6_9 e :=
  met_iff check_5e4999fb96d6_9 e
example : tests check_5e4999fb96d6_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十八条（节选）　党校（干部学院）等干部教育培训机构应当结合本地实际，将红色文化教育纳入教学内容，
结合情形核对
-/
def check_f9e301db3516_28 : Rule := ⟨"党校（干部学院）等干部教育培训机构", .circumstance, "结合", "本地实际", "将红色文化教育纳入教学内容"⟩
theorem rule_f9e301db3516_28 (e : Evidence) :
    review check_f9e301db3516_28 e = .met ↔ fulfilled check_f9e301db3516_28 e :=
  met_iff check_f9e301db3516_28 e
example : tests check_f9e301db3516_28 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第八条（节选）　新闻媒体应当采取多种形式开展西溪河岸线保护的宣传教育，
明示途径核对
-/
def check_35c5acb87b53_8 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "开展西溪河岸线保护的宣传教育"⟩
theorem rule_35c5acb87b53_8 (e : Evidence) :
    review check_35c5acb87b53_8 e = .met ↔ fulfilled check_35c5acb87b53_8 e :=
  met_iff check_35c5acb87b53_8 e
example : tests check_35c5acb87b53_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十三条（节选）　市、县级人民政府及其相关部门，应当按照西溪河岸线保护规划、修复规范和指标要求，强化生态容量管控，
遵照依据核对
-/
def check_35c5acb87b53_13 : Rule := ⟨"市、县级人民政府及其相关部门，", .source, "按照", "西溪河岸线保护规划、修复规范和指标要求", "强化生态容量管控"⟩
theorem rule_35c5acb87b53_13 (e : Evidence) :
    review check_35c5acb87b53_13 e = .met ↔ fulfilled check_35c5acb87b53_13 e :=
  met_iff check_35c5acb87b53_13 e
example : tests check_35c5acb87b53_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十五条（节选）　邓小平故里纪念园风貌协调区范围内，新建、改建项目整体风貌应当与核心保护区、建设控制区景观、环境相协调，
协调关系核对
-/
def check_23d23624f703_25 : Rule := ⟨"邓小平故里纪念园风貌协调区范围内，新建、改建项目整体风貌", .relation, "与", "核心保护区、建设控制区景观、环境", "相协调"⟩
theorem rule_23d23624f703_25 (e : Evidence) :
    review check_23d23624f703_25 e = .met ↔ fulfilled check_23d23624f703_25 e :=
  met_iff check_23d23624f703_25 e
example : tests check_23d23624f703_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
