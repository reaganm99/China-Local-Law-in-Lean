import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十七条（节选）　从事经营性犬只寄养、美容、培训、配种等活动的，经营者应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_f5c7de060190_37 : Rule := ⟨"从事经营性犬只寄养、美容、培训、配种等活动的，经营者", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_f5c7de060190_37 (e : Evidence) :
    review check_f5c7de060190_37 e = .met ↔ fulfilled check_f5c7de060190_37 e :=
  met_iff check_f5c7de060190_37 e
example : tests check_f5c7de060190_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十九条（节选）　市、区人民政府应当通过新建、改造、租赁等方式，建立以家庭为基础、企业和机构为主体、社区为纽带、满足老年人服务需求的居家社区养老服务网络，
明示途径核对
-/
def check_cb2e96c044b7_19 : Rule := ⟨"市、区人民政府", .means, "通过", "新建、改造、租赁等方式", "建立以家庭为基础、企业和机构为主体、社区为纽带、满足老年人服务需求的居家社区养老服务网络"⟩
theorem rule_cb2e96c044b7_19 (e : Evidence) :
    review check_cb2e96c044b7_19 e = .met ↔ fulfilled check_cb2e96c044b7_19 e :=
  met_iff check_cb2e96c044b7_19 e
example : tests check_cb2e96c044b7_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十八条（节选）　各级人民政府及其相关部门应当按照各自职责加强本市地方性法规实施过程中的普法宣传教育工作，
遵照依据核对
-/
def check_2dca31dee04a_48 : Rule := ⟨"各级人民政府及其相关部门", .source, "按照", "各自职责", "加强本市地方性法规实施过程中的普法宣传教育工作"⟩
theorem rule_2dca31dee04a_48 (e : Evidence) :
    review check_2dca31dee04a_48 e = .met ↔ fulfilled check_2dca31dee04a_48 e :=
  met_iff check_2dca31dee04a_48 e
example : tests check_2dca31dee04a_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十条（节选）　纳入保护名录的保护对象应当按照法律法规的要求编制保护规划。
遵照依据核对
-/
def check_998ca2410280_20 : Rule := ⟨"纳入保护名录的保护对象", .source, "按照", "法律法规的要求", "编制保护规划"⟩
theorem rule_998ca2410280_20 (e : Evidence) :
    review check_998ca2410280_20 e = .met ↔ fulfilled check_998ca2410280_20 e :=
  met_iff check_998ca2410280_20 e
example : tests check_998ca2410280_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十条（节选）　受托方收集、贮存、运输、利用、处置工业固体废物，应当依照有关法律法规的规定和合同约定履行污染防治要求，
遵照依据核对
-/
def check_db5909ecc6ec_10 : Rule := ⟨"受托方收集、贮存、运输、利用、处置工业固体废物，", .source, "依照", "有关法律法规的规定和合同约定", "履行污染防治要求"⟩
theorem rule_db5909ecc6ec_10 (e : Evidence) :
    review check_db5909ecc6ec_10 e = .met ↔ fulfilled check_db5909ecc6ec_10 e :=
  met_iff check_db5909ecc6ec_10 e
example : tests check_db5909ecc6ec_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十一条（节选）　市、区精神文明建设委员会及其办事机构应当依据法律、法规和有关规定，对文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明建设先进典型给予表彰和奖励。
遵照依据核对
-/
def check_8449a2a20fc1_31 : Rule := ⟨"市、区精神文明建设委员会及其办事机构", .source, "依据", "法律、法规和有关规定", "对文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明建设先进典型给予表彰和奖励"⟩
theorem rule_8449a2a20fc1_31 (e : Evidence) :
    review check_8449a2a20fc1_31 e = .met ↔ fulfilled check_8449a2a20fc1_31 e :=
  met_iff check_8449a2a20fc1_31 e
example : tests check_8449a2a20fc1_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十三条（节选）　市精神文明建设委员会办事机构应当根据本市文明行为促进工作的现状和目标，动态调整不文明行为重点治理清单内容。
遵照依据核对
-/
def check_8449a2a20fc1_33 : Rule := ⟨"市精神文明建设委员会办事机构", .source, "根据", "本市文明行为促进工作的现状和目标", "动态调整不文明行为重点治理清单内容"⟩
theorem rule_8449a2a20fc1_33 (e : Evidence) :
    review check_8449a2a20fc1_33 e = .met ↔ fulfilled check_8449a2a20fc1_33 e :=
  met_iff check_8449a2a20fc1_33 e
example : tests check_8449a2a20fc1_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十四条（节选）　对获得最低生活保障救助后生活仍有困难的重度残疾、一户多残、老残一体等特殊困难的残疾人，市、区人民政府应当采取其他救助措施保障其基本生活。
明示途径核对
-/
def check_ad368ed28607_34 : Rule := ⟨"对获得最低生活保障救助后生活仍有困难的重度残疾、一户多残、老残一体等特殊困难的残疾人，市、区人民政府", .means, "采取", "其他救助措施", "保障其基本生活"⟩
theorem rule_ad368ed28607_34 (e : Evidence) :
    review check_ad368ed28607_34 e = .met ↔ fulfilled check_ad368ed28607_34 e :=
  met_iff check_ad368ed28607_34 e
example : tests check_ad368ed28607_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十五条（节选）　行政服务机构、社区服务机构和供水、供电、供气、供热等公共服务机构，以及提供医疗健康、社会保障、金融业务、生活缴费等服务事项的公共服务场所，应当结合设施设备条件和所提供的服务内容，为残疾人提供辅助器具、咨询引导、字幕报站、语音提示、手语、盲文等无障碍服务。
结合情形核对
-/
def check_ad368ed28607_45 : Rule := ⟨"行政服务机构、社区服务机构和供水、供电、供气、供热等公共服务机构，以及提供医疗健康、社会保障、金融业务、生活缴费等服务事项的公共服务场所，", .circumstance, "结合", "设施设备条件和所提供的服务内容", "为残疾人提供辅助器具、咨询引导、字幕报站、语音提示、手语、盲文等无障碍服务"⟩
theorem rule_ad368ed28607_45 (e : Evidence) :
    review check_ad368ed28607_45 e = .met ↔ fulfilled check_ad368ed28607_45 e :=
  met_iff check_ad368ed28607_45 e
example : tests check_ad368ed28607_45 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第四条（节选）　市、区、镇人民政府（街道办事处）应当采取防治河涌水污染的对策和措施，对本行政区域内的河涌水环境质量负责。
明示途径核对
-/
def check_a0cb29cc9591_4 : Rule := ⟨"市、区、镇人民政府（街道办事处）", .means, "采取", "防治河涌水污染的对策和措施", "对本行政区域内的河涌水环境质量负责"⟩
theorem rule_a0cb29cc9591_4 (e : Evidence) :
    review check_a0cb29cc9591_4 e = .met ↔ fulfilled check_a0cb29cc9591_4 e :=
  met_iff check_a0cb29cc9591_4 e
example : tests check_a0cb29cc9591_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十五条（节选）　市、区、镇人民政府（街道办事处）应当按照水功能区目标、水生态环境保护规划以及水污染防治规划开展河涌水污染防治。
遵照依据核对
-/
def check_a0cb29cc9591_15 : Rule := ⟨"市、区、镇人民政府（街道办事处）", .source, "按照", "水功能区目标、水生态环境", "保护规划以及水污染防治规划开展河涌水污染防治"⟩
theorem rule_a0cb29cc9591_15 (e : Evidence) :
    review check_a0cb29cc9591_15 e = .met ↔ fulfilled check_a0cb29cc9591_15 e :=
  met_iff check_a0cb29cc9591_15 e
example : tests check_a0cb29cc9591_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十七条（节选）　市、区人民政府应当通过政策扶持、资金资助等方式，鼓励本地高等院校和企业加强人才队伍建设，
明示途径核对
-/
def check_8bd2d2edc5cc_17 : Rule := ⟨"市、区人民政府", .means, "通过", "政策扶持、资金资助等方式", "鼓励本地高等院校和企业加强人才队伍建设"⟩
theorem rule_8bd2d2edc5cc_17 (e : Evidence) :
    review check_8bd2d2edc5cc_17 e = .met ↔ fulfilled check_8bd2d2edc5cc_17 e :=
  met_iff check_8bd2d2edc5cc_17 e
example : tests check_8bd2d2edc5cc_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
