import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会团体、城乡基层群众性自治组织、医疗机构及其工作人员对在工作中知悉的妇女个人隐私，应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_7cb2c352e524_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、城乡基层群众性自治组织、医疗机构及其工作人员对在工作中知悉的妇女个人隐私，", .subject, "应当予以保密"⟩
theorem rule_7cb2c352e524_32 (e : Evidence) :
    review check_7cb2c352e524_32 e = .supports ↔ e.scope check_7cb2c352e524_32.lead = .yes ∧
      e.subject check_7cb2c352e524_32.lead = .yes ∧ frameMatches check_7cb2c352e524_32 e = .yes ∧ e.excepted = .no ∧
      found check_7cb2c352e524_32 e true = true ∧ found check_7cb2c352e524_32 e false = false :=
  support_iff check_7cb2c352e524_32 e
example : tests check_7cb2c352e524_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十九条（节选）　市人民政府和沿江区、县人民政府及其有关部门应当依托湿地等自然资源，在沿江景区、公园、乡村旅游景点等推进汽车旅游营地、露营营地建设，配套物资供给、水电保障、道路指引、医疗救助、应急救援等方面的服务保障体系，发展露营文化品牌。
明确要求的主语或事项与履行记录
-/
def check_f97717d27600_19 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府及其有关部门", .subject, "应当依托湿地等自然资源，在沿江景区、公园、乡村旅游景点等推进汽车旅游营地、露营营地建设，配套物资供给、水电保障、道路指引、医疗救助、应急救援等方面的服务保障体系，发展露营文化品牌"⟩
theorem rule_f97717d27600_19 (e : Evidence) :
    review check_f97717d27600_19 e = .supports ↔ e.scope check_f97717d27600_19.lead = .yes ∧
      e.subject check_f97717d27600_19.lead = .yes ∧ frameMatches check_f97717d27600_19 e = .yes ∧ e.excepted = .no ∧
      found check_f97717d27600_19 e true = true ∧ found check_f97717d27600_19 e false = false :=
  support_iff check_f97717d27600_19 e
example : tests check_f97717d27600_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十一条（节选）　国有企业事业单位发生产权变动时，应当在同级国有资产管理部门和档案行政管理部门的监督指导下，对其档案进行清理、处置。
明确要求的办理场合与履行记录
-/
def check_0dff670eab84_11 : Rule :=
  ⟨"国有企业事业单位发生产权变动时，", .event, "应当在同级国有资产管理部门和档案行政管理部门的监督指导下，对其档案进行清理、处置"⟩
theorem rule_0dff670eab84_11 (e : Evidence) :
    review check_0dff670eab84_11 e = .supports ↔ e.scope check_0dff670eab84_11.lead = .yes ∧
      e.subject check_0dff670eab84_11.lead = .yes ∧ frameMatches check_0dff670eab84_11 e = .yes ∧ e.excepted = .no ∧
      found check_0dff670eab84_11 e true = true ∧ found check_0dff670eab84_11 e false = false :=
  support_iff check_0dff670eab84_11 e
example : tests check_0dff670eab84_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第三条（节选）　急救中心应当设置“120”呼叫受理系统及指挥调度平台。
明确要求的主语或事项与履行记录
-/
def check_f83d7fcb1036_3 : Rule :=
  ⟨"急救中心", .subject, "应当设置“120”呼叫受理系统及指挥调度平台"⟩
theorem rule_f83d7fcb1036_3 (e : Evidence) :
    review check_f83d7fcb1036_3 e = .supports ↔ e.scope check_f83d7fcb1036_3.lead = .yes ∧
      e.subject check_f83d7fcb1036_3.lead = .yes ∧ frameMatches check_f83d7fcb1036_3 e = .yes ∧ e.excepted = .no ∧
      found check_f83d7fcb1036_3 e true = true ∧ found check_f83d7fcb1036_3 e false = false :=
  support_iff check_f83d7fcb1036_3 e
example : tests check_f83d7fcb1036_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十条（节选）　在院前医疗急救资源短缺的农村地区，县级卫生健康主管部门应当根据实际需要，在乡镇卫生院设置急救站，承担院前医疗急救工作。
明确要求的主语或事项与履行记录
-/
def check_f83d7fcb1036_10 : Rule :=
  ⟨"在院前医疗急救资源短缺的农村地区，县级卫生健康主管部门", .subject, "应当根据实际需要，在乡镇卫生院设置急救站，承担院前医疗急救工作"⟩
theorem rule_f83d7fcb1036_10 (e : Evidence) :
    review check_f83d7fcb1036_10 e = .supports ↔ e.scope check_f83d7fcb1036_10.lead = .yes ∧
      e.subject check_f83d7fcb1036_10.lead = .yes ∧ frameMatches check_f83d7fcb1036_10 e = .yes ∧ e.excepted = .no ∧
      found check_f83d7fcb1036_10 e true = true ∧ found check_f83d7fcb1036_10 e false = false :=
  support_iff check_f83d7fcb1036_10 e
example : tests check_f83d7fcb1036_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十四条（节选）　机场、火车站、轨道交通站点等公共场所，应当按照有关要求配备自动体外除颤器等必要的急救器械、药品。
明确要求的主语或事项与履行记录
-/
def check_f83d7fcb1036_14 : Rule :=
  ⟨"机场、火车站、轨道交通站点等公共场所，", .subject, "应当按照有关要求配备自动体外除颤器等必要的急救器械、药品"⟩
theorem rule_f83d7fcb1036_14 (e : Evidence) :
    review check_f83d7fcb1036_14 e = .supports ↔ e.scope check_f83d7fcb1036_14.lead = .yes ∧
      e.subject check_f83d7fcb1036_14.lead = .yes ∧ frameMatches check_f83d7fcb1036_14 e = .yes ∧ e.excepted = .no ∧
      found check_f83d7fcb1036_14 e true = true ∧ found check_f83d7fcb1036_14 e false = false :=
  support_iff check_f83d7fcb1036_14 e
example : tests check_f83d7fcb1036_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十二条（节选）　行人和行驶中的车辆遇到执行急救任务的院前医疗急救救护车，应当主动让行。
明确要求的主语或事项与履行记录
-/
def check_f83d7fcb1036_22 : Rule :=
  ⟨"行人和行驶中的车辆遇到执行急救任务的院前医疗急救救护车，", .subject, "应当主动让行"⟩
theorem rule_f83d7fcb1036_22 (e : Evidence) :
    review check_f83d7fcb1036_22 e = .supports ↔ e.scope check_f83d7fcb1036_22.lead = .yes ∧
      e.subject check_f83d7fcb1036_22.lead = .yes ∧ frameMatches check_f83d7fcb1036_22 e = .yes ∧ e.excepted = .no ∧
      found check_f83d7fcb1036_22 e true = true ∧ found check_f83d7fcb1036_22 e false = false :=
  support_iff check_f83d7fcb1036_22 e
example : tests check_f83d7fcb1036_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
