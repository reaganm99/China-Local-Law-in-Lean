import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十一条（节选）　县（市、区）人民政府应当按照国家和省有关规定，将传统村落保护规划纳入村庄规划。
遵照依据核对
-/
def check_1e79e6de61e2_11 : Rule := ⟨"县（市、区）人民政府", .source, "按照", "国家和省有关规定", "将传统村落保护规划纳入村庄规划"⟩
theorem rule_1e79e6de61e2_11 (e : Evidence) :
    review check_1e79e6de61e2_11 e = .met ↔ fulfilled check_1e79e6de61e2_11 e :=
  met_iff check_1e79e6de61e2_11 e
example : tests check_1e79e6de61e2_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第七条（节选）　市、县（市）、区人民政府和安庆经济技术开发区、安庆高新技术产业开发区管委会和相关行政管理部门、基层群众性自治组织、物业服务企业等应当通过多种形式，开展依法养犬、文明养犬的宣传教育。
明示途径核对
-/
def check_0c9fa7fb8606_7 : Rule := ⟨"市、县（市）、区人民政府和安庆经济技术开发区、安庆高新技术产业开发区管委会和相关行政管理部门、基层群众性自治组织、物业服务企业等", .means, "通过", "多种形式", "开展依法养犬、文明养犬的宣传教育"⟩
theorem rule_0c9fa7fb8606_7 (e : Evidence) :
    review check_0c9fa7fb8606_7 e = .met ↔ fulfilled check_0c9fa7fb8606_7 e :=
  met_iff check_0c9fa7fb8606_7 e
example : tests check_0c9fa7fb8606_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第七条（节选）　国家机关、群团组织、企业事业单位和其他组织应当结合自身实际，积极参与文明行为促进工作。
结合情形核对
-/
def check_85609d084b91_7 : Rule := ⟨"国家机关、群团组织、企业事业单位和其他组织", .circumstance, "结合", "自身实际", "积极参与文明行为促进工作"⟩
theorem rule_85609d084b91_7 (e : Evidence) :
    review check_85609d084b91_7 e = .met ↔ fulfilled check_85609d084b91_7 e :=
  met_iff check_85609d084b91_7 e
example : tests check_85609d084b91_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第七条（节选）　在生产、流通、消费等环节全面推进资源节约集约利用，任何单位和个人都应当采取措施，预防和减少固体废物产生，
明示途径核对
-/
def check_2460bbe74fb5_7 : Rule := ⟨"在生产、流通、消费等环节全面推进资源节约集约利用，任何单位和个人都", .means, "采取", "措施", "预防和减少固体废物产生"⟩
theorem rule_2460bbe74fb5_7 (e : Evidence) :
    review check_2460bbe74fb5_7 e = .met ↔ fulfilled check_2460bbe74fb5_7 e :=
  met_iff check_2460bbe74fb5_7 e
example : tests check_2460bbe74fb5_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十五条（节选）　风景区内建（构）筑物的布局、高度、体量、造型、风格和色调，应当与周围环境相协调。
协调关系核对
-/
def check_d08131d3167d_15 : Rule := ⟨"风景区内建（构）筑物的布局、高度、体量、造型、风格和色调，", .relation, "与", "周围环境", "相协调"⟩
theorem rule_d08131d3167d_15 (e : Evidence) :
    review check_d08131d3167d_15 e = .met ↔ fulfilled check_d08131d3167d_15 e :=
  met_iff check_d08131d3167d_15 e
example : tests check_d08131d3167d_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十四条（节选）　风景区内道路灯饰、环境卫生、广告宣传等设施、设备的设置与选型，应当与风景区景观相协调。
协调关系核对
-/
def check_fd76dc0af5b4_14 : Rule := ⟨"风景区内道路灯饰、环境卫生、广告宣传等设施、设备的设置与选型，", .relation, "与", "风景区景观", "相协调"⟩
theorem rule_fd76dc0af5b4_14 (e : Evidence) :
    review check_fd76dc0af5b4_14 e = .met ↔ fulfilled check_fd76dc0af5b4_14 e :=
  met_iff check_fd76dc0af5b4_14 e
example : tests check_fd76dc0af5b4_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
