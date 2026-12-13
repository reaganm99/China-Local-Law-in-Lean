import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十六条（节选）　住宅区和公共建设项目应当按照城乡规划要求配建机动车停车场位。
应为事项正反记录核对
-/
def check_65f26fa73389_26 : Rule :=
  ⟨"住宅区和公共建设项目", .duty, "按照城乡规划要求配建机动车停车场位"⟩
theorem rule_65f26fa73389_26 (e : Evidence) :
    (review check_65f26fa73389_26 e = present check_65f26fa73389_26.mode ↔ eligible check_65f26fa73389_26 e ∧
      e.confirms check_65f26fa73389_26.conduct = .yes ∧ e.refutes check_65f26fa73389_26.conduct = .no) ∧
    (review check_65f26fa73389_26 e = absent check_65f26fa73389_26.mode ↔ eligible check_65f26fa73389_26 e ∧
      e.confirms check_65f26fa73389_26.conduct = .no ∧ e.refutes check_65f26fa73389_26.conduct = .yes) ∧
    (review check_65f26fa73389_26 e = .conflict ↔ eligible check_65f26fa73389_26 e ∧
      e.confirms check_65f26fa73389_26.conduct = .yes ∧ e.refutes check_65f26fa73389_26.conduct = .yes) :=
  outcomes check_65f26fa73389_26 e
example : tests check_65f26fa73389_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第四条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持党的领导，遵循政府主导、家庭尽责、社会参与、保障基本、适度普惠、市场运作、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_2adb98857260_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持党的领导，遵循政府主导、家庭尽责、社会参与、保障基本、适度普惠、市场运作、自愿选择、就近便利的原则"⟩
theorem rule_2adb98857260_4 (e : Evidence) :
    (review check_2adb98857260_4 e = present check_2adb98857260_4.mode ↔ eligible check_2adb98857260_4 e ∧
      e.confirms check_2adb98857260_4.conduct = .yes ∧ e.refutes check_2adb98857260_4.conduct = .no) ∧
    (review check_2adb98857260_4 e = absent check_2adb98857260_4.mode ↔ eligible check_2adb98857260_4 e ∧
      e.confirms check_2adb98857260_4.conduct = .no ∧ e.refutes check_2adb98857260_4.conduct = .yes) ∧
    (review check_2adb98857260_4 e = .conflict ↔ eligible check_2adb98857260_4 e ∧
      e.confirms check_2adb98857260_4.conduct = .yes ∧ e.refutes check_2adb98857260_4.conduct = .yes) :=
  outcomes check_2adb98857260_4 e
example : tests check_2adb98857260_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第三十九条（节选）　12345政务服务便民热线受理有关居家养老服务的投诉举报，有关部门应当按照职责及时处理。
应为事项正反记录核对
-/
def check_2adb98857260_39 : Rule :=
  ⟨"12345政务服务便民热线受理有关居家养老服务的投诉举报，有关部门", .duty, "按照职责及时处理"⟩
theorem rule_2adb98857260_39 (e : Evidence) :
    (review check_2adb98857260_39 e = present check_2adb98857260_39.mode ↔ eligible check_2adb98857260_39 e ∧
      e.confirms check_2adb98857260_39.conduct = .yes ∧ e.refutes check_2adb98857260_39.conduct = .no) ∧
    (review check_2adb98857260_39 e = absent check_2adb98857260_39.mode ↔ eligible check_2adb98857260_39 e ∧
      e.confirms check_2adb98857260_39.conduct = .no ∧ e.refutes check_2adb98857260_39.conduct = .yes) ∧
    (review check_2adb98857260_39 e = .conflict ↔ eligible check_2adb98857260_39 e ∧
      e.confirms check_2adb98857260_39.conduct = .yes ∧ e.refutes check_2adb98857260_39.conduct = .yes) :=
  outcomes check_2adb98857260_39 e
example : tests check_2adb98857260_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十条（节选）　从事丧葬用品生产、经营和服务业务的单位和个人，必须经市民政部门审核批准，到工商行政管理部门办理营业执照。
应为事项正反记录核对
-/
def check_7540a8dd8169_20 : Rule :=
  ⟨"从事丧葬用品生产、经营和服务业务的单位和个人，", .duty, "经市民政部门审核批准，到工商行政管理部门办理营业执照"⟩
theorem rule_7540a8dd8169_20 (e : Evidence) :
    (review check_7540a8dd8169_20 e = present check_7540a8dd8169_20.mode ↔ eligible check_7540a8dd8169_20 e ∧
      e.confirms check_7540a8dd8169_20.conduct = .yes ∧ e.refutes check_7540a8dd8169_20.conduct = .no) ∧
    (review check_7540a8dd8169_20 e = absent check_7540a8dd8169_20.mode ↔ eligible check_7540a8dd8169_20 e ∧
      e.confirms check_7540a8dd8169_20.conduct = .no ∧ e.refutes check_7540a8dd8169_20.conduct = .yes) ∧
    (review check_7540a8dd8169_20 e = .conflict ↔ eligible check_7540a8dd8169_20 e ∧
      e.confirms check_7540a8dd8169_20.conduct = .yes ∧ e.refutes check_7540a8dd8169_20.conduct = .yes) :=
  outcomes check_7540a8dd8169_20 e
example : tests check_7540a8dd8169_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第三条（节选）　河道管理应当坚持全面规划，统筹兼顾，治管并重，综合利用和服从防洪的原则。
应为事项正反记录核对
-/
def check_7bc2d5dfc859_3 : Rule :=
  ⟨"河道管理", .duty, "坚持全面规划，统筹兼顾，治管并重，综合利用和服从防洪的原则"⟩
theorem rule_7bc2d5dfc859_3 (e : Evidence) :
    (review check_7bc2d5dfc859_3 e = present check_7bc2d5dfc859_3.mode ↔ eligible check_7bc2d5dfc859_3 e ∧
      e.confirms check_7bc2d5dfc859_3.conduct = .yes ∧ e.refutes check_7bc2d5dfc859_3.conduct = .no) ∧
    (review check_7bc2d5dfc859_3 e = absent check_7bc2d5dfc859_3.mode ↔ eligible check_7bc2d5dfc859_3 e ∧
      e.confirms check_7bc2d5dfc859_3.conduct = .no ∧ e.refutes check_7bc2d5dfc859_3.conduct = .yes) ∧
    (review check_7bc2d5dfc859_3 e = .conflict ↔ eligible check_7bc2d5dfc859_3 e ∧
      e.confirms check_7bc2d5dfc859_3.conduct = .yes ∧ e.refutes check_7bc2d5dfc859_3.conduct = .yes) :=
  outcomes check_7bc2d5dfc859_3 e
example : tests check_7bc2d5dfc859_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第三条（节选）　法治宣传教育应当与法治实践相结合、与精神文明建设实践相结合、与生产生活实践相结合，大力培育和践行社会主义核心价值观。
应为事项正反记录核对
-/
def check_f7b888c6c7c2_3 : Rule :=
  ⟨"法治宣传教育", .duty, "与法治实践相结合、与精神文明建设实践相结合、与生产生活实践相结合，大力培育和践行社会主义核心价值观"⟩
theorem rule_f7b888c6c7c2_3 (e : Evidence) :
    (review check_f7b888c6c7c2_3 e = present check_f7b888c6c7c2_3.mode ↔ eligible check_f7b888c6c7c2_3 e ∧
      e.confirms check_f7b888c6c7c2_3.conduct = .yes ∧ e.refutes check_f7b888c6c7c2_3.conduct = .no) ∧
    (review check_f7b888c6c7c2_3 e = absent check_f7b888c6c7c2_3.mode ↔ eligible check_f7b888c6c7c2_3 e ∧
      e.confirms check_f7b888c6c7c2_3.conduct = .no ∧ e.refutes check_f7b888c6c7c2_3.conduct = .yes) ∧
    (review check_f7b888c6c7c2_3 e = .conflict ↔ eligible check_f7b888c6c7c2_3 e ∧
      e.confirms check_f7b888c6c7c2_3.conduct = .yes ∧ e.refutes check_f7b888c6c7c2_3.conduct = .yes) :=
  outcomes check_f7b888c6c7c2_3 e
example : tests check_f7b888c6c7c2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照法治宣传教育规划和年度计划，结合本单位实际，制定本单位法治宣传教育计划，确定人员负责法治宣传教育工作，面向社会广泛宣传所涉及、所执行的法律法规。
应为事项正反记录核对
-/
def check_f7b888c6c7c2_5 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, "按照法治宣传教育规划和年度计划，结合本单位实际，制定本单位法治宣传教育计划，确定人员负责法治宣传教育工作，面向社会广泛宣传所涉及、所执行的法律法规"⟩
theorem rule_f7b888c6c7c2_5 (e : Evidence) :
    (review check_f7b888c6c7c2_5 e = present check_f7b888c6c7c2_5.mode ↔ eligible check_f7b888c6c7c2_5 e ∧
      e.confirms check_f7b888c6c7c2_5.conduct = .yes ∧ e.refutes check_f7b888c6c7c2_5.conduct = .no) ∧
    (review check_f7b888c6c7c2_5 e = absent check_f7b888c6c7c2_5.mode ↔ eligible check_f7b888c6c7c2_5 e ∧
      e.confirms check_f7b888c6c7c2_5.conduct = .no ∧ e.refutes check_f7b888c6c7c2_5.conduct = .yes) ∧
    (review check_f7b888c6c7c2_5 e = .conflict ↔ eligible check_f7b888c6c7c2_5 e ∧
      e.confirms check_f7b888c6c7c2_5.conduct = .yes ∧ e.refutes check_f7b888c6c7c2_5.conduct = .yes) :=
  outcomes check_f7b888c6c7c2_5 e
example : tests check_f7b888c6c7c2_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十八条（节选）　涉及人身、财产安全以及其他有特定要求的设施设备，物业服务人应当委托具有相应资质的专业单位维修和养护。
应为事项正反记录核对
-/
def check_59f22f234ef8_38 : Rule :=
  ⟨"涉及人身、财产安全以及其他有特定要求的设施设备，物业服务人", .duty, "委托具有相应资质的专业单位维修和养护"⟩
theorem rule_59f22f234ef8_38 (e : Evidence) :
    (review check_59f22f234ef8_38 e = present check_59f22f234ef8_38.mode ↔ eligible check_59f22f234ef8_38 e ∧
      e.confirms check_59f22f234ef8_38.conduct = .yes ∧ e.refutes check_59f22f234ef8_38.conduct = .no) ∧
    (review check_59f22f234ef8_38 e = absent check_59f22f234ef8_38.mode ↔ eligible check_59f22f234ef8_38 e ∧
      e.confirms check_59f22f234ef8_38.conduct = .no ∧ e.refutes check_59f22f234ef8_38.conduct = .yes) ∧
    (review check_59f22f234ef8_38 e = .conflict ↔ eligible check_59f22f234ef8_38 e ∧
      e.confirms check_59f22f234ef8_38.conduct = .yes ∧ e.refutes check_59f22f234ef8_38.conduct = .yes) :=
  outcomes check_59f22f234ef8_38 e
example : tests check_59f22f234ef8_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十条（节选）　有关部门应当在项目申报、科研条件保障、户籍迁移、社会保障、子女入学等方面提供便利和优待。
应为事项正反记录核对
-/
def check_a3d245287a44_20 : Rule :=
  ⟨"有关部门", .duty, "在项目申报、科研条件保障、户籍迁移、社会保障、子女入学等方面提供便利和优待"⟩
theorem rule_a3d245287a44_20 (e : Evidence) :
    (review check_a3d245287a44_20 e = present check_a3d245287a44_20.mode ↔ eligible check_a3d245287a44_20 e ∧
      e.confirms check_a3d245287a44_20.conduct = .yes ∧ e.refutes check_a3d245287a44_20.conduct = .no) ∧
    (review check_a3d245287a44_20 e = absent check_a3d245287a44_20.mode ↔ eligible check_a3d245287a44_20 e ∧
      e.confirms check_a3d245287a44_20.conduct = .no ∧ e.refutes check_a3d245287a44_20.conduct = .yes) ∧
    (review check_a3d245287a44_20 e = .conflict ↔ eligible check_a3d245287a44_20 e ∧
      e.confirms check_a3d245287a44_20.conduct = .yes ∧ e.refutes check_a3d245287a44_20.conduct = .yes) :=
  outcomes check_a3d245287a44_20 e
example : tests check_a3d245287a44_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
